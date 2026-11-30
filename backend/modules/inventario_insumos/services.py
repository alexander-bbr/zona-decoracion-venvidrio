# backend/modules/inventario/inventario_insumos/services.py
from sqlalchemy import text
from datetime import datetime
from sqlalchemy.orm import Session
from backend.utils.notificaciones.alertas import verificar_stock_insumo
from .models import Insumo, InsumoEntrada, InsumoSalida


def registrar_entrada(db: Session, datos):
    # Verificar que el insumo existe
    insumo = db.query(Insumo).filter(Insumo.id_insumo == datos.id_insumo).first()
    if not insumo or not insumo.estado:
        return None

    # El lote solo aplica a pinturas; en el resto de insumos queda en None
    lote = None
    if insumo.es_pintura:
        lote = (datos.lote or "").strip()
        if not lote:
            raise ValueError("El lote es obligatorio para pintura.")

        # El lote no puede repetirse dentro del mismo insumo
        lote_repetido = db.query(InsumoEntrada).filter(
            InsumoEntrada.id_insumo == datos.id_insumo,
            InsumoEntrada.lote == lote
        ).first()
        if lote == insumo.lote or lote_repetido:
            raise ValueError("Ese lote ya existe para este insumo.")

        # Un lote nuevo solo entra cuando el inventario del insumo está en 0
        if insumo.cantidad_actual > 0:
            raise ValueError(
                "No se puede registrar un lote nuevo mientras el lote actual tenga cantidad en inventario."
            )

    # Registrar el movimiento de entrada
    nueva_entrada = InsumoEntrada(
        id_insumo = datos.id_insumo,
        lote      = lote,
        fecha     = datetime.now(),
        encargado = datos.encargado,
        turno     = datos.turno,
        grupo     = datos.grupo,
        cantidad  = datos.cantidad
    )
    db.add(nueva_entrada)

    # El último lote registrado pasa a ser el lote activo del insumo
    if insumo.es_pintura:
        insumo.lote = lote

    # Sumar la cantidad al stock actual
    insumo.cantidad_actual += datos.cantidad

    db.commit()
    db.refresh(nueva_entrada)
    return nueva_entrada


def registrar_salida(db: Session, datos):
    # Verificar que el insumo existe
    insumo = db.query(Insumo).filter(Insumo.id_insumo == datos.id_insumo).first()
    if not insumo or not insumo.estado:
        return None

    if insumo.cantidad_actual < datos.cantidad:
        return None

    # Registrar el movimiento de salida (guarda el lote activo solo si es pintura)
    nueva_salida = InsumoSalida(
        id_insumo = datos.id_insumo,
        lote      = insumo.lote if insumo.es_pintura else None,
        fecha     = datetime.now(),
        encargado = datos.encargado,
        turno     = datos.turno,
        grupo     = datos.grupo,
        cantidad  = datos.cantidad
    )
    db.add(nueva_salida)

    # Restar la cantidad del stock actual
    insumo.cantidad_actual -= datos.cantidad

    db.commit()
    db.refresh(nueva_salida)

    #VERIFICAR STOCK Y NOTIFICAR SI ES NECESARIO
    verificar_stock_insumo(
        articulo        = insumo.articulo,
        cantidad_actual = float(insumo.cantidad_actual),
        cantidad_minima = float(insumo.cantidad_minima),
        db              = db
    )

    return nueva_salida


def obtener_lista_insumos(db: Session):
    # Solo se listan los insumos activos
    insumos = db.query(Insumo).filter(Insumo.estado == True).order_by(Insumo.id_insumo.asc()).all()

    resultado = []
    for insumo in insumos:
        resultado.append({
            "id_insumo":       insumo.id_insumo,
            "tipo":            insumo.tipo,
            "es_pintura":      insumo.es_pintura,
            "lote":            insumo.lote,
            "articulo":        insumo.articulo,
            "unidad":          insumo.unidad,
            "cantidad_actual": insumo.cantidad_actual,
            "cantidad_minima": insumo.cantidad_minima
        })

    return resultado


def obtener_historial(db: Session, skip: int, limit: int):
    # Se usa SQL nativo con UNION ALL en lugar de ORM porque necesitamos
    # mezclar dos tablas distintas, ordenarlas y paginar todo en una sola
    # consulta. Hacerlo en Python implicaría traer todos los registros a
    # memoria antes de poder paginar, lo cual no escala bien.
    query = """
        SELECT 'entrada'              AS tipo_movimiento,
               id_inventario_entrada  AS id_movimiento,
               e.id_insumo,
               i.tipo                 AS tipo_insumo,
               i.articulo,
               i.es_pintura,
               e.lote,
               e.fecha,
               e.encargado,
               e.turno,
               e.grupo,
               e.cantidad
        FROM inventario_insumos_entrada e
        JOIN inventario_insumos i ON e.id_insumo = i.id_insumo

        UNION ALL

        SELECT 'salida'              AS tipo_movimiento,
               id_inventario_salida  AS id_movimiento,
               s.id_insumo,
               i.tipo                AS tipo_insumo,
               i.articulo,
               i.es_pintura,
               s.lote,
               s.fecha,
               s.encargado,
               s.turno,
               s.grupo,
               s.cantidad
        FROM inventario_insumos_salida s
        JOIN inventario_insumos i ON s.id_insumo = i.id_insumo

        ORDER BY fecha DESC
        LIMIT :limit OFFSET :skip
    """

    filas = db.execute(text(query), {"skip": skip, "limit": limit}).fetchall()

    historial = []
    for fila in filas:
        if fila.tipo_movimiento == "entrada":
            historial.append({
                "id_inventario_entrada": fila.id_movimiento,
                "tipo_insumo":           fila.tipo_insumo,
                "articulo":              fila.articulo,
                "es_pintura":            bool(fila.es_pintura),
                "lote":                  fila.lote,
                "fecha":                 fila.fecha.strftime("%Y-%m-%d"),
                "encargado":             fila.encargado,
                "turno":                 fila.turno,
                "grupo":                 fila.grupo,
                "cantidad":              fila.cantidad
            })
        else:
            historial.append({
                "id_inventario_salida": fila.id_movimiento,
                "tipo_insumo":          fila.tipo_insumo,
                "articulo":             fila.articulo,
                "lote":                 fila.lote,
                "fecha":                fila.fecha.strftime("%Y-%m-%d"),
                "encargado":            fila.encargado,
                "turno":                fila.turno,
                "grupo":                fila.grupo,
                "cantidad":             fila.cantidad
            })

    return historial


def crear_insumo(db: Session, datos):
    nuevo_insumo = Insumo(
        tipo            = datos.tipo,
        es_pintura      = datos.es_pintura,
        articulo        = datos.articulo,
        unidad          = datos.unidad,
        cantidad_actual = 0.00,
        cantidad_minima = datos.cantidad_minima,
        estado          = datos.estado
    )
    db.add(nuevo_insumo)
    db.commit()
    db.refresh(nuevo_insumo)
    return nuevo_insumo


def obtener_insumo_por_id(db: Session, id_insumo: int):
    return db.query(Insumo).filter(Insumo.id_insumo == id_insumo).first()


def editar_insumo(db: Session, id_insumo: int, datos):
    insumo = db.query(Insumo).filter(Insumo.id_insumo == id_insumo).first()

    if not insumo:
        return None

    # El lote solo se valida y se edita cuando el insumo es pintura.
    # Si es_pintura llega en false, el lote guardado no se toca.
    if datos.es_pintura:
        lote_nuevo = (datos.lote or "").strip()
        convierte_a_pintura = not insumo.es_pintura

        # Solo puede ir vacío cuando el insumo todavía no tiene lote
        if not lote_nuevo and (convierte_a_pintura or insumo.lote):
            raise ValueError("El lote es obligatorio para pintura.")

        if lote_nuevo and lote_nuevo != insumo.lote:
            lote_repetido = db.query(InsumoEntrada).filter(
                InsumoEntrada.id_insumo == id_insumo,
                InsumoEntrada.lote == lote_nuevo
            ).first()
            if lote_repetido:
                raise ValueError("Ese lote ya existe para este insumo.")

            # Renombrar el lote en todo el historial de este insumo
            if insumo.lote:
                db.query(InsumoEntrada).filter(
                    InsumoEntrada.id_insumo == id_insumo,
                    InsumoEntrada.lote == insumo.lote
                ).update({"lote": lote_nuevo})
                db.query(InsumoSalida).filter(
                    InsumoSalida.id_insumo == id_insumo,
                    InsumoSalida.lote == insumo.lote
                ).update({"lote": lote_nuevo})

            insumo.lote = lote_nuevo

    insumo.tipo            = datos.tipo
    insumo.es_pintura      = datos.es_pintura
    insumo.articulo        = datos.articulo
    insumo.unidad          = datos.unidad
    insumo.cantidad_minima = datos.cantidad_minima
    insumo.estado          = datos.estado

    db.commit()
    db.refresh(insumo)
    return insumo
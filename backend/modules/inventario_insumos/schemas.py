# backend/modules/inventario/inventario_insumos/schemas.py

from pydantic import BaseModel, Field
from typing import Optional
from decimal import Decimal


# ─── INSUMO ───────────────────────────────────────────────────────────────────

class InsumoCrear(BaseModel):
    tipo:            str            = Field(alias="tipo")
    es_pintura:      bool           = Field(alias="esPintura")
    articulo:        str            = Field(alias="articulo")
    unidad:          str            = Field(alias="unidad")
    cantidad_minima: Decimal        = Field(alias="cantidadMinima")
    estado:          bool           = Field(alias="estado")

    class Config:
        allow_population_by_field_name = True


class InsumoEditar(BaseModel):
    tipo:            str            = Field(alias="tipo")
    es_pintura:      bool           = Field(alias="esPintura")
    lote:            Optional[str]  = Field(default=None, alias="lote")
    articulo:        str            = Field(alias="articulo")
    unidad:          str            = Field(alias="unidad")
    cantidad_minima: Decimal        = Field(alias="cantidadMinima")
    estado:          bool           = Field(alias="estado")

    class Config:
        allow_population_by_field_name = True


class InsumoResponde(BaseModel):
    id_insumo:       int            = Field(alias="idInsumo")
    tipo:            str            = Field(alias="tipo")
    es_pintura:      bool           = Field(alias="esPintura")
    lote:            Optional[str]  = Field(default=None, alias="lote")
    articulo:        str            = Field(alias="articulo")
    unidad:          str            = Field(alias="unidad")
    cantidad_minima: Decimal        = Field(alias="cantidadMinima")
    estado:          bool           = Field(alias="estado")

    class Config:
        orm_mode                       = True
        allow_population_by_field_name = True


class InsumoListaResponde(BaseModel):
    id_insumo:       int            = Field(alias="idInsumo")
    tipo:            str            = Field(alias="tipo")
    es_pintura:      bool           = Field(alias="esPintura")
    lote:            Optional[str]  = Field(default=None, alias="lote")
    articulo:        str            = Field(alias="articulo")
    unidad:          str            = Field(alias="unidad")
    cantidad_actual: Decimal        = Field(alias="cantidadActual")
    cantidad_minima: Decimal        = Field(alias="cantidadMinima")

    class Config:
        orm_mode                       = True
        allow_population_by_field_name = True


# ─── MOVIMIENTOS ──────────────────────────────────────────────────────────────

class MovimientoEntradaCrear(BaseModel):
    id_insumo: int            = Field(alias="idInsumo")
    lote:      Optional[str]  = Field(default=None, alias="lote")
    encargado: str            = Field(alias="encargado")
    turno:     str            = Field(alias="turno")
    grupo:     str            = Field(alias="grupo")
    cantidad:  Decimal        = Field(alias="cantidad")

    class Config:
        allow_population_by_field_name = True


class MovimientoSalidaCrear(BaseModel):
    id_insumo: int     = Field(alias="idInsumo")
    encargado: str     = Field(alias="encargado")
    turno:     str     = Field(alias="turno")
    grupo:     str     = Field(alias="grupo")
    cantidad:  Decimal = Field(alias="cantidad")

    class Config:
        allow_population_by_field_name = True


# ─── HISTORIAL ────────────────────────────────────────────────────────────────

class HistorialEntradaResponde(BaseModel):
    id_inventario_entrada: int            = Field(alias="idInventarioEntrada")
    tipo_insumo:           str            = Field(alias="tipoInsumo")
    articulo:              str            = Field(alias="articulo")
    es_pintura:            bool           = Field(alias="esPintura")
    lote:                  Optional[str]  = Field(default=None, alias="lote")
    fecha:                 str            = Field(alias="fecha")
    encargado:             str            = Field(alias="encargado")
    turno:                 str            = Field(alias="turno")
    grupo:                 str            = Field(alias="grupo")
    cantidad:              Decimal        = Field(alias="cantidad")

    class Config:
        orm_mode                       = True
        allow_population_by_field_name = True


class HistorialSalidaResponde(BaseModel):
    id_inventario_salida: int            = Field(alias="idInventarioSalida")
    tipo_insumo:          str            = Field(alias="tipoInsumo")
    articulo:             str            = Field(alias="articulo")
    lote:                 Optional[str]  = Field(default=None, alias="lote")
    fecha:                str            = Field(alias="fecha")
    encargado:            str            = Field(alias="encargado")
    turno:                str            = Field(alias="turno")
    grupo:                str            = Field(alias="grupo")
    cantidad:             Decimal        = Field(alias="cantidad")

    class Config:
        orm_mode                       = True
        allow_population_by_field_name = True
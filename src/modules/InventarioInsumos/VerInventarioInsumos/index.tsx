import { useEffect, useState } from "react";
import styles from "./ver-inventario-insumos.module.css";

type Insumo = {
  idInsumo: number;
  tipo: string;
  esPintura: boolean;
  lote: string | null;
  articulo: string;
  unidad: string;
  cantidadActual: number;
  cantidadMinima: number;
};

const API_INSUMOS = "http://127.0.0.1:8000/api/inventario-insumos";

export const VerInventarioInsumos = () => {
  const [insumos, setInsumos] = useState<Insumo[]>([]);
  const [cargando, setCargando] = useState(true);
  const [error, setError] = useState("");

  useEffect(() => {
    const cargarInsumos = async () => {
      setCargando(true);
      setError("");
      try {
        const response = await fetch(API_INSUMOS);
        if (!response.ok) {
          const data = await response.json().catch(() => null);
          throw new Error(
            data?.detail ?? `Error al cargar inventario: ${response.status}`,
          );
        }
        const data = (await response.json()) as Insumo[];
        const normalizados = data.map((insumo) => ({
          ...insumo,
          idInsumo: Number(insumo.idInsumo),
          cantidadActual: Number(insumo.cantidadActual),
          cantidadMinima: Number(insumo.cantidadMinima),
        }));
        const ordenados = normalizados.sort(
          (a, b) =>
            a.tipo.localeCompare(b.tipo) ||
            a.articulo.localeCompare(b.articulo),
        );
        setInsumos(ordenados);
      } catch (loadError) {
        setError(
          loadError instanceof Error
            ? loadError.message
            : "Error al cargar el inventario.",
        );
      } finally {
        setCargando(false);
      }
    };
    void cargarInsumos();
  }, []);

  const esBajoStock = (insumo: Insumo) =>
    insumo.cantidadActual <= insumo.cantidadMinima;

  return (
    <section className={`content`}>
      {cargando && <p className={styles.loading}>Cargando inventario...</p>}
      {error && <p className={styles.error}>{error}</p>}

      {!cargando && !error && (
        <div className={`${styles.cardsContainer} content`}>
          {insumos.length === 0 ? (
            <p className={styles.emptyMessage}>
              No hay insumos registrados en el inventario.
            </p>
          ) : (
            insumos.map((insumo) => (
              <article
                key={insumo.idInsumo}
                className={`${styles.card} ${
                  esBajoStock(insumo) ? styles.cardBajoStock : ""
                }`}
              >
                <header className={styles.cardHeader}>
                  <div className={styles.cardInfoItemWrapper}>
                    <span className={styles.cardTipo}>{insumo.tipo}</span>
                    <span className={styles.cardId}>ID: {insumo.idInsumo}</span>
                    {insumo.esPintura && (
                      <span className={styles.cardLote}>
                        Lote: {insumo.lote ?? "N/A"}
                      </span>
                    )}
                  </div>

                  {esBajoStock(insumo) ? (
                    <div className={styles.badgeBajoStock}>
                      <svg
                        xmlns="http://www.w3.org/2000/svg"
                        width="24"
                        height="24"
                        viewBox="0 0 24 24"
                        fill="none"
                        stroke="currentColor"
                        strokeWidth="2"
                        strokeLinecap="round"
                        strokeLinejoin="round"
                        className="feather feather-alert-triangle"
                      >
                        <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                        <line x1="12" y1="9" x2="12" y2="13"></line>
                        <line x1="12" y1="17" x2="12.01" y2="17"></line>
                      </svg>
                      <span>Bajo stock</span>
                    </div>
                  ) : (
                    <span className={styles.badgeOk}>
                      <svg
                        xmlns="http://www.w3.org/2000/svg"
                        width="24"
                        height="24"
                        viewBox="0 0 24 24"
                        fill="none"
                        stroke="currentColor"
                        strokeWidth="2"
                        strokeLinecap="round"
                        strokeLinejoin="round"
                        className="feather feather-check"
                      >
                        <polyline points="20 6 9 17 4 12"></polyline>
                      </svg>
                      <span>OK</span>
                    </span>
                  )}
                </header>

                <h4 className={styles.cardArticulo}>{insumo.articulo}</h4>

                <div className={styles.cardData}>
                  <div className={styles.dataItem}>
                    <span className={styles.dataLabel}>Cantidad actual</span>
                    <span className={styles.dataValue}>
                      {insumo.cantidadActual} {insumo.unidad}
                    </span>
                  </div>
                  <div className={styles.dataItem}>
                    <span className={styles.dataLabel}>Cantidad mínima</span>
                    <span className={styles.dataValue}>
                      {insumo.cantidadMinima} {insumo.unidad}
                    </span>
                  </div>
                </div>
              </article>
            ))
          )}
        </div>
      )}
    </section>
  );
};

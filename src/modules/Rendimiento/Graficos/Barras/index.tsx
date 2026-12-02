import {
  BarChart,
  Bar,
  CartesianGrid,
  XAxis,
  YAxis,
  Tooltip,
  Legend,
  ReferenceLine,
  ResponsiveContainer,
} from "recharts";
import type {
  DashboardDataItem,
  VisibleMetrics,
  Totales,
  MetaActiva,
} from "../../../../types";
import { MetaReferenceLabel } from "../MetaReferenceLabel";
import styles from "./barras.module.css";

const COLORS = {
  envasesSuministrados: "#14b8a6",
  envasesDecorados: "#3562d3",
  envasesPerdidos: "#e11d48",
  envasesLisos: "#f26c4f",
  pantallasFabricadas: "#0ea5e9",
  pantallasConsumidas: "#f59e0b",
  eficiencia: "#7c3aed",
  deficiencia: "#d946ef",
  metaEficiencia: "#009650",
  metaDeficiencia: "#413534",
};

//* Formatea un porcentaje: 85.0 -> "85", 85.5 -> "85.5", "85.50" -> "85.5"
const formatearPorcentaje = (
  valor: number | string | null | undefined,
): string => {
  if (valor === null || valor === undefined || valor === "") return "0";
  const num = typeof valor === "number" ? valor : Number(valor);
  if (isNaN(num)) return "0";
  return Number.isInteger(num)
    ? String(num)
    : num.toFixed(2).replace(/\.?0+$/, "");
};

//* Capitaliza la primera letra: "octubre" -> "Octubre"
const capitalizar = (texto: string): string =>
  texto.charAt(0).toUpperCase() + texto.slice(1).toLowerCase();

type BarrasProps = {
  data: DashboardDataItem[];
  visibleMetrics: VisibleMetrics;
  totales: Totales;
  metaActiva: MetaActiva | null;
};

export const Barras = ({ data, visibleMetrics, metaActiva }: BarrasProps) => {
  const mostrarMetaEficiencia =
    visibleMetrics.metaEficiencia && metaActiva !== null;
  const mostrarMetaDeficiencia =
    visibleMetrics.metaDeficiencia && metaActiva !== null;

  return (
    <div className={styles.chartWrapper}>
      <ResponsiveContainer width="100%" height={360}>
        <BarChart
          data={data}
          margin={{ top: 10, right: 20, left: 0, bottom: 10 }}
        >
          <CartesianGrid stroke="rgba(0,0,0,0.06)" strokeDasharray="4 4" />
          <XAxis dataKey="date" tick={{ fill: "#5a6777", fontSize: 12 }} />
          {/* Eje izquierdo: envases y pantallas */}
          <YAxis yAxisId="left" tick={{ fill: "#5a6777", fontSize: 12 }} />
          {/* Eje derecho: porcentajes (0-100) */}
          <YAxis
            yAxisId="right"
            orientation="right"
            domain={[0, 100]}
            tick={{ fill: "#5a6777", fontSize: 12 }}
            tickFormatter={(value) => `${value}%`}
          />
          <Tooltip
            formatter={(value, name) => {
              const numValue =
                typeof value === "number" ? value : Number(value);
              if (name === "Eficiencia" || name === "Deficiencia") {
                return [`${numValue}%`, name];
              }
              return [numValue.toLocaleString("es-VE"), name];
            }}
          />
          <Legend
            verticalAlign="top"
            height={60}
            wrapperStyle={{ paddingBottom: "20px" }}
          />

          {visibleMetrics.envasesSuministrados && (
            <Bar
              yAxisId="left"
              dataKey="envasesSuministrados"
              name="Envases Suministrados"
              fill={COLORS.envasesSuministrados}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.envasesLisos && (
            <Bar
              yAxisId="left"
              dataKey="envasesLisos"
              name="Envases Lisos"
              fill={COLORS.envasesLisos}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.envasesDecorados && (
            <Bar
              yAxisId="left"
              dataKey="envasesDecorados"
              name="Envases Decorados"
              fill={COLORS.envasesDecorados}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.envasesPerdidos && (
            <Bar
              yAxisId="left"
              dataKey="envasesPerdidos"
              name="Envases Perdidos"
              fill={COLORS.envasesPerdidos}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.pantallasFabricadas && (
            <Bar
              yAxisId="left"
              dataKey="pantallasFabricadas"
              name="Pantallas Fabricadas"
              fill={COLORS.pantallasFabricadas}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.pantallasConsumidas && (
            <Bar
              yAxisId="left"
              dataKey="pantallasConsumidas"
              name="Pantallas Consumidas"
              fill={COLORS.pantallasConsumidas}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.eficiencia && (
            <Bar
              yAxisId="right"
              dataKey="eficiencia"
              name="Eficiencia"
              fill={COLORS.eficiencia}
              radius={[8, 8, 0, 0]}
            />
          )}
          {visibleMetrics.deficiencia && (
            <Bar
              yAxisId="right"
              dataKey="deficiencia"
              name="Deficiencia"
              fill={COLORS.deficiencia}
              radius={[8, 8, 0, 0]}
            />
          )}

          {/*
              Líneas de Referencia:
            
            - Se trabaja con la Meta Activa (El valor es de Eficiencia Productiva, y el de Deficiencia Productiva lo calculamos automáticamente).
          
            - Las colocamos al final para que se dibuje ENCIMA de las demás series
          */}
          {mostrarMetaEficiencia && metaActiva !== null && (
            <ReferenceLine
              yAxisId="right"
              y={metaActiva.valor}
              stroke={COLORS.metaEficiencia}
              strokeDasharray="6 4"
              strokeWidth={2}
              ifOverflow="extendDomain"
              label={({
                viewBox,
              }: {
                viewBox?: { x?: number; y?: number; width?: number };
              }) => (
                <MetaReferenceLabel
                  viewBox={viewBox}
                  value={`Meta de Eficiencia (${capitalizar(
                    metaActiva.mes,
                  )}): ${formatearPorcentaje(metaActiva.valor)}%`}
                  position="insideTopRight"
                  fill={COLORS.metaEficiencia}
                />
              )}
            />
          )}
          {mostrarMetaDeficiencia && metaActiva !== null && (
            <ReferenceLine
              yAxisId="right"
              y={100 - metaActiva.valor}
              stroke={COLORS.metaDeficiencia}
              strokeDasharray="6 4"
              strokeWidth={2}
              ifOverflow="extendDomain"
              label={({
                viewBox,
              }: {
                viewBox?: { x?: number; y?: number; width?: number };
              }) => (
                <MetaReferenceLabel
                  viewBox={viewBox}
                  value={`Meta de Deficiencia (${capitalizar(
                    metaActiva.mes,
                  )}): ${formatearPorcentaje(100 - metaActiva.valor)}%`}
                  position="insideBottomRight"
                  fill={COLORS.metaDeficiencia}
                />
              )}
            />
          )}
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
};

type MetaReferenceLabelProps = {
  value: string;
  fill: string;
  position: "insideTopRight" | "insideBottomRight";
  viewBox?: {
    x?: number;
    y?: number;
    width?: number;
    height?: number;
  };
};

export const MetaReferenceLabel = ({
  value,
  fill,
  position,
  viewBox,
}: MetaReferenceLabelProps) => {
  if (
    viewBox?.x === undefined ||
    viewBox.y === undefined ||
    viewBox.width === undefined
  ) {
    return null;
  }

  const isTop = position === "insideTopRight";
  const labelWidth = Math.ceil(value.length * 6.5 + 12);
  const x = viewBox.x + viewBox.width - 6;
  const y = viewBox.y + (isTop ? 5 : -5);

  return (
    <g transform={`translate(${x}, ${y})`}>
      <rect
        x={-labelWidth}
        y={isTop ? 0 : -22}
        width={labelWidth}
        height={22}
        rx={4}
        fill="white"
        stroke="#d1d5db"
      />
      <text
        x={-6}
        y={isTop ? 15 : -7}
        textAnchor="end"
        fill={fill}
        fontSize={12}
        fontWeight={600}
      >
        {value}
      </text>
    </g>
  );
};

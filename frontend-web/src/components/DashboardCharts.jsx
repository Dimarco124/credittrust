import React from 'react';

function polarToCartesian(cx, cy, r, angleDeg) {
  const a = (angleDeg - 90) * (Math.PI / 180);
  return { x: cx + r * Math.cos(a), y: cy + r * Math.sin(a) };
}

function arcPath(cx, cy, r, startAngle, endAngle) {
  const start = polarToCartesian(cx, cy, r, endAngle);
  const end = polarToCartesian(cx, cy, r, startAngle);
  const largeArc = endAngle - startAngle <= 180 ? 0 : 1;
  return `M ${start.x} ${start.y} A ${r} ${r} 0 ${largeArc} 0 ${end.x} ${end.y}`;
}

export function DonutChart({ data, size = 180, thickness = 22 }) {
  const total = data.reduce((sum, d) => sum + d.value, 0);
  const radius = (size - thickness) / 2;
  const cx = size / 2;
  const cy = size / 2;
  let cumulative = 0;

  const segments = data
    .filter((d) => d.value > 0)
    .map((d, i) => {
      const startAngle = (cumulative / total) * 360;
      cumulative += d.value;
      const endAngle = (cumulative / total) * 360;
      return {
        ...d,
        startAngle,
        endAngle,
        path: arcPath(cx, cy, radius, startAngle, endAngle),
        strokeWidth: thickness,
      };
    });

  return (
    <svg
      width={size}
      height={size}
      viewBox={`0 0 ${size} ${size}`}
      style={{ transform: 'rotate(0deg)' }}
    >
      <circle
        cx={cx}
        cy={cy}
        r={radius}
        fill="none"
        stroke="#EEF2F5"
        strokeWidth={thickness}
      />
      {segments.map((seg, i) => (
        <path
          key={i}
          d={seg.path}
          fill="none"
          stroke={seg.color}
          strokeWidth={thickness}
          strokeLinecap="butt"
          style={{ transition: 'stroke-dashoffset 0.6s ease' }}
        />
      ))}
    </svg>
  );
}

export function BarChart({ data, maxValue, color = '#0B7A4F' }) {
  const max = maxValue || Math.max(...data.map((d) => d.value), 1);
  return (
    <div className="flex items-end gap-2 h-full w-full pt-2">
      {data.map((d, i) => {
        const heightPct = (d.value / max) * 100;
        return (
          <div
            key={i}
            className="flex-1 flex flex-col items-center justify-end gap-1.5 min-w-0"
            title={`${d.label}: ${d.value}`}
          >
            <span className="text-[10px] font-bold text-slate-700 font-mono">
              {d.value}
            </span>
            <div
              className="w-full rounded-t-md transition-all duration-500"
              style={{
                height: `${Math.max(heightPct, 3)}%`,
                background: `linear-gradient(180deg, ${color} 0%, ${color}CC 100%)`,
                minHeight: 4,
              }}
            />
            <span className="text-[10px] text-slate-500 font-medium capitalize truncate w-full text-center">
              {d.label}
            </span>
          </div>
        );
      })}
    </div>
  );
}

export function Sparkline({ values, color = '#0B7A4F', width = 100, height = 28 }) {
  if (!values || values.length === 0) return null;
  const max = Math.max(...values, 1);
  const min = Math.min(...values, 0);
  const range = max - min || 1;
  const step = width / (values.length - 1 || 1);
  const points = values.map((v, i) => {
    const x = i * step;
    const y = height - ((v - min) / range) * (height - 4) - 2;
    return `${x},${y}`;
  });
  const path = `M ${points.join(' L ')}`;
  const area = `${path} L ${width},${height} L 0,${height} Z`;
  return (
    <svg width={width} height={height} viewBox={`0 0 ${width} ${height}`}>
      <path d={area} fill={color} opacity={0.12} />
      <path d={path} fill="none" stroke={color} strokeWidth={1.8} strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

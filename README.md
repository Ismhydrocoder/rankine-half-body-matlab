# Rankine Half Body (MATLAB)

2D potential flow obtained by superposing a uniform flow and a line source.

## Theory
- Stream function: `psi = U*r*sin(theta) + (m/(2*pi))*theta`
- Stagnation point: `x = -m/(2*pi*U)`
- Body surface (dividing streamline): `psi = m/2`
- Half width: `m/(4U)` at x = 0, approaching `m/(2U)` far downstream
- Surface pressure coefficient: `Cp = 1 - (V/U)^2`

Assumptions: steady, incompressible, inviscid, irrotational flow.

## Run
Open `rankine_half_body.m` in MATLAB and press Run. Change `U` (velocity) and `m` (source strength) to study other cases.

## Output
For U = 5 m/s and m = 10 m²/s:

| Quantity | Value |
|---|---|
| Stagnation point x | -0.3183 m |
| Half width at x = 0 | 0.5 m |
| Asymptotic half width | 1.0 m |

The script saves `streamlines.png` and `pressure_coefficient.png`.

## Animation
`animate_half_body.m` (U = 1, m = 5) moves tracer particles through the flow and saves `half_body.gif`.

![Animation](half_body.gif)

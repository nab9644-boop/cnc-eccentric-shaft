%
(drill0.7_v2_faster)
(Machine)
(  vendor Tormach)
(  model 770M)
(  description Tormach 770M)
(T25 D=0.07 CR=0. - ZMIN=-0.548 - drill)
G90 G54 G64 G50 G17 G40 G80 G94 G91.1 G49
G20 (Inch)
G30

N10 (Drill1 (2))
T25 G43 H25 M6
S5000 M3 M8
G17 G90 G94
G54
G0 X0. Y-0.0787
G0 Z0.5
G0 Z0.3
G98 G83 X0. Y-0.0787 Z-0.548 R0.2 Q0.025 F1.
Y0.0787
G80
G0 Z0.5
M5 M9

G30
M30
%

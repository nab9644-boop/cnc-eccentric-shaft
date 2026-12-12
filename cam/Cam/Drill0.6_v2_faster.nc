%
(Drill0.6_v2_faster)
(Machine)
(  vendor Tormach)
(  model 770M)
(  description Tormach 770M)
(T26 D=0.06 CR=0. TAPER=118deg - ZMIN=-0.768 - drill)
G90 G54 G64 G50 G17 G40 G80 G94 G91.1 G49
G20 (Inch)
G30

N10 (Drill3 (2))
T26 G43 H26 M6
S5000 M3 M8
G17 G90 G94
G54
G0 X0. Y0.0787
G0 Z0.5
G0 Z0.2
G98 G83 X0. Y0.0787 Z-0.768 R-0.2931 Q0.02 F1.5
Y-0.0787
G80
G0 Z0.5
M5 M9

G30
M30
%

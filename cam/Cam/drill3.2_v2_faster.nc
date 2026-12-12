%
(drill3.2_v2_faster)
(Machine)
(  vendor Tormach)
(  model 770M)
(  description Tormach 770M)
(T27 D=0.12 CR=0. TAPER=118deg - ZMIN=-0.7821 - drill)
G90 G54 G64 G50 G17 G40 G80 G94 G91.1 G49
G20 (Inch)
G30

N10 (Drill4 (2))
T27 G43 H27 M6
S3000 M3 M8
G17 G90 G94
G54
G0 X-0.6102 Y0.
G0 Z0.4002
G0 Z0.2002
G98 G83 X-0.6102 Y0. Z-0.7821 R-0.1738 Q0.075 F5.
X0. Y0.6102
X0.6102 Y0.
X0. Y-0.6102
G80
G0 Z0.4002
M5 M9

G30
M30
%

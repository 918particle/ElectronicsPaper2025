set terminal pdf
set output "Dec2_plot4.pdf"
set polar
set angles degrees
set grid
set rrange [-30:3]
set rtics (-20,-10,0) font "Courier,16"
set ttics (45,90,135,180,225,270,315) font "Courier,16"
unset xtics
unset ytics
unset border
set linestyle 1 pt 6 lc rgb "#AAAAAA" ps 0.4 lw 2
set linestyle 2 pt 7 lc rgb "#555555" ps 0.4 lw 2
set linestyle 3 pt 8 lc rgb "#000000" ps 0.4 lw 2
set size square
unset key
r_min = -29
plot "conv_check_h16ghz.csv" using ($1+90):($3 < -30 ? 1/0 : $3) w l ls 1, \
"conv_check_h16ghz.csv" using ($1+90):($4 < -30 ? 1/0 : $4) w l ls 2, \
"conv_check_h16ghz.csv" using ($1+90):($5 < -30 ? 1/0 : $5) w l ls 3

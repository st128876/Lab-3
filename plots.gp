# ============================================================
# plots.gp — скрипты gnuplot для лаб. работы 2-2
# Запуск: gnuplot plots.gp
# ============================================================

# ---------- График 1: ПВО — L(U_eff) ----------
set terminal postscript eps enhanced colour size 12cm,8cm "Times-Roman" 14
set output 'plot_pvo.eps'
set xlabel "U_{eff}, В"
set ylabel "L, мм"
set title "ПВО: зависимость L от U_{eff}"
set grid
set key top left
f(x) = a*x + b
fit f(x) 'pvo.dat' using 2:1 via a,b
plot 'pvo.dat' using 2:1 with points pt 7 ps 1.2 lc rgb "blue" title "Эксп. данные", \
     f(x) title sprintf("МНК: L = %.2f U + %.2f", a, b) lc rgb "red" lw 2

# ---------- График 2: ПГО — L(U_eff) ----------
set output 'plot_pgo.eps'
set title "ПГО: зависимость L от U_{eff}"
g(x) = c*x + d
fit g(x) 'pgo.dat' using 2:1 via c,d
plot 'pgo.dat' using 2:1 with points pt 7 ps 1.2 lc rgb "dark-green" title "Эксп. данные", \
     g(x) title sprintf("МНК: L = %.2f U + %.2f", c, d) lc rgb "red" lw 2

# ---------- График 3: ПВО — S(U_eff) ----------
set output 'plot_pvo_s.eps'
set ylabel "S, мм/В"
set title "ПВО: чувствительность S(U_{eff})"
set yrange [0.5:1.5]
plot 'pvo_s.dat' using 1:2 with points pt 7 ps 1.2 lc rgb "blue" title "S_{ПВО}", \
     0.9640 with lines lc rgb "red" lw 2 dt 2 title "Среднее: S = 0.9640 мм/В"

# ---------- График 4: ПГО — S(U_eff) ----------
set output 'plot_pgo_s.eps'
set title "ПГО: чувствительность S(U_{eff})"
plot 'pgo_s.dat' using 1:2 with points pt 7 ps 1.2 lc rgb "dark-green" title "S_{ПГО}", \
     0.8160 with lines lc rgb "red" lw 2 dt 2 title "Среднее: S = 0.8160 мм/В"

# ---------- График 5: Максимальная чувствительность ----------
set output 'plot_sens_max.eps'
unset yrange
set xlabel "U'_{eff}, В"
set ylabel "S'_m, мм/В"
set title "Максимальная чувствительность S'_m(U'_{eff})"
set logscale x
set logscale y
plot 'sens_s.dat' using 1:2 with points pt 7 ps 1.2 lc rgb "dark-violet" title "S'_m"

options obs=100; /* cap input rows for the captured run */
/* sample data standing in for the monitoring table tab.tabela_final_c */
libname tab ".";
data tab.tabela_final_c;
  call streaminit(2024);
  do id=1 to 80;
    scoring=1+mod(id,8);
    i_incumprimento=(rand('uniform') < 0.04*scoring);
    output;
  end;
run;

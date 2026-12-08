program Soal1;
uses crt;

var
    i, j, n, total: integer;
begin
  repeat
    write('Masukkan N : '); readln(n);
    if ( N >= 3) and (N mod 2 = 1) then writeln('N di luar rentang!');
  until ( N >= 3) and (N mod 2 = 1);

  total := 0;
  for i := 1 to n do total := total + i;
  writeln('Jumlah 1..', n, ' = ', total);

  writeln('Pola:');
  for i := 1 to n do
  begin
    for j := 1 to i do write('#');
    writeln;
  end;
end.
program MaksMin;
var
  Pasien: array[1..50] of integer;
  i, banyakData, Demam: integer;
  Suhu, RataSuhu, Suhutertinggi : real;
begin
  write('Banyak data: '); readln(banyakData);
  for i := 1 to banyakData do
  begin
    write('Data ke-', i, ': ');
    readln(Pasien[i]);
    write('Suhu Pasien ke-', i, ': ');
    readln(Suhu)
    end;

write('Banyak data: '); readln(banyakData);
  for i := 1 to banyakData do
  begin
    write('Data ke-', i, ': ');
    readln(Pasien[i]);
  end;

  total := 0;
  for i := 1 to banyakData do
    total := total + data[i];

  RataSuhu := total / banyakData;

  writeln('Total     = ', total);
  writeln('Rata-rata = ', RataSuhu:0:2);

  Suhutertinggi := Pasien[1];      
  for i := 2 to banyakData do
  begin
    if Pasien[i] > Suhutertinggi then Suhutertinggi := Pasien[i];
  end;

  writeln('Suhu Tertinggi Pasien = ', Suhutertinggi);
  
  Demam := Suhu >= 37.5;

     

end.
program MenghitungBMI;
uses crt;

var
  berat, tinggi, bmi: real;
  pilihan: integer;
  ulang: char;
  suhu: real;


procedure Judul;
begin
  writeln('====================================');
  writeln('       PROGRAM MENGHITUNG BMI       ');
  writeln('====================================');
  writeln;
end;

procedure InputData;
begin
  writeln('Masukkan Data Anda');
  writeln('------------------');

  repeat
    write('Berat badan (kg) : ');
    readln(berat);

    if berat <= 0 then
      writeln('Berat badan harus lebih dari 0!');
  until berat > 0;

  repeat
    write('Tinggi badan (m) : ');
    readln(tinggi);

    if tinggi <= 0 then
      writeln('Tinggi badan harus lebih dari 0!');
  until tinggi > 0;
end;

function HitungBMI(b, t: real): real;
begin
  HitungBMI := b / sqr(t);
end;

function KategoriSuhuTubuh(s:real):real;
begin
    if s < 37.5 then 
        writeln('Suhu Tubuh Normal');
    else
        writeln('Anda Demam');
    end;

procedure TampilkanHasil;
begin
  writeln;
  writeln('====================================');
  writeln('          HASIL PERHITUNGAN         ');
  writeln('====================================');

  writeln('Berat badan       : ', berat:0:2, ' kg');
  writeln('Tinggi badan      : ', tinggi:0:2, ' m');
  writeln('Nilai BMI         : ', bmi:0:2);
  writeln('BMI dibulatkan    : ', round(bmi));

  writeln('====================================');
end;

procedure MenuUtama;
begin
  writeln;
  writeln('============== MENU ===============');
  writeln('1. Hitung BMI');
  writeln('2. Kategori Suhu Tubuh');
  writeln('===================================');
  write('Pilih menu (1-2): ');
  readln(pilihan);
end;

begin
  repeat
    clrscr;
    Judul;
    MenuUtama;

    case pilihan of
      1:
        begin
          clrscr;
          Judul;
          InputData;

          bmi := HitungBMI(berat, tinggi);

          TampilkanHasil;

        end;

      2:
        begin
          clrscr;
          Judul;
          InputData;

          KategoriSuhuTubuh := suhutubuh(suhu);

          TampilkanHasil;

    else
      begin
        writeln;
        writeln('Pilihan tidak tersedia!');
      end;
    end;

    if pilihan <> 2 then
    begin
      writeln;
      write('Kembali ke menu utama? (Y/T): ');
      readln(ulang);
    end
    else
      ulang := 'T';

  until (ulang = 'T') or (ulang = 't');

  readln;
end.
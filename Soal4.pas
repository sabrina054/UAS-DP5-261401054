program Soal4;

type
  TPasien = record
    IdPasien: string;
    nama: string;
    BiayaKonsul, BiayaObat, TotalBayar: longint;
  end;

var
  N: array[1..30] of TPasien;
  i : integer;
  

begin
    write('Banyak Pasien: '); readln(N);

  for i := 1 to banyakData do
  begin
    
    TotalBayar = BiayaKonsul + BiayaObat ;

    writeln('--- Pasien ke-', i, ' ---');
    write('IdPasien   : '); readln(N[i].nim);
    write('Nama  : '); readln(N[i].nama);
    write('Biaya Konsultasi : '); readln(N[i].BiayaKonsul);
    write('Biaya Obat: '); readln(N[i].BiayaObat);
    write('Total Bayar: '); readln(N[i].TotalBayar);

  end;
end.

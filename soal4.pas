program soal4;
uses crt;
type
  TBarang = record
    Kode: string;
    NamaBarang: string;
    Harga: longint;
    Jumlah: integer;
    Subtotal: longint;
  end;

var
  DaftarBarang: array[1..30] of TBarang;
  N, i: integer;
  TotalBelanja: longint;

begin
  repeat
    write('Masukkan jumlah barang (1-30): ');
    readln(N);
    if (N < 1) or (N > 30) then
      writeln('Jumlah barang harus di antara 1 sampai 30.');
  until (N >= 1) and (N <= 30);

  TotalBelanja := 0;

  for i := 1 to N do
  begin
    writeln;
    writeln('--- Input Barang ke-', i, ' ---');
    write('Kode Barang : ');
    readln(DaftarBarang[i].Kode);
    write('Nama Barang : ');
    readln(DaftarBarang[i].NamaBarang);
    write('Harga       : ');
    readln(DaftarBarang[i].Harga);
    write('Jumlah      : ');
    readln(DaftarBarang[i].Jumlah);

    DaftarBarang[i].Subtotal := DaftarBarang[i].Harga * DaftarBarang[i].Jumlah;
    TotalBelanja := TotalBelanja + DaftarBarang[i].Subtotal;
  end;

  writeln;
  writeln('===========================================================================');
  writeln('No':3, ' | ', 'Kode':8, ' | ', 'Nama Barang':20, ' | ', 'Harga':10, ' | ', 'Jml':4, ' | ', 'Subtotal':12);
  writeln('---------------------------------------------------------------------------');

  for i := 1 to N do
  begin
  clrscr;
    writeln(
      i:3, ' | ',
      DaftarBarang[i].Kode:8, ' | ',
      DaftarBarang[i].NamaBarang:20, ' | ',
      DaftarBarang[i].Harga:10, ' | ',
      DaftarBarang[i].Jumlah:4, ' | ',
      DaftarBarang[i].Subtotal:12
    );
  end;

  writeln('===========================================================================');
  writeln('Total Belanja Keseluruhan : Rp ', TotalBelanja);
end.
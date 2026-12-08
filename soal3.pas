program soal3;
uses crt;

var 
total:longint;
namabarang:string;
pil:integer;

function HitungDiskon(total:real):longint;
begin
if total >= 200000 then
total:=total*0.1;
end;

procedure CetakStruk(namaBarang:string; total,diskon:longint);
begin
    writeln('-----------------------------------');
    writeln('         STRUK PEMBELIAN');
    writeln('-----------------------------------');
    writeln;
    writeln(namabarang);
    writeln('TOTAL BELANJA:',total:0:0);
    writeln('SETELAH DI DISKON',HitungDiskon);
    writeln('NOMINAL PEMBAYARAN',nominal);
    writeln('KEMBALIAN ANDA:',kembalian);
end;

begin
clrscr;
    write('MASUKAN NAMA BARANG');
    readln(namabarang);
    write('MASUKAN TOTAL BELANJAAN');
    readln(total);
    
    clrscr;
    repeat
    writeln('1.TAMPILKAN STRUK');
    readln(pil);

    if pil=1 then 
    begin
    write(CetakStruk);
    end;
    else
    write('INVALID');
    until pil=1;
    end;

end.



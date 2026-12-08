program soal5;
uses crt;

var
    harga:array [1..20] of real;
    total:real;
    stok,i:integer;
    totalb:integer;
    pilihan:integer;
    bayar,kembalian:longint;
begin


    clrscr;

    stok:=80;
    write('MASUKAN TOTAL BARANG YANG DIBELI:');
    readln(totalb);
    

    stok:=stok-totalb;
    if stok >= 10 then
    writeln('STOK AMAN')
    else 
    write('STOK MENIPIS');


    for i:=1 to totalb do 
    begin
        write('MASUKAN HARGA BARANG ',i,':');
        readln(harga[i]);
    end;
    total:=0;
    for i:=1 to totalb do 
    begin
        total:=total+harga[i];
        harga[i]:=total;
    end;

    
    repeat
    write('PEMBAYARAN:');
    readln(bayar);

    if bayar<totalb then
    write('UANG TIDAK CUKUP');
    until bayar >= totalb;
 kembalian:=0;
    kembalian:=bayar-totalb;


    



    repeat

    writeln('1.TOTAL HARGA');
    writeln('2.KEBALIAN PEMBAYARAN:');
    writeln('3.CEK STOK');
    writeln('4.KELUAR');

    write('MASUKAN PILIHAN:');
    readln(pilihan);


    case pilihan of 
    1:
        writeln('TOTAL HARGA BARANG ANDA:',total:0:0);

    2:
        writeln('KEMBALIAN ANDA:',kembalian);
    3:
        writeln('STOK TERSISA:',stok);
    4:
        writeln('Keluar dari program..');
    end;

    until pilihan=4
    end.

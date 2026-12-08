program soal1;
uses crt;

var
    n,i,j:integer;

begin

    clrscr;
    repeat
    write('Masukkan panjang sisi N (3 - 20): ');
    readln(N);
    if (N < 3) or (N > 20) then
      writeln('Input tidak valid! Nilai N harus berada di antara 3 dan 20.');
    until (N >= 3) and (N <= 20);

  writeln;

    for i := 1 to N do
  begin
    for j := 1 to N do
    begin
      if (i = 1) or (i = N) or (j = 1) or (j = N) then
        write('*')
      else
        write('-');
    end;
    writeln; 
  end;
end.

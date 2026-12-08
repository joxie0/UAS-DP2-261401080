program soal2;

uses crt;

var
    hari,i:integer;
    omzet:array [1..30] of real;
    rata, total,tinggi:real;
    
begin

    clrscr;
    repeat
    write('MASUKAN TOTAL HARI:');
    readln(hari);
    if (hari<1) and (hari>=30) then
    begin
    write('INPUT TIDAK VALID (MAX 30 HARI)');
    end
    until (hari >=1) and (hari<=30);

    for i:=1 to hari do
    begin
    write('HARI KE ',i,' :');
    readln(omzet[i]);
    end;

    total:=0;
    rata:=0;
    tinggi:=omzet[1];

     for i:=1 to hari do 
             begin
                rata:= rata + omzet[i];
                rata:=rata/hari; 
             end;
             if omzet[i] > tinggi then
             begin
                tinggi := omzet[i] ;  
                end ;
     for i:=1 to hari do 
        begin
         total:=total+omzet[i];
         omzet[i]:=total;
         end;

               
            
            clrscr;
            writeln('TOTAL:Rp.',total:0:2);
            writeln('RATA-RATA:Rp.',rata:0:2);
            writeln('OMZET TERTINGGI:Rp.',tinggi:0:2);
end.
                
    
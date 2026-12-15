unit Unit1;

{$OVERFLOWCHECKS ON} // to prevent the entry of excessively large integer values
                     // increases the size of the .exe file by approximately 500 bytes

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, XPman, ExtCtrls;

type
  TForm1 = class(TForm)
    Ez1: TEdit;
    En1: TEdit;
    Ez2: TEdit;
    En2: TEdit;
    Ez: TEdit;
    En: TEdit;
    LGleich: TLabel;
    BPlus: TButton;
    Bminus: TButton;
    Bmal: TButton;
    Bdiv: TButton;
    EOp: TEdit;
    Memo1: TMemo;
    Eg1: TEdit;
    Eg2: TEdit;
    Eg: TEdit;
    L1: TLabel;
    L2: TLabel;
    LErg: TLabel;
    Button3: TButton;
    Shape1: TShape;
    Shape2: TShape;
    Shape3: TShape;
    GroupBox1: TGroupBox;
    BLevel: TButton;
    GroupBox2: TGroupBox;
    BAufgabe: TButton;
    ENr: TEdit;
    BArt: TButton;
    procedure BGleichClick(Sender: TObject);
    procedure Ez1KeyPress(Sender: TObject; var Key: Char);
    procedure Ez1Change(Sender: TObject);
    procedure BAufgabeClick(Sender: TObject);
    procedure BLevelClick(Sender: TObject);
    procedure EgChange(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ENrKeyPress(Sender: TObject; var Key: Char);
    procedure ENrClick(Sender: TObject);
    procedure BArtClick(Sender: TObject);
    procedure ENrChange(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

const leicht='light'; // occurs multiple times
      mittel='middle';
      schwer='difficult';
      sehrschwer='very difficult';
      echt='proper fractions';
      unecht='improper fractions';
      gemischt='mixed numbers';
      Hilfe='Entering fractions!'#13#10+
      'Then "+", "-", "*" or ":" click.'#13#10+
      '----------------------------------------------'#13#10+
      '           For practice'#13#10+
      'Select difficulty level: "easy", "medium", "hard" '#13#10+
      '   or "very difficult"! (From "difficult" onwards, the big'#13#10+
      '      Requires a mastery of the basics.)'#13#10+
      'Select the type of fractions: "proper fractions",'#13#10+
      '                              "improper fractions"'#13#10+
      '                              or "mixed numbers""!'#13#10+
      '(Click the corresponding buttons several times!)'#13#10+
      'Select "Task" and copy out the task, including its number.!'#13#10+
      'Once you have finished your calculations, "+", "-", "*" or ":"'#13#10+
      'click on it, depending on what you are currently practicing or what'#13#10+
      'the computer (red) suggests.'#13#10+
      'Check your result and check it off, or search for it.'#13#10+
      'Your error, based on the computer calculation.'#13#10+
      'Note: No. 3a (addition/easy/proper fractions) or similar.'#13#10+
      '         is the same task on every computer.'#13#10+
      '----------------------------------------------'#13#10;

var
  Form1: TForm1;

implementation

{$R *.DFM}
function ggT(a,b:integer):integer;
var
  c:integer;
begin
    repeat
      c:=a mod b;
      a:=b;
      b:=c;
    until c=0;
    result:=a
end;

function kgV(a,b:integer):integer;
begin
  result:=a*b div ggT(a,b);
end;

procedure kuerze(var z,n:integer);
var
  t:integer;
begin
  t:=ggT(z,n);
  z:=z div t;
  n:=n div t;
  if n<0 then Begin
    n:=-n; // positiv
    z:=-z;
  End;
end;

function TextkgV(const n1,n2,n:integer):string;
begin
  result:='kgV('+intToStr(n1)+','+intToStr(n2)+')='+intToStr(n);
end;

procedure gemZahl(const z,n:integer; var q,r:integer); // z/n=q+r/n
begin // Here, n is always > 0. Possibly z < 0
  if abs(z)<n then
  Begin
    q:=0;
    r:=z;
  End else Begin
    q:=abs(z) div n;
    r:=abs(z)-n*q;

    if z<0 then
    Begin
      q:=-q;
      r:=-r;
    ENd;
  End;
end;

procedure Dreizeiler(a,b,c:string);
var
  aa,bb,cc:string;
  n,k:integer;
begin
  with Form1.Memo1 do
  Begin
    while lines.count<3 do
      lines.Add('');
      n:=lines.count-1;
      aa:=trimright(lines[n-2]);
      bb:=lines[n-1]; // specific indentation
      cc:=trimright(lines[n]);
      k:=length(aa);

      if length(bb)>k then
        k:=length(bb);
      if length(cc)>k then
        k:=length(cc);

    while length(aa)<k do aa:=aa+' ';
    while length(bb)<k do bb:=bb+' ';
    while length(cc)<k do cc:=cc+' ';

    k:=length(a);

    if length(c)>k then
      k:=length(c);
    if b='-' then
    Begin
      b:='—'; //#151
      while length(b)<k do b:=b+'—'; // Fraction bar #151 sufficiently long
      while length(a)<length(c)-1 do a:=' '+a+' ';
      while length(c)<length(a)-1 do c:=' '+c+' ';
    End;
    
    lines[n-2]:=aa+a;
    lines[n-1]:=bb+b;
    lines[n]  :=cc+c;
  End;
end;

function nichtNull(const k:integer):string;
begin
  if k=0 then result:=''
    else
  result:=intToStr(k);

  if k<0 then
    result:=result+'+ ' // Subtraction of a negative number
end;

procedure Textkuerze(g,a,b:integer);
var
  c,d:integer;
begin
  //  a                c
  //  - = (shortened)= -
  //  b                d

  if a=0 then exit;

  c:=a;
  d:=b;
  kuerze(c,d);

  if abs(b)=abs(d) then exit;

  Dreizeiler('',NichtNull(g),'');
  Dreizeiler(intToStr(a),'-',intToStr(b));
  Dreizeiler('',' = '+NichtNull(g),'');
  Dreizeiler(intToStr(c),'-',intToStr(d));
  Dreizeiler('',' (... with '+IntToStr(ggT(a,b))+') ','');
end;

function TextErweitereAuf(var g,a,b:integer; const c:integer):string;
begin
  //  a              d
  //  - =(expanded)= -     (c multiples of b
  //  b              c
  if abs(b)=abs(c) then exit;

  Dreizeiler('','   '+NichtNull(g),'');
  Dreizeiler(intToStr(a),'-',intToStr(b));
  Dreizeiler('',' = '+NichtNull(g),'');

  a:=a*c div b;

  Dreizeiler(intToStr(a),'-',intToStr(c));
  Dreizeiler('',' (... with '+intToStr(c div b)+')','');
end;

Procedure NachHilfeAnfangstext(const ueberschr:string; var g1,z1,n1,g2,z2,n2:integer);
begin
  with Form1.Memo1 do
  Begin
    lines.Clear;
    lines.Add('      '+ueberschr+#13#10+
              '      Task '+form1.ENr.text+' ('+
              form1.blevel.caption+'/'+
              form1.bart.caption+')'#13#10+
               '*) Reduce initial fractions with ...'#13#10#13#10#13#10);
    Dreizeiler('','   ','');
    Textkuerze(g1,z1,n1);
    Dreizeiler('','  ','');
    Textkuerze(g2,z2,n2);
    kuerze(z1,n1);
    kuerze(z2,n2);
  End;
end;

procedure NachHilfePlusMinus(var g1,z1,n1,g2,z2,n2,n:integer);
begin
  n:=kgV(n1,n2);
  with Form1.Memo1 do
  Begin
    lines.add('*) Expanding fractions to '+TextKgV(n1,n2,n)+' with ...'#13#10#13#10#13#10);
    TextErweitereAuf(g1,z1,n1,n);
    TextErweitereAuf(g2,z2,n2,n);
  End;
end;

procedure Nachhilfeaddiere(g1,g2,z1,n1,z2,n2:integer);
var
  z,n,g:integer;
begin
  with Form1 do
  Begin
    l1.Caption:='1. Summand';
    l2.Caption:='2. Summand';
    lerg.Caption:='Sum';
  End;

  with Form1.Memo1 do
  Begin
    NachHilfeAnfangstext('Addition',g1,z1,n1,g2,z2,n2);
    NachHilfePlusMinus(g1,z1,n1,g2,z2,n2,n);
    z:=z1+z2;
    text:=text+'*) Add the numerators, keep the denominators the same';

    if (g1>0) or (g2>0) then
      text:=Text+','#13#10+'   add integer parts';

    text:=text+#13#10#13#10#13#10#13#10;
    Dreizeiler('','   '+NichtNull(g1),'');
    Dreizeiler(intToStr(z1),'-',intToStr(n));
    Dreizeiler('',' + '+NichtNull(g2),'');
    Dreizeiler(intToStr(z2),'-',intToStr(n));
    Dreizeiler('',' = '+NichtNull(g1+g2),'');
    Dreizeiler(intToStr(z),'-',intToStr(n));

    g:=z div n; // integer part
    z:=z mod n; // A break now g'z/n

    if g>0 then
    Begin
      Dreizeiler('',' = '+intToStr(g+g1+g2),'');
      Dreizeiler(intToStr(z),'-',intToStr(n));
    End;

    text:=text+#13#10'*) Simplify the result, if possible '#13#10#13#10#13#10#13#10;
    Dreizeiler('','   ','');
    TextKuerze(g+g1+g2,z,n);
  End;
end;

procedure  addiere(g1,g2,z1,n1,z2,n2:integer; var g,z,n:integer);
begin
  //   z1     z2    z1*n2+n1*z2+(g1+g2)*n1*n2
  // g1-- + g2- =  --------------------------
  //   n1     n2           n1*n2
  Nachhilfeaddiere(g1,g2,z1,n1,z2,n2);
  kuerze(z1,n1);
  kuerze(z2,n2);
  n:=n1*n2;
  z:=z1*n2+n1*z2+(g1+g2)*n;
  kuerze(z,n);
  gemZahl(z,n,g,z);
end;

procedure Nachhilfesubtrahiere(g1,g2,z1,n1,z2,n2:integer);
var
  z,n,g,z10,g10,z0:integer;
begin
  with Form1 do
  Begin
    l1.Caption:='Minuend';
    l2.Caption:='Subtrahend';
    lerg.Caption:='Differenz';
  End;

  with Form1.Memo1 do
  Begin
    NachHilfeAnfangstext('subtraction',g1,z1,n1,g2,z2,n2);
    NachHilfePlusMinus(g1,z1,n1,g2,z2,n2,n);
    z:=z1-z2;
    g10:=g1;
    z10:=z1;

    while (z<0) and (g1>0) do
    Begin
      z :=z +n;
      z1:=z1+n;
      dec(g1);
    END;

    text:=text+'*) Subtract the numerators, keep the denominators the same';

    if (g1<>0) or (g2<>0) then
      text:=text+','#13#10+'   subtract integer parts';

    text:=text+#13#10#13#10#13#10#13#10;
    Dreizeiler('','   '+NichtNull(g1),'');
    Dreizeiler(intToStr(z1),'-',intToStr(n));
    Dreizeiler('',' - '+NichtNull(g2),'');
    Dreizeiler(intToStr(z2),'-',intToStr(n));
    Dreizeiler('',' = '+NichtNull(g1-g2),'');
    Dreizeiler(intToStr(z),'-',intToStr(n));

    // Now there is difference = z/n
    g:=abs(z) div n;   // integer part. Initially calculated without a sign
    z0:=abs(z) mod n;

    if z<0 then
    Begin
      z:=-z0;
      g:=-g;
    End;

    // Now the difference = g'z/n; in the case where it is negative, g < 0 and z < 0.
    if g<>0 then
    Begin
      Dreizeiler('',' = '+intToStr(g),'');
      Dreizeiler(inttostr(z0),'-',inttostr(n));
    End;

    if (g1<g10) and (z>0) then
    Begin
      text:=text+'   Transform the minuends first:'#13#10#13#10#13#10#13#10;
      Dreizeiler('','   ','');
      Dreizeiler('',intToStr(g10),'');
      Dreizeiler(IntToStr(z10),'-',inttostr(n));
      Dreizeiler('',' = '+intToStr(g1),'');
      Dreizeiler(inttoStr(z1),'-',inttostr(n));
    End;

    text:=text+#13#10'*) Simplify the result, if possible '#13#10#13#10#13#10#13#10;
    dreizeiler('','   ','');
    TextKuerze(g+g1-g2,z,n);

    if (z<0) or (g+g1-g2<0) then
    text:=text+#13#10#13#10'If you are not yet familiar with negative numbers,'#13#10+
               'So, does your result now mean: it doesn`t work?!';
  End;
end;

procedure  subtrahiere(g1,g2,z1,n1,z2,n2:integer; var g,z,n:integer);
begin
  //   z1     z2    z1*n2-n1*z2+(g1-g2)*n1*n2
  // g1-- + g2- =  --------------------------
  //   n1     n2           n1*n2
  Nachhilfesubtrahiere(g1,g2,z1,n1,z2,n2);
  kuerze(z1,n1);
  kuerze(z2,n2);
  n:=n1*n2;
  z:=z1*n2-n1*z2+(g1-g2)*n;
  kuerze(z,n);
  gemZahl(z,n,g,z);
end;

procedure Nachhilfemultiplizieren(g1,g2,z1,n1,z2,n2:integer);
var
  z10,z20,z,n,q,r:integer;
begin
  with Form1 do
  Begin
    l1.Caption:='1. Factor';
    l2.Caption:='2. Factor';
    lerg.Caption:='Product';
  End;

  with Form1.Memo1 do
  Begin
    NachHilfeAnfangstext('Multiplication',g1,z1,n1,g2,z2,n2);
    if (g1<>0) or (g2<>0) then
      text:=text+'*) Convert a mixed number into an improper fraction:'#13#10#13#10#13#10#13#10;
    z10:=z1+g1*n1;
    z20:=z2+g2*n2;

    if g1<>0 then
    Begin
      Dreizeiler('','   '+intToStr(g1),'');
      Dreizeiler(intToStr(z1),'-',intToStr(n1));
      Dreizeiler('',' = ','');
      Dreizeiler(intToStr(z10),'-',intToStr(n1));
      Dreizeiler('','   ','');
    End;

    if g2<>0 then
    Begin
      Dreizeiler('','   '+intToStr(g2),'');
      Dreizeiler(intToStr(z2),'-',intToStr(n2));
      Dreizeiler('',' = ','');
      Dreizeiler(intToStr(z20),'-',intToStr(n2));
    End;

    text:=text+'*) Product = numerator times numerator divided by denominator times denominator'#13#10+
          #13#10#13#10#13#10;
    Dreizeiler('','   Produkt=','');
    Dreizeiler(intToStr(z10)+'*'+intToStr(z20),'-',
               intToStr(n1) +'*'+intToStr(n2));
    text:=text+'*) Now, cross-cancel once more, if possible.'#13#10#13#10#13#10#13#10;
    Dreizeiler('','   ','');
    Textkuerze(0,z10,n2); // 0=dummy
    Textkuerze(0,z20,n1);
    z:=z10*z20;
    n:=n1*n2;
    kuerze(z,n);
    Text:=text+#13#10#13#10#13#10;
    Dreizeiler('','*) Ergebnis = ','');
    Dreizeiler(inttoStr(z),'-',intToStr(n));
    gemZahl(z,n,q,r);

    if q<>0 then
    Begin
      Dreizeiler('',' = '+intToStr(q),'');
      Dreizeiler(inttostr(r),'-',intToStr(n));
    End;
  End;
end;

procedure  multipliziere(g1,g2,z1,n1,z2,n2:integer; var g,z,n:integer);
begin
  Nachhilfemultiplizieren(g1,g2,z1,n1,z2,n2);
  //´Write as improper fractions
  kuerze(z1,n1);
  kuerze(z2,n2);
  z1:=z1+g1*n1;
  z2:=z2+g2*n2;
  z:=z1*z2;
  n:=n1*n2;
  kuerze(z,n);
  gemZahl(z,n,g,z);
end;

procedure Nachhilfedividieren(g1,g2,z1,n1,z2,n2:integer);
var
  z10,z20,z,n,q,r:integer;
begin
  with Form1 do
  Begin
    l1.Caption:='Dividend';
    l2.Caption:='Divisor';
    lerg.Caption:='Quotient';
  End;

  with Form1.Memo1 do
  Begin
    NachHilfeAnfangstext('Divide',g1,z1,n1,g2,z2,n2);
    if (g1<>0) or (g2<>0) then
      text:=text+'*) Convert a mixed number into an improper fraction:'#13#10#13#10#13#10#13#10;

    z10:=z1+g1*n1;
    z20:=z2+g2*n2;

    if g1<>0 then
    Begin
      Dreizeiler('','   '+intToStr(g1),'');
      Dreizeiler(intToStr(z1),'-',intToStr(n1));
      Dreizeiler('',' = ','');
      Dreizeiler(intToStr(z10),'-',intToStr(n1));
      Dreizeiler('','   ','');
    End;

    if g2<>0 then
    Begin
      Dreizeiler('','   '+intToStr(g2),'');
      Dreizeiler(intToStr(z2),'-',intToStr(n2));
      Dreizeiler('',' = ','');
      Dreizeiler(intToStr(z20),'-',intToStr(n2));
    End;

    text:=text+'*) Quotient = 1st fraction × reciprocal of the 2nd fraction'#13#10+#13#10#13#10#13#10;
    Dreizeiler('','   Quotient=','');
    Dreizeiler(intToStr(z10)+'*'+intToStr(n2),'-',intToStr(n1) +'*'+intToStr(z20));
    text:=text+'*) Now, cross-cancel once more, if possible.'#13#10#13#10#13#10#13#10;
    Dreizeiler('','   ','');
    Textkuerze(0,z10,z20);
    Textkuerze(0,n2,n1);
    z:=z10*n2;
    n:=n1*z20;
    kuerze(z,n);
    Text:=text+#13#10#13#10#13#10;
    Dreizeiler('','*) Ergebnis = ','');
    Dreizeiler(inttoStr(z),'-',intToStr(n));
    gemZahl(z,n,q,r);

    if q<>0 then
    Begin
      Dreizeiler('',' = '+intToStr(q),'');
      Dreizeiler(inttostr(r),'-',intToStr(n));
    End;
  End;
end;

procedure  dividieren(g1,g2,z1,n1,z2,n2:integer; var g,z,n:integer);
begin
  Nachhilfedividieren(g1,g2,z1,n1,z2,n2);
  // Write as improper fractions
  kuerze(z1,n1);
  kuerze(z2,n2);
  z1:=z1+g1*n1;
  z2:=z2+g2*n2;
  z:=z1*n2; // The reciprocal of z2/n2 is n2/z1
  n:=n1*z2;
  kuerze(z,n);
  gemZahl(z,n,g,z);
end;

function copyab(const s:string; const i:integer):string;
  begin result:=copy(s,i,length(s)-i+1) end;

procedure loescheLeerzeilenimMemo;
var
  k:integer;
begin
  with form1.Memo1 do
    for k:=0 to lines.Count-1 do
      if trim(lines[k])='' then
      Begin
        lines.delete(k);
        loescheLeerzeilenimMemo; // recursive
        exit;
      End;
end;

procedure TForm1.BGleichClick(Sender: TObject);
var
  g1,g2,g,z1,z2,z,n1,n2,n:integer;
  c:char;
  // 1. Fraction g1'z1/n1 2nd Fraction g2'z2/n2 Result g'z/n
  procedure Einlesen(const eg,ez,en:Tedit;var g,z,n:integer);
    begin
      if (trim(eg.text)='') and (pos('-',ez.text)=1) then
      Begin             // Minus sign before a fraction
        eg.text:='-';   // instead of in the numerator
        ez.text:=copyab(ez.text,2);
      End;

      if trim(eg.text)='-' then
      Begin             // negative fraction
         g:=0;
         z:=-strToInt(ez.text);
         n:=strToInt(en.text);
      End else Begin
        if trim(eg.text)>'' then
          g:=StrToInt(eg.text)
        else
          g:=0;

        if trim(ez.text)>'' then
        Begin
          z:=strToInt(ez.text);
          n:=strToInt(en.text);
          if g<0 then z:=-abs(z);
        END else Begin // integer
          en.text:='';
          z:=0;
          n:=1;
        END;
      End;
    end;
begin
 eg1.SetFocus; // For the next entry
 try
  Einlesen(eg1,ez1,en1,g1,z1,n1)
   except
    showmessage('Numbers in the first fraction are incorrect');
    exit
   End;

 try
  Einlesen(eg2,ez2,en2,g2,z2,n2);
   except
    showmessage('Numbers in the 2nd fraction are incorrect');
    exit
   End;

  if (sender<>nil) and (sender<>LGleich) then
  // The tags were set in the Object Inspector.
  case (sender as TButton).tag of 1: c:='+';
                                  2: c:='-';
                                  3: c:='*';
                                  4: c:='/';
        else c:='?'; // Then no compiler warning
  End else Begin
    if eop.text>'' then c:=eop.text[1]
      else
    c:='+';
  End;

  if not (c in ['+','-','*','/']) then
  Begin
    // No operant or an incorrect operant entered
    showmessage('Please click on +, -, *, or /');
    exit;
  End;

  Eop.text:=c;
  //try
    case c of '+': addiere      (g1,g2,z1,n1,z2,n2,g,z,n);
              '-': subtrahiere  (g1,g2,z1,n1,z2,n2,g,z,n);
              '*': multipliziere(g1,g2,z1,n1,z2,n2,g,z,n);
              '/': dividieren(g1,g2,z1,n1,z2,n2,g,z,n);
    End;
  //except
      //showmessage('Error: None, number too large, or division by 0');
      //exit
  //End;

  if abs(g)>0 then eg.text:=IntToStr(g)
    else
  Begin
    if z>0 then eg.text:=''
      else
        if z=0 then
          eg.text:='0'
            else
              eg.text:='-';
  End;

  if abs(z)>0 then
  Begin
    ez.text:=IntToStr(abs(z));
    en.text:=IntToStr(n);
  End else Begin
    ez.text:='';
    en.text:='';
  End;

  if (c in ['+','-']) and (Bart.caption=unecht)
    then memo1.lines.add('Also correct: The false fractions first in'#13#10+
                         '             converting mixed numbers.');
  loescheLeerzeilenimMemo;
end;

procedure TForm1.Ez1KeyPress(Sender: TObject; var Key: Char);
begin
  // En1Keypress assigned via object inspector to Ez1Keypress
  if (key=#13) or (key='/') then Begin
    key:=#0;
    if sender=eg1 then ez1.SetFocus else
    if sender=ez1 then en1.SetFocus else
    if sender=en1 then eop.SetFocus else
    if sender=eop then eg2.SetFocus else
    if sender=eg2 then ez2.SetFocus else
    if sender=ez2 then en2.SetFocus else
    if sender=en2 then BGleichClick(nil);
  End;
end;

procedure grauOderWeiss(e:Tedit);
begin
  if trim(e.text)='' then
    e.color:=clSilver
  else
    e.color:=clwhite;
end;

procedure TForm1.Ez1Change(Sender: TObject);
begin
  eg.text:='';
  ez.text:='';
  en.text:='';
  memo1.text:='';
  l1.caption:='';
  l2.caption:='';
  lErg.caption:='';
  if (sender=eg1) or (sender=eg2) then
    grauOderWeiss(sender as Tedit);
end;

procedure naechsteNr(const s:string; sender:Tobject);
var
  z,a:string; // Numeric, Alphanumeric
  zi,ai,k:integer;
begin
  z:='';
  a:='';

  for k:=1 to length(s) do
    if s[k] in ['0'..'9'] then
      z:=z+s[k]
    else
      if s[k] in ['a'..'k'] then
        a:=a+s[k];

  if a='' then a:=' '
    else
  a:=lowercase(a);

  if z>'' then zi:=StrToInt(z)
    else
  zi:=1;

  ai:=ord(a[1])-ord('a');

  if ai<0 then
    ai:=-1;

  if sender=form1.BAufgabe then
  Begin
    if ai>=8 then
    Begin
      inc(zi);
      ai:=0
    ENd
  else
    inc(ai);

  Form1.Enr.text:=IntToStr(zi)+' '+char(ai+ord('a'));
  End;

  randseed:=10*zi+ai;
end;

procedure TForm1.BAufgabeClick(Sender: TObject);
var
  g1,z1,n1,g2,z2,n2,a:integer;
  c:char;

  procedure level(const max,erw:integer);
  var
    e:integer; // First, a reduction must be performed using e=random(erw)+1.
    procedure echt_unecht_gemZahl(var g,z,n:integer);
      begin
        g:=0;
        z:=z mod n; //proper fraction
        if z=0 then
          z:=1;

        if Bart.caption=gemischt then
          g:=random(erw div 2)+1
        else
          if Bart.caption=unecht then
            z:=z+(random(erw div 2)+1)*n;
      end;
    begin
      z1:=max div 3 + random(max-max div 3)+1;
      n1:=max div 3 + random(max-max div 3)+1;
      kuerze(z1,n1);
      e:=erw div 3 + random(erw-erw div 3);
      z1:=z1*e;
      n1:=n1*e;
      echt_unecht_gemZahl(g1,z1,n1);
      z2:=max div 2 + random(max-max div 2)+1;
      n2:=max div 2 + random(max-max div 2)+1;
      kuerze(z2,n2);
      e:=erw div 2 + random(erw-erw div 2)+1;
      z2:=z2*e;
      n2:=n2*e;
      echt_unecht_gemZahl(g2,z2,n2);
    end;
begin
  // set random seed
  if (eNr.text='') or (Enr.text='Exp.') then eNr.text:='1'+pred('a');
  naechsteNr(eNr.text,sender);
  memo1.text:='';
  with Blevel do
    if caption=leicht then level(10,10) else
      if  caption=mittel then level(20,10) else
        if  caption=schwer then level(10,20) else level(20,20);

  Ez1.text:=intToStr(z1);
  En1.text:=intToStr(n1);
  Ez2.text:=intToStr(z2);
  En2.text:=intToStr(n2);

  if g1>0 then Eg1.text:=IntToStr(g1) else eg1.text:='';
  if g2>0 then Eg2.text:=IntToStr(g2) else eg2.text:='';

  a:=random(100);
    if a>60 then c:='+' else   //40% '+'
      if a>30 then c:='-' else //30% '-'
        if a>10 then c:='/'    //20% '/'
          else c:='*';         //10% '*'
  Eop.text:=c;
end;

procedure TForm1.BLevelClick(Sender: TObject);
begin
  with Blevel do
    if Caption=leicht then Caption:=mittel
      else
    if Caption=mittel then Caption:=schwer
      else
    if Caption=schwer then Caption:=sehrschwer
      else
    if Caption=sehrschwer then Caption:=leicht;
end;

procedure TForm1.EgChange(Sender: TObject);
begin
 grauOderWeiss(sender as Tedit);
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  Memo1.text:=hilfe;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  //typ:=0;
  //randomize; Omitted; see marginal note
  top:=20;
  Bart.caption := echt;
  Blevel.caption := leicht;
  memo1.text:=hilfe;
  Enr.text:='Exp.'
end;

procedure TForm1.ENrKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then BAufgabeClick(Sender);
end;

procedure TForm1.ENrClick(Sender: TObject);
begin
  enr.SelectAll;
end;

procedure TForm1.BArtClick(Sender: TObject);
begin
 with Bart do
    if Caption=echt then Caption:=unecht
      else
    if Caption=unecht then Caption:=gemischt
      else
    if Caption=gemischt then Caption:=echt;
 Enr.text:='1 a';

 BAufgabeClick(Nil);
end;

function char_0(const s: string; const k: integer): char;
begin
  if (k <= 0) or (k > length(s)) then result := #0
    else
  result := s[k]
end;

function char_l(const s: string; const k: integer): char;
begin
  result := char_0(s, k);
  if result = #0 then
    result := ' '
end;

function char_last(const s: string): char;
begin
  result := char_0(s, length(s));
end;

procedure TForm1.ENrChange(Sender: TObject);
begin
 if (char_last(enr.Text) in ['a'..'z']) then
    BAufgabeClick(Sender);
end;

end.




unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, XPMan;

type
  TForm1 = class(TForm)
    Button3: TButton;
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    GroupBox2: TGroupBox;
    Memo2: TMemo;
    Button1: TButton;
    Button2: TButton;
    StatusBar1: TStatusBar;
    OpenDialog1: TOpenDialog;
    procedure Button3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button3Click(Sender: TObject);
var
  text              : string;
  n,i,j,maxstelle,h : integer;
  z,index           : array[0..255] of byte;
begin
  if Memo1.Text = '' then
  Begin
    ShowMessage('Load text to analyze');
    Exit;
  end;

  // Eingabe
  text := Memo1.Text;

  // Vorbereitungen
  for i := 0 to 255 do
  begin
    z[i] := 0;
    index[i] := i;
  end;

  // Zählen
  n := Length(text);
  for i := 0 to n do inc(z[ord(text[i])]); // text[i] ist das i-te Zeichen

  // Sortieren
  for i := 0 to 255 do
  begin
    maxstelle := i;
    for j := i+1 to 255 do
      if z[index[j]] > z[index[maxstelle]] then maxstelle := j;
    h := index[i]; index[i] := index[maxstelle]; index[maxstelle] := h;
  end;

  // Ausgabe
  Memo2.Lines.Add(IntToStr(n)+' Characters counted');
  Memo2.Lines.Add('');
  for i := 0 to 255 do
    if z[index[i]] > 0 then
      Memo2.Lines.Add(IntToStr(index[i])+'  '+chr(index[i])+' : '+
                     IntToStr(z[index[i]])+'  '
                     +FloatToStr(round(z[index[i]]/n*1000)/10)+'%');

  StatusBar1.SetFocus;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  sig : Integer;
begin
  sig := Length(Memo1.Text);
  StatusBar1.Panels[3].Text := IntToStr(sig);
  StatusBar1.Panels[1].Text := IntToStr(Memo1.Lines.Count);
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  sig : Integer;
begin
  if OpenDialog1.Execute then
  begin
    Memo1.Lines.LoadFromFile(OpenDialog1.FileName);
    sig := Length(Memo1.Text);
    StatusBar1.Panels[3].Text := IntToStr(sig);
    StatusBar1.Panels[1].Text := IntToStr(Memo1.Lines.Count);
  end;
  StatusBar1.SetFocus;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  Memo1.Clear;
  Memo2.Clear;
  StatusBar1.SetFocus;
end;

end.

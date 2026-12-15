unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, Math, XPman, ComCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Image1: TImage;
    Label4: TLabel;
    Label5: TLabel;
    Edit4: TEdit;
    Edit5: TEdit;
    Label6: TLabel;
    Label7: TLabel;
    StatusBar1: TStatusBar;
    procedure Button1Click(Sender: TObject);
    procedure Edit4KeyPress(Sender: TObject; var Key: Char);
    procedure Edit5KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;


implementation

{$R *.dfm}
function PunktStrToDouble(const S: string): Double;
var
  OldSep: Char;
begin
  OldSep := DecimalSeparator;
  try
    DecimalSeparator := '.';
    Result := StrToFloat(Trim(S));
  finally
    DecimalSeparator := OldSep;
  end;
end;

procedure ArcSinToString(const AValue: Extended; out AResult: string; const AInDegrees: Boolean = True);
var
  Angle: Extended;
begin
  // Validate domain [-1, 1] to prevent an EInvalidArgument exception
  if (AValue < -1.0) or (AValue > 1.0) then
  begin
    AResult := 'Error: Input must be between -1 and 1';
    Exit;
  end;

  Angle := ArcSin(AValue);

  if AInDegrees then
    Angle := RadToDeg(Angle);

  // Convert floating-point value to string
  AResult := FloatToStr(Angle);
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  a, b, c, s, umfang, flaeche: double;
  alpha, beta, gamma: double;

  hypothenuse, cosinus, sekante, tangente, cotangente,
  arkuskosinus, arkussinus: double;

  Val, RadAngle, DegAngle: Double;

  OutputStr: string;
begin
  StatusBar1.SetFocus;
  a := StrToFloatDef(Edit1.Text, 0);
  b := StrToFloatDef(Edit2.Text, 0);
  c := StrToFloatDef(Edit3.Text, 0);

  // 1. Check the triangle inequality
  if (a <= 0) or (b <= 0) or (c <= 0) or
     (a + b <= c) or (a + c <= b) or (b + c <= a) then
  begin
    ShowMessage('It is not possible to form a valid triangle from these side lengths.');
    Exit;
  end;

  // 2. Perimeter and Area (Heron's Formula)
  umfang := a + b + c;
  s := umfang / 2;
  flaeche := Sqrt(s * (s - a) * (s - b) * (s - c));

  // 3. Angle via the law of cosines (result in degrees)
  alpha := RadToDeg(ArcCos((sqr(b) + sqr(c) - sqr(a)) / (2 * b * c)));
  beta  := RadToDeg(ArcCos((sqr(a) + sqr(c) - sqr(b)) / (2 * a * c)));
  gamma := 180 - alpha - beta;

  // 4. output
  Memo1.Lines.Clear;
  Memo1.Lines.Add(Format('Scope:  %.2f', [umfang]));
  Memo1.Lines.Add(Format('Area:   %.2f', [flaeche]));
  Memo1.Lines.Add(Format('Alpha:  %.2f°', [alpha]));
  Memo1.Lines.Add(Format('Beta:   %.2f°', [beta]));
  Memo1.Lines.Add(Format('Gamma:  %.2f°', [gamma]));

  try
    hypothenuse := hypot(StrToInt(Edit1.Text), StrToInt(Edit2.Text));
    cosinus := Cosecant(StrToInt(Edit1.Text));
    sekante := Secant(StrToInt(Edit1.Text));
    cotangente := CoTan(StrToInt(Edit1.Text));
    tangente := Tan(StrToInt(Edit1.Text));

    Val := PunktStrToDouble(Edit4.Text);
    RadAngle := ArcCos(Val);       // ~1.0472 radians (Pi / 3)
    //DegAngle := RadToDeg(RadAngle); // 60.0 degrees

    // Returns '30' (degrees)
    ArcSinToString(PunktStrToDouble(Edit5.Text), OutputStr, True);

    // Returns '0.523598775598299' (radians)
    //ArcSinToString(PunktStrToDouble(Edit5.Text), OutputStr, False);

    StatusBar1.SimpleText := 'Calculate done';
    Memo1.Lines.Add('Hypotenuse: ' + FloatToStr(hypothenuse)+'°');
    Memo1.Lines.Add('Cosine: ' + FloatToStr(cosinus)+'°');
    Memo1.Lines.Add('Secant: ' + FloatToStr(sekante)+'°');
    Memo1.Lines.Add('CoTan: ' + FloatToStr(cotangente)+'°');
    Memo1.Lines.Add('Tan: ' + FloatToStr(tangente)+'°');
    Memo1.Lines.Add('ArcCos: ' + FormatFloat('0.00', RadAngle) +'°');
    Memo1.Lines.Add('ArcSin: ' + OutputStr+'°');
  except
    StatusBar1.SimpleText := 'The entered values cannot be calculated.';
  end;
end;

procedure TForm1.Edit4KeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#46, #48..#57, #8]) then
    Key := #0;
end;

procedure TForm1.Edit5KeyPress(Sender: TObject; var Key: Char);
begin
  If not (Key in [#46, #48..#57, #8]) then
    Key := #0;
end;

end.

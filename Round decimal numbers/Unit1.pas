unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, XPMan, Math;

type
  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Memo1: TMemo;
    Memo2: TMemo;
    Button1: TButton;
    Memo3: TMemo;
    Label2: TLabel;
    Label3: TLabel;
    CheckBox1: TCheckBox;
    ComboBox1: TComboBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation 

{$R *.dfm}
function RoundDown(const S: string; Stellen: Integer = 2): string;
var
  SepPos: Integer;
  SepChar: Char;
  VorKomma, NachKomma, CleanS: string;
begin
  CleanS := Trim(S);
  if CleanS = '' then
  begin
    Result := '';
    Exit;
  end;

  // Determine the current decimal separator (in Delphi, this is the global variable `DecimalSeparator`)
  SepChar := DecimalSeparator;

  // If there is a period instead of a comma in the input string (or vice versa), unify
  if Pos(',', CleanS) > 0 then
    CleanS := StringReplace(CleanS, ',', SepChar, [rfReplaceAll])
  else if Pos('.', CleanS) > 0 then
    CleanS := StringReplace(CleanS, '.', SepChar, [rfReplaceAll]);

  SepPos := Pos(SepChar, CleanS);

  // Case 1: There is no comma at all in the string
  if SepPos = 0 then
  begin
    VorKomma := CleanS;
    NachKomma := '';
  end
  else
  begin
    VorKomma := Copy(CleanS, 1, SepPos - 1);
    NachKomma := Copy(CleanS, SepPos + 1, Length(CleanS));
  end;

  if VorKomma = '' then
    VorKomma := '0';

  // Case 2: Round down to 0 decimal places (return only the integer)
  if Stellen <= 0 then
  begin
    Result := VorKomma;
    Exit;
  end;

  // Truncate decimal places to the desired length (equivalent to true rounding down)
  if Length(NachKomma) > Stellen then
    NachKomma := Copy(NachKomma, 1, Stellen)
  else
    // If there are too few digits, pad with zeros (e.g., '12.5' ??-> '12.50')
    while Length(NachKomma) < Stellen do
      NachKomma := NachKomma + '0';

  Result := VorKomma + SepChar + NachKomma;
end;

function RoundUp(const S: string; Stellen: Integer = 2): string;
var
  Wert, Faktor: Extended;
begin
  // Replace dot with comma if necessary (if used as a decimal separator) ',' is
  Wert := StrToFloat(StringReplace(S, '.', ',', [rfReplaceAll]));
  Faktor := Power(10, Stellen);
  Wert := Ceil(Wert * Faktor) / Faktor;
  Result := FormatFloat('0.' + StringOfChar('0', Stellen), Wert);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  // Initialize memo text fields
  Memo1.Text := '275,569875';  // Test value
  Memo2.Clear;                 // clear
  Memo3.Text := '2';           // Places after the decimal point
end;

function Round(var curr: Double; decpos: Integer): Double;
var
  n: Integer; // loop variable
  temp: Double;
  (*
    curr = Base value
    decpos = digits to be rounded
  *)
begin
  temp := 1;
  case decpos of
    0: temp := 1;
    1: temp := 10;
  else
    for n := 1 to decpos do
      temp := temp * 10;
    end;
  Result := Int((curr * temp) + 0.5) / temp;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  result: Double;  // Rounded result
  place: Integer;  // Decimal places

  Zahl1, Zahl2, Ergebnis: Double;
begin
  // Values from Memo3 that require rounding have been converted to integers
  place := StrToInt(Memo3.Text);
  // Calculated value from Memo1 converted to a floating-point number
  result := StrToFloat(Memo1.Text);
  // Function call for result determination
  result := Round(result, place);
  // Pre-calculate the rounded output
  Memo2.Text := FloatToStr(result);
  // Determine the first difference of decimal numbers
  Zahl1 := StrToFloat(Memo2.Text);


  case ComboBox1.ItemIndex of
    // round up
    0 : Memo2.Text := RoundUp(Memo2.Text, StrToInt(Memo3.Text)-1);

    // round down
    1 : Memo2.Text := RoundDown(Memo2.Text, StrToInt(Memo3.Text)-1);

    // Output of the rounded calculated value.
    2 : Memo2.Text := FloatToStr(result);
    end;

  // determine the second decimal number
  Zahl2 := StrToFloat(Memo2.Text);

  // calculate the difference
  Ergebnis := Zahl1 - Zahl2;

  // output the difference
  Label6.Caption := FloatToStr(Ergebnis);
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked = true then
  begin
    SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end else begin
    SetWindowPos(Handle, HWND_NOTOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
  end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
end;

end.

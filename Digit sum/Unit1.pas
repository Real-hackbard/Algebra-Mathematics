unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, XPMan;

type
    TForm1 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    StatusBar1: TStatusBar;
    Label5: TLabel;
    ComboBox1: TComboBox;
    CheckBox1: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure Edit1Change(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure ComboBox1Change(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}
function Quersumme(const Wert: string): Integer;
var
  i : Integer;
begin
  Result := 0;
  for i := 1 to Length(Wert) do
  begin
    // Check whether the current character is a digit
    if Wert[i] in ['0'..'9'] then
      // Subtract the ASCII value of '0' to obtain the actual numerical value
      Result := Result + (Ord(Wert[i]) - Ord('0'));
  end;
end;

function SumOfDigitsInteger(const Text: string): Integer;
var
  i: Integer;
begin
  Result := 0;
  for i := 1 to Length(Text) do
  begin
    // Prüfen, ob das aktuelle Zeichen eine Ziffer ist
    if Text[i] in ['0'..'9'] then
    begin
      // ASCII-Wert von '0' abziehen, um den echten Zahlenwert zu erhalten
      Result := Result + (Ord(Text[i]) - Ord('0'));
    end;
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  Edit1.Text := '123,45';
end;

procedure TForm1.Edit1Change(Sender: TObject);
var
  input, text : string;
  Value : Extended;
  result, sum : Integer;
begin
  Text := Trim(Edit1.Text);

  // ensure that the comma is treated as a decimal separator
  DecimalSeparator := ',';

  if (Text <> '') and (Pos(',', Text) > 0) and (Pos('.', Text) > 0)
      //(StrToFloatDef(Text, -999999.0) <> StrToFloatDef(Text, 999999.0))
      then
  begin
    Value := StrToFloat(Text);
    StatusBar1.SimpleText := ('Invalid number: ' + FloatToStr(Value));
    Exit;
  end;

    if ComboBox1.ItemIndex = 0 then
    begin
      try
        Sum := SumOfDigitsInteger(Edit1.Text);
        Label2.Caption := IntToStr(Sum);
        StatusBar1.SimpleText := 'is a integer..';
      except
        StatusBar1.SimpleText := 'is not a integer..';
      end;
    end;

    if ComboBox1.ItemIndex = 1 then
    begin
      input := Edit1.Text; // Works just the same with '12.345' or '-12,345'
      result := Quersumme(input); // The result is 15 (1+2+3+4+5)
      StatusBar1.SimpleText := 'is a decimal number..';
      Label4.Caption := (IntToStr(result));
    end;
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if ComboBox1.ItemIndex = 0 then
    begin
      if not (Key in ['0'..'9', #8]) then
        Key := #0;
    end;

  if ComboBox1.ItemIndex = 1 then
    begin
      if not (Key in ['0'..'9', '.', ',', #8]) then
        Key := #0;
    end;
end;

procedure TForm1.ComboBox1Change(Sender: TObject);
begin
  Edit1.Clear;
  Edit1.SetFocus;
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
  StatusBar1.SetFocus;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  SetWindowPos(Handle, HWND_TOPMOST, Left,Top, Width,Height,
             SWP_NOACTIVATE or SWP_NOMOVE or SWP_NOSIZE);
end;

end.

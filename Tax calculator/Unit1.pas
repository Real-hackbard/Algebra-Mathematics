unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, StdCtrls, ImgList, XPMan, ComCtrls;

type
    TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    Label1: TLabel;
    Label2: TLabel;
    Memo2: TMemo;
    GroupBox3: TGroupBox;
    Memo5: TMemo;
    Button1: TButton;
    GroupBox2: TGroupBox;
    Memo3: TMemo;
    Button2: TButton;
    Label3: TLabel;
    Label4: TLabel;
    CheckBox1: TCheckBox;
    StatusBar1: TStatusBar;
    procedure FormCreate(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Memo1KeyPress(Sender: TObject; var Key: Char);
    procedure Button2Click(Sender: TObject);
    procedure Memo2KeyPress(Sender: TObject; var Key: Char);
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  // Initialization of the text boxes
  Memo1.Clear;
  Memo2.Text := '16';
  Memo3.Clear;
  Memo5.Clear;
  Button1.ShowHint := True;
  Button1.Hint := 'Calculate value-added tax';
  Memo1.ShowHint := True;
  Memo1.Hint := 'Enter euro amount';
  Memo2.ShowHint := True;
  Memo2.Hint := 'Enter VAT rate';
  Memo3.ShowHint := True;
  Memo3.Hint := 'Value-added tax amount';
  Memo5.ShowHint := True;
  Memo5.Hint := 'Calculation result';
  Label4.Visible := False;
end;

procedure TForm1.FormActivate(Sender: TObject);
begin
  // Set the focus to the text field required for starting.
  // In FormActivate. In FormCreate, as is well known, a runtime error would occur.
  // generated.
  Memo1.SetFocus ;
end;

function calculateplus(index: Integer; value: Single; tax: Single): Single;
begin
  // Calculation of values ??from the memo fields.
  try
  // value = currency amount
  // tax = percentage
  case index of
    1: Result := value / 100 * tax + value;   // VAT added.
    2: Result := value / (100 + tax) * tax;   // VAT included.
  else
    Result := -1
  end;
  except
    on E: Exception do
      ShowMessage(E.Message);
  end;
end;

function Round(var curr: Double; decpos: Integer): Double;
var
  n: Integer; // Laufvariable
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
  Result: Double;  // Result of the calculation.
  erg: Double;     // VAT value
begin
  // Perform calculations.
  // Memo5 is the result field.
  try
    Result := calculateplus(1, StrToFloat(Memo1.Text), StrToFloat(Memo2.Text));
    Result := Round(Result, 2);
    // Converted output of the floating-point number as a string in Memo5
    Memo5.Text := FloatToStr(Result);
    Label4.Visible := False;
    erg := Result - StrToFloat(Memo1.Text);
    erg := Round(erg, 2);
    Memo3.Text := FloatToStr(erg);
  except
    Application.MessageBox('Required calculation values are missing','Error...');
  end;
  StatusBar1.SetFocus;
end;

procedure TForm1.Memo1KeyPress(Sender: TObject; var Key: Char);
begin
  // In the memo field, only the input of the BackSpace key - 1 to 0 and
  // allow the comma
  // ASCII codes used:
  // #8 = BackSpace
  // #44 = Komma
  // # 48 bis 57 = Zahlen

  if not (Key in [#8, #44, #48 .. #57]) then Key:=#0;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  // VAT included.
  Result: Double;  // Result of the calculation.
  erg: Double;     // Net value.
begin
  // Perform calculations.
  // Memo5 is the result field.
  try
    Memo3.Clear;
    Result := calculateplus(2, StrToFloat(Memo1.Text), StrToFloat(Memo2.Text));
    Result := Round(Result, 2);
    // Converted output of the floating-point number as a string in Memo5
    Memo5.Text := FloatToStr(Result);
    erg := StrToFloat(Memo1.Text) - StrToFloat(Memo5.Text);
    erg := Round(erg, 2);
    Label4.Visible := True;
    Label4.Caption := FloatToStr(erg);
  except
    Application.MessageBox('Required calculation values are missing','Error...');
  end;
  StatusBar1.SetFocus;
end;

procedure TForm1.Memo2KeyPress(Sender: TObject; var Key: Char);
begin
  // In the memo field, only the input of the BackSpace key - 1 to 0 and
  // allow the comma
  // ASCII codes used:
  // #8 = BackSpace
  // #44 = Komma
  // # 48 bis 57 = Zahlen
  if not (Key in [#8, #44, #48 .. #57]) then Key:=#0;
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

unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, XPMan;

type
  TForm1 = class(TForm)
    GroupBox1: TGroupBox;
    Memo1: TMemo;
    Button1: TButton;
    GroupBox2: TGroupBox;
    Memo2: TMemo;
    Button2: TButton;
    StatusBar1: TStatusBar;
    Edit1: TEdit;
    Label1: TLabel;
    Edit2: TEdit;
    Label2: TLabel;
    ComboBox1: TComboBox;
    Label3: TLabel;
    Button3: TButton;
    CheckBox1: TCheckBox;
    Button4: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private declarations }
    abort : boolean;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;


implementation

{$R *.dfm}
function IsPrimeLow(ANumber: Cardinal): Boolean;
var
  DivCount: Integer;
  Divisor: Cardinal;
begin
  DivCount := 0;
  if (ANumber > 0) then
  begin
    for Divisor := 1 to ANumber do
    begin
      if (ANumber mod Divisor) = 0 then
        Inc(DivCount);
      if (DivCount > 2) then
        Break;
    end;
  end;
  Result := (DivCount = 2);
end;

function IsPrime(ANumber: Cardinal): Boolean;
var
  Divisor: Integer;
begin
  Result := (ANumber = 2) or ((ANumber > 1) and (ANumber mod 2 <> 0));
  if (not Result) then
    Exit;
  Divisor := 3;
  while (Divisor < sqrt(ANumber) + 1) do
  begin
    if (ANumber mod Divisor = 0) then
    begin
      Result := False;
      Exit;
    end;
    Inc(Divisor, 2);
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  i, RandNum: Integer;
begin
  abort := false;
  StatusBar1.SetFocus;
  Screen.Cursor := crHourGlass;
  Button1.Enabled := false;
  // Seeds the random number generator so numbers differ every run
  Randomize;
  // Clears existing text (optional)
  Memo1.Clear;

  // Prevents the Memo from redrawing on every single line (much faster)
  Memo1.Lines.BeginUpdate;
  try
    for i := 1 to StrToInt(Edit1.Text) do
    begin
      if abort = true then
      begin
        Screen.Cursor := crDefault;
        Button1.Enabled := true;
        Button2.Enabled := true;
        Button3.Enabled := false;
        Exit;
      end;
      
      // Generates a number from 1 to entered number
      RandNum := Random(StrToInt(Edit2.Text)) + 1;
      Memo1.Lines.Add(IntToStr(RandNum));
      Application.ProcessMessages;
    end;
  finally
    Memo1.Lines.EndUpdate;
    Screen.Cursor := crDefault;
    Button1.Enabled := true;
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  i : integer;
  Prim, nPrim : integer;
begin
  abort := false;
  Screen.Cursor := crHourGlass;
  StatusBar1.SetFocus;
  Memo2.Clear;
  Button1.Enabled := false;
  Button2.Enabled := false;
  Button3.Enabled := true;
  Button4.Enabled := false;
  Prim := 0;
  nPrim := 0;

  for i := 0 to Memo1.Lines.Count -1 do
  begin
    if abort = true then
    begin
      Screen.Cursor := crDefault;
      Button1.Enabled := true;
      Button2.Enabled := false;
      Button3.Enabled := true;
      Button4.Enabled := true;
      Exit;
    end;

    case ComboBox1.ItemIndex of
    // low speed
    0 : begin
          if IsPrimeLow(StrToInt(Memo1.Lines[i])) then
          begin
            Memo2.Lines.Add('Prime : ' + Memo1.Lines[i]);
            Prim := Prim + 1;
            StatusBar1.Panels[1].Text := IntToStr(Prim);
          end else begin
            Memo2.Lines.Add('Not prime : ' + Memo1.Lines[i]);
            nPrim := nPrim + 1;
            StatusBar1.Panels[3].Text := IntToStr(nPrim);
          end;
        end;

    // high speed
    1 : begin
          if IsPrime(StrToInt(Memo1.Lines[i])) then
          begin
            Memo2.Lines.Add('Prime : ' + Memo1.Lines[i]);
            Prim := Prim + 1;
            StatusBar1.Panels[1].Text := IntToStr(Prim);
          end else begin
            Memo2.Lines.Add('Not prime : ' + Memo1.Lines[i]);
            nPrim := nPrim + 1;
            StatusBar1.Panels[3].Text := IntToStr(nPrim);
          end;
        end;
    end;

    Application.ProcessMessages;
  end;

  Button1.Enabled := true;
  Button2.Enabled := true;
  Button3.Enabled := false;
  Button4.Enabled := true;
  Screen.Cursor := crDefault;
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  i: Integer;
begin
  Memo1.Lines.BeginUpdate;
  try
    Memo1.Clear;
    for i := 1 to 100 do
      Memo1.Lines.Add(IntToStr(i));
  finally
    Memo1.Lines.EndUpdate;
  end;
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
    Key := #0; 
end;

procedure TForm1.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then 
    Key := #0;
end;

procedure TForm1.Button3Click(Sender: TObject);
begin
  abort := true;
  StatusBar1.SetFocus;
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
  abort := true;
  StatusBar1.SetFocus;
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

end.

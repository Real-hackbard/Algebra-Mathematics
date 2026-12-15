unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, XPMan, ComCtrls;

type
  Bruch=Record  // Here, a new variable type is defined: the so-called record.
  Ganz: integer; // Subordinate variables are created here
  Zaehler:integer;
  Nenner: integer;
  end;

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    StatusBar1: TStatusBar;
    CheckBox1: TCheckBox;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    ComboBox1: TComboBox;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox2: TGroupBox;
    Label4: TLabel;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    CheckBox2: TCheckBox;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure Edit2KeyPress(Sender: TObject; var Key: Char);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure Edit5KeyPress(Sender: TObject; var Key: Char);
    procedure Edit6KeyPress(Sender: TObject; var Key: Char);
    procedure Edit7KeyPress(Sender: TObject; var Key: Char);
    procedure Edit8KeyPress(Sender: TObject; var Key: Char);
    procedure Edit9KeyPress(Sender: TObject; var Key: Char);
    procedure Edit4KeyPress(Sender: TObject; var Key: Char);
    procedure CheckBox1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
  end;

var
  Form1: TForm1;
  Bruch1:Bruch; // Define the variables here, since I use them for 2 buttons.
  Bruch2:Bruch;
  Bruch3:Bruch;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  Nenn,a,b,g1,g2,gend,zend: integer;
begin
  if CheckBox2.Checked = true then
  begin
    if (Edit1.Text = '') or (Edit2.Text = '') or (Edit3.Text = '') or
       (Edit4.Text = '') or (Edit5.Text = '') or (Edit6.Text = '') then
       begin
        StatusBar1.SimpleText := 'Your information is incomplete or incorrect.';
        StatusBar1.SetFocus;
        Exit;
       End;
  end;

  Bruch1.Ganz:=strtoint(Edit1.text);    // first integer
  Bruch1.Zaehler:=strtoint(Edit2.text); // first counter
  Bruch1.Nenner:=strtoint(Edit3.text);  // first denominator
  Bruch2.Ganz:=strtoint(Edit4.text);    // second integer
  Bruch2.Zaehler:=strtoint(Edit5.text); // second counter
  Bruch2.Nenner:=strtoint(Edit6.text);  // second denominator

  Nenn:=Bruch1.Nenner*Bruch2.Nenner;
  a:=Bruch1.Zaehler*Bruch2.Nenner;
  b:=Bruch2.Zaehler*Bruch1.Nenner;
  g1:=Bruch1.Ganz;
  g2:=Bruch2.Ganz;

  { 'repeat' loop: If the numerator is greater than the denominator,
    it is extended by an integer. }
  If ComboBox1.text='+' Then
  begin
    { 'repeat' loop: If the numerator is greater than the denominator,
      it is extended by an integer. }
    repeat
     if (a>Nenn) OR (a=Nenn) then
     begin
     g1:=g1+1;
     a:=a-Nenn;
    end;
     if (b>Nenn) OR (b=Nenn) then
     begin
     g2:=g2+1;
     b:=b-Nenn;
    end;
     until (a<Nenn) AND (b<Nenn);
     gend:=g1+g2;
     zend:=a+b;

    Repeat
     If (zend>Nenn) OR (zend=Nenn) Then
     begin
     gend:=gend+1;
     zend:=zend-Nenn;
    end;
     until zend<Nenn; // The remainder is paid out

     Bruch3.Zaehler:=zend;
     Bruch3.Nenner:=Nenn;
     Bruch3.Ganz:=gend;
     Edit7.text:=inttostr(Bruch3.Ganz);
     Edit9.text:=inttostr(Bruch3.Nenner);
     Edit8.text:=inttostr(Bruch3.Zaehler);
  end;
  StatusBar1.SetFocus;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  a,b:integer;
begin
  // whether a result was output
  if (Edit7.text='') or (Edit8.Text='') or (Edit9.Text='') then
  begin
    // General error message
    StatusBar1.SimpleText := ('No result has been determined.');
  end
  else
  begin
    a:=Bruch3.Zaehler;
    b:=Bruch3.Nenner;

    while a<>b do   // Determine the least common denominator
    begin
      if a>b then
      begin
        a:=a-b;
      end;

      if b>a then
      begin
        b:=b-a;
      end;
    end;

    Bruch3.Zaehler:=Bruch3.Zaehler div a;
    Bruch3.Nenner:=Bruch3.Nenner div b;
    Edit9.text:= inttostr(Bruch3.Nenner);
    Edit8.text:=inttostr(Bruch3.Zaehler);
  end;
  StatusBar1.SetFocus;
end;

procedure TForm1.Edit4KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
    Key := #0;
end;

procedure TForm1.Edit6KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit7KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit9KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit8KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit5KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then
      Key := #0;
end;

procedure TForm1.Edit2KeyPress(Sender: TObject; var Key: Char);
begin
  if NOT (Key in [#08, '0'..'9']) then            
    Key := #0;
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

procedure TForm1.ComboBox1Change(Sender: TObject);
begin
  StatusBar1.SetFocus;
end;

end.

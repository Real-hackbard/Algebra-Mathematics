unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ToolWin, StdCtrls, ExtCtrls, Buttons, ImgList, Grids,
  ValEdit, XPMan;

type
  TForm1 = class(TForm)
    Panel2: TPanel;
    Panel4: TPanel;
    ToolBar3: TToolBar;
    ToolButton7: TToolButton;
    Panel1: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    SpeedButton1: TSpeedButton;
    Edit5: TEdit;
    Edit6: TEdit;
    ImageList1: TImageList;
    UpDown1: TUpDown;
    Panel6: TPanel;
    ListBox1: TListBox;
    ValueListEditor1: TValueListEditor;
    ComboBox1: TComboBox;
    ToolButton1: TToolButton;
    UpDown2: TUpDown;
    Label4: TLabel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton6: TToolButton;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label1: TLabel;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Panel5: TPanel;
    Edit4: TEdit;
    Label5: TLabel;
    ToolButton4: TToolButton;
    ToolButton3: TToolButton;
    CheckBox1: TCheckBox;
    ToolButton5: TToolButton;
    StatusBar1: TStatusBar;
    ToolButton8: TToolButton;
    procedure SpeedButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure ValueListEditor1Click(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure tbSortListClick(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure UpDown2ChangingEx(Sender: TObject; var AllowChange: Boolean;
      NewValue: Smallint; Direction: TUpDownDirection);
    procedure UpDown1ChangingEx(Sender: TObject; var AllowChange: Boolean;
      NewValue: Smallint; Direction: TUpDownDirection);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure Edit4Change(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ComboBox1Select(Sender: TObject);
  private
    { Private declarations }
    Factor1, Value1, Result1: Extended;
    Inv: Boolean;
    LB1s, ExeDir, DataDir: string;
    pod1, pod2: Integer;
    procedure LoadCategories(Sender: TObject);
    procedure SaveCat(Sender: TObject);
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.ComboBox1Select(Sender: TObject);
begin
  LoadCategories(Sender);
  SpeedButton1Click(Sender);
  Edit4.Text := '';

  if Panel5.Visible then
    Edit4.SetFocus;
end;

procedure TForm1.CheckBox1Click(Sender: TObject);
begin
  if CheckBox1.Checked then
  begin
    ValueListEditor1.Options := ValueListEditor1.Options - [goRowSelect];
    ValueListEditor1.Color := $00A1B59A;
  end
  else
  begin
    ValueListEditor1.Options := ValueListEditor1.Options + [goRowSelect];
    ValueListEditor1.Color := clWindow;
  end;
  SaveCat(Sender);
end;

procedure TForm1.Edit4Change(Sender: TObject);
var
  rowx, i, l: integer;
  s, s1: string;
begin
  s := Edit4.Text;
  if s = '' then
    exit;
  l := length(s);
  s1 := '';
  for i := 0 to ValueListEditor1.RowCount - 1 do
  begin
    if pos(uppercase(s[l]), uppercase(ValueListEditor1.Strings[i])[l]) = 1 then
    begin
      s1 := ValueListEditor1.Keys[i];
      Break;
    end;
  end;
  if s1 <> '' then
    if ValueListEditor1.FindRow(s1, rowx) then
      ValueListEditor1.Row := rowx;
end;

procedure TForm1.LoadCategories(Sender: TObject);
var
  FN1, FCat: string;
begin
  ValueListEditor1.Strings.Clear;
  ValueListEditor1.Row := 0;
  FCat := Trim(ComboBox1.Items[ComboBox1.ItemIndex]);
  FN1 := DataDir + FCat + '.txt';
  if FileExists(FN1) then
    ValueListEditor1.Strings.LoadFromFile(FN1)
  else
  begin
     showmessage('No Items yet for this category, you can add your ');
    exit;
  end;

  Edit5.Text := FloatToStrF(StrToFloat(Edit5.Text), fffixed, 14, pod1);
  if ValueListEditor1.RowCount > 0 then
  begin
    ValueListEditor1.Col := 0;
    ValueListEditor1Click(Sender);
  end;
end;

procedure TForm1.SaveCat(Sender: TObject);
var
  FN1, FCat: string;
begin
  FCat := Trim(ComboBox1.Items[ComboBox1.ItemIndex]);
  FN1 := DataDir + 'cc' + FCat + '.txt';
 // if FileExists(FN1) then
  ValueListEditor1.Strings.SaveToFile(FN1);
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  ExeDir := ExtractFilePath(Application.ExeName);
  DataDir := ExeDir + 'Data\';
  if not SysUtils.DirectoryExists(DataDir) then
    CreateDir(DataDir);

  Inv := False;
  pod1 := 2;
  Pod2 := 2;

  ComboBox1.Items.LoadFromFile(DataDir + 'Categories.txt');
  ComboBox1.ItemIndex := 0;

  LoadCategories(Sender);

end;

procedure TForm1.ToolButton4Click(Sender: TObject);
begin
  Panel5.Visible := not Panel5.Visible;
  Edit4.Text := '';
  if Panel5.Visible then
    Edit4.SetFocus;
end;

procedure TForm1.ToolButton2Click(Sender: TObject);
var
  s: string;
begin
  s := Edit1.Text + ' To ' + Edit2.Text + ' ' + Edit3.Text;
  ValueListEditor1.InsertRow(Edit1.Text + ' To ' + Edit2.Text, Edit3.Text, False);
end;

procedure TForm1.ToolButton6Click(Sender: TObject);
begin
  SaveCat(Sender);
end;

procedure TForm1.ToolButton1Click(Sender: TObject);
begin
  Inv := not Inv;
  if Inv then
    Label4.Font.Style := Label4.Font.Style + [fsBold]
  else
    Label4.Font.Style := Label4.Font.Style - [fsBold];

  ValueListEditor1Click(Sender);
  SpeedButton1Click(Sender);
end;

procedure TForm1.tbSortListClick(Sender: TObject);
var
  SL: TStringList;
begin
  SL := TStringList.Create;
  try
    SL.Assign(ValueListEditor1.Strings);
    SL.Sort;
    ValueListEditor1.Strings := SL;
  finally
    SL.Free;
    SaveCat(Sender);
  end;
end;

procedure TForm1.ToolButton7Click(Sender: TObject);
begin
  Panel6.Visible := not Panel6.Visible;
  if Panel6.Visible then
    ValueListEditor1.DisplayOptions := ValueListEditor1.DisplayOptions + [doColumnTitles]
  else
    ValueListEditor1.DisplayOptions := ValueListEditor1.DisplayOptions - [doColumnTitles];
end;

procedure TForm1.ToolButton8Click(Sender: TObject);
begin
  if MessageDlg('Delete selected item?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    ValueListEditor1.DeleteRow(ValueListEditor1.Row);
end;

procedure TForm1.UpDown1ChangingEx(Sender: TObject; var AllowChange: Boolean;
  NewValue: Smallint; Direction: TUpDownDirection);
begin
  if Direction = updUp then
    pod1 := pod1 + 1;

  if Direction = updDown then
    pod1 := pod1 - 1;

  Edit5.Text := FloatToStrF(Value1, fffixed, 14, pod1);

end;

procedure TForm1.UpDown2ChangingEx(Sender: TObject; var AllowChange: Boolean;
  NewValue: Smallint; Direction: TUpDownDirection);
begin
  if Direction = updUp then
    pod2 := pod2 + 1;

  if Direction = updDown then
    pod2 := pod2 - 1;

  Edit6.Text := FloatToStrF(Result1, fffixed, 14, pod2);
end;

procedure TForm1.ValueListEditor1Click(Sender: TObject);
var
  s: string;
begin
  try
    //Feet To Metres 0.3048

    LB1s := ValueListEditor1.Keys[ValueListEditor1.Row]; //LB1.Items[LB1.ItemIndex];
   // remove double spaces
    S := LB1s;

    if s = '' then
    begin
      Label6.Caption := 'nil';
      Label7.Caption := 'nil';
      Factor1 := 1;
      Value1 := 1;
      Result1 := 1;
      exit;
    end;

  //  S := S + '=' ;

    if Inv then
    begin
      Label7.Caption := copy(S, 1, pos(' To ', S));
      delete(S, 1, pos(' To ', S) + 3);
      Label6.Caption := S;
      S := Trim(S);
      Factor1 := StrToFloat(ValueListEditor1.Values[ValueListEditor1.Keys[ValueListEditor1.Row]]);
    //  if Factor1 <> 0 then
      Factor1 := 1 / Factor1;
  //  EV1.Text := '';
    end
    else
    begin
      Label6.Caption := copy(S, 1, pos(' To ', S));
      delete(S, 1, pos(' To ', S) + 3);
      Label7.Caption := S;
      S := Trim(S);
      Factor1 := StrToFloat(ValueListEditor1.Values[ValueListEditor1.Keys[ValueListEditor1.Row]]);

   // EV2.Text := '';
    end;


    SpeedButton1Click(Sender);
  except
     on E: Exception do
      StatusBar1.SimpleText := (E.Message);
  end;

end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
begin
  try
    Value1 := StrToFloat(Edit5.Text);
    Result1 := Value1 * Factor1;
    Edit6.Text := FloatToStrF(Result1, fffixed, 14, pod2);
  except
    on E: Exception do
      StatusBar1.SimpleText := (E.Message);
  end;
end;

end.


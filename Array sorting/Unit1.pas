unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Buttons, StdCtrls, Spin, SortingMethods, XPMan;

const
  MAX_ARRAY_SIZE = 65000;

type
  TDynamicArray = Array of Integer;
  
  TForm1 = class(TForm)
    ListBox1: TListBox;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
    Edit2: TEdit;
    SpinEdit1: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    PrintCB: TCheckBox;
    ComboBox1: TComboBox;
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure RadioButton4Click(Sender: TObject);
    procedure RadioButton3Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure PrintCBClick(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
  private
    { Private declarations }
    TestArray : TDynamicArray;
    procedure PrintArray;
  public
    { Public declarations }
    SortArray : procedure(var A: array of Integer);
    InitArray : procedure(var InitArray : TDynamicArray; n : Integer);
  end;

var
  Form1: TForm1;

implementation

{$R *.DFM}

// Create and Init Arrays

procedure InitIncreasingArray(var InitArray : TDynamicArray; n : Integer);
var
  i : Integer;
begin
  SetLength(InitArray, n);
  for i := 0 to n - 1 do InitArray[i] := i;
end;


procedure InitDecreasingArray(var InitArray : TDynamicArray; n : Integer);
var
  i : Integer;
begin
  SetLength(InitArray, n);
  for i := 0 to n - 1 do InitArray[i] := n-i-1;
end;

procedure InitRandomArray(var InitArray : TDynamicArray; n : Integer);
var
  i : Integer;
begin
  SetLength(InitArray, n);
  Randomize;
  for i := 0 to n - 1 do InitArray[i] := Trunc(Random*10000);
end;

procedure InitSameDigitArray(var InitArray : TDynamicArray; n : Integer);
var
  i, x : Integer;
  Multip : Integer;
  Number : Integer;
begin
  SetLength(InitArray, n);
  Randomize;
  for i := 0 to n - 1 do
  begin
    Multip := 1;
    InitArray[i] := 0;
    for x := 1 to Digits do
    begin
      Number := Trunc(Random*10);
      if Number = 0 then Number := 9;
      InitArray[i] := InitArray[i] + Number*Multip;
      Multip := Multip * 10;
    end;
  end;
end;

// All Form Procs

procedure TForm1.PrintArray;
var
  i : Integer;
begin
  if not PrintCB.Checked then Exit;
  ListBox1.Clear;
  for i := 0 to Length(TestArray) - 1 do
//    ListBox1.Items.Add(IntToStr(TestArray[i]));
//    ListBox1.Items.Add(Format('%8.8d', [TestArray[i]]));
    ListBox1.Items.Add(Format('%8d', [TestArray[i]]));

end;

procedure TForm1.RadioButton1Click(Sender: TObject);
begin
  SortArray := BubbleSort;
end;

procedure TForm1.RadioButton2Click(Sender: TObject);
begin
  SortArray := SelectionSort;
end;

procedure TForm1.RadioButton4Click(Sender: TObject);
begin
  SortArray := QuickSort;
end;

procedure TForm1.RadioButton3Click(Sender: TObject);
begin
  SortArray := RadixSort;
end;

procedure TForm1.SpeedButton2Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  InitArray(TestArray, SpinEdit1.Value);
  PrintArray;
  Screen.Cursor := crDefault;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  SortArray := BubbleSort;
  InitArray := InitRandomArray;
  InitArray(TestArray, 10);
  PrintArray;
end;

procedure TForm1.SpeedButton1Click(Sender: TObject);
var
  StartTime, FinalTime : TDateTime;
  str : String;
begin
  Screen.Cursor := crHourGlass;
  StartTime := Time;
  SortArray(TestArray);
  FinalTime := Time - StartTime;
  DateTimeToString(str, 'nn:ss:zzz', FinalTime);
  Edit2.Text := str;

  PrintArray;
  Screen.Cursor := crDefault;
end;

procedure TForm1.PrintCBClick(Sender: TObject);
begin
  PrintArray;
end;

procedure TForm1.ComboBox1Change(Sender: TObject);
var
  Str : String;
begin
  Str := ComboBox1.Items[ComboBox1.ItemIndex];
  if (Str = 'Random') then InitArray := InitRandomArray;
  if (Str = 'Increasing') then InitArray := InitIncreasingArray;
  if (Str = 'Decreasing') then InitArray := InitDecreasingArray;
  if (Str = 'Same Digits Size') then InitArray := InitSameDigitArray;
end;

end.

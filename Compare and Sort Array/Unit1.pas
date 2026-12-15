unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, Math, StdCtrls, Buttons, ClipBrd, ComCtrls, XPMan;

type
  TForm1 = class(TForm)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Edit1: TEdit;
    Label3: TLabel;
    Edit2: TEdit;
    Label4: TLabel;
    Label5: TLabel;
    CheckBox1: TCheckBox;
    GroupBox2: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Edit3: TEdit;
    Edit4: TEdit;
    Label10: TLabel;
    Edit5: TEdit;
    Panel2: TPanel;
    Label1: TLabel;
    Label12: TLabel;
    ListBox1: TListBox;
    Panel3: TPanel;
    Label2: TLabel;
    CheckBox2: TCheckBox;
    Label13: TLabel;
    ListBox2: TListBox;
    Panel4: TPanel;
    Edit6: TEdit;
    Label11: TLabel;
    Edit7: TEdit;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    procedure Edit1Change(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Edit2Change(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure Edit4Change(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

type TMemoryStatusEx = record
    dwLength: DWord;
    dwMemoryLoad: DWord;
    ullTotalPhys: Int64;
    ullAvailPhys: Int64;
    ullTotalPageFile: Int64;
    ullAvailPageFile: Int64;
    ullTotalVirtual: Int64;
    ullAvailVirtual: Int64;
    ullAvailExtendedVirtual: Int64;
  end;

type TAOLW = array of LongWord;

procedure GlobalMemoryStatusEx(var lpBuffer: TMemoryStatusEx);
        stdcall; external kernel32 name 'GlobalMemoryStatusEx';

var
  Form1: TForm1;
  Table: TAOLW;
  nbValLW: LongWord;
  ValPlafond: integer;
  Start: LongWord;
  ListeStr: tStringList;
  nbStr: LongWord;
  lgStr: integer;

implementation

{$R *.DFM}

// Divers :
procedure SMS(s: string);
begin
  Showmessage(s);
end;

function fGoMoKo(mem: int64): string;
var
  e: integer;
  s: string;
  r: real;
begin
  e := 0; r := mem;
  if r >= 0 then begin
  while r > 1024 do
    begin
      r := r / 1024; inc(e);
    end;

    case e of
      0: s := 'oct';
      1: s := 'Ko';
      2: s := 'Mo';
      3: s := 'Go';
      4: s := 'To';
    end;
    fGoMoKo := FormatFloat('#.###', r) + ' ' + s;
  end;
end;

function memDispo: Int64;
var
  Mem: TMemoryStatusEx;
begin
  Mem.dwLength := SizeOf(TMemoryStatusEx);
  GlobalMemoryStatusEx(Mem);
  memDispo := Mem.ullAvailPhys;
end;

procedure DisplayTable(T: TAOLW; Dans: TListBox; IgnorerIndiceZero: boolean);
var
  i, imin: longword;
begin
  with Form1 do
  begin
    Dans.items.BeginUpdate;
      if IgnorerIndiceZero then
        imin := 1
          else
        imin := 0;

        if CheckBox2.checked then
          for i := High(T) downto imin do
            Dans.items.add(intToStr(T[i]))
          else
            for i := imin to High(T) do
              Dans.items.add(intToStr(T[i]));
    Dans.items.EndUpdate;
  end;
end;

function CreateArrayOfRandomLongWords(nbVal, ValPlaf: LongWord; IgnorerIndiceZero: boolean): TAOLW;
var
  i, imin: longword;
begin
  with Form1 do
  begin
    ListBox1.Clear; ListBox2.Clear;

    if IgnorerIndiceZero then
    begin
      imin := 1; inc(nbVal);
    end else
      imin := 0;

    SetLength(Result, nbVal);
    Randomize;

    for i := imin to High(Result) do
      Result[i] := Random(ValPlaf);

    if CheckBox1.checked then
    begin
      DisplayTable(Result, ListBox1, IgnorerIndiceZero);
      Label12.caption := IntToStr(ListBox1.items.count);
    end;
  end;
end;

function SortingLockers(var VAL: TAOLW; ValPlaf: LongWord): boolean;
var
  i, va, iv, j:
  LongWord;
  Occ: TAOLW;
begin
  Result := False;

  if valPlaf = 0 then
    for i := Low(VAL) to High(VAL) do
      valPlaf := max(valPlaf, VAL[i]);

  try
    SetLength(Occ, valPlaf + 1);
  except
    showMessage('Mem-vive-dispo: insufficient for this sorting');
    EXIT;
  end;

  try
    for i := Low(VAL) to High(VAL) do
    begin
      va := VAL[i];
      Occ[va] := Occ[va] + 1;
    end;
  except
    showMessage('Input ValPlaf undervalued for this sort');
    Result := False;
    EXIT;
  end;

  iv := 0;
  for va := 0 to ValPlaf do
    if Occ[va] <> 0 then
      for j := 1 to Occ[va] do
      begin
        VAL[iv] := va;
        inc(iv);
      end;
  Result := True;
end;

procedure QuicksortRecursifLW(var A: TAOLW);

  procedure Quicksort(l, r: LongWord);
  var pivot, b, i, j: LongWord;
  begin if l < r then begin
      pivot := A[random(r - l) + l + 1];
      i := l - 1;
      j := r + 1;
      repeat
        repeat i := i + 1 until pivot <= A[i];
        repeat j := j - 1 until pivot >= A[j];
        b := A[i]; A[i] := A[j]; A[j] := b
      until i >= j;

      A[j] := A[i]; A[i] := b;

      Quicksort(l, i - 1);
      Quicksort(i, r)
    end;
  end;

begin
  Quicksort(Low(A), High(A));
end;

procedure QuickSortIteratifLW(var Table: TAOLW);
var
  s, sj, sl, sr, j, S1: LongWord;
  Code: LongWord;
  Resa_Chiffre: LongWord;
  St: array[0..100, 0..1] of LongWord;
begin
  S := 1;
  st[S, 0] := 1;
  st[S, 1] := length(Table) - 1;
  repeat
    sl := st[S, 0];
    sr := st[S, 1];
    S := pred(S);
    repeat
      j := sl;
      sj := sr;
      S1 := (sl + sr) div 2;
      Code := Table[S1];
      repeat
        while (Table[J] < Code) do
          j := j + 1;
        while (Code < Table[Sj]) do
          SJ := Sj - 1;
        if j <= sj then
        begin
          Resa_Chiffre := Table[Sj];
          Table[Sj] := Table[j];
          Table[j] := Resa_Chiffre;
          j := Succ(J);
          sj := Pred(sj);
        end;
      until j > sj;
      if j < sr then
      begin
        S := Succ(S);
        St[S, 0] := j;
        St[S, 1] := sr;
      end;
      sr := sj;
    until sl >= sr;
  until S < 1;
end;

procedure TForm1.Edit1Change(Sender: TObject);
var
  code: integer;
begin
  val(Edit1.text, nbValLW, code);
end;

procedure TForm1.Edit2Change(Sender: TObject);
begin
  if Edit2.text = '' then
    Edit2.text := '10';

  ValPlafond := StrToInt(Edit2.text);
end;

procedure DisplayChannelList(Liste: tStringList; Dans: TListBox);
var
  i: longword;
begin
  with Form1 do
  begin
    Dans.items.BeginUpdate;
    for i := 0 to Liste.count - 1 do Dans.items.add(Liste[i]);
    Dans.items.EndUpdate;
  end;
end;

function CreateRandomStringList(nbVal: integer; LgChaines: integer): tStringList;
var
  i, imin: longword;

  function StrAleat: string;
  var
    j: integer;
  begin
    SetLength(Result, LgChaines);
    for j := 1 to LgChaines do
      Result[j] := char(97 + random(26));
  end;

begin
  with Form1 do
  begin
    ListBox1.Clear;
    ListBox2.Clear;
    Result := tStringList.create;
    Result.Capacity := nbVal;
    Randomize;

    for i := 1 to nbVal do
      Result.Add(StrAleat);

    if CheckBox1.checked then
    begin
      DisplayChannelList(Result, ListBox1);
      Label12.caption := IntToStr(ListBox1.items.count);
    end;
  end;
end;

function CreateRandomStringList2(nbVal: integer; LgMaxChaines: integer): tStringList;
var
  i, imin: longword;

  function StrAleat: string;
  var
    j, LgChaines: integer;
  begin
    LgChaines := 1 + Random(LgmaxChaines);
    SetLength(Result, LgChaines);
    for j := 1 to LgChaines do
      Result[j] := char(97 + random(26));
  end;

begin
  with Form1 do
  begin
    ListBox1.Clear; ListBox2.Clear;
    Result := tStringList.create;
    Result.Capacity := nbVal;
    Randomize;

    for i := 1 to nbVal do Result.Add(StrAleat);
    if CheckBox1.checked then
    begin
      DisplayChannelList(Result, ListBox1);
      Label12.caption := IntToStr(ListBox1.items.count);
    end;
  end;
end;

procedure TForm1.Edit3Change(Sender: TObject);
begin
  if Edit3.text = '' then
    Edit3.text := '2';

  nbStr := StrToInt(Edit3.text);
end;

procedure TForm1.Edit4Change(Sender: TObject);
begin
  if Edit4.text = '' then
    Edit4.text := '1';

  lgStr := StrToInt(Edit4.text);
end;

procedure SortCasesStr(var DataTxt: tStringList; ProfMaxTri: integer; SortingDirection: boolean);
var
  io, io1, io2: integer;
  CC: array of byte;
  CCcount: integer;
  TriPremCar: array[0..255] of tStringList;
  ProfTri: integer;

  procedure SortByFirstChar;
  var
    i, codeCar: integer;
  begin
    for i := 0 to 255 do
      TriPremCar[i] := tStringList.create;
    for i := 0 to DataTxt.count - 1 do
    begin
      if length(DataTxt[i]) > 0 then
      begin
        codeCar := ord(DataTxt[i][1]);
        TriPremCar[codeCar].Add(DataTxt[i]);
      end;
    end;
  end;

  function AllSame(SL: tStringList): boolean;
  var
    i: integer;
  begin
    if SL.count = 1 then
    begin
      Result := True;
      EXIT;
    end;

    i := 0;

    while (i + 1 <= SL.count - 1) and (SL[i] = SL[i + 1]) do
      inc(i);

    Result := (i = SL.count - 1);
  end;

  procedure SortByNextCars(var data: tStringList);
  type
    ind = array of integer;
  var
    iini: array of ind;
    nbOcc: array of integer;
    i, j: integer;
    SL: TStringList;
    lgMax: integer;
    carMax, carMin: byte;
    car1, car2: integer;
    car, ic: byte;
  begin
    carMax := 0; carMin := 255;
    for i := 0 to data.count - 1 do
    begin
      if (ProfTri <= ProfMaxTri) and (ProfTri <= length(data[i])) then
        CC[i] := ord(data[i][ProfTri])
      else
        CC[i] := 0;

      carMax := max(carMax, CC[i]); carMin := min(carMin, CC[i]);
    end;

    SetLength(nbOcc, carMax - carMin + 1);
    SetLength(iini, carMax - carMin + 1);

    for i := 0 to data.count - 1 do
    begin
      ic := CC[i] - carMin;
      nbOcc[ic] := nbOcc[ic] + 1;
      SetLength(iini[ic], nbOcc[ic] + 1);
      iini[ic][nbOcc[ic]] := i;
    end;
    
    if SortingDirection = True then
    begin
      car1 := carMin - 1;
      car2 := carMax;
    end else begin
      car1 := carMax + 1;
      car2 := carMin;
    end;

    car := car1;
    repeat
      if SortingDirection = True then
        inc(car) else dec(car);

      ic := car - carMin;

      if nbOcc[ic] <> 0 then
      begin
        if nbOcc[ic] = 1 then
          DataTxt.Add(data[iini[ic][1]])
        else begin
          SL := tStringList.create; lgMax := 0;

          for j := 1 to nbOcc[ic] do
          begin
            SL.add(data[iini[ic][j]]);
            lgMax := max(length(data[iini[ic][j]]), lgMax);
          end;

          if (ProfTri < ProfMaxTri) and (ProfTri < lgMax) then
          begin
            inc(ProfTri);
            SortByNextCars(SL);
          end else
            if (ProfTri = ProfMaxTri) or (ProfTri = lgMax) or
               (ProfTri = length(SL[0]) + 1) then
               DataTxt.AddStrings(SL);

          ProfTri := 2;
          SL.free;
        end;
      end;
    until car = car2;
  end;

begin
  SortByFirstChar;
  DataTxt.clear;
  CCcount := 0;

  for io := 0 to 255 do
    CCcount := max(CCcount, TriPremCar[io].Count);

  SetLength(CC, CCcount);

  if SortingDirection = True then begin
    io1 := -1; io2 := 255;
  end else begin
    io1 := 256; io2 := 0;
  end;

  io := io1;

  repeat
    if SortingDirection = True then
      inc(io)
    else
      dec(io);

    if TriPremCar[io].count <> 0 then
    begin
      if AllSame(TriPremCar[io]) or (ProfMaxTri = 1) then
        DataTxt.AddStrings(TriPremCar[io])
      else begin
        ProfTri := 2;
        SortByNextCars(TriPremCar[io]);
      end;
    end;
  until io = io2;

  for io := 0 to 255 do
    TriPremCar[io].free;
end;

procedure QuickSortSLRecursif(var SL: TStringList; ProfMaxTri: integer; SensDeTri: boolean);
  procedure QuickSortR(var SL: TStringList; lDeb, lFin: Integer);

    function CompareLigTxtMajMin(li1, li2: Integer): Integer;
    var
      s1, s2: string;
    begin
      s1 := Copy(SL[li1], 1, ProfMaxTri);
      s2 := Copy(SL[li2], 1, ProfMaxTri);
      case SensDeTri of
        true: result := AnsiCompareStr(s1, s2);
        false: result := AnsiCompareStr(s2, s1);
      else
        result := 0;
      end;
    end;

    procedure SwapRows(li1, li2: Integer);
    var
      s: string;
    begin
      s := SL[li1];
      SL[li1] := SL[li2];
      SL[li2] := s;
    end;

  var
    Lo, Hi, Mi: Integer;
  begin Lo := lDeb;
    Hi := lFin;
    Mi := (lDeb + lFin) shr 1;
    repeat
      while CompareLigTxtMajMin(Lo, Mi) < 0 do Inc(Lo);
      while CompareLigTxtMajMin(Hi, Mi) > 0 do Dec(Hi);
      if Lo <= Hi then
      begin
        SwapRows(Lo, Hi);
        if Mi = Lo then
          Mi := Hi
        else
          if Mi = Hi then
            Mi := Lo;

        Inc(Lo);
        Dec(Hi);
      end;
    until Lo > Hi;
    if Hi > lDeb then QuickSortR(SL, lDeb, Hi);
    if Lo < lFin then QuickSortR(SL, Lo, lFin);
  end;
begin
  QuickSortR(SL, 0, SL.count - 1);
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  nbValLW := 20;
  Edit1.text := intToStr(nbValLW);
  ValPlafond := StrToInt(Edit2.text);
  nbStr := StrToInt(Edit3.text);
  lgStr := StrToInt(Edit4.text);
  Edit6.Text := 'Mem Available : ' + fGoMoKo(memDispo);
  Edit7.text := '-';
  Application.HintHidePause := 10000;
end;

procedure TForm1.FormResize(Sender: TObject);
var
  la: integer;
begin
  la := ClientWidth - panel2.left - 10;
  panel2.width := (la shr 1) - 4;
  panel3.left := panel2.left + panel2.width + 8;
  panel3.width := panel2.width;
  panel2.height := ClientHeight - panel4.height - panel2.top;
  panel3.height := panel2.height;
end;

procedure TForm1.Button1Click(Sender: TObject);
var
  ok: boolean; i: LongWord;
begin
  SetLength(Table, 0);
  Edit7.text := 'Creation of the random value table in progress ...';
  Edit7.Update;
  Table := CreateArrayOfRandomLongWords(nbValLW, ValPlafond, FALSE);

  ListBox2.Clear;
  Start := GetTickCount;
  ok := SortingLockers(Table, ValPlafond);
  Edit7.text := 'Sorting Lockers put : ' + intToStr(GetTickCount - Start) + ' ms';
  if ok and CheckBox1.checked then
  begin
    DisplayTable(Table, ListBox2, FALSE);
    Label13.caption := IntToStr(ListBox2.items.count);
  end;
end;

procedure TForm1.Button2Click(Sender: TObject);
var
  i: LongWord;
begin
  SetLength(Table, 0);
  Table := CreateArrayOfRandomLongWords(nbValLW, ValPlafond, FALSE);
  ListBox2.Clear;
  Start := GetTickCount;
  QuickSortRecursifLW(Table);
  Edit7.text := 'QuickSortRecursive set : ' + intToStr(GetTickCount - Start) + ' ms';

  if CheckBox1.checked then
  begin
    DisplayTable(Table, ListBox2, FALSE);
    Label13.caption := IntToStr(ListBox2.items.count);
  end;
end;

procedure TForm1.Button3Click(Sender: TObject);
var
  i: LongWord;
begin
  SetLength(Table, 0);
  Table := CreateArrayOfRandomLongWords(nbValLW, ValPlafond, TRUE);
  ListBox2.Clear;
  Start := GetTickCount;
  QuickSortIteratifLW(Table);
  Edit7.text := 'QuickSortIterative put : ' + intToStr(GetTickCount - Start) + ' ms';

  if CheckBox1.checked then
  begin
    DisplayTable(Table, ListBox2, TRUE);
    Label13.caption := IntToStr(ListBox2.items.count);
  end;
end;

procedure TForm1.Button4Click(Sender: TObject);
var
  profMaxTri: integer;
  SensDeTri: boolean;
begin
  Edit7.text := 'Creating random channel list in progress ...';
  Edit7.Update;
  if RadioButton1.checked then
    ListeStr := CreateRandomStringList(nbStr, LgStr)
  else
    ListeStr := CreateRandomStringList2(nbStr, LgStr);

  Edit6.Text := 'Mem Available : ' + fGoMoKo(memDispo);
  Edit6.Update;
  profMaxTri := StrToInt(Edit5.text);

  Start := GetTickCount;
  Edit7.text := 'Sorting LockersStr in progress ...';
  Edit7.Update;
  SensDeTri := not CheckBox2.checked;
  SortCasesStr(ListeStr, ProfMaxTri, SensDeTri);
  Edit7.text := 'Sorting Lockers put : ' + intToStr(GetTickCount - Start) + ' ms';
  Edit7.Update;

  if CheckBox1.checked then
  begin
    DisplayChannelList(ListeStr, ListBox2);
    Label13.caption := IntToStr(ListBox2.items.count);
  end;
  
  ListeStr.free;
end;

procedure TForm1.Button5Click(Sender: TObject);
var
  profMaxTri: integer; SensDeTri: boolean;
begin
  Edit7.text := 'Creating random channel list in progress ...';
  Edit7.Update;

  if RadioButton1.checked then
    ListeStr := CreateRandomStringList(nbStr, LgStr)
  else
    ListeStr := CreateRandomStringList2(nbStr, LgStr);

  Edit6.Text := 'Mem Available : ' + fGoMoKo(memDispo);
  Edit6.Update;
  Start := GetTickCount;
  Edit7.text := 'QuickSortRecursive sort in progress ...';
  Edit7.Update;
  SensDeTri := not CheckBox2.checked;
  profMaxTri := StrToInt(Edit5.text);
  QuickSortSLRecursif(ListeStr, profMaxTri, SensDeTri);
  Edit7.text := 'QuickSortRecursive set : ' + intToStr(GetTickCount - Start) + ' ms';
  Edit7.Update;

  if CheckBox1.checked then
  begin
    DisplayChannelList(ListeStr, ListBox2);
    Label13.caption := IntToStr(ListBox2.items.count);
  end;

  ListeStr.free;
end;

end.


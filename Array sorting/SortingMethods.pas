unit SortingMethods;

interface

uses SysUtils;

const
  Digits = 8;

type
  TStringArray = Array of String;

// this examples are taken from Delphi Demos
procedure BubbleSort(var A: array of Integer);
procedure SelectionSort(var A: array of Integer);
procedure QuickSort(var A: array of Integer);
// simulation for Integer array sorting
// it needs all integers with same digits quantity
procedure RadixSort(var A: array of Integer);

implementation

procedure BubbleSort(var A: array of Integer);
var
  I, J, T: Integer;
begin
  for I := High(A) downto Low(A) do
    for J := Low(A) to High(A) - 1 do
      if A[J] > A[J + 1] then
      begin
        // swap items
        T := A[J];
        A[J] := A[J + 1];
        A[J + 1] := T;
      end;
end;

procedure SelectionSort(var A: array of Integer);
var
  I, J, T: Integer;
begin
  for I := Low(A) to High(A) - 1 do
    for J := High(A) downto I + 1 do
      if A[I] > A[J] then
      begin
        // swap items
        T := A[I];
        A[I] := A[J];
        A[J] := T;
      end;
end;

procedure QuickSort(var A: array of Integer);

  procedure DoQuickSort(var A: array of Integer; iLo, iHi: Integer);
  var
    Lo, Hi, Mid, T: Integer;
  begin
    Lo := iLo;
    Hi := iHi;
    Mid := A[(Lo + Hi) div 2];
    repeat
      while A[Lo] < Mid do Inc(Lo);
      while A[Hi] > Mid do Dec(Hi);
      if Lo <= Hi then
      begin
        // swap items
        T := A[Lo];
        A[Lo] := A[Hi];
        A[Hi] := T;
        Inc(Lo);
        Dec(Hi);
      end;
    until Lo > Hi;
    if Hi > iLo then DoQuickSort(A, iLo, Hi);
    if Lo < iHi then DoQuickSort(A, Lo, iHi);
  end;

begin
  DoQuickSort(A, Low(A), High(A));
end;

// simulation for Integer array sorting
procedure RadixSort(var A: array of Integer);

  // Create 8 digit Array from Integer Array
  procedure I2SArrayCreate(A: array of Integer; var B : TStringArray);
  var
    i : Integer;
  begin
    SetLength(B, Length(A));
    for i := 0 to Length(A) - 1 do B[i] := Format('%8.8d', [A[i]]);
  end;

  // Create Integer Array from 8 digit Array
  procedure S2IArrayCreate(B : TStringArray; var A: array of Integer);
  var
    i : Integer;
  begin
    for i := 0 to Length(B) - 1 do A[i] := StrToInt(B[i]);
  end;

  procedure BubbleSortColumn(var A: TStringArray; Digit : Integer);
  var
    I, J: Integer;
    TempStr : String;
  begin
    for I := High(A) downto Low(A) do
      for J := Low(A) to High(A) - 1 do
        if A[J][Digit] > A[J + 1][Digit] then
        begin
          // swap items
          TempStr := A[J];
          A[J] := A[J+1];
          A[J+1] := TempStr;
        end;
  end;

var
  DigitsArray : TStringArray;
  i : Integer;
begin
  I2SArrayCreate(A, DigitsArray);
  for i := Digits-1 downto 0 do BubbleSortColumn(DigitsArray, i);
  S2IArrayCreate(DigitsArray, A);
end;

end.

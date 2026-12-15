object Form1: TForm1
  Left = 456
  Top = 151
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Array Sort Methods'
  ClientHeight = 367
  ClientWidth = 372
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 240
    Top = 236
    Width = 117
    Height = 29
    Caption = 'Sort Array'
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 240
    Top = 200
    Width = 117
    Height = 29
    Caption = 'Create Array'
    OnClick = SpeedButton2Click
  end
  object Label1: TLabel
    Left = 240
    Top = 116
    Width = 49
    Height = 13
    Caption = 'Elements :'
  end
  object Label2: TLabel
    Left = 240
    Top = 280
    Width = 106
    Height = 13
    Caption = 'Sorting Time (m:s:ms) :'
  end
  object ListBox1: TListBox
    Left = 12
    Top = 4
    Width = 213
    Height = 349
    TabStop = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    ItemHeight = 16
    ParentFont = False
    TabOrder = 0
  end
  object RadioButton1: TRadioButton
    Left = 240
    Top = 8
    Width = 113
    Height = 17
    Caption = 'Bubble Sort'
    Checked = True
    TabOrder = 1
    TabStop = True
    OnClick = RadioButton1Click
  end
  object RadioButton2: TRadioButton
    Left = 240
    Top = 32
    Width = 113
    Height = 17
    Caption = 'Selection Sort'
    TabOrder = 2
    OnClick = RadioButton2Click
  end
  object RadioButton3: TRadioButton
    Left = 240
    Top = 80
    Width = 113
    Height = 17
    Caption = 'Radix Sort '
    TabOrder = 3
    OnClick = RadioButton3Click
  end
  object RadioButton4: TRadioButton
    Left = 240
    Top = 56
    Width = 113
    Height = 17
    Caption = 'Quick Sort'
    TabOrder = 4
    OnClick = RadioButton4Click
  end
  object Edit2: TEdit
    Left = 240
    Top = 296
    Width = 117
    Height = 21
    TabStop = False
    ReadOnly = True
    TabOrder = 5
  end
  object SpinEdit1: TSpinEdit
    Left = 240
    Top = 136
    Width = 117
    Height = 22
    TabStop = False
    MaxValue = 65000
    MinValue = 0
    TabOrder = 6
    Value = 10
  end
  object PrintCB: TCheckBox
    Left = 244
    Top = 328
    Width = 97
    Height = 17
    TabStop = False
    Caption = 'Print Array'
    Checked = True
    State = cbChecked
    TabOrder = 7
    OnClick = PrintCBClick
  end
  object ComboBox1: TComboBox
    Left = 240
    Top = 164
    Width = 117
    Height = 21
    ItemHeight = 13
    TabOrder = 8
    TabStop = False
    Text = 'Random'
    OnChange = ComboBox1Change
    Items.Strings = (
      'Random'
      'Increasing'
      'Decreasing'
      'Same Digits Size')
  end
end

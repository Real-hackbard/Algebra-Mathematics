object Form1: TForm1
  Left = 538
  Top = 167
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Digit sum'
  ClientHeight = 282
  ClientWidth = 220
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 75
    Top = 224
    Width = 51
    Height = 13
    Caption = 'Integer :'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 136
    Top = 224
    Width = 7
    Height = 13
    Caption = '0'
  end
  object Label3: TLabel
    Left = 24
    Top = 240
    Width = 101
    Height = 13
    Caption = 'decimal number :'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 136
    Top = 240
    Width = 7
    Height = 13
    Caption = '0'
  end
  object Label5: TLabel
    Left = 24
    Top = 32
    Width = 157
    Height = 65
    Caption = 
      'Enter an integer, a number '#13#10'with a decimal point, or a '#13#10'number' +
      ' with a decimal '#13#10'comma to calculate the '#13#10'sum of its digits.'
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 120
    Width = 193
    Height = 89
    Caption = 'Integer or decimal number'
    TabOrder = 0
    object Edit1: TEdit
      Left = 8
      Top = 29
      Width = 169
      Height = 21
      TabStop = False
      TabOrder = 0
      Text = 'Edit1'
      OnChange = Edit1Change
      OnKeyPress = Edit1KeyPress
    end
    object ComboBox1: TComboBox
      Left = 8
      Top = 56
      Width = 169
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      ItemIndex = 1
      TabOrder = 1
      TabStop = False
      Text = 'Decimal number'
      OnChange = ComboBox1Change
      Items.Strings = (
        'Integer'
        'Decimal number')
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 263
    Width = 220
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object CheckBox1: TCheckBox
    Left = 16
    Top = 8
    Width = 67
    Height = 17
    TabStop = False
    Caption = 'Stay top'
    Checked = True
    State = cbChecked
    TabOrder = 2
    OnClick = CheckBox1Click
  end
end

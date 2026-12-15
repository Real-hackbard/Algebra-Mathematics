object Form1: TForm1
  Left = 435
  Top = 182
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Round numbers'
  ClientHeight = 235
  ClientWidth = 363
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
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 345
    Height = 217
    Caption = ' Round to a specific number of decimal places '
    TabOrder = 0
    object Label1: TLabel
      Left = 216
      Top = 40
      Width = 121
      Height = 13
      Caption = 'Runden auf Stellen : '
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 24
      Top = 40
      Width = 103
      Height = 13
      Caption = 'Decimal number :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 24
      Top = 88
      Width = 107
      Height = 13
      Caption = 'Rounded number :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 24
      Top = 136
      Width = 57
      Height = 13
      Caption = 'Rounder :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 24
      Top = 184
      Width = 68
      Height = 13
      Caption = 'Difference :'
    end
    object Label6: TLabel
      Left = 96
      Top = 184
      Width = 7
      Height = 13
      Caption = '0'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Memo1: TMemo
      Left = 24
      Top = 56
      Width = 185
      Height = 25
      Lines.Strings = (
        'Memo1')
      TabOrder = 0
    end
    object Memo2: TMemo
      Left = 24
      Top = 104
      Width = 313
      Height = 25
      Alignment = taCenter
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      Lines.Strings = (
        'Memo2')
      ParentFont = False
      TabOrder = 1
    end
    object Button1: TButton
      Left = 256
      Top = 176
      Width = 75
      Height = 25
      Caption = '&Round..'
      TabOrder = 2
      OnClick = Button1Click
    end
    object Memo3: TMemo
      Left = 216
      Top = 56
      Width = 121
      Height = 25
      Lines.Strings = (
        'Memo3')
      TabOrder = 3
    end
    object CheckBox1: TCheckBox
      Left = 256
      Top = 149
      Width = 70
      Height = 17
      Caption = 'Stay top'
      Checked = True
      State = cbChecked
      TabOrder = 4
      OnClick = CheckBox1Click
    end
    object ComboBox1: TComboBox
      Left = 24
      Top = 152
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      ItemIndex = 0
      TabOrder = 5
      Text = 'Up'
      Items.Strings = (
        'Up'
        'Down'
        'None')
    end
  end
end

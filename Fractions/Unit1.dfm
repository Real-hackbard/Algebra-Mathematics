object Form1: TForm1
  Left = 313
  Top = 196
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Simple Fractions'
  ClientHeight = 164
  ClientWidth = 507
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 422
    Top = 112
    Width = 75
    Height = 25
    Caption = 'Calculate'
    TabOrder = 0
    TabStop = False
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 294
    Top = 111
    Width = 75
    Height = 25
    Caption = 'Shorten'
    TabOrder = 1
    TabStop = False
    OnClick = Button2Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 145
    Width = 507
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object CheckBox1: TCheckBox
    Left = 16
    Top = 116
    Width = 68
    Height = 17
    TabStop = False
    Caption = 'Stay top'
    Checked = True
    State = cbChecked
    TabOrder = 3
    OnClick = CheckBox1Click
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 361
    Height = 97
    Caption = ' Arithmetic fractions '
    TabOrder = 4
    object Label1: TLabel
      Left = 87
      Top = 42
      Width = 28
      Height = 13
      Caption = '____'
    end
    object Label2: TLabel
      Left = 345
      Top = 47
      Width = 9
      Height = 16
      Caption = '='
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 306
      Top = 43
      Width = 35
      Height = 13
      Caption = '_____'
    end
    object Label5: TLabel
      Left = 11
      Top = 47
      Width = 44
      Height = 12
      Caption = 'Integer :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 35
      Top = 29
      Width = 47
      Height = 12
      Caption = 'Counter :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 11
      Top = 69
      Width = 71
      Height = 12
      Caption = 'Denominator :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 121
      Top = 48
      Width = 60
      Height = 12
      Caption = 'Arithmetic :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 259
      Top = 29
      Width = 47
      Height = 12
      Caption = 'Counter :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 232
      Top = 47
      Width = 44
      Height = 12
      Caption = 'Integer :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 235
      Top = 69
      Width = 71
      Height = 12
      Caption = 'Denominator :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 59
      Top = 44
      Width = 25
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnKeyPress = Edit1KeyPress
    end
    object Edit2: TEdit
      Left = 87
      Top = 25
      Width = 25
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnKeyPress = Edit2KeyPress
    end
    object Edit3: TEdit
      Left = 87
      Top = 63
      Width = 25
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnKeyPress = Edit3KeyPress
    end
    object Edit4: TEdit
      Left = 280
      Top = 44
      Width = 24
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnKeyPress = Edit4KeyPress
    end
    object Edit5: TEdit
      Left = 310
      Top = 25
      Width = 25
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnKeyPress = Edit5KeyPress
    end
    object Edit6: TEdit
      Left = 310
      Top = 63
      Width = 25
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnKeyPress = Edit6KeyPress
    end
    object ComboBox1: TComboBox
      Left = 185
      Top = 44
      Width = 33
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ItemHeight = 13
      ParentFont = False
      TabOrder = 6
      TabStop = False
      Text = '+'
      OnChange = ComboBox1Change
      Items.Strings = (
        '+'
        '-'
        '*')
    end
  end
  object GroupBox2: TGroupBox
    Left = 376
    Top = 8
    Width = 121
    Height = 97
    Caption = ' Result '
    TabOrder = 5
    object Label4: TLabel
      Left = 87
      Top = 44
      Width = 28
      Height = 13
      Caption = '____'
    end
    object Label12: TLabel
      Left = 35
      Top = 25
      Width = 47
      Height = 12
      Caption = 'Counter :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 11
      Top = 46
      Width = 44
      Height = 12
      Caption = 'Integer :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 11
      Top = 68
      Width = 71
      Height = 12
      Caption = 'Denominator :'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
    end
    object Edit7: TEdit
      Left = 60
      Top = 44
      Width = 24
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnKeyPress = Edit7KeyPress
    end
    object Edit8: TEdit
      Left = 87
      Top = 25
      Width = 26
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnKeyPress = Edit8KeyPress
    end
    object Edit9: TEdit
      Left = 87
      Top = 63
      Width = 26
      Height = 21
      TabStop = False
      Font.Charset = ANSI_CHARSET
      Font.Color = clGreen
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnKeyPress = Edit9KeyPress
    end
  end
  object CheckBox2: TCheckBox
    Left = 96
    Top = 116
    Width = 111
    Height = 17
    TabStop = False
    Caption = 'allow not errors'
    Checked = True
    State = cbChecked
    TabOrder = 6
  end
end

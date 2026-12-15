object Form1: TForm1
  Left = 495
  Top = 176
  Width = 380
  Height = 378
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'Tax Calculator'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 5
    Top = 8
    Width = 347
    Height = 81
    Caption = ' Add value-added tax : '
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 112
      Height = 13
      Caption = 'Enter euro amount:'
    end
    object Label2: TLabel
      Left = 192
      Top = 24
      Width = 86
      Height = 13
      Caption = 'Enter Tax rate:'
    end
    object Memo1: TMemo
      Left = 16
      Top = 40
      Width = 145
      Height = 25
      TabStop = False
      Lines.Strings = (
        'Memo1')
      TabOrder = 0
      OnKeyPress = Memo1KeyPress
    end
    object Memo2: TMemo
      Left = 192
      Top = 40
      Width = 145
      Height = 25
      TabStop = False
      Lines.Strings = (
        'Memo2')
      TabOrder = 1
      OnKeyPress = Memo2KeyPress
    end
  end
  object GroupBox3: TGroupBox
    Left = 5
    Top = 104
    Width = 347
    Height = 89
    Caption = ' Calculation result : '
    TabOrder = 1
    object Label3: TLabel
      Left = 16
      Top = 56
      Width = 63
      Height = 13
      Caption = 'Net value :'
    end
    object Label4: TLabel
      Left = 88
      Top = 56
      Width = 9
      Height = 13
      Caption = '#'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Memo5: TMemo
      Left = 16
      Top = 24
      Width = 153
      Height = 25
      TabStop = False
      Alignment = taCenter
      Font.Charset = ANSI_CHARSET
      Font.Color = clRed
      Font.Height = -16
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      Lines.Strings = (
        'Memo5')
      ParentFont = False
      TabOrder = 0
    end
    object Button1: TButton
      Left = 192
      Top = 24
      Width = 145
      Height = 25
      Hint = 'Mehrwertsteuer berechnen'
      Caption = 'Tax. Plus'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      TabStop = False
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 192
      Top = 52
      Width = 145
      Height = 25
      Caption = 'Tax included'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      TabStop = False
      OnClick = Button2Click
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 208
    Width = 345
    Height = 65
    Caption = ' Tax value : '
    TabOrder = 2
    object Memo3: TMemo
      Left = 96
      Top = 24
      Width = 153
      Height = 25
      TabStop = False
      Alignment = taCenter
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = [fsBold]
      Lines.Strings = (
        'Memo3')
      ParentFont = False
      TabOrder = 0
    end
  end
  object CheckBox1: TCheckBox
    Left = 272
    Top = 288
    Width = 70
    Height = 17
    TabStop = False
    Caption = 'Stay top'
    Checked = True
    State = cbChecked
    TabOrder = 3
    OnClick = CheckBox1Click
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 320
    Width = 364
    Height = 19
    Panels = <>
  end
end

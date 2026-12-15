object Form1: TForm1
  Left = 457
  Top = 174
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Identifying & counting prime numbers'
  ClientHeight = 397
  ClientWidth = 393
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 185
    Height = 337
    Caption = ' Prime '
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 264
      Width = 45
      Height = 13
      Caption = 'Range :'
    end
    object Label2: TLabel
      Left = 10
      Top = 242
      Width = 43
      Height = 13
      Caption = 'Count :'
    end
    object Memo1: TMemo
      Left = 8
      Top = 24
      Width = 161
      Height = 209
      TabStop = False
      BorderStyle = bsNone
      ScrollBars = ssBoth
      TabOrder = 0
    end
    object Button1: TButton
      Left = 94
      Top = 296
      Width = 75
      Height = 25
      Caption = 'Random'
      TabOrder = 1
      TabStop = False
      OnClick = Button1Click
    end
    object Edit1: TEdit
      Left = 56
      Top = 240
      Width = 113
      Height = 21
      TabStop = False
      TabOrder = 2
      Text = '100'
      OnKeyPress = Edit1KeyPress
    end
    object Edit2: TEdit
      Left = 56
      Top = 264
      Width = 113
      Height = 21
      TabStop = False
      TabOrder = 3
      Text = '100'
      OnKeyPress = Edit2KeyPress
    end
    object Button4: TButton
      Left = 16
      Top = 296
      Width = 75
      Height = 25
      Caption = 'Abort'
      TabOrder = 4
      TabStop = False
      OnClick = Button4Click
    end
  end
  object GroupBox2: TGroupBox
    Left = 200
    Top = 8
    Width = 185
    Height = 337
    Caption = ' Result '
    TabOrder = 1
    object Label3: TLabel
      Left = 40
      Top = 256
      Width = 45
      Height = 13
      Caption = 'Speed :'
    end
    object Memo2: TMemo
      Left = 8
      Top = 24
      Width = 161
      Height = 209
      TabStop = False
      BorderStyle = bsNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
    end
    object Button2: TButton
      Left = 94
      Top = 296
      Width = 75
      Height = 25
      Caption = 'Count'
      TabOrder = 1
      TabStop = False
      OnClick = Button2Click
    end
    object ComboBox1: TComboBox
      Left = 88
      Top = 252
      Width = 81
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      ItemIndex = 1
      TabOrder = 2
      TabStop = False
      Text = 'high'
      Items.Strings = (
        'low'
        'high')
    end
    object Button3: TButton
      Left = 16
      Top = 296
      Width = 75
      Height = 25
      Caption = 'Abort'
      Enabled = False
      TabOrder = 3
      TabStop = False
      OnClick = Button3Click
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 378
    Width = 393
    Height = 19
    Panels = <
      item
        Text = 'Prime :'
        Width = 45
      end
      item
        Text = '0'
        Width = 120
      end
      item
        Text = 'Not Prime :'
        Width = 70
      end
      item
        Text = '0'
        Width = 50
      end>
  end
  object CheckBox1: TCheckBox
    Left = 312
    Top = 352
    Width = 63
    Height = 17
    TabStop = False
    Caption = 'Stay top'
    TabOrder = 3
    OnClick = CheckBox1Click
  end
end

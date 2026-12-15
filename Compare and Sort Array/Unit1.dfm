object Form1: TForm1
  Left = 336
  Top = 147
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Compare and Sort Array'
  ClientHeight = 481
  ClientWidth = 692
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 289
    Height = 456
    Align = alLeft
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 12
      Top = 17
      Width = 269
      Height = 192
      Caption = ' Sort Integers >= 0 (LongWord) '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label3: TLabel
        Left = 17
        Top = 67
        Width = 64
        Height = 13
        Caption = 'Ceiling Value:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 17
        Top = 45
        Width = 86
        Height = 13
        Hint = 'Nombre de valeurs  du tableau'
        Caption = 'Number of values:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 12
        Top = 24
        Width = 105
        Height = 14
        Caption = 'Table of values:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Edit1: TEdit
        Left = 137
        Top = 40
        Width = 58
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = '10000'
        OnChange = Edit1Change
      end
      object Edit2: TEdit
        Left = 137
        Top = 64
        Width = 58
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = '10000'
        OnChange = Edit2Change
      end
      object Button1: TButton
        Left = 16
        Top = 96
        Width = 241
        Height = 25
        Caption = 'Create table + Sort Lockers'
        TabOrder = 2
        TabStop = False
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 16
        Top = 128
        Width = 241
        Height = 25
        Caption = 'Create array + QuickSortRecursive'
        TabOrder = 3
        TabStop = False
        OnClick = Button2Click
      end
      object Button3: TButton
        Left = 16
        Top = 160
        Width = 241
        Height = 25
        Caption = 'Create array + QuickSortIterative'
        TabOrder = 4
        TabStop = False
        OnClick = Button3Click
      end
    end
    object GroupBox2: TGroupBox
      Left = 12
      Top = 217
      Width = 269
      Height = 232
      Caption = ' Sorting strings (random text): '
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Label7: TLabel
        Left = 17
        Top = 68
        Width = 101
        Height = 13
        Caption = 'Max chain length:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 17
        Top = 45
        Width = 119
        Height = 13
        Caption = 'Number of channels:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 12
        Top = 24
        Width = 80
        Height = 13
        Caption = 'Channel list:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 17
        Top = 138
        Width = 111
        Height = 13
        Caption = 'Max Sorting Depth:'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
      end
      object Edit3: TEdit
        Left = 141
        Top = 40
        Width = 58
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        Text = '20'
        OnChange = Edit3Change
      end
      object Edit4: TEdit
        Left = 141
        Top = 64
        Width = 58
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = '15'
        OnChange = Edit4Change
      end
      object Edit5: TEdit
        Left = 157
        Top = 135
        Width = 58
        Height = 21
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Text = '15'
        OnChange = Edit4Change
      end
      object RadioButton1: TRadioButton
        Left = 20
        Top = 92
        Width = 188
        Height = 13
        Caption = 'Constant Length Chains'
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        TabStop = True
      end
      object RadioButton2: TRadioButton
        Left = 20
        Top = 111
        Width = 237
        Height = 13
        Caption = 'Random length from 1 ?  Max length'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Verdana'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object Button4: TButton
        Left = 16
        Top = 168
        Width = 241
        Height = 25
        Caption = 'Create list + Sort_Lockers'
        TabOrder = 5
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 16
        Top = 200
        Width = 241
        Height = 25
        Caption = 'Liste erstellen + QuickSortRecursive'
        TabOrder = 6
        OnClick = Button5Click
      end
    end
  end
  object CheckBox1: TCheckBox
    Left = 312
    Top = 12
    Width = 161
    Height = 17
    Caption = 'Show tables (for small tables)'
    Checked = True
    State = cbChecked
    TabOrder = 1
  end
  object Panel2: TPanel
    Left = 304
    Top = 36
    Width = 185
    Height = 405
    Caption = 'Panel2'
    TabOrder = 2
    DesignSize = (
      185
      405)
    object Label1: TLabel
      Left = 8
      Top = 3
      Width = 81
      Height = 13
      Caption = 'Painting? spell'
    end
    object Label12: TLabel
      Left = 8
      Top = 19
      Width = 5
      Height = 13
      Caption = '-'
    end
    object ListBox1: TListBox
      Left = 0
      Top = 45
      Width = 180
      Height = 348
      Anchors = [akLeft, akTop, akRight, akBottom]
      BorderStyle = bsNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = 'Verdana'
      Font.Style = []
      ItemHeight = 18
      ParentFont = False
      TabOrder = 0
    end
  end
  object Panel3: TPanel
    Left = 496
    Top = 36
    Width = 185
    Height = 405
    Caption = 'Panel3'
    TabOrder = 3
    DesignSize = (
      185
      405)
    object Label2: TLabel
      Left = 8
      Top = 3
      Width = 73
      Height = 13
      Caption = 'Array sort? :'
    end
    object Label13: TLabel
      Left = 8
      Top = 19
      Width = 5
      Height = 13
      Caption = '-'
    end
    object CheckBox2: TCheckBox
      Left = 89
      Top = 2
      Width = 88
      Height = 17
      Caption = 'Descending'
      TabOrder = 0
    end
    object ListBox2: TListBox
      Left = 0
      Top = 45
      Width = 176
      Height = 348
      Anchors = [akLeft, akTop, akRight, akBottom]
      BorderStyle = bsNone
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -15
      Font.Name = 'Verdana'
      Font.Style = []
      ItemHeight = 18
      ParentFont = False
      TabOrder = 1
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 456
    Width = 692
    Height = 25
    Align = alBottom
    TabOrder = 4
    DesignSize = (
      692
      25)
    object Label11: TLabel
      Left = 259
      Top = 5
      Width = 53
      Height = 13
      Caption = 'Chrono : '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Edit6: TEdit
      Left = 17
      Top = 5
      Width = 210
      Height = 16
      BorderStyle = bsNone
      TabOrder = 0
      Text = 'Mem Dispo'
    end
    object Edit7: TEdit
      Left = 313
      Top = 5
      Width = 239
      Height = 15
      Hint = 
        'Chrono : Hors dur?e de cr?ation de la liste, et hors dur?e d'#39'aff' +
        'ichage  ?ventuel'
      Anchors = [akLeft, akTop, akRight]
      BorderStyle = bsNone
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Text = 'Chrono'
    end
  end
end

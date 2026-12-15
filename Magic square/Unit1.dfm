object Form1: TForm1
  Left = 332
  Top = 140
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Magic Squares'
  ClientHeight = 469
  ClientWidth = 573
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clNavy
  Font.Height = -11
  Font.Name = 'Verdana'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StringGrid1: TStringGrid
    Left = 208
    Top = 104
    Width = 353
    Height = 353
    TabStop = False
    ColCount = 7
    DefaultColWidth = 30
    DefaultRowHeight = 30
    FixedCols = 0
    RowCount = 7
    FixedRows = 0
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ColWidths = (
      30
      30
      30
      30
      30
      30
      30)
  end
  object Button1: TButton
    Left = 488
    Top = 16
    Width = 75
    Height = 25
    Caption = 'Generate'
    TabOrder = 1
    TabStop = False
    OnClick = Button1Click
  end
  object RadioGroup1: TRadioGroup
    Left = 208
    Top = 11
    Width = 217
    Height = 78
    Columns = 2
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ItemIndex = 3
    Items.Strings = (
      '3x3'
      '5x5'
      '7x7'
      '9x9'
      '11x11')
    ParentFont = False
    TabOrder = 2
  end
  object Memo1: TMemo
    Left = 8
    Top = 8
    Width = 185
    Height = 441
    TabStop = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    ParentFont = False
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 3
  end
end

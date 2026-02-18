object frmMain: TfrmMain
  Left = 191
  Top = 107
  Width = 700
  Height = 430
  Caption = 'Delphi 6 Shell Runner'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object lblCommand: TLabel
    Left = 16
    Top = 20
    Width = 129
    Height = 13
    Caption = 'Command line to execute:'
  end
  object lblShowMode: TLabel
    Left = 16
    Top = 74
    Width = 57
    Height = 13
    Caption = 'Show mode:'
  end
  object edtCommandLine: TEdit
    Left = 16
    Top = 38
    Width = 657
    Height = 21
    TabOrder = 0
  end
  object cbShowMode: TComboBox
    Left = 16
    Top = 92
    Width = 209
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
  end
  object btnRunProcess: TButton
    Left = 244
    Top = 90
    Width = 121
    Height = 25
    Caption = 'Run Process'
    TabOrder = 2
    OnClick = btnRunProcessClick
  end
  object memLog: TMemo
    Left = 16
    Top = 128
    Width = 657
    Height = 257
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 3
  end
end

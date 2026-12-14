object Form1: TForm1
  Left = 190
  Top = 120
  Width = 1000
  Height = 580
  Caption = 'Futbol chempionati - Futbolchilar (futbol_chempionati)'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 992
    Height = 48
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 42
      Height = 13
      Caption = 'Qidirish:'
    end
    object Label2: TLabel
      Left = 220
      Top = 16
      Width = 33
      Height = 13
      Caption = 'Ustun:'
    end
    object Label3: TLabel
      Left = 370
      Top = 16
      Width = 88
      Height = 13
      Caption = 'Narxi (min-max):'
    end
    object Label4: TLabel
      Left = 610
      Top = 16
      Width = 45
      Height = 13
      Caption = 'Saralash:'
    end
    object EditQidir: TEdit
      Left = 56
      Top = 12
      Width = 155
      Height = 21
      TabOrder = 0
    end
    object CmbUstun: TComboBox
      Left = 258
      Top = 12
      Width = 105
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
    end
    object EditMin: TEdit
      Left = 464
      Top = 12
      Width = 68
      Height = 21
      TabOrder = 2
    end
    object EditMax: TEdit
      Left = 536
      Top = 12
      Width = 68
      Height = 21
      TabOrder = 3
    end
    object CmbSaralash: TComboBox
      Left = 660
      Top = 12
      Width = 150
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 4
    end
    object BtnQidir: TButton
      Left = 818
      Top = 10
      Width = 78
      Height = 25
      Caption = 'Qidirish'
      Default = True
      TabOrder = 5
    end
    object BtnTozala: TButton
      Left = 902
      Top = 10
      Width = 78
      Height = 25
      Caption = 'Tozalash'
      TabOrder = 6
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 48
    Width = 992
    Height = 446
    Align = alClient
    DataSource = DataSource1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 494
    Width = 992
    Height = 30
    DataSource = DataSource1
    Align = alBottom
    ConfirmDelete = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 524
    Width = 992
    Height = 22
    Panels = <>
    SimplePanel = True
  end
  object ADOConnection1: TADOConnection
    ConnectionString =
      'Provider=MSDASQL.1;Persist Security Info=False;User ID=root;Data' +
      ' Source=futbol_dsn'
    LoginPrompt = False
    Left = 40
    Top = 96
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    CursorType = ctStatic
    LockType = ltOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM futbolchilar')
    Left = 80
    Top = 96
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 120
    Top = 96
  end
end

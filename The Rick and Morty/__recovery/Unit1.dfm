object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'The Rick and Morty'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 441
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 448
    ExplicitTop = 128
    ExplicitWidth = 185
    ExplicitHeight = 41
    object GridPanel1: TGridPanel
      Left = 1
      Top = 1
      Width = 622
      Height = 439
      Align = alClient
      ColumnCollection = <
        item
          Value = 100.000000000000000000
        end>
      ControlCollection = <
        item
          Column = 0
          Control = Panel2
          Row = 0
        end
        item
          Column = 0
          Control = Panel3
          Row = 1
        end>
      RowCollection = <
        item
          Value = 20.363703897083470000
        end
        item
          Value = 79.636296102916530000
        end>
      TabOrder = 0
      ExplicitLeft = 224
      ExplicitTop = 200
      ExplicitWidth = 185
      ExplicitHeight = 41
      object Panel2: TPanel
        Left = 1
        Top = 1
        Width = 620
        Height = 89
        Align = alClient
        Color = clMedGray
        ParentBackground = False
        TabOrder = 0
        ExplicitLeft = 2
        ExplicitTop = -3
        object Edit1: TEdit
          Left = 72
          Top = 32
          Width = 154
          Height = 24
          TabOrder = 0
        end
        object Button1: TButton
          Left = 232
          Top = 31
          Width = 75
          Height = 25
          Caption = 'pesquisar'
          TabOrder = 1
          OnClick = Button1Click
        end
      end
      object Panel3: TPanel
        Left = 1
        Top = 90
        Width = 620
        Height = 348
        Align = alClient
        TabOrder = 1
        ExplicitLeft = 17
        ExplicitTop = 46
        object GridPanel2: TGridPanel
          Left = 1
          Top = 1
          Width = 618
          Height = 346
          Align = alClient
          Color = clLime
          ColumnCollection = <
            item
              Value = 7.517997530128629000
            end
            item
              Value = 85.039122369987240000
            end
            item
              Value = 7.442880099884132000
            end>
          ControlCollection = <
            item
              Column = 1
              Control = Panel4
              Row = 0
            end>
          ParentBackground = False
          RowCollection = <
            item
              Value = 100.000000000000000000
            end>
          TabOrder = 0
          ExplicitLeft = -2
          ExplicitTop = 6
          object Panel4: TPanel
            Left = 47
            Top = 1
            Width = 524
            Height = 344
            Align = alClient
            TabOrder = 0
            Visible = False
            ExplicitLeft = 400
            ExplicitTop = 200
            ExplicitWidth = 185
            ExplicitHeight = 41
            object pnlname: TPanel
              Left = 1
              Top = 1
              Width = 522
              Height = 41
              Align = alTop
              BorderStyle = bsSingle
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Roboto Bk'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ExplicitLeft = 24
              ExplicitTop = -2
              ExplicitWidth = 473
            end
            object Panel5: TPanel
              Left = 1
              Top = 45
              Width = 522
              Height = 298
              Align = alBottom
              Color = clInactiveBorder
              ParentBackground = False
              TabOrder = 1
              ExplicitLeft = 0
              object pnlstatus: TPanel
                Left = 1
                Top = 1
                Width = 520
                Height = 41
                Align = alTop
                BorderStyle = bsSingle
                TabOrder = 0
              end
              object pnlespecie: TPanel
                Left = 1
                Top = 42
                Width = 520
                Height = 41
                Align = alTop
                BorderStyle = bsSingle
                TabOrder = 1
              end
              object Panel6: TPanel
                Left = 1
                Top = 83
                Width = 520
                Height = 214
                Align = alClient
                BorderStyle = bsSingle
                TabOrder = 2
                ExplicitHeight = 41
                object Image1: TImage
                  Left = 1
                  Top = 1
                  Width = 514
                  Height = 208
                  Align = alClient
                  Center = True
                  Proportional = True
                  ExplicitLeft = 8
                  ExplicitTop = -8
                  ExplicitWidth = 289
                  ExplicitHeight = 169
                end
              end
            end
          end
        end
      end
    end
  end
  object NetHTTPClient1: TNetHTTPClient
    UserAgent = 'Embarcadero URI Client/1.0'
    Left = 410
    Top = 34
  end
  object RESTClient1: TRESTClient
    Params = <>
    SynchronizedEvents = False
    Left = 330
    Top = 35
  end
  object RESTResponse1: TRESTResponse
    Left = 500
    Top = 75
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 210
    Top = 42
  end
end

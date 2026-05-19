object frmInsereCarro: TfrmInsereCarro
  Left = 0
  Top = 0
  Caption = 'Carro'
  ClientHeight = 89
  ClientWidth = 170
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object btnNovoCarro: TButton
    Left = 32
    Top = 30
    Width = 114
    Height = 32
    Caption = 'Adicionar Carro'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    WordWrap = True
    OnClick = btnNovoCarroClick
  end
end

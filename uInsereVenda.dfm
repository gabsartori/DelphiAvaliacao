object frmInsereVenda: TfrmInsereVenda
  Left = 0
  Top = 0
  Caption = 'Venda'
  ClientHeight = 94
  ClientWidth = 168
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object btnNovaVenda: TButton
    Left = 24
    Top = 32
    Width = 114
    Height = 32
    Caption = 'Adicionar Venda'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    WordWrap = True
    OnClick = btnNovaVendaClick
  end
end

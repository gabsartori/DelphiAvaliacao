object frmInsereCliente: TfrmInsereCliente
  Left = 0
  Top = 0
  Caption = 'frmInsereCliente'
  ClientHeight = 88
  ClientWidth = 167
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object btnNovoCliente: TButton
    Left = 32
    Top = 29
    Width = 97
    Height = 44
    Caption = 'Adicionar Cliente'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    WordWrap = True
    OnClick = btnNovoClienteClick
  end
end

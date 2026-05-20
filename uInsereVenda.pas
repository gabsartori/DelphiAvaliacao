unit uInsereVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmInsereVenda = class(TForm)
    btnNovaVenda: TButton;
    procedure btnNovaVendaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TNovaVenda = class
  private
    FCodVenda: Integer;
    FCodCarro: Integer;
    FCodCliente: Integer;
    FDtaVenda: String;
    FVlrVenda: Currency;
  public
    property CodVenda: Integer read FCodVenda write FCodVenda;
    property CodCarro: Integer read FCodCarro write FCodCarro;
    property CodCliente: Integer read FCodCliente write FCodCliente;
    property DtaVenda: String read FDtaVenda write FDtaVenda;
    property VlrVenda: Currency read FVlrVenda write FVlrVenda;
  end;

var
  frmInsereVenda: TfrmInsereVenda;

implementation

{$R *.dfm}

uses uPrincipal;

procedure TfrmInsereVenda.btnNovaVendaClick(Sender: TObject);
var
   NovaVenda: TNovaVenda;
   I: Integer;
begin
   for I := 1 to 5 do
   begin
      NovaVenda := TNovaVenda.Create;

      try
         NovaVenda.CodVenda := 100 + i;
         NovaVenda.CodCarro := i + 200;
         NovaVenda.CodCliente := 10 + i;
         NovaVenda.DtaVenda := DateToStr(Now);
         NovaVenda.VlrVenda := 5000.00 + i;

         frmPrincipal.InserirDadosBD('INSERT INTO ger_vendas (cod_venda, cod_carro, cod_cliente, dta_venda, vlr_venda) '+
                                     'VALUES ('+IntToStr(NovaVenda.CodVenda) + ', ' +
                                                IntToStr(NovaVenda.CodCarro) + ', ' +
                                                IntToStr(NovaVenda.CodCliente) + ', ' +
                                                QuotedStr(NovaVenda.DtaVenda) + ', ' +
                                                FormatFloat('0.00', NovaVenda.VlrVenda).Replace(',', '.') + ')'
                                    );
      finally
         frmPrincipal.ExecutarSql('SELECT cod_venda, dta_venda, vlr_venda '+ #13 +
                                  'FROM ger_vendas '+ #13 +
                                  'WHERE cod_carro = '+IntToStr(NovaVenda.CodCarro)+ #13 +
                                  'AND cod_cliente = '+IntToStr(NovaVenda.CodCliente),
                                  'Resultado Consulta: '+IntToStr(NovaVenda.CodVenda)+', '+
                                                                  NovaVenda.DtaVenda+', '+
                                                                  FormatFloat('0.00', NovaVenda.VlrVenda)
                                  );

         NovaVenda.Free;
      end;
   end;

   ShowMessage('Todas as 5 vendas foram inseridas!');
end;

end.

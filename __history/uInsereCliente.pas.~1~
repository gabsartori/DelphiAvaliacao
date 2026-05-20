unit uInsereCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmInsereCliente = class(TForm)
    btnNovoCliente: TButton;
    procedure btnNovoClienteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TNovoCliente = class
  private
    FCodCliente: Integer;
    FNumCPF: String;
    FDesCliente: String;
  public
    property CodCliente: Integer read FCodCliente write FCodCliente;
    property NumCPF: String read FNumCPF write FNumCPF;
    property DesCliente: String read FDesCliente write FDesCliente;
  end;
var
  frmInsereCliente: TfrmInsereCliente;

implementation

{$R *.dfm}

uses uPrincipal;

procedure TfrmInsereCliente.btnNovoClienteClick(Sender: TObject);
var
   NovoCliente: TNovoCliente;
   I: Integer;
begin
   for I := 1 to 5 do
   begin
      NovoCliente := TNovoCliente.Create;

      try
         NovoCliente.CodCliente := 10 + i;
         NovoCliente.NumCPF := '0' + IntToStr(123456789 + i);
         NovoCliente.DesCliente := 'Cliente ' + IntToStr(i);

         frmPrincipal.InserirDadosBD('INSERT INTO ger_clientes (cod_cliente, num_cpf, des_cliente)'+
                                     ' VALUES ('+IntToStr(NovoCliente.CodCliente)+', '+
                                                QuotedStr(NovoCliente.NumCPF)+', '+
                                                QuotedStr(NovoCliente.DesCliente)+')'
                                     );
      finally
         frmPrincipal.ExecutarSql('SELECT des_cliente '+ #13 +
                                  'FROM ger_clientes '+ #13 +
                                  'WHERE cod_cliente = '+IntToStr(NovoCliente.CodCliente)+ #13 +
                                  'AND num_cpf = '+QuotedStr(NovoCliente.NumCPF),
                                  'Resultado Consulta: '+NovoCliente.DesCliente
                                  );

         NovoCliente.Free;
      end;
   end;

   ShowMessage('Todos os 5 clientes foram inseridos!');
end;

end.

unit uInsereCarro;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmInsereCarro = class(TForm)
    btnNovoCarro: TButton;
    procedure btnNovoCarroClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  TNovoCarro = class
  private
    FCodCarro: Integer;
    FDesCarro: String;
    FAnoLancamento: String;
  public
    property CodCarro: Integer read FCodCarro write FCodCarro;
    property DesCarro: String read FDesCarro write FDesCarro;
    property AnoLancamento: String read FAnoLancamento write FAnoLancamento;
  end;

var
  frmInsereCarro: TfrmInsereCarro;

implementation

{$R *.dfm}

uses uPrincipal;

procedure TfrmInsereCarro.btnNovoCarroClick(Sender: TObject);
var
   NovoCarro: TNovoCarro;
   I: Integer;
begin
   for I := 1 to 5 do
   begin
      NovoCarro := TNovoCarro.Create;

      try
         NovoCarro.CodCarro := i + 200;
         NovoCarro.DesCarro := 'Novo Modelo ' + IntToStr(i);
         NovoCarro.AnoLancamento := '202' + IntToStr(i);

         frmPrincipal.InserirDadosBD('INSERT INTO ger_carros (cod_carro, des_carro, ano_lancamento)'+
                                     ' VALUES ('+IntToStr(NovoCarro.CodCarro)+', '+
                                                QuotedStr(NovoCarro.DesCarro)+', '+
                                                QuotedStr(NovoCarro.AnoLancamento)+')'
                                     );
      finally
         frmPrincipal.ExecutarSql('SELECT des_carro '+ #13 +
                                  'FROM ger_carros '+ #13 +
                                  'WHERE cod_carro = '+IntToStr(NovoCarro.CodCarro)+ #13 +
                                  'AND ano_lancamento = '+QuotedStr(NovoCarro.AnoLancamento),
                                  'Resultado Consulta: '+NovoCarro.DesCarro
                                  );

         NovoCarro.Free;
      end;
   end;

   ShowMessage('Todos os 5 carros foram inseridos!');
end;

end.

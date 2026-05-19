unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TfrmPrincipal = class(TForm)
    btnVenda: TButton;
    btnCarro: TButton;
    btnCliente: TButton;
    procedure btnClienteClick(Sender: TObject);
    procedure btnCarroClick(Sender: TObject);
    procedure btnVendaClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure InserirDadosBD(SQL: string);
    procedure ExecutarSql(SQL, Resultado: string);
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

uses uInsereCarro, uInsereCliente, uInsereVenda;

procedure TfrmPrincipal.btnCarroClick(Sender: TObject);
begin
   frmInsereCarro := TfrmInsereCarro.Create(Self);

   try
      frmInsereCarro.ShowModal;
   finally
      FreeAndNil(frmInsereCarro);
   end;
end;

procedure TfrmPrincipal.btnClienteClick(Sender: TObject);
begin
   frmInsereCliente := TfrmInsereCliente.Create(Self);

   try
      frmInsereCliente.ShowModal;
   finally
      FreeAndNil(frmInsereCliente);
   end;
end;

procedure TfrmPrincipal.btnVendaClick(Sender: TObject);
begin
   frmInsereVenda := TfrmInsereVenda.Create(Self);

   try
      frmInsereVenda.ShowModal;
   finally
      FreeAndNil(frmInsereVenda);
   end;
end;

procedure TfrmPrincipal.ExecutarSql(SQL, Resultado: string);
begin
   try
      ShowMessage(SQL + #13 + Resultado);
   except
      ShowMessage('Não foi possível buscar o registro!');
   end;
end;

procedure TfrmPrincipal.InserirDadosBD(SQL: string);
begin
   try
      ShowMessage(SQL);
   except
      ShowMessage('Não foi possível inserir o registro!');
   end;
end;

end.

program pAvaliacao;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {frmPrincipal},
  uInsereCarro in 'uInsereCarro.pas' {frmInsereCarro},
  uInsereVenda in 'uInsereVenda.pas' {frmInsereVenda},
  uInsereCliente in 'uInsereCliente.pas' {frmInsereCliente};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TfrmInsereCliente, frmInsereCliente);
  Application.CreateForm(TfrmInsereCarro, frmInsereCarro);
  Application.CreateForm(TfrmInsereVenda, frmInsereVenda);
  Application.Run;
end.

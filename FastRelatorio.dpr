program FastRelatorio;

uses
  Vcl.Forms,
  unitPrincipal in 'codigo\unitPrincipal.pas' {formPrincipal},
  unitDM in 'codigo\unitDM.pas' {dm: TDataModule},
  unitEditarRelatorio in 'codigo\unitEditarRelatorio.pas' {formEditarRelatorio},
  unitAbrirRelatorio in 'codigo\unitAbrirRelatorio.pas' {formAbrirRelatorio},
  unitNovoRelatorio in 'codigo\unitNovoRelatorio.pas' {formNovoRelatorio},
  unitClassRel in 'codigo\unitClassRel.pas',
  unitImagem in 'codigo\unitImagem.pas' {formImagem},
  unitProcVariaveis in 'codigo\unitProcVariaveis.pas' {formProcVariaveis},
  unitProcVariaveisRel in 'codigo\unitProcVariaveisRel.pas' {formProcVariaveisRel},
  unitProcvariaveisRelNovo in 'codigo\unitProcvariaveisRelNovo.pas' {formProcVariaveisRelNovo},
  unitSobre in 'codigo\unitSobre.pas' {formSobre},
  unitExportacao in 'codigo\unitExportacao.pas' {formExportacao},
  unitImportacao in 'codigo\unitImportacao.pas' {formProcImportar},
  unitConfiguracao in 'codigo\unitConfiguracao.pas' {formConfiguracao},
  unitTipoRelatorio in 'codigo\unitTipoRelatorio.pas' {formTipoRelatorio},
  unitConexao in 'codigo\unitConexao.pas' {formProcConexao},
  unitLogin in 'codigo\unitLogin.pas' {formLogin},
  unitTabelas in 'codigo\unitTabelas.pas' {formTabelas},
  unitClassDDL in 'codigo\unitClassDDL.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Fast Relatórios';
  Application.CreateForm(Tdm, dm);
  Application.CreateForm(TformPrincipal, formPrincipal);
  //  Application.CreateForm(TformLogin, formLogin);
  Application.Run;
end.

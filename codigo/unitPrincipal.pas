unit unitPrincipal;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, Generics.Collections,
  dxBar, cxGraphics, dxRibbon, dxRibbonForm,  cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  dxRibbonSkins, dxRibbonCustomizationForm, cxContainer, cxEdit, cxTextEdit, frxDesgn, frxclass,
  dxSkinsForm, cxBarEditItem, cxClasses, dxStatusBar, dxRibbonStatusBar,
  cxLabel, dxGallery, dxGalleryControl, dxRibbonBackstageViewGalleryControl,
  dxRibbonBackstageView, unitEditarRelatorio, dxSkinsCore,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxRibbonGallery, System.Actions, Vcl.ActnList, Vcl.StdActns, Vcl.Menus,
  frxDACComponents, frxUniDACComponents;

const Titulo='Fast Relatórios';

type
  TformPrincipal = class(TdxRibbonForm)
    dxBarManager1: TdxBarManager;
    dxRibbon1: TdxRibbon;
    dxRibbon1Tab1: TdxRibbonTab;
    dxRibbonBackstageView1: TdxRibbonBackstageView;
    dxRibbonBackstageViewTabSheet1: TdxRibbonBackstageViewTabSheet;
    status: TdxRibbonStatusBar;
    dxRibbonBackstageViewGalleryControl1: TdxRibbonBackstageViewGalleryControl;
    cxLabel1: TcxLabel;
    dxRibbonBackstageViewGalleryControl1Group1: TdxRibbonBackstageViewGalleryGroup;
    dxSkinController1: TdxSkinController;
    dxRibbonBackstageViewGalleryControl1Group1Item1: TdxRibbonBackstageViewGalleryItem;
    barra_relatorios: TdxBar;
    btnAbrir: TdxBarLargeButton;
    barra_sair: TdxBar;
    btnSair: TdxBarLargeButton;
    dxRibbonGalleryItem1: TdxRibbonGalleryItem;
    btnNovo: TdxBarLargeButton;
    barra_galeria: TdxBar;
    btnImagem: TdxBarLargeButton;
    barra_info: TdxBar;
    btnSobre: TdxBarLargeButton;
    btnFechar: TdxBarLargeButton;
    barra_ferramentas: TdxBar;
    btnExportar: TdxBarLargeButton;
    btnImportar: TdxBarLargeButton;
    dxBarManager1Bar1: TdxBar;
    btnCategorias: TdxBarLargeButton;
    btnConectar: TdxBarLargeButton;
    dxBarManager1Bar2: TdxBar;
    btnDesconectar: TdxBarLargeButton;
    frxUniDACComponents1: TfrxUniDACComponents;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAbrirClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnImagemClick(Sender: TObject);
    procedure btnSobreClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure dxBarLargeButton9Click(Sender: TObject);
    procedure btnCategoriasClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure btnDesconectarClick(Sender: TObject);
  private
    f: TformEditarRelatorio;
    FListaForm : TList<TformEditarRelatorio>;
  public
    procedure Novo(Nome: string; Sql:string; Formato: string; Rel: TfrxReport; Guid: string; Categoria: string);
    procedure Editar(Nome: string; guid: string);
    procedure LimparListaForm;
    procedure ModoConectado;
    procedure ModoDesconectado;
  end;

var
  formPrincipal: TformPrincipal;

implementation

{$R *.dfm}

uses unitAbrirRelatorio, unitNovoRelatorio, unitImagem, unitSobre,
  unitExportacao, unitImportacao, unitConfiguracao, unitTipoRelatorio,
  unitConexao, unitDM;



{ TForm1 }

procedure TformPrincipal.FormCreate(Sender: TObject);
begin
  DisableAero := True;
  FListaForm  := TList<TformEditarRelatorio>.Create;
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + '\tmp\') then
    CreateDir(ExtractFilePath(Application.ExeName) + '\tmp\');


end;

procedure TformPrincipal.FormPaint(Sender: TObject);
begin
  if (self.MDIChildCount = 0) then btnFechar.Enabled := false;
end;

procedure TformPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
var
  f: TformEditarRelatorio;
begin
  LimparListaForm;
end;


procedure TformPrincipal.btnFecharClick(Sender: TObject);
var
  f: TForm;
begin
  if (Self.MDIChildCount > 0 ) then
    begin
      f := Self.ActiveMDIChild;
      if f is TformEditarRelatorio then
        begin
          (f as TformEditarRelatorio).Close;
        end;
    end;
end;

procedure TformPrincipal.btnImportarClick(Sender: TObject);
begin
  Application.CreateForm(TformProcImportar, formProcImportar);
  formProcImportar.ShowModal;
end;

procedure TformPrincipal.btnNovoClick(Sender: TObject);
begin
  Application.CreateForm(TformNovoRelatorio, formNovoRelatorio);
  formNovoRelatorio.ShowModal;
end;

procedure TformPrincipal.Novo(Nome, Sql, Formato: string; Rel: TfrxReport; Guid: string; Categoria: string);
begin
  f := TformEditarRelatorio.Create(Self);
  Application.ProcessMessages;
  FListaForm.Add(f);
  f.Show;
  f.Novo(Nome, sql, formato, Rel, Guid, Categoria);
  btnFechar.Enabled := true;
  self.Caption := Titulo + ' - ' + Nome;
end;

procedure TformPrincipal.LimparListaForm;
var
  x:integer;
  f: TformEditarRelatorio;
begin
  try
//    for x := 0 to FListaForm.Count-1 do FListaForm[x].Close;

    for x := 0 to Self.MDIChildCount-1 do
      begin
        if self.MDIChildren[x] is TformEditarRelatorio then
          begin
            (self.MDIChildren[x] as TformEditarRelatorio).Close;
          end;
      end;

  except on e:exception do
    begin
      //ShowMessage(e.Message);
    end;
  end;
end;


procedure TformPrincipal.ModoConectado;
begin
  btnConectar.Enabled    := false;
  btnDesconectar.Enabled := true;
  btnCategorias.Enabled  := true;
  btnNovo.Enabled        := true;
  btnAbrir.Enabled       := True;
  btnImagem.Enabled      := true;
  btnExportar.Enabled    := true;
  btnImportar.Enabled    := true;
end;

procedure TformPrincipal.ModoDesconectado;
begin
  btnConectar.Enabled    := true;
  btnDesconectar.Enabled := false;
  btnCategorias.Enabled  := false;
  btnNovo.Enabled        := false;
  btnAbrir.Enabled       := false;
  btnImagem.Enabled      := false;
  btnExportar.Enabled    := false;
  btnImportar.Enabled    := false;
end;

procedure TformPrincipal.btnSairClick(Sender: TObject);
begin
  close;
end;

procedure TformPrincipal.btnImagemClick(Sender: TObject);
begin
  if formImagem = nil then
    begin
      Application.CreateForm(TformImagem, formImagem);
    end
  else
    begin
      formImagem.BringToFront;
    end;

end;

procedure TformPrincipal.btnSobreClick(Sender: TObject);
begin
  Application.CreateForm(TformSobre, formSobre);
  formSobre.show;
end;

procedure TformPrincipal.btnConectarClick(Sender: TObject);
begin
  Application.CreateForm(TformProcConexao, formProcConexao);
  formProcConexao.ShowModal;
end;

procedure TformPrincipal.btnDesconectarClick(Sender: TObject);
var
  I: Integer;
begin
  dm.cnn.Close;
  status.Panels[3].Text := '';
  status.Panels[5].Text := '';
  status.Panels[7].Text := '';
  for I:=0 to self.MDIChildCount-1 do
    begin
      self.MDIChildren[i].Close;
    end;
  ModoDesconectado;
end;

procedure TformPrincipal.btnExportarClick(Sender: TObject);
begin
  Application.CreateForm(TformExportacao, formExportacao);
  formExportacao.ShowModal;
end;

procedure TformPrincipal.btnCategoriasClick(Sender: TObject);
begin
  Application.CreateForm(TformTipoRelatorio, formTipoRelatorio);
  formTipoRelatorio.ShowModal;
end;

procedure TformPrincipal.dxBarLargeButton9Click(Sender: TObject);
begin
//  Application.CreateForm(TformConfiguracao, formConfiguracao);
//  formConfiguracao.ShowModal;
end;

procedure TformPrincipal.btnAbrirClick(Sender: TObject);
begin
  Application.CreateForm(TformAbrirRelatorio, formAbrirRelatorio);
  formAbrirRelatorio.ShowModal;
  btnFechar.Enabled := true;
end;

procedure TformPrincipal.Editar(Nome: string; guid: string);
var
  f: TformEditarRelatorio;
begin
  Application.CreateForm(TformEditarRelatorio, f);
  Application.ProcessMessages;
  f.Show;
  f.Caption := Nome;
  f.Abrir(guid);
  FListaForm.Add(f);
end;


end.

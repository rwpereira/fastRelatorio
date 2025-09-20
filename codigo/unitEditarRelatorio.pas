unit unitEditarRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Math,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls, Data.DB, Vcl.Menus, Clipbrd,

  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,  dxSkinsCore,
  dxSkinOffice2007Blue, dxSkinOffice2010Blue, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxButtons,
  cxControls, cxContainer, cxEdit, dxGDIPlusClasses, cxImage, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, System.ImageList, Vcl.ImgList, Vcl.ToolWin,
  Vcl.Tabs, Vcl.DockTabSet, frxExportBaseDialog,
  AdvMenus, AdvMenuStylers, cxImageList,

  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,

  frxDesgn, frxClass, StrUtils, frxPreview, frxChart, frxGZip, frxDCtrl, frxDMPExport, frxGradient, frxChBox, frxZipCode,
  frxFDComponents, frxMap, frxTableObject, frxGaugeView, frxCross,  frxRich, frxOLE, frxBarcode, frxCellularTextObject,

  frxExportCSV, frxExportText, frxExportXML, frxExportHTML, frxExportPDF, frxExportXLS, frxExportRTF,
  frxExportImage, frxExportDBF, FireDAC.Stan.StorageBin, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

const FFator = 37.7953;


type
  TformEditarRelatorio = class(TForm)
    pg: TPageControl;
    tabEdicao: TTabSheet;
    tabVisualizacao: TTabSheet;
    frxPreview1: TfrxPreview;
    frxReport1: TfrxReport;
    frxDesigner1: TfrxDesigner;
    FD: TfrxFDComponents;
    Panel1: TPanel;
    Code: TfrxBarCodeObject;
    OLE: TfrxOLEObject;
    Rich: TfrxRichObject;
    Cross: TfrxCrossObject;
    Gauge: TfrxGaugeObject;
    Tab: TfrxReportTableObject;
    map: TfrxMapObject;
    Cell: TfrxReportCellularTextObject;
    Zip: TfrxZipCodeObject;
    Check: TfrxCheckBoxObject;
    gradient: TfrxGradientObject;
    Matrix: TfrxDotMatrixExport;
    dialogs: TfrxDialogControls;
    chart: TfrxChartObject;
    Panel2: TPanel;
    btnRegua: TcxImage;
    btnOpcoesDesigner: TcxImage;
    btnVariaveis: TcxImage;
    btnOpcoesRel: TcxImage;
    btnPadrao: TcxImage;
    btnBarraTexto: TcxImage;
    btnBarraBorda: TcxImage;
    btnBarraAlinhamento: TcxImage;
    btnInspetorObjeto: TcxImage;
    btnArvoreDados: TcxImage;
    btnArvoreRelatorio: TcxImage;
    btnSair: TcxImage;
    pdf: TfrxPDFExport;
    excel: TfrxXLSExport;
    popExportar: TAdvPopupMenu;
    ExportarparaPDF1: TMenuItem;
    stilo: TAdvMenuOfficeStyler;
    ExportarparaExcel1: TMenuItem;
    html: TfrxHTMLExport;
    btnExportarHTML: TMenuItem;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnImprimir: TToolButton;
    img: TcxImageList;
    btnSep01: TToolButton;
    btnDiminuirZoom: TToolButton;
    cboZoom: TcxComboBox;
    btnAumentarZoom: TToolButton;
    ToolButton2: TToolButton;
    btnZoomPadrao: TToolButton;
    btnLarguraPagina: TToolButton;
    btnPaginaInteira: TToolButton;
    ToolButton3: TToolButton;
    btnMiniatura: TToolButton;
    ToolButton5: TToolButton;
    btnProcurar: TToolButton;
    ToolButton4: TToolButton;
    btnPrimeiraPagina: TToolButton;
    btnPaginaAnterior: TToolButton;
    dbePaginas: TcxTextEdit;
    btnProximaPagina: TToolButton;
    btnUltimaPagina: TToolButton;
    ToolButton6: TToolButton;
    btnsair2: TToolButton;
    rtf: TfrxRTFExport;
    btnExportarWord: TMenuItem;
    CSV: TfrxCSVExport;
    btnExportarCSV: TMenuItem;
    txt: TfrxSimpleTextExport;
    btnExportarTXT: TMenuItem;
    xml: TfrxXMLExport;
    btnExportarXML: TMenuItem;
    jpg: TfrxJPEGExport;
    btnExportarJPG: TMenuItem;
    cboFormato: TcxComboBox;
    dbf: TfrxDBFExport;
    ExportarparaDBF1: TMenuItem;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    dbeguid: TcxTextEdit;
    Label1: TLabel;
    cxImage1: TcxImage;
    qryExporta: TFDQuery;
    FDStanStorageBinLink1: TFDStanStorageBinLink;
    qryAbrir: TFDQuery;
    qryCategoria: TFDQuery;
    dsCategoria: TDataSource;
    dbeCategoria: TcxLookupComboBox;
    Label2: TLabel;

    procedure pgChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    function frxDesigner1SaveReport(Report: TfrxReport;  SaveAs: Boolean): Boolean;
    procedure imgImprimirClick(Sender: TObject);
    procedure btnDiminuirZoomClick(Sender: TObject);
    procedure cboZoomPropertiesEditValueChanged(Sender: TObject);
    procedure btnReguaClick(Sender: TObject);
    procedure btnOpcoesDesignerClick(Sender: TObject);
    procedure btnVariaveisClick(Sender: TObject);
    procedure btnOpcoesRelClick(Sender: TObject);
    procedure btnPadraoClick(Sender: TObject);
    procedure btnBarraTextoClick(Sender: TObject);
    procedure btnBarraBordaClick(Sender: TObject);
    procedure btnBarraAlinhamentoClick(Sender: TObject);
    procedure btnInspetorObjetoClick(Sender: TObject);
    procedure btnArvoreDadosClick(Sender: TObject);
    procedure btnArvoreRelatorioClick(Sender: TObject);
    procedure btnExportarPDFClick(Sender: TObject);
    procedure btnExportarExcelClick(Sender: TObject);
    procedure btnExportarHTMLClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnAumentarZoomClick(Sender: TObject);
    procedure btnZoomPadraoClick(Sender: TObject);
    procedure btnLarguraPaginaClick(Sender: TObject);
    procedure btnPaginaInteiraClick(Sender: TObject);
    procedure btnMiniaturaClick(Sender: TObject);
    procedure btnProcurarClick(Sender: TObject);
    procedure btnPrimeiraPaginaClick(Sender: TObject);
    procedure btnPaginaAnteriorClick(Sender: TObject);
    procedure btnProximaPaginaClick(Sender: TObject);
    procedure btnUltimaPaginaClick(Sender: TObject);
    procedure frxReport1Progress(Sender: TfrxReport; ProgressType: TfrxProgressType; Progress: Integer);
    procedure frxPreview1PageChanged(Sender: TfrxPreview; PageNo: Integer);
    procedure btnExportarWordClick(Sender: TObject);
    procedure btnExportarCSVClick(Sender: TObject);
    procedure btnExportarTXTClick(Sender: TObject);
    procedure btnExportarXMLClick(Sender: TObject);
    procedure btnExportarJPGClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure ExportarparaDBF1Click(Sender: TObject);
    procedure btnsair2Click(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure cxImage1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    d: TfrxDesignerForm;
    FZebra_cor_par: TColor;
    FZebra_cor_impar: TColor;
    FCor_cabecalho : TColor;
    FCorHeader: TColor;
    FCorRodape: TColor;
    FCorTextoCor: TColor;
    FTextoFonte: integer;
    FTempoMaximo: TTime;
    FAvisoTamanho: integer;
    FTemZebra : boolean;
    FRelAntesPreview: TfrxReport;

    Function CriarMemo(Pai: TFrxComponent; Superior: double; Esquerda: double; Tamanho: double; Altura: double; TamanhoFonte: integer; Negrito: boolean; Coluna: string; Concatena: string): TfrxMemoView;
    procedure CriarImagem(Pai: TFrxComponent; Superior: double; Esquerda: double; Tamanho: double; Altura: double; Coluna: string);
    procedure CriarLinha(Pai: TFrxComponent; Superior: double; Esquerda: double; Tamanho: double; Altura: double);
    procedure CriarSysMemo(Pai: TFrxComponent; Superior: double; Esquerda: double; Tamanho: double; Altura: double; TamanhoFonte: integer; Negrito: boolean; Conteudo: string);



    procedure AbrirConsultaCab;
    procedure PrepararFigura(comp: TComponent);
    procedure PrepararMaster(comp: TComponent);
    procedure PrepararMemo(comp: TComponent);
    procedure PrepararRodape(comp: TComponent);
    procedure PrepararCabecalho(comp: TComponent);
    procedure PrepararLinha(comp: TComponent);
    procedure CriaDadosCabecalho(pag: TfrxPageHeader);

    procedure ImportaFigura(imagem: TfrxPictureView);
    function Cor(CorEmHexa: string) : TColor;
  public
    RelNovo: Boolean;
    RelNome: string;
    FGuid: string;
    procedure Abrir(guid_rel: string);
    procedure Novo(Nome: string; sql: string; formato: string; Rel: TfrxReport; Guid: string; Categoria: string);
    procedure AtualizaZoom;
    procedure IncluirValorVariavel(nome: string; valor: variant);
  end;

var
  formEditarRelatorio: TformEditarRelatorio;

implementation

{$R *.dfm}

uses frxRes, unitDM, unitProcVariaveis, unitProcVariaveisRel;

{$REGION 'Botões'}


{$ENDREGION}

{$REGION 'Abrir'}
procedure TformEditarRelatorio.Abrir(guid_rel: string);
var
  qry: TFDQuery;
  ms: TStream;
  st: TStringStream; lst: TStringList;
begin
  try
    pg.ActivePage := tabEdicao;
    FGuid := guid_rel;
    dbeguid.Text := FGuid;
    RelNovo := false;
    qry :=TFDQuery.Create(nil);
    qry.Connection := dm.cnn;
    qry.SQL.Text := 'select relatorio, tipo_padrao, nome, i_fs_relatorio_categoria from ' + dm.schema + 'fs_relatorio where i_fs_relatorio = ' + QuotedStr(guid_rel);
    qry.Open;
    if qry.RecordCount > 0 then
      begin

        cboFormato.ItemIndex := cboFormato.Properties.Items.IndexOf(qry.Fields[1].AsString);
        lst := TStringList.Create;
        lst.Text := qry.Fields[0].AsString;
        lst.SaveToFile(ExtractFilePath(Application.ExeName) + '\rel.tmp');

//        ShowMessage(qry.Fields[0].AsString);

        dbeCategoria.EditValue := qry.Fields[3].AsString;
        Application.ProcessMessages;
//        ms := qry.CreateBlobStream(qry.Fields[0], bmRead);

        frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName) + '\rel.tmp');
//        frxReport1.LoadFromStream(ms);
        frxReport1.FileName := qry.Fields[2].AsString;
        frxReport1.EngineOptions.DestroyForms := False;
        frxReport1.Preview := frxPreview1;

        frxReport1.DesignReportInPanel(tabEdicao);
        frxReport1.Designer.ShowHint := true;
        ms.Free;
      end;

    qry.Close;
    FreeAndNil(qry);
  except on e:Exception do
    begin
      MessageDlg('Erro: ' + e.Message, mtError, [mbOK], 0);
      exit;
    end;
  end;
end;
{$ENDREGION}

{$REGION 'Gravar'}
function TformEditarRelatorio.frxDesigner1SaveReport(Report: TfrxReport;  SaveAs: Boolean): Boolean;
var
  qry: TFDQuery; guid: TGUID; MS:TMemoryStream;
begin
  try
    MS := TMemoryStream.Create;
    frxReport1.SaveToStream(ms);
    qry := TFDQuery.Create(nil);
    qry.Connection := dm.cnn;

    if RelNovo then
      begin
        qry.SQL.Text := 'insert into ' + dm.schema + 'fs_relatorio(i_fs_relatorio, nome, relatorio, tipo_padrao, i_fs_relatorio_categoria) values (:i_fs_relatorio, :nome, :relatorio, :tipo_padrao, :i_fs_relatorio_categoria)';
        qry.Params[0].Value := FGuid;
        qry.Params[1].Value := RelNome;
        qry.Params[2].LoadFromStream(MS, ftMemo);
        qry.Params[3].Value := cboFormato.Text;
        qry.Params[4].Value := dbeCategoria.EditValue;
        qry.ExecSQL;
        dm.AtualizaQtdRelatorio;
        RelNovo := false;
      end
    else
      begin
        qry.SQL.Text := 'update ' + dm.schema + 'fs_relatorio set relatorio = :relatorio, tipo_padrao = :tipo_padrao, i_fs_relatorio_categoria = :i_fs_relatorio_categoria where i_fs_relatorio = :i_fs_relatorio';
        qry.Params[0].LoadFromStream(ms, ftMemo);
        qry.Params[1].Value := cboFormato.Text;
        qry.Params[2].Value := dbeCategoria.EditValue;
        qry.Params[3].Value := FGuid;
        qry.ExecSQL;
      end;
    Result := true;
    FreeAndNil(qry);
    ms.Free;

  except on e:exception do
    begin
      MessageDlg('Erro: ' + e.Message,mtError, [mbOK],0);
      Result := false;
      exit;
    end;
  end;
end;




procedure TformEditarRelatorio.frxPreview1PageChanged(Sender: TfrxPreview;  PageNo: Integer);
begin
  dbePaginas.Text := frxPreview1.PageNo.ToString;
end;

procedure TformEditarRelatorio.frxReport1Progress(Sender: TfrxReport;
  ProgressType: TfrxProgressType; Progress: Integer);
begin
end;

{$ENDREGION}

{$REGION 'Visualizacao'}
procedure TformEditarRelatorio.imgImprimirClick(Sender: TObject);
begin
  frxPreview1.Print;
end;

procedure TformEditarRelatorio.ImportaFigura(imagem: TfrxPictureView);
var
  qry : TFDQuery;
  StMem: TMemoryStream;
begin
  try
    qry := TFDQuery.Create(nil);
    qry.Connection :=  dm.cnn;
    qry.SQL.Text := 'select imagem from ' + dm.schema + 'fs_relatorio_imagem where nome = ' + QuotedStr(imagem.TagStr);
    qry.Open;
    if qry.RecordCount > 0 then
      begin
        if not (TBlobField(qry.Fields[0]).IsNull) then
          begin
            Imagem.Picture.Assign(nil);
            stMem := TMemoryStream.Create;
            TBlobField(qry.Fields[0]).SaveToStream(StMem);
            StMem.Position := 0;
            imagem.Picture.LoadFromStream(StMem);
            StMem.Free;
            end;
     end;
    qry.Close;
    FreeAndNil(qry);

    except on e:exception do
      begin
        MessageDlg('Erro tentando importar figuras:' + e.Message, mtError, [mbOK], 0);
        exit;
      end;
  end;

end;

procedure TformEditarRelatorio.IncluirValorVariavel(nome: string; valor: variant);
begin
  frxReport1.Variables[nome] := QuotedStr(VarToStr(valor));
end;

procedure TformEditarRelatorio.AbrirConsultaCab;
var
  qry : TFDQuery; texto_tam_fonte, aviso_tamanho: integer;
  master_cor_par, master_cor_impar, cor_cabecalho, cor_header, cor_rodape, texto_cor_fonte: string;
  tempo_maximo: TDateTime;
begin
  qry := TFDQuery.Create(nil);
  with qry do
    begin
      Connection := dm.cnn;
      SQL.Text := 'select i_fs_relatorio_config, tempo_maximo, aviso_tamanho, master_cor_par,' +
                  '       master_cor_impar, cor_cabecalho, cor_header, cor_rodape, texto_tam_fonte,' +
                  '       texto_cor_fonte from ' + dm.schema + 'fs_relatorio_config  ';
      Open;

      if Fields[1].IsNull then tempo_maximo     := StrToDateTime('00:10:00') else tempo_maximo   := Fields[1].AsDateTime;
      if Fields[2].IsNull then aviso_tamanho    := 10000     else aviso_tamanho    := Fields[2].AsInteger;
      if Fields[3].IsNull then master_cor_par   := '#f0f0f0' else master_cor_par   := Fields[3].AsString;
      if Fields[4].IsNull then master_cor_impar := '#FFFFFF' else master_cor_impar := Fields[4].AsString;
      if Fields[5].IsNull then cor_cabecalho    := '#f0f0f0' else cor_cabecalho    := Fields[5].AsString;
      if Fields[6].IsNull then cor_header       := '#f0f0f0' else cor_header       := Fields[6].AsString;
      if Fields[7].IsNull then cor_rodape       := '#f0f0f0' else cor_rodape       := Fields[7].AsString;
      if Fields[8].IsNull then texto_tam_fonte  := 8         else texto_tam_fonte  := Fields[8].AsInteger;
      if Fields[9].IsNull then texto_cor_fonte  := '#000000' else texto_cor_fonte  := Fields[9].AsString;

      FTempoMaximo     := tempo_maximo;
      FAvisoTamanho    := aviso_tamanho;

      FZebra_cor_par   := Cor(master_cor_par);
      FZebra_cor_impar := Cor(master_cor_impar);
      FCor_cabecalho   := Cor(cor_cabecalho);
      FCorHeader       := Cor(cor_header);
      FCorRodape       := Cor(cor_rodape);
      FCorTextoCor     := Cor(texto_cor_fonte);
      FTextoFonte      := texto_tam_fonte;

      Close;
    end;
  FreeAndNil(qry);
end;

procedure TformEditarRelatorio.AtualizaZoom;
begin
  cboZoom.Text := intTostr (floor(frxPreview1.Zoom * 100)) + '%';
end;

procedure TformEditarRelatorio.btnArvoreRelatorioClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.ReportTree.Showing then d.ReportTree.Hide else d.ReportTree.Show;
end;

procedure TformEditarRelatorio.btnAumentarZoomClick(Sender: TObject);
begin
  frxPreview1.Zoom := frxPreview1.Zoom + 0.1;
  AtualizaZoom;
end;

procedure TformEditarRelatorio.btnBarraAlinhamentoClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.AlignTB.Showing then d.AlignTB.Hide else d.AlignTB.Show;
end;

procedure TformEditarRelatorio.btnBarraBordaClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.FrameTB.Showing then d.FrameTB.Hide else d.FrameTB.Show;
end;

procedure TformEditarRelatorio.btnBarraTextoClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.TextTB.Showing then d.TextTB.Hide else d.TextTB.Show;
end;

procedure TformEditarRelatorio.btnDiminuirZoomClick(Sender: TObject);
begin
  frxPreview1.Zoom := frxPreview1.Zoom - 0.1;
  AtualizaZoom;
end;

procedure TformEditarRelatorio.btnExportarCSVClick(Sender: TObject);
begin
  frxPreview1.Export(csv);
end;

procedure TformEditarRelatorio.btnExportarExcelClick(Sender: TObject);
begin
  frxPreview1.Export(excel);
end;

procedure TformEditarRelatorio.btnExportarHTMLClick(Sender: TObject);
begin
 frxReport1.Export(html);
end;

procedure TformEditarRelatorio.btnExportarJPGClick(Sender: TObject);
begin
 frxPreview1.Export(jpg);
end;

procedure TformEditarRelatorio.btnExportarPDFClick(Sender: TObject);
begin
  frxPreview1.Export(pdf);
end;

procedure TformEditarRelatorio.btnExportarTXTClick(Sender: TObject);
begin
 frxPreview1.Export(txt);
end;

procedure TformEditarRelatorio.btnExportarWordClick(Sender: TObject);
begin
  frxPreview1.Export(rtf);
end;

procedure TformEditarRelatorio.btnExportarXMLClick(Sender: TObject);
begin
  frxPreview1.Export(xml);
end;

procedure TformEditarRelatorio.cboZoomPropertiesEditValueChanged(Sender: TObject);
begin
  frxPreview1.Zoom := StrToFloat(StringReplace(cboZoom.Text, '%', '', [rfReplaceAll]))/100;
end;

function TformEditarRelatorio.Cor(CorEmHexa: string): TColor;
var
  aux: string;
begin
  aux    := StringReplace(CorEmHexa, '#', '', [rfReplaceAll]);
  Result := RGB(StrToInt('$'+Copy(aux, 1, 2)), StrToInt('$'+Copy(aux, 3, 2)), StrToInt('$'+Copy(aux, 5, 2))) ;
end;

procedure TformEditarRelatorio.CriaDadosCabecalho(pag: TfrxPageHeader);
begin
  CriarMemo(pag, 0.10, 1.55, 4.45, 0.56, 6, true,  'cabecalho1', '');
  CriarMemo(pag, 0.75, 1.55, 4.45, 0.56, 6, false, 'cabecalho2', '');
  CriarMemo(pag, 1.42, 1.55, 1.18, 0.31, 5, false, 'data_atual', '');
  CriarMemo(pag, 1.42, 2.60, 0.15, 0.31, 5, false, '', '-');
  CriarMemo(pag, 1.42, 2.75, 3.25, 0.31, 5, true, 'login', '');
  CriarImagem(pag, 0.04, 0.04, 1.50, 1.50, 'brasao');
  CriarLinha(pag, 0, 0, 0, 1.8 );
  CriarLinha(pag, 0, 6, 0, 1.8 );
  if ((pag.Parent as TfrxReportPage).Orientation = TPrinterOrientation(0)) then
    begin
      CriarImagem(pag, 0.04, 15.55, 3.00, 1.33, 'revenda');
      CriarLinha(pag, 0, 19, 0, 1.8 );     //direita
      CriarLinha(pag, 0, 0, 19, 0 );       //titulo
      CriarLinha(pag, 1.8, 0, 19, 0 );     //baixo
      CriarLinha(pag, 0, 15.5, 0, 1.8 );
      CriarSysMemo(pag, 1.42, 17.28, 1.64, 0.31, 5, true, '[PAGE#]/[TOTALPAGES#]');
//      CriarMemo(pag, 1.38, 15.55, 2.50, 0.31, 5, false, '', FVersao + '-R:' + IntToStr(FCodRelatorio));
//      CriarMemo(pag, 1.55, 15.55, 2.50, 0.31, 5, false, '', 'V:' + FCodVisualizacao);
    end
  else
    begin
      CriarImagem(pag, 0.04, 24.25, 3.00, 1.33, 'revenda');
      CriarLinha(pag, 0, 27.7, 0, 1.8 );   //direita
      CriarLinha(pag, 0, 0, 27.7, 0 );     //titulo
      CriarLinha(pag, 1.8, 0, 27.7, 0 );   //baixo
      CriarLinha(pag, 0, 24.2, 0, 1.8 );
      CriarSysMemo(pag, 1.42, 26, 1.64, 0.31, 5, true, '[PAGE#]/[TOTALPAGES#]');
//      CriarMemo(pag, 1.38, 24.25, 2.50, 0.31, 5, false, '', FVersao + '-R:' + IntToStr(FCodRelatorio));
//      CriarMemo(pag, 1.55, 24.25, 2.50, 0.31, 5, false, '', 'V:' + FCodVisualizacao);
    end;

end;

procedure TformEditarRelatorio.CriarImagem(Pai: TFrxComponent; Superior,
  Esquerda, Tamanho, Altura: double; Coluna: string);
var
  imagem : TfrxPictureView;
begin
  imagem := TfrxPictureView.Create(Pai);
  with imagem do
    begin
      CreateUniqueName;
      TagStr          := Coluna;
      Parent          := Pai;
      Top             := Superior * Ffator;
      left            := Esquerda * Ffator;
      Width           := Tamanho * Ffator;
      Height          := Altura * Ffator;
      Stretched       := true;    //esticar
      KeepAspectRatio := true;    //manter proporção
    end;
  ImportaFigura(imagem);
end;

procedure TformEditarRelatorio.CriarLinha(Pai: TFrxComponent; Superior, Esquerda, Tamanho, Altura: double);
var
  linha: TfrxLineView;
begin
  linha := TfrxLineView.Create(Pai);
  with linha do
    begin
      CreateUniqueName;
      Parent      := pai;
      Top         := Superior * Ffator;
      left        := Esquerda * Ffator;
      Width       := Tamanho * Ffator;
      Height      := Altura * Ffator;
      Frame.Width := 0.5;    //espessura
    end;
end;

function TformEditarRelatorio.CriarMemo(Pai: TFrxComponent; Superior, Esquerda, Tamanho, Altura: double; TamanhoFonte: integer; Negrito: boolean; Coluna, Concatena: string): TfrxMemoView;
var
  memo: TfrxMemoView;
begin
  memo := TfrxMemoView.Create(Pai);
  with memo do
    begin
      CreateUniqueName;
      Parent     := Pai;
      HAlign     := haLeft;
      Top        := Superior * Ffator;
      Left       := Esquerda * Ffator;
      Width      := Tamanho  * Ffator;
      Height     := Altura * Ffator;
      WordWrap   := true;
      Font.Name  := 'Tahoma';
      Font.Size  := TamanhoFonte;
      Font.Style := [];
      if Negrito then Font.Style := [fsBold];
//      if (Coluna<>'') then Memo.Add( FqryParam.FieldByName(Coluna).AsString);
      if (Concatena<>'') then Memo.Add(Concatena);
    end;
  Result := Memo;
end;

procedure TformEditarRelatorio.CriarSysMemo(Pai: TFrxComponent; Superior, Esquerda, Tamanho, Altura: double; TamanhoFonte: integer; Negrito: boolean; Conteudo: string);
var
  sys: TfrxSysMemoView;
begin
  sys := TfrxSysMemoView.Create(Pai);
  with sys do
    begin
      CreateUniqueName;
      Parent     := Pai;
      HAlign     := haLeft;
      Top        := Superior * Ffator;
      Left       := Esquerda * Ffator;
      Width      := Tamanho  * Ffator;
      Height     := Altura * Ffator;
      WordWrap   := true;
      Font.Name  := 'Tahoma';
      Font.Size  := TamanhoFonte;
      HAlign     := haRight;
      if Negrito then Font.Style := [fsBold];
      if (Conteudo<>'') then Memo.Add(Conteudo);
    end;
end;

procedure TformEditarRelatorio.cxImage1Click(Sender: TObject);
begin
  Clipboard.AsText := dbeguid.Text;
end;

procedure TformEditarRelatorio.ExportarparaDBF1Click(Sender: TObject);
begin
 frxPreview1.Export(dbf);
end;

procedure TformEditarRelatorio.btnArvoreDadosClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.DataTree.Showing then d.DataTree.Hide else d.DataTree.Show;

end;

procedure TformEditarRelatorio.btnOpcoesDesignerClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  d.OptionsCmdExecute(nil);
end;

procedure TformEditarRelatorio.btnOpcoesRelClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  d.ReportOptionsCmdExecute(nil);

end;

procedure TformEditarRelatorio.btnPadraoClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.StandardTB.Showing then d.StandardTB.Hide else d.StandardTB.Show;
end;

procedure TformEditarRelatorio.btnPaginaAnteriorClick(Sender: TObject);
begin
  frxPreview1.Prior;
end;

procedure TformEditarRelatorio.btnPaginaInteiraClick(Sender: TObject);
begin
  frxPreview1.ZoomMode := zmWholePage;
  AtualizaZoom;
end;

procedure TformEditarRelatorio.btnPrimeiraPaginaClick(Sender: TObject);
begin
  frxPreview1.First;
end;

procedure TformEditarRelatorio.btnProcurarClick(Sender: TObject);
begin
  frxPreview1.Find;
end;

procedure TformEditarRelatorio.btnProximaPaginaClick(Sender: TObject);
begin
  frxPreview1.Next;
end;

procedure TformEditarRelatorio.btnReguaClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  d.ShowRulers := not d.ShowRulers;
end;

procedure TformEditarRelatorio.btnsair2Click(Sender: TObject);
begin
  self.Close;
end;

procedure TformEditarRelatorio.btnSairClick(Sender: TObject);
begin
  self.Close;
end;

procedure TformEditarRelatorio.btnUltimaPaginaClick(Sender: TObject);
begin
  frxPreview1.Last;
end;

procedure TformEditarRelatorio.btnVariaveisClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
 if formProcVariaveisRel = nil then
    begin
      Application.CreateForm(tformProcVariaveisRel, formProcVariaveisRel);
      formProcVariaveisRel.formPai := self;
      formProcVariaveisRel.ShowModal;
    end
  else
    formProcVariaveisRel.BringToFront;
end;

procedure TformEditarRelatorio.btnZoomPadraoClick(Sender: TObject);
begin
  frxPreview1.Zoom := 1;
  frxPreview1.ZoomMode := zmDefault;
  AtualizaZoom;
end;

{$ENDREGION}



procedure TformEditarRelatorio.btnImprimirClick(Sender: TObject);
begin
  frxPreview1.Print;

end;

procedure TformEditarRelatorio.btnInspetorObjetoClick(Sender: TObject);
var
  d: TfrxDesignerForm;
begin
  d := TfrxDesignerForm(frxReport1.Designer);
  if d.Inspector.Showing then d.Inspector.Hide else d.Inspector.Show;
end;

procedure TformEditarRelatorio.btnLarguraPaginaClick(Sender: TObject);
begin
  frxPreview1.ZoomMode := zmPageWidth;
  AtualizaZoom;
end;

procedure TformEditarRelatorio.btnMiniaturaClick(Sender: TObject);
begin
  frxPreview1.ThumbnailVisible := not frxPreview1.ThumbnailVisible;
end;

procedure TformEditarRelatorio.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  self.frxReport1.Designer.Close;
  Action := caFree;
end;


procedure TformEditarRelatorio.FormCreate(Sender: TObject);
begin


  qryCategoria.SQL.Text := 'select i_fs_relatorio_categoria, fs_relatorio_categoria ' +
                           '  from ' + dm.schema + 'fs_relatorio_categoria' +
                           ' order by 2';

  qryCategoria.Open;


end;

procedure TformEditarRelatorio.Novo(Nome, sql, Formato: string; Rel: TfrxReport; Guid: string; Categoria: string);
var
  Designer: TfrxDesignerForm;
begin
  RelNovo      := true;
  RelNome      := Nome;
  Self.Caption := Nome;
  FGuid        := Guid;
  dbeguid.Text := FGuid;

  cboFormato.ItemIndex   := cboFormato.Properties.Items.IndexOf(formato);
  dbeCategoria.EditValue := Categoria;
  Application.ProcessMessages;

  frxReport1 := Rel;
  frxReport1.FileName := Nome;
  frxReport1.EngineOptions.DestroyForms := False;
  frxReport1.Preview := frxPreview1;
  Designer := TfrxDesignerForm(frxReport1.Designer);
  frxReport1.DesignReportInPanel(tabEdicao);
  frxDesigner1SaveReport(Rel, true);
//  frxReport1.Designer.ShowHint := true;

end;


procedure TformEditarRelatorio.FormShow(Sender: TObject);
var
  Designer: TfrxDesignerForm;
begin

  // prevent saving/restoring a report when previewing. This will destroy
  // objects that are loaded in the designer and will lead to AV.
  frxReport1.EngineOptions.DestroyForms := False;
  // set the custom preview
//  frxReport1.Preview := frxPreview1;
//  d := TfrxDesignerForm(frxReport1.Designer);
  Application.ProcessMessages;

  //rel2.EngineOptions.DestroyForms := false;

{
  // display the designer
  frxReport1.DesignReportInPanel(tabEdicao);



  // set FR images for our menu
 // MainMenu1.Images := frxResources.MainButtonImages;
  // get the reference to the Designer

//   Designer.NewReportMI.Click;
{  // assign FR actions to our menu items
  NewMI.Action := Designer.NewItemCmd;
  NewReportMI.Action := Designer.NewReportCmd;
  NewPageMI.Action := Designer.NewPageCmd;
  NewDialogMI.Action := Designer.NewDialogCmd;
  OpenMI.Action := Designer.OpenCmd;
  SaveMI.Action := Designer.SaveCmd;
  SaveasMI.Action := Designer.SaveAsCmd;
  PreviewMI.Action := Designer.PreviewCmd;
  PageSettingsMI.Action := Designer.PageSettingsCmd;

  UndoMI.Action := Designer.UndoCmd;
  RedoMI.Action := Designer.RedoCmd;
  CutMI.Action := Designer.CutCmd;
  CopyMI.Action := Designer.CopyCmd;
  PasteMI.Action := Designer.PasteCmd;
  DeleteMI.Action := Designer.DeleteCmd;
  DeletePageMI.Action := Designer.DeletePageCmd;
  SelectAllMI.Action := Designer.SelectAllCmd;
  GroupMI.Action := Designer.GroupCmd;
  UngroupMI.Action := Designer.UngroupCmd;
  EditMI.Action := Designer.EditCmd;
  FindMI.Action := Designer.FindCmd;
  ReplaceMI.Action := Designer.ReplaceCmd;
  FindNextMI.Action := Designer.FindNextCmd;
  BringtoFrontMI.Action := Designer.BringToFrontCmd;
  SendtoBackMI.Action := Designer.SendToBackCmd;

  DataMI.Action := Designer.ReportDataCmd;
  VariablesMI.Action := Designer.VariablesCmd;
  StylesMI.Action := Designer.ReportStylesCmd;
  ReportOptionsMI.Action := Designer.ReportOptionsCmd;

  ToolbarsMI.Action := Designer.ToolbarsCmd;
  StandardMI.Action := Designer.StandardTBCmd;
  TextMI.Action := Designer.TextTBCmd;
      FrameMI.Action := Designer.FrameTBCmd;
  AlignmentPaletteMI.Action := Designer.AlignTBCmd;
  ObjectInspectorMI.Action := Designer.InspectorTBCmd;
  DataTreeMI.Action := Designer.DataTreeTBCmd;
  ReportTreeMI.Action := Designer.ReportTreeTBCmd;
  RulersMI.Action := Designer.ShowRulersCmd;
  GuidesMI.Action := Designer.ShowGuidesCmd;
  DeleteGuidesMI.Action := Designer.DeleteGuidesCmd;
  OptionsMI.Action := Designer.OptionsCmd;

  HelpContentsMI.Action := Designer.HelpContentsCmd;
  AboutFastReportMI.Action := Designer.AboutCmd;         }
end;




procedure TformEditarRelatorio.pgChange(Sender: TObject);
var
  x, p, qtd: integer;
  componente : TComponent;
  img: TfrxPictureView;
  aux : string;
begin
  if pg.ActivePage = tabVisualizacao then
    begin
      qtd := 0;
//      frxReport1.SaveToFile(ExtractFilePath(Application.ExeName) + '\tmp\' + dbeguid.Text + '.tmp');
//      FRelAntesPreview := TfrxReport.Create(nil);
//      FRelAntesPreview.Assign(frxReport1);
//      FRelAntesPreview.AssignAll(frxReport1);

      for x := 1 to frxReport1.Variables.Count-1 do
        begin
          aux := frxReport1.Variables.Items[x].Name;
          qtd := qtd +1;
          if (formProcVariaveis = nil) then
            begin
              Application.CreateForm(TformProcVariaveis, formProcVariaveis);
              formProcVariaveis.f := self;
            end;
          formProcVariaveis.AdicionarVariavel(aux);
        end;

       if (qtd > 0) then
         begin
           if (formProcVariaveis.ShowModal)=mrCancel then
             begin
               MessageDlg('Relatório cancelado', mtWarning, [mbOK], 0);
               exit;
             end
           else
            begin
             end;
         end;

      AbrirConsultaCab;

      for p := 0 to frxReport1.PagesCount-1 do
        begin
          if (frxReport1.Pages[p].Tag > 0 ) then
            begin
              for x:= 0 to frxReport1.ComponentCount - 1 do
                begin
                  if (((frxReport1.Components[x] as TfrxComponent).Parent = frxReport1.Pages[p]) or
                     (((frxReport1.Components[x] as TfrxComponent).Parent).Parent = frxReport1.Pages[p])) then
                    begin
                      componente := frxReport1.Components[x];
                      if componente is TfrxPictureView then PrepararFigura(componente);


{                      if componente is TfrxMasterData  then PrepararMaster(componente);
                      if componente is TfrxMemoView    then PrepararMemo(componente);
                      if componente is TfrxPageHeader  then PrepararCabecalho(componente);
                      if componente is TfrxLineView    then PrepararLinha(componente);
                      if componente is TfrxPageFooter  then PrepararRodape(componente);
 }
                    end;
                end;
            end;
         end;

//      rel2.Preview := frxPreview1;
//      rel2.PrepareReport;
      frxReport1.PrepareReport;
      cboZoom.Text := intTostr (floor(frxPreview1.Zoom * 100)) + '%';
    end
  else
    begin

//      frxReport1.LoadFromFile(ExtractFilePath(Application.ExeName) + '\tmp\' + dbeguid.Text + '.tmp');
//        frxReport1.FileName := qry.Fields[2].AsString;
//      frxReport1.EngineOptions.DestroyForms := False;
//      frxReport1.Preview := frxPreview1;

//      frxReport1.DesignReportInPanel(tabEdicao);
//      frxReport1.Designer.ShowHint := true;

//      frxReport1.Designer.Close;
//      frxReport1 := FRelAntesPreview;
//      frxReport1.Preview := frxPreview1;

//      frxReport1.
//      frxReport1.AssignAll(FRelAntesPreview);

//      frxReport1 := FRelAntesPreview;
//      frxReport1.DesignReportInPanel(tabEdicao);

      for p := 0 to frxReport1.PagesCount-1 do
        begin
          if (frxReport1.Pages[p].Tag > 0 ) then
            begin
              for x:= 0 to frxReport1.ComponentCount - 1 do
                begin
                  if (((frxReport1.Components[x] as TfrxComponent).Parent = frxReport1.Pages[p]) or
                     (((frxReport1.Components[x] as TfrxComponent).Parent).Parent = frxReport1.Pages[p])) then
                    begin
                      componente := frxReport1.Components[x];
                      if componente is TfrxPictureView then
                        begin
                          img := (componente as TfrxPictureView);
                          if img.TagStr <>'' then img.Picture := nil;
                        end;
                    end;
                end;
            end;
         end;
    end;
end;


procedure TformEditarRelatorio.PrepararCabecalho(comp: TComponent);
var
  pag : TfrxPageHeader;
begin
  pag := (comp as TfrxPageHeader);
  if (pag.Tag = 1) then
    begin
      pag.Height := (1.8 * FFator);
      CriaDadosCabecalho(pag);
    end;
end;

procedure TformEditarRelatorio.PrepararFigura(comp: TComponent);
var
  img :TfrxPictureView;
begin
  img := (comp as TfrxPictureView);
  if (not VarIsNull(img.TagStr)) then ImportaFigura(img);
end;

procedure TformEditarRelatorio.PrepararLinha(comp: TComponent);
var
  ln: TfrxLineView;
begin
  ln := (Comp as TfrxLineView);
  if ln.Width = 0 then
    begin
      if (ln.Parent is TfrxMasterData) then
        begin
          if ((ln.Parent as TfrxMasterData).Tag > 0) then
            ln.StretchMode := smMaxHeight;
        end;
    end;
end;

procedure TformEditarRelatorio.PrepararMaster(comp: TComponent);
var
  mas : TfrxMasterData;
begin
  mas := (comp as TfrxMasterData);
  if mas.Tag > 0 then
    begin
      mas.Stretched := true;
//      FMaster := mas;
    end;
end;

procedure TformEditarRelatorio.PrepararMemo(comp: TComponent);
var
  mem : TfrxMemoView;
begin
   mem := (comp as TfrxMemoView);

   //Zebra
   if (mem.TagStr = 'zebra')   then
     begin
       mem.Color               := FZebra_cor_par;
       mem.Highlight.Color     := FZebra_cor_impar;
       mem.Highlight.Condition := '<line#> mod 2 = 0';
       mem.StretchMode         := smMaxHeight;
       FTemZebra               := True;
     end;

  //Cabecalho
  if (mem.TagStr = 'cabecalho')   then
     begin
       mem.Color               := FCor_cabecalho;
     end;

   //Texto
   if (mem.TagStr = 'texto')   then
     begin
       mem.Font.Color  := FCorTextoCor;
       mem.Font.Size   := FTextoFonte;
       mem.StretchMode := smActualHeight;
       mem.WordWrap    := true;
       if (mem.Parent is TfrxMasterData) then
         begin
           (mem.Parent as TfrxMasterData).Stretched := true;
         end;
     end;

   if (mem.TagStr = 'titulo1')   then
     begin
        mem.Top := 0.5 * FFator;
        mem.Left  :=  6 * FFator;
        mem.HAlign := haCenter;
        mem.Font.Size := 10;
        mem.Font.Style := [fsBold];
        if ((mem.Parent.Parent as TfrxReportPage).Orientation = TPrinterOrientation(0)) then
          begin
           mem.Width := 9.5 * FFator;
          end
        else
          begin
            mem.Width := 18.2 * FFator;
          end;
     end;

   if (mem.TagStr = 'titulo2')   then
     begin
        mem.Top := 1.0 * FFator;
        mem.Left  :=  6 * FFator;
        mem.HAlign := haCenter;
        mem.Font.Size := 7;
        mem.Font.Style := [];
        if ((mem.Parent.Parent as TfrxReportPage).Orientation = TPrinterOrientation(0)) then
          begin
           mem.Width := 9.5 * FFator;
          end
        else
          begin
            mem.Width := 18.2 * FFator;
          end;
     end;

   if (mem.TagStr = 'titulo3')   then
     begin
        mem.Top := 1.4 * FFator;
        mem.Left  :=  6 * FFator;
        mem.HAlign := haCenter;
        mem.Font.Size := 7;
        mem.Font.Style := [];
        if ((mem.Parent.Parent as TfrxReportPage).Orientation = TPrinterOrientation(0)) then
          begin
           mem.Width := 9.5 * FFator;
          end
        else
          begin
            mem.Width := 18.2 * FFator;
          end;
     end;

   if (mem.Parent is TfrxMasterData) then
     begin
       if ((mem.Parent as TfrxMasterData).Tag > 0) then
         begin
           mem.StretchMode := smMaxHeight;
           mem.Font.Color  := FCorTextoCor;
           mem.Font.Size   := FTextoFonte;
           mem.StretchMode := smMaxHeight;
           mem.WordWrap    := true;
        end;

        end;

end;

procedure TformEditarRelatorio.PrepararRodape(comp: TComponent);
var
  rod: TfrxPageFooter;
  mem: TfrxMemoView;
begin
  rod := (comp as TfrxPageFooter);
  if (rod.Tag = 1) then
    begin
      rod.Height := 0.5 * FFator;
      if ((rod.Parent as TfrxReportPage).Orientation = TPrinterOrientation(0)) then
        begin
          mem := CriarMemo(rod, 0, 0, 19.00, 0.5, 8, true, 'rodape1', '');
          CriarLinha(rod, 0, 0, 19.00, 0);
        end
      else
        begin
          mem := CriarMemo(rod, 0, 0, 27.70, 0.5, 8, true, 'rodape1', '');
          CriarLinha(rod, 0, 0, 27.70, 0);
        end;
      mem.HAlign := haCenter;
    end;
end;

procedure TformEditarRelatorio.ToolButton7Click(Sender: TObject);
begin
 frxPreview1.Edit;
end;

end.

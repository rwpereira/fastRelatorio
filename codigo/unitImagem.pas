unit unitImagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, AdvGDIPicture, DBAdvGDIPPicture,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, AdvPicture, DBAdvPicture,
  AdvSmoothImageListBox, DBAdvSmoothImageListBox, Vcl.ExtCtrls, Vcl.DBCtrls,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Data.Bind.EngExt, Vcl.Bind.DBEngExt, System.Rtti,
  System.Bindings.Outputs, Vcl.Bind.Editors, Data.Bind.Components,
  Data.Bind.DBScope, dxImageSlider, cxContainer, cxEdit, cxImage, cxDBEdit,
  AdvPageControl, Vcl.ComCtrls, cxLabel, cxTextEdit, Vcl.Menus, Vcl.StdCtrls,
  cxButtons, dxCameraDialog, System.ImageList, Vcl.ImgList, cxImageList,
  Vcl.ToolWin, dxBarBuiltInMenu, cxPC;

type
  TformImagem = class(TForm)
    qry: TFDQuery;
    dsImagem: TDataSource;
    fUpt: TFDUpdateSQL;
    Panel2: TPanel;
    cxButton5: TcxButton;
    ToolBar1: TToolBar;
    cxImageList1: TcxImageList;
    btnNovo: TToolButton;
    btnGravar: TToolButton;
    btnExcluir: TToolButton;
    ToolButton1: TToolButton;
    btnExportar: TToolButton;
    btnAtualizar: TToolButton;
    ToolButton2: TToolButton;
    btnFechar: TToolButton;
    btnCarregar: TToolButton;
    ToolButton4: TToolButton;
    btnColar: TToolButton;
    pg: TcxPageControl;
    tabImagem: TcxTabSheet;
    tabGaleria: TcxTabSheet;
    galeria: TDBAdvSmoothImageListBox;
    dbImg: TcxDBImage;
    Panel1: TPanel;
    dbeNome: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    ToolButton3: TToolButton;
    btnAumentarZoom: TToolButton;
    btnDiminuirZoom: TToolButton;
    btnGaleria: TToolButton;
    btnModoImagem: TToolButton;
    ToolButton5: TToolButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnNovoClick(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure galeriaDblClick(Sender: TObject);
    procedure btnGravarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure dsImagemStateChange(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure btnAtualizarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnCarregarClick(Sender: TObject);
    procedure btnColarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnAumentarZoomClick(Sender: TObject);
    procedure btnDiminuirZoomClick(Sender: TObject);
    procedure btnGaleriaClick(Sender: TObject);
    procedure btnModoImagemClick(Sender: TObject);
  private
    procedure ModoGaleria;
    procedure ModoImagem;
  public
    { Public declarations }
  end;

var
  formImagem: TformImagem;

implementation

{$R *.dfm}

uses unitDM;

procedure TformImagem.btnAtualizarClick(Sender: TObject);
begin
  galeria.Reload;
end;

procedure TformImagem.btnAumentarZoomClick(Sender: TObject);
begin
  dbImg.ZoomingOptions.ZoomPercent := dbImg.ZoomingOptions.ZoomPercent + 10;
end;

procedure TformImagem.btnCarregarClick(Sender: TObject);
begin
  dbImg.LoadFromFile;
end;

procedure TformImagem.btnColarClick(Sender: TObject);
begin
  dbImg.PasteFromClipboard;
end;

procedure TformImagem.btnDiminuirZoomClick(Sender: TObject);
begin
  dbImg.ZoomingOptions.ZoomPercent := dbImg.ZoomingOptions.ZoomPercent - 10;
end;

procedure TformImagem.btnExcluirClick(Sender: TObject);
begin
  try
    if (MessageDlg('Deseja mesmo excluir essa imagem? ', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        qry.Delete;
        ModoGaleria;
      end;
  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message,mtError, [mbOK], 0);
      exit;
    end;
  end;
end;

procedure TformImagem.btnExportarClick(Sender: TObject);
begin
  dbImg.SaveToFile;
end;

procedure TformImagem.btnGaleriaClick(Sender: TObject);
begin
  ModoGaleria;
end;

procedure TformImagem.btnGravarClick(Sender: TObject);
begin
  try
    if trim(dbeNome.Text)='' then
      begin
        pg.ActivePage := tabImagem;
        dbeNome.SetFocus;
        MessageDlg('Favor informar um nome para essa imagem.', mtWarning, [mbOK], 0);
        exit;
      end;
    qry.Post;
    galeria.Reload;
    ModoGaleria;
  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message,mtError, [mbOK], 0);
      exit;
    end;
  end;
end;

procedure TformImagem.btnModoImagemClick(Sender: TObject);
begin
  ModoImagem;
end;

procedure TformImagem.btnNovoClick(Sender: TObject);
begin
  try
    ModoImagem;
    qry.Insert;
    qry.Edit;
    qry.FieldByName('i_fs_relatorio_imagem').Value := dm.GerarGuid;
    dbImg.LoadFromFile;
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message,mtError, [mbOK], 0);
        exit;
      end;
  end;
end;

procedure TformImagem.cxButton5Click(Sender: TObject);
var
  APicture: TPicture;
begin
  APicture := TPicture.Create;
  try

    if dxShowCameraDialog(APicture) then
    begin
      dbImg.Picture.Assign(APicture);
      dbImg.PostEditValue;

    end
    else
//      DoClosePopup(crCancel);
  finally
    APicture.Free;
  end;

end;

procedure TformImagem.galeriaDblClick(Sender: TObject);
begin
  try
    ModoImagem;
    qry.Edit;

  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;
  end;
end;

procedure TformImagem.ModoGaleria;
begin
  pg.ActivePage := tabGaleria;
  btnCarregar.Enabled := false;
  btnAumentarZoom.Enabled := false;
  btnDiminuirZoom.Enabled := false;
end;

procedure TformImagem.ModoImagem;
begin
  pg.ActivePage := tabImagem;
  btnCarregar.Enabled := true;
  btnAumentarZoom.Enabled := true;
  btnDiminuirZoom.Enabled := true;
end;

procedure TformImagem.btnFecharClick(Sender: TObject);
begin
  self.Close;
end;

procedure TformImagem.dsImagemStateChange(Sender: TObject);
begin
  if qry.State in [dsInsert, dsEdit] then btnGravar.Enabled := true else btnGravar.Enabled := false;
end;

procedure TformImagem.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  formImagem := nil;
end;

procedure TformImagem.FormCreate(Sender: TObject);
begin
  try
    ModoGaleria;
    qry.Open;
  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;

end;

end.

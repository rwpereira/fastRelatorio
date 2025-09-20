unit unitTipoRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinOffice2007Blue, dxSkinOffice2010Blue, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.Client,
  FireDAC.Comp.DataSet, Vcl.ExtCtrls, Vcl.ComCtrls, System.ImageList,
  Vcl.ImgList, cxImageList, Vcl.ToolWin, cxTextEdit;

type
  TformTipoRelatorio = class(TForm)
    Panel1: TPanel;
    qryTipo: TFDQuery;
    upt: TFDUpdateSQL;
    gd: TcxGridDBTableView;
    gLevel1: TcxGridLevel;
    g: TcxGrid;
    dsTipo: TDataSource;
    gdi_fs_relatorio_categoria: TcxGridDBColumn;
    gdfs_relatorio_categoria: TcxGridDBColumn;
    cxImageList1: TcxImageList;
    ToolBar2: TToolBar;
    btnNovo: TToolButton;
    ToolButton1: TToolButton;
    btnFechar: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure qryTipoAfterInsert(DataSet: TDataSet);
    procedure btnNovoClick(Sender: TObject);
    procedure gResize(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formTipoRelatorio: TformTipoRelatorio;

implementation

{$R *.dfm}

uses unitDM;

procedure TformTipoRelatorio.btnNovoClick(Sender: TObject);
var
  cat: string;
begin
  cat := InputBox('Categoria' , 'Informe uma categoria:', '');
  if (trim(cat)<>'') then
    begin
      qryTipo.Insert;
      qryTipo.FieldByName('fs_relatorio_categoria').Value := cat;
      qryTipo.Post;
    end;

end;

procedure TformTipoRelatorio.FormCreate(Sender: TObject);
begin
  try
    qryTipo.Open;
  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;
end;

procedure TformTipoRelatorio.gResize(Sender: TObject);
begin
  gdfs_relatorio_categoria.Width := g.Width-21;
end;

procedure TformTipoRelatorio.qryTipoAfterInsert(DataSet: TDataSet);
begin
  qryTipo.FieldByName('i_fs_relatorio_categoria').Value := dm.GerarGuid;
end;

procedure TformTipoRelatorio.ToolButton1Click(Sender: TObject);
var
  q: TFDQuery;
begin
  if(gd.Controller.SelectedRecordCount = 0) then
    begin
      MessageDlg('Favor selecionar uma categoria.', mtWarning, [mbOK], 0);
      exit;
    end;

  try
    if (MessageDlg('Deseja mesmo excluir essa categoria ? ', mtConfirmation, [mbYes, mbNo], 0)= mrYes) then
      begin
        q := TFDQuery.Create(nil);
        q.Connection := dm.cnn;
        q.SQL.Text := 'select count(*) from fs_relatorio where i_fs_relatorio_categoria = ' + QuotedStr(qryTipo.FieldByName('i_fs_relatorio_categoria').AsString);
        q.Open;
        if (q.Fields[0].AsInteger > 0) then
          begin
            MessageDlg('Essa categoria possui ' + q.Fields[0].AsString + ' relatório(s) vinculados.' + #13#10 + 'Assim não é possível excluí-la.', mtInformation, [mbOK],0 );
          end
        else
          begin
            qryTipo.Delete;
          end;
        q.Close;
        FreeAndNil(q);
      end;

  except on e:exception do
    begin
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;
end;

procedure TformTipoRelatorio.btnFecharClick(Sender: TObject);
begin
  close;
end;

end.

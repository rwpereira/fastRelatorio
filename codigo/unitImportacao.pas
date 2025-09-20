unit unitImportacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, Vcl.StdCtrls, cxButtons, cxTextEdit,
  Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Stan.StorageBin, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox;

type
  TformProcImportar = class(TForm)
    Panel2: TPanel;
    Label1: TLabel;
    dbeCaminho: TcxTextEdit;
    btnProcurar: TcxButton;
    qryAbrir: TFDQuery;
    storage: TFDStanStorageBinLink;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    dsAbrir: TDataSource;
    open: TOpenDialog;
    gd: TcxGridTableView;
    gdImportar: TcxGridColumn;
    gdGuid: TcxGridColumn;
    gdNome: TcxGridColumn;
    Panel1: TPanel;
    btnFechar: TcxButton;
    btnAbrir: TcxButton;
    qry: TFDQuery;
    procedure btnProcurarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAbrirClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formProcImportar: TformProcImportar;

implementation

{$R *.dfm}

procedure TformProcImportar.btnAbrirClick(Sender: TObject);
var
  x,y: integer;
  sel: integer;
  ja_tem : boolean;
begin
  try
  sel := 0;
  for x := gd.DataController.RecordCount - 1 downto 0 do
    begin
      if (gd.DataController.Values[x,0] = 1 ) then sel := sel+1;
    end;

  if (sel=0) then
    begin
      MessageDlg('Favor selecionar um relatório para importar.', mtWarning, [mbOK],0);
      exit;
    end;


  for x := gd.DataController.RecordCount - 1 downto 0 do
    begin
      ja_tem := false;
      if (gd.DataController.Values[x,0]=1) then
        begin
          qryAbrir.Filtered := false;
          qryAbrir.Filter   := 'i_fs_relatorio=' + QuotedStr(gd.DataController.Values[x,1]);
          qryAbrir.Filtered := true;

          qry.close;
          qry.SQL.Text := 'select 1 from fs_relatorio where i_fs_relatorio = ' + QuotedStr(gd.DataController.Values[x,1]);
          qry.Open;
          if (qry.RecordCount >0) then
            begin
               ja_tem := true;
              if (MessageDlg ('O relatório "' + qryAbrir.FieldByName('nome').AsString + '"  já existe nessa base de dados.' + #13#10 + 'Deseja substituí-lo ?', mtConfirmation, [mbYes, mbNo], 0, mbNo) = mrNo) then
                begin
                  exit;
                end;
            end;
          qry.Close;

          if ja_tem then
            begin
              qry.SQL.Text := 'delete from fs_relatorio where i_fs_relatorio = ' + QuotedStr(gd.DataController.Values[x,1]);
              qry.ExecSQL;

              qry.SQL.Text := 'delete from fs_relatorio_parametro where i_fs_relatorio = ' + QuotedStr(gd.DataController.Values[x,1]);
              qry.ExecSQL;

            end;

          qry.SQL.Text := 'insert into fs_relatorio(i_fs_relatorio, nome, relatorio, tipo_padrao, i_fs_relatorio_categoria) values(:i_fs_relatorio, :nome, :relatorio, :tipo_padrao, :i_fs_relatorio_categoria)';
          qry.ParamByName('relatorio').DataType := ftMemo;
          for y := 0 to qry.ParamCount-1 do
            begin
              qry.Params[y].Value := qryAbrir.FieldByName(qry.Params[y].Name).Value;
            end;
          qry.ExecSQL;

          qry.SQL.Text := 'select count(*) from fs_relatorio_categoria where i_fs_relatorio_categoria = :i_fs_relatorio_categoria';
          qry.Params[0].Value := qryAbrir.FieldByName(qry.Params[0].Name).Value;
          qry.Open;
          if qry.Fields[0].AsInteger = 0 then
            begin
              qry.Close;
              qry.SQL.Text := 'insert into fs_relatorio_categoria(i_fs_relatorio_categoria, fs_relatorio_categoria) values(:i_fs_relatorio_categoria, :fs_relatorio_categoria)';
              for y := 0 to qry.ParamCount-1 do
                 begin
                   qry.Params[y].Value := qryAbrir.FieldByName(qry.Params[y].Name).Value;
                 end;
              qry.ExecSQL;
            end;

          qry.Close;

          while not qryAbrir.Eof do
            begin
              if (qryAbrir.FieldByName('i_fs_relatorio_parametro').AsString<>'') then
                begin
                  qry.SQL.Text := 'insert into fs_relatorio_parametro(i_fs_relatorio_parametro, i_fs_relatorio, nome,' +
                                  ' descricao, tipo, comentario, obrigatorio, valor_padrao, sql_campo, sql_chave,' +
                                  ' sql_descricao, filtro, posicao_x, posicao_y, largura, altura, colunas, ordem) ' +
                                  ' values(:i_fs_relatorio_parametro, :i_fs_relatorio, :nome,' +
                                  ' :descricao, :tipo, :comentario, :obrigatorio, :valor_padrao, :sql_campo, :sql_chave,' +
                                  ' :sql_descricao, :filtro, :posicao_x, :posicao_y, :largura, :altura, :colunas, :ordem)';
                  for y := 0 to qry.ParamCount-1 do
                    begin
                      if (qry.Params[y].Name<>'nome') then
                         qry.Params[y].Value := qryAbrir.FieldByName(qry.Params[y].Name).Value;
                    end;
                  qry.ParamByName('nome').Value := qryAbrir.FieldByName('nom_param').Value;
                  qry.ExecSQL;
                end;
              qryAbrir.Next;
            end;

           qry.Close;

//          ShowMessage('importar');

//          ShowMessage(qryAbrir.FieldByName('nome').AsString);
        end;
    end;

   MessageDlg('Importado com sucesso.', mtInformation, [mbOK],0);
    except on e:exception do
      begin
        MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
        exit;
      end;
  end;

end;

procedure TformProcImportar.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformProcImportar.btnProcurarClick(Sender: TObject);
var
  linha: TcxCustomGridTableItem; x: integer;
begin
  try
    gd.DataController.BeginFullUpdate;
    for x:= gd.DataController.RecordCount - 1 downto 0 do gd.DataController.DeleteRecord(x);
    gd.DataController.EndFullUpdate;




    if open.Execute then
      begin
        dbeCaminho.Text := open.FileName;
        qryAbrir.LoadFromFile(open.FileName, sfBinary);

        gd.DataController.BeginFullUpdate;
        while not qryAbrir.Eof do
          begin
            if (gd.DataController.FindRecordIndexByText(0, 1, qryAbrir.fieldByName('i_fs_relatorio').AsString, false, true, true) > -1 ) then
              begin
              end
           else
             begin
                x := gd.DataController.AppendRecord;
                gd.DataController.Values[x, 0] := 1;
                gd.DataController.Values[x, 1] := qryAbrir.fieldByName('i_fs_relatorio').AsString;
                gd.DataController.Values[x, 2] := qryAbrir.fieldByName('nome').AsString;
              end;
            qryAbrir.Next;
          end;
        gd.DataController.EndFullUpdate;


      end;
  except on e:exception do
    begin
      MessageDlg('Erro: ' + e.Message, mtError, [mbOK], 0);
      exit;
    end;
  end;
end;

procedure TformProcImportar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  Action := caFree;
  formProcImportar := nil;
end;

end.

unit unitConexao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxBarBuiltInMenu, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus,
  cxMaskEdit, cxDropDownEdit, frxClass, Vcl.ExtCtrls, Vcl.StdCtrls, cxButtons,
  cxTextEdit, cxPC, dxGDIPlusClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TformProcConexao = class(TForm)
    btnConectar: TcxButton;
    btnFechar: TcxButton;
    pnlDb: TPanel;
    dbMySql: TImage;
    dbFireBird: TImage;
    Label6: TLabel;
    dbPostgres: TImage;
    dbSqlServer: TImage;
    dbOracle: TImage;
    dbInterbase: TImage;
    dbAccess: TImage;
    dbDB2: TImage;
    dbDBF: TImage;
    dbNexus: TImage;
    dbSqLite: TImage;
    dbSybaseADS: TImage;
    dbSybaseASE: TImage;
    dbODBC: TImage;
    dbeTipoBanco: TcxComboBox;
    Panel1: TPanel;
    dbeBanco: TcxTextEdit;
    Label2: TLabel;
    Label1: TLabel;
    dbeServidor: TcxTextEdit;
    dbeUsuario: TcxTextEdit;
    Label3: TLabel;
    Label4: TLabel;
    dbeSenha: TcxTextEdit;
    Label5: TLabel;
    dbePorta: TcxTextEdit;
    btnTabelas: TcxButton;
    FDQuery1: TFDQuery;
    procedure dbeTipoBancoPropertiesEditValueChanged(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConectarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnTabelasClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    function Valida: boolean;
    procedure OcultarImagens;
    procedure ConfiguraImgBanco;
    procedure PreenchePadrao;
    procedure GravarIni;
    function TemLicenca: boolean;
  public
    { Public declarations }
  end;

var
  formProcConexao: TformProcConexao;

implementation

{$R *.dfm}



uses unitDM, unitTabelas, unitClassDDL, unitPrincipal;procedure TformProcConexao.btnConectarClick(Sender: TObject);
var
  ddl: TDDL; q: TFDQuery;
begin
  if not Valida then exit;

  try
    dm.TipoBanco := dbeTipoBanco.Text;
    if dm.Conectar(dbeServidor.Text, dbeBanco.Text, dbeUsuario.Text, dbeSenha.Text, dbeporta.Text, dbeTipoBanco.Text) then
      begin
        GravarIni;
        dm.cnn.Open;

        ddl := TDDL.Create;
        if (not ddl.TemTabelas) then
          begin
            if (messagedlg('Não foi encontrado as tabelas para trabalhar com relatório nesse banco.' + #13#10 + 'Concorda com a criação das tabelas?', mtConfirmation, [mbYes, mbNo], 0, mbNo)=mrYes) then
              begin
               if (ddl.CriarTabelas) then ShowMessage('Tabelas criadas com sucesso.');
              end;

          end;


//        if not TemLicenca then exit;
        dm.AtualizaQtdRelatorio;


        formPrincipal.status.panels[5].Text := dm.TipoBanco;
        formPrincipal.status.panels[7].Text := dbeServidor.Text + ':'+ dbeBanco.Text ;
        formPrincipal.ModoConectado;

        close;

//        ModalResult := mrOk;
      end;
    except on e:exception do
      begin
        MessageDlg('Erro: ' + e.Message, mtError, [mbOK], 0);
        exit;
      end;
   end;
end;

procedure TformProcConexao.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformProcConexao.btnTabelasClick(Sender: TObject);
begin
  Application.CreateForm(tformTabelas, formTabelas);
  formTabelas.show;
end;

procedure TformProcConexao.ConfiguraImgBanco;
begin
  if dbeTipoBanco.Text = 'Firebird'    then dbFireBird.Visible   := true else
  if dbeTipoBanco.Text = 'MySql'       then dbMySql.Visible      := true else
  if dbeTipoBanco.Text = 'PostgreSQL'  then dbPostgres.Visible   := true else
  if dbeTipoBanco.Text = 'SQL Server'  then dbSqlServer.Visible  := true else
  if dbeTipoBanco.Text = 'Oracle'      then dbOracle.Visible     := true else
  if dbeTipoBanco.Text = 'Interbase'   then dbInterbase.Visible  := true else
  if dbeTipoBanco.Text = 'Access'      then dbAccess.Visible     := true else
  if dbeTipoBanco.Text = 'DB2'         then dbDB2.Visible        := true else
  if dbeTipoBanco.Text = 'DBF'         then dbDBF.Visible        := true else
  if dbeTipoBanco.Text = 'Nexus'       then dbNexus.Visible      := true else
  if dbeTipoBanco.Text = 'SqLite'      then dbSqLite.Visible     := true else
  if dbeTipoBanco.Text = 'Sybase ADS'  then dbSybaseADS.Visible  := true else
  if dbeTipoBanco.Text = 'Sybase ASE'  then dbSybaseASE.Visible  := true else
  if dbeTipoBanco.Text = 'ODBC'        then dbODBC.Visible       := true;
  Application.ProcessMessages;
end;

procedure TformProcConexao.dbeTipoBancoPropertiesEditValueChanged(Sender: TObject);
var
  senha: TStringStream;
begin
  OcultarImagens;
  ConfiguraImgBanco;
  if trim(dbeTipoBanco.Text)='' then exit;

  senha := TStringStream.Create('');
  dm.Arq.ReadBinaryStream(dbeTipoBanco.Text, 'Senha', senha);
  dbeSenha.Text :=   senha.DataString;

  dbeUsuario.Text  := dm.Arq.ReadString(dbeTipoBanco.Text, 'Usuario', '');
  dbeServidor.Text := dm.Arq.ReadString(dbeTipoBanco.Text, 'Servidor', '');
  dbePorta.Text    := dm.Arq.ReadString(dbeTipoBanco.Text, 'Porta', '');
  dbeBanco.Text    := dm.Arq.ReadString(dbeTipoBanco.Text, 'Banco', '');

  PreenchePadrao;
end;

procedure TformProcConexao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  formProcConexao := nil;
end;

procedure TformProcConexao.FormCreate(Sender: TObject);
begin
 dbeTipoBanco.Text := dm.Arq.ReadString('Conexao', 'TipoBanco', '');
end;

procedure TformProcConexao.GravarIni;
begin
  dm.Arq.WriteString('Conexao', 'TipoBanco', dbeTipoBanco.Text);

  dm.Arq.WriteString(dbeTipoBanco.Text, 'Usuario', dbeUsuario.Text);
  dm.Arq.WriteString(dbeTipoBanco.Text, 'Servidor', dbeServidor.Text);
  dm.Arq.WriteString(dbeTipoBanco.Text, 'Porta', dbePorta.Text);
  dm.Arq.WriteString(dbeTipoBanco.Text, 'Banco', dbeBanco.Text);

  dm.Arq.WriteBinaryStream(dbeTipoBanco.Text, 'Senha', TStringStream.Create( dbeSenha.Text));
                       //ronaldo
end;

procedure TformProcConexao.OcultarImagens;
begin
  dbFireBird.Visible  := false;
  dbMySql.Visible     := false;
  dbPostgres.Visible  := false;
  dbSqlServer.Visible := false;
  dbOracle.Visible    := false;
  dbInterbase.Visible := false;
  dbAccess.Visible    := false;
  dbDB2.Visible       := false;
  dbDBF.Visible       := false;
  dbNexus.Visible     := false;
  dbSqLite.Visible    := false;
  dbSybaseADS.Visible := false;
  dbSybaseASE.Visible := false;
  dbODBC.Visible      := false;
end;

procedure TformProcConexao.PreenchePadrao;
begin
  if dbeTipoBanco.Text = 'Firebird' then
    begin
      if trim(dbeUsuario.Text) = '' then dbeUsuario.Text := 'SYSDBA';
      if trim(dbeSenha.Text)   = '' then dbeSenha.Text   := 'masterkey';
      if trim(dbePorta.Text)   = '' then dbePorta.Text   := '3050';
    end
  else if dbeTipoBanco.Text = 'MySql' then
    begin
      if trim(dbeUsuario.Text) = '' then dbeUsuario.Text := 'root';
      if trim(dbePorta.Text)   = '' then dbePorta.Text   := '3306';
    end
  else if dbeTipoBanco.Text = 'PostgreSQL' then
    begin
      if trim(dbeUsuario.Text) = '' then dbeUsuario.Text := 'postgres';
      if trim(dbePorta.Text)   = '' then dbePorta.Text   := '5432';
    end
end;

function TformProcConexao.TemLicenca: boolean;
begin
  try
    dm.qryLicenca.ParamByName('p_licenca').Value    := dm.Arq.ReadString('Configuracao', 'Licenca', '');
    dm.qryLicenca.ParamByName('p_tipo_banco').Value := dbeTipoBanco.Text;
    dm.qryLicenca.ParamByName('p_usuario').Value    := dbeUsuario.Text;
    dm.qryLicenca.ParamByName('p_senha').Value      := dbeSenha.Text;
    dm.qryLicenca.ParamByName('p_servidor').Value   := dbeServidor.Text;
    dm.qryLicenca.ParamByName('p_porta').Value      := dbePorta.Text;
    dm.qryLicenca.ParamByName('p_banco').Value      := dbeBanco.Text;
    dm.qryLicenca.Open;

    if (dm.qryLicenca.FieldByName('v_tem_licenca').AsInteger = 1) then
      begin
        Result := true;
      end
    else
      begin
        ShowMessage(dm.qryLicenca.FieldByName('v_mensagem').AsString);
        Result := false;
      end;
    dm.qryLicenca.Close;
    dm.dbLicenca.Close;

   except on e:exception do
     begin
       try
         dm.qryLicenca.Open;

         if (dm.qryLicenca.FieldByName('v_tem_licenca').AsInteger = 1) then
           begin
            Result := true;
           end
         else
           begin
            ShowMessage(dm.qryLicenca.FieldByName('v_mensagem').AsString);
            Result := false;
           end;
          dm.qryLicenca.Close;
          dm.dbLicenca.Close;
       except on e:exception do
         begin
           ShowMessage(e.Message);
           Result := false;
         end;
       end;
     end;
  end;
end;

function TformProcConexao.Valida: boolean;
begin
  Result := false;

  if trim(dbeTipoBanco.Text)='' then
    begin
      MessageDlg('Favor escolher um tipo de banco de dados.', mtError, [mbOK], 0);
      exit;
    end;

  if (trim(dbeUsuario.Text)='') then
    begin
      MessageDlg('Favor informar o usuário.', mtError, [mbOK], 0);
      exit;
    end;

  if (trim(dbeSenha.Text)='') then
    begin
      MessageDlg('Favor informar a senha.', mtError, [mbOK], 0);
      exit;
    end;

  if (trim(dbeServidor.Text)='') then
    begin
      MessageDlg('Favor informar o servidor.', mtError, [mbOK], 0);
      exit;
    end;

  if (trim(dbePorta.Text)='') then
    begin
      MessageDlg('Favor informar a porta.', mtError, [mbOK], 0);
      exit;
    end;

  if (trim(dbeBanco.Text)='') then
    begin
      MessageDlg('Favor informar o banco de dados.', mtError, [mbOK], 0);
      exit;
    end;
  Result := true;
end;

end.

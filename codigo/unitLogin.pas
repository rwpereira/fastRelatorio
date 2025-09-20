unit unitLogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, Vcl.ExtCtrls, Vcl.StdCtrls, cxButtons,
  cxLabel, cxTextEdit, UniProvider, MySQLUniProvider, Data.DB, MemDS, DBAccess,
  Uni, System.Hash, dxGDIPlusClasses ;

type
  TformLogin = class(TForm)
    Panel1: TPanel;
    dbeUsuario: TcxTextEdit;
    dbeSenha: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    btnLogin: TcxButton;
    btnCancelar: TcxButton;
    Panel2: TPanel;
    img: TImage;
    qry: TUniQuery;
    my: TMySQLUniProvider;
    con_my: TUniConnection;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure imgDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    tipo_banco: string;
  public
    { Public declarations }
  end;

var
  formLogin: TformLogin;

implementation

{$R *.dfm}

uses unitDM, unitPrincipal, unitConexao;

procedure TformLogin.btnCancelarClick(Sender: TObject);
begin
  close;
end;

procedure TformLogin.btnLoginClick(Sender: TObject);
var
  codigo: integer;
  senha_gerada, senha_banco, nome: string;
  P:Pointer; md5: THashMD5;
  senha: TStringStream;
begin
  if trim(dbeUsuario.Text)='' then
    begin
      MessageDlg('Favor informar o usuário.', mtInformation, [mbOK], 0);
      exit;
    end;

  if trim(dbeSenha.Text)='' then
    begin
      MessageDlg('Favor informar a senha.', mtInformation, [mbOK], 0);
      exit;
    end;

  qry.Close;
  qry.SQL.Text := 'select i_so_usuario, so_usuario, i_revenda, senha, admin, login from so_usuario where senha is not null and ativo = 1 and upper(login) = upper(''' + dbeUsuario.Text + ''')';
  qry.Open;
  if qry.RecordCount = 0 then
    begin
      MessageDlg('Senha ou usuário inválidos.', mtInformation, [mbOK], 0);
      qry.close;
      exit;
    end
  else
    begin
      codigo       := qry.fieldbyname('i_so_usuario').AsInteger;
      senha_banco  := qry.fieldbyname('senha').AsString;
      nome         := qry.fieldByName('so_usuario').AsString;

      md5 := THashMD5.Create;
      senha_gerada := md5.GetHashString(dbeSenha.Text);


      tipo_banco := dm.Arq.ReadString('Conexao', 'TipoBanco', '');
      qry.close;
//      if dm.Conectar then


      if (UpperCase(senha_banco) = UpperCase(senha_gerada)) then
        begin
//          v_revenda := qry.FieldByName('i_revenda').AsInteger;
//          v_usuario := qry.fieldByName('login').asstring;
//          if qry.FieldByName('admin').AsString = 'Y' then v_admin := true else v_admin := false;
          Application.CreateForm(TformPrincipal, formPrincipal);
          formPrincipal.Show;
          formPrincipal.status.panels[1].Text := nome;
          formPrincipal.status.panels[3].Text := tipo_banco;

          P := @Application.Mainform;
          Pointer(P^) := formPrincipal;
          self.Hide;
        end
      else
        begin
          MessageDlg('Senha ou usuário inválidos.', mtError, [mbOK], 0);
          qry.close;
          exit;
        end;
    end;

end;

procedure TformLogin.FormCreate(Sender: TObject);
var

  senha: TStringStream;

begin
  try
    dm.cnn.Close;
    dm.cnn.Params.Clear;

//    tipo_banco := dm.Arq.ReadString('Conexao', 'Provider', '');
    tipo_banco := dm.Arq.ReadString('Conexao', 'TipoBanco', '');

    dm.cnn.Params.Add('Server='    + dm.Arq.ReadString(tipo_banco, 'Servidor', ''));
    dm.cnn.Params.Add('Database='  + dm.Arq.ReadString(tipo_banco, 'Banco', ''));
    dm.cnn.Params.Add('User_Name=' + dm.Arq.ReadString(tipo_banco, 'Usuario', ''));

    senha := TStringStream.Create('');
    dm.Arq.ReadBinaryStream(tipo_banco, 'Senha', senha);
//    dbeSenha.Text :=   senha.DataString;
    dm.cnn.Params.Add('Password='  + senha.DataString);
//    dm.cnn.Params.Add('CharacterSet=UTF8');
//    dm.cnn.Params.Add('UnknownFormat=BYTEA');


    dm.cnn.Params.Add('Port='  + dm.Arq.ReadString(tipo_banco, 'Porta', '0'));

    if (tipo_banco = 'PostgreSQL') then dm.cnn.Params.Add('DriverID=PG') else
    if (tipo_banco = 'Firebird')   then dm.cnn.Params.Add('DriverID=fb') else
    if (tipo_banco = 'SQL Server') then dm.cnn.Params.Add('DriverID=MSSQL')
    else dm.cnn.Params.Add('DriverID=' + tipo_banco);

//    Result := true;
  except on e:exception do
    begin
//      Result := false;
      MessageDlg('Erro:' + e.Message, mtError, [mbOK], 0);
      exit;
    end;

  end;
end;

procedure TformLogin.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
    begin
      Key := #0;
      Perform(Wm_NextDlgCtl,0,0);
    end;
end;

procedure TformLogin.imgDblClick(Sender: TObject);
begin
  if formProcConexao = nil then
  begin
    Application.CreateForm(TformProcConexao, formProcConexao);
    Application.ProcessMessages;
    formProcConexao.ShowModal;
  end;
end;

end.

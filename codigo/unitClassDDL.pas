unit unitClassDDL;

interface

uses unitDM, Dialogs, SysUtils,
     Windows, Forms, Classes, strUtils,
   IniFiles, FireDAC.Stan.Intf, FireDAC.Stan.Option,FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
   FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,FireDAC.Comp.DataSet, FireDAC.Comp.Client;


Type
   TDDL = class
     private
       function ddl_fs_relatorio: string;
       function ddl_fs_relatorio_config: string;
       function ddl_fs_relatorio_categoria: string;
       function ddl_fs_relatorio_imagem: string;
       function ddl_fs_relatorio_parametro: string;
       function ddl_fs_relatorio_visualiza: string;
     public
       constructor Create();
       function TemTabelas: boolean;
       function CriarTabelas: boolean;
   end;



implementation

{ TDDL }

constructor TDDL.Create;
begin
  //
end;

function TDDL.TemTabelas: boolean;
var
  st: TstringList;
begin
  st := TStringList.Create;
  if (dm.TipoBanco = 'Firebird') then  dm.cnn.GetTableNames('', '', 'FS_%', st)
   else  dm.cnn.GetTableNames('', '', 'fs_%', st);
  if st.Count > 0 then Result := true else Result := false;
  st.Free;
end;



function TDDL.CriarTabelas: boolean;
var
  q: TFDQuery;
begin
  try
    q := TFDQuery.Create(nil);
    q.Connection := dm.cnn;

    q.SQL.Text := ddl_fs_relatorio_config;
    q.ExecSQL;

    q.SQL.Text := ddl_fs_relatorio;
    q.ExecSQL;

    q.SQL.Text := ddl_fs_relatorio_categoria;
    q.ExecSQL;

    q.SQL.Text := 'insert into ' + dm.schema + 'fs_relatorio_categoria (i_fs_relatorio_categoria, fs_relatorio_categoria)' +
                  'values (''1612d1b1-1852-405c-abdf-6ec305553463'', ''Geral'')';
    q.ExecSQL;

    q.SQL.Text := ddl_fs_relatorio_imagem;
    q.ExecSQL;

    q.SQL.Text := ddl_fs_relatorio_parametro;
    q.ExecSQL;


    if (dm.TipoBanco = 'PostgreSQL') then
      begin
        q.SQL.Text := 'create sequence ' + dm.schema + 'fs_relatorio_visualiza_seq';
        q.ExecSQL;
      end;


    q.SQL.Text := ddl_fs_relatorio_visualiza;
    q.ExecSQL;

    if (dm.TipoBanco = 'Firebird') then
      begin
        q.SQL.Text := 'create generator fs_relatorio_visualiza_seq';
        q.ExecSQL;
        q.SQL.Text := 'create trigger fs_relatorio_visualiza_ai for fs_relatorio_visualiza active ' +
                      ' before insert position 0 as ' +
                      ' begin' +
                      ' new.i_fs_relatorio_visualiza = gen_id(fs_relatorio_visualiza_seq,1);'  +
                      ' end';
        q.ExecSQL;
      end;

    Result := true;
    FreeAndNil(q);


  except on e:exception do
    begin
      Result := false;
      ShowMessage(Q.SQL.Text);
      MessageDlg('Erro:' + e.message, mtError, [mbOK], 0 );
      exit;
    end;

  end;
end;

function TDDL.ddl_fs_relatorio: string;
var
  sql: string;
begin
  sql := 'create table ' + dm.schema + 'fs_relatorio (' +
         ' i_fs_relatorio varchar(36) not null,' +
         ' nome varchar(100) not null,';

  if (dm.TipoBanco = 'MySql')      then sql := sql + ' relatorio mediumblob, ' else
  if (dm.TipoBanco = 'PostgreSQL') then sql := sql + ' relatorio text, ' else
  if (dm.TipoBanco = 'Firebird')   then sql := sql + ' relatorio BLOB SUB_TYPE 0 SEGMENT SIZE 80, ' else
  if (dm.TipoBanco = 'SQL Server') then sql := sql + ' relatorio text, ';

  sql := sql + ' tipo_padrao varchar(5),' +
               ' i_fs_relatorio_categoria varchar(36),' +
               '  primary key (i_fs_relatorio))';

  Result := sql;
end;


function TDDL.ddl_fs_relatorio_config: string;
begin
  Result := 'create table ' + dm.schema + 'fs_relatorio_config (' +
            ' i_fs_relatorio_config integer not null,' +
            ' tempo_maximo time, ' +
            ' aviso_tamanho integer, ' +
            ' master_cor_par varchar(10), ' +
            ' master_cor_impar varchar(10), ' +
            ' cor_cabecalho varchar(10), ' +
            ' cor_header varchar(10), ' +
            ' cor_rodape varchar(10), ' +
            ' texto_tam_fonte integer, ' +
            ' texto_cor_fonte varchar(10),' +
            ' primary key (i_fs_relatorio_config))';
end;


function TDDL.ddl_fs_relatorio_imagem: string;
var
  sql: string;
begin
  sql := 'create table ' + dm.schema + 'fs_relatorio_imagem (' +
         ' i_fs_relatorio_imagem varchar(36) not null,' +
         ' nome varchar(50),';

  if (dm.TipoBanco = 'MySql')       then sql := sql + ' imagem blob, ' else
  if (dm.TipoBanco = 'PostgreSQL')  then sql := sql + ' imagem bytea, ' else
  if (dm.TipoBanco = 'Firebird')    then sql := sql + ' imagem blob sub_type 0 segment size 5, ' else
  if (dm.TipoBanco = 'SQL Server')  then sql := sql + ' imagem varbinary(max), ';

  sql := sql + ' primary key(i_fs_relatorio_imagem))';

  Result := sql;

end;

function TDDL.ddl_fs_relatorio_parametro: string;
begin
  Result := 'create table ' + dm.schema + 'fs_relatorio_parametro ( ' +
            ' i_fs_relatorio_parametro varchar(36) not null, ' +
            ' i_fs_relatorio varchar(36) not null, ' +
            ' nome varchar(50) not null, ' +
            ' descricao varchar(50) not null, ' +
            ' tipo varchar(2) not null, ' +
            ' comentario varchar(100), ' +
            ' obrigatorio smallint, ' +
            ' valor_padrao varchar(30), ' +
            ' sql_campo varchar(1000), ' +
            ' sql_chave varchar(100), ' +
            ' sql_descricao varchar(100), ' +
            ' filtro smallint, ' +
            ' posicao_x integer, ' +
            ' posicao_y integer, ' +
            ' largura integer, ' +
            ' altura integer, ' +
            ' colunas integer, ' +
            ' ordem integer, ' +
            ' primary key (i_fs_relatorio_parametro))';
end;

function TDDL.ddl_fs_relatorio_visualiza: string;
var
  sql: string;
begin
  sql := 'create table ' + dm.schema + 'fs_relatorio_visualiza (';

  if (dm.TipoBanco = 'MySql')      then sql := sql + ' i_fs_relatorio_visualiza integer not null auto_increment, ' else
  if (dm.TipoBanco = 'PostgreSQL') then sql := sql + ' i_fs_relatorio_visualiza integer default nextval(''fs_relatorio_visualiza_seq''::regclass) NOT NULL, ' else
  if (dm.TipoBanco = 'Firebird')   then sql := sql + ' i_fs_relatorio_visualiza integer not null, ' else
  if (dm.TipoBanco = 'SQL Server') then sql := sql + ' i_fs_relatorio_visualiza integer IDENTITY(1, 1) NOT NULL,';

  sql := sql + ' guid_relatorio varchar(36), ' +
               ' data_visualizacao date, ' +
               ' hora_visualizacao time, ';

  if (dm.TipoBanco = 'MySql')      then sql := sql + ' inicio datetime, fim datetime, ' else
  if (dm.TipoBanco = 'PostgreSQL') then sql := sql + ' inicio timestamp, fim timestamp, ' else
  if (dm.TipoBanco = 'Firebird')   then sql := sql + ' inicio timestamp, fim timestamp, ' else
  if (dm.TipoBanco = 'SQL Server') then sql := sql + ' inicio datetime, fim datetime, ';

  sql := sql + ' parametros varchar(2000), ' +
               ' nome_gerado varchar(255), ' +
               ' tamanho integer, ' +
               ' paginas integer, ' +
               ' cancelado integer, ' +
               ' tempo_maximo time, ' +
               ' primary key(i_fs_relatorio_visualiza))';

  Result := sql;

end;

function TDDL.ddl_fs_relatorio_categoria: string;
begin
  Result := 'create table ' + dm.schema + 'fs_relatorio_categoria ( ' +
            ' i_fs_relatorio_categoria varchar(36) not null, ' +
            ' fs_relatorio_categoria varchar(50), ' +
            ' primary key (i_fs_relatorio_categoria))';
end;
end.

unit unitProcVariaveis;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, IniFiles, unitEditarRelatorio,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinOffice2007Blue,
  dxSkinOffice2010Blue, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls;

type
  TformProcVariaveis = class(TForm)
    pnlBotao: TPanel;
    btnVisualizar: TcxButton;
    btnFechar: TcxButton;
    pnlComponente: TPanel;
    procedure btnFecharClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    qtd: integer;
    arq: TIniFile;
  public
    f: TformEditarRelatorio;
    procedure AdicionarVariavel(nome: string);
  end;

var
  formProcVariaveis: TformProcVariaveis;

implementation

{$R *.dfm}





procedure TformProcVariaveis.AdicionarVariavel(nome: string);
var
  lbl: TLabel;
  edt: TEdit;
  aux: string;
begin

  lbl:= TLabel.Create(Self);
  lbl.Parent  := pnlComponente;
  lbl.Caption := nome;
  lbl.Left    := 30;
  lbl.Top     := 12 + (qtd * 30);
  lbl.Transparent := True;
  lbl.AutoSize := false;
  lbl.Width := 100;


  edt := TEdit.Create(Self);
  edt.Parent  := pnlComponente;
  edt.Left    := 130;
  edt.Width   := 200;
  edt.Top     := 10 + (qtd * 30);
  edt.Name    := nome;
  aux := f.dbeguid.Text +'_' + edt.Name;
  edt.Text    := arq.ReadString('variavel_relatorio', f.dbeguid.Text +'_' + edt.Name, '');

  qtd := qtd + 1;

  if (lbl.Top + 70 + pnlBotao.Height) > self.Height then
    self.Height := (lbl.Top + 70 + pnlBotao.Height);
end;

procedure TformProcVariaveis.btnFecharClick(Sender: TObject);
begin
  close;
end;

procedure TformProcVariaveis.btnVisualizarClick(Sender: TObject);
var
  x: integer;
  edt: TEdit;
begin
  for x:=0 to self.ComponentCount-1 do
    begin
       if self.Components[x] is TEdit then
         begin
           edt :=(self.Components[x] as TEdit);
           f.IncluirValorVariavel(edt.Name, edt.Text);
           arq.WriteString('variavel_relatorio', f.dbeguid.Text +'_' + edt.Name, edt.Text );
         end;
    end;
end;

procedure TformProcVariaveis.FormClose(Sender: TObject;  var Action: TCloseAction);
begin
  Action := caFree;
  formProcVariaveis := nil;
end;

procedure TformProcVariaveis.FormCreate(Sender: TObject);
begin
  qtd := 0;
  arq := TIniFile.Create(ExtractFilePath(Application.ExeName) + '\FastRelatorio.ini');
end;

end.

unit unitSobre;

interface



uses
  Windows, Messages, SysUtils, Classes, Controls, Forms, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo, cxRichEdit, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, dxGDIPlusClasses, Vcl.ExtCtrls,
  dxSkinsCore, dxSkinOffice2007Blue, dxSkinOffice2010Blue,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TformSobre = class(TForm)
    Panel1: TPanel;
    Image1: TImage;
    Label1: TLabel;
    dbeLicenca: TcxTextEdit;
    Label4: TLabel;
    btnOk: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
  public

  end;

var
  formSobre: TformSobre;


implementation

{$R *.dfm}

uses unitDM;




procedure TformSobre.btnOkClick(Sender: TObject);
begin
  dm.Arq.WriteString('Configuracao', 'Licenca', dbeLicenca.Text);
  close;
end;

procedure TformSobre.FormCreate(Sender: TObject);
begin
  dbeLicenca.Text := dm.Arq.ReadString('Configuracao', 'Licenca', '');
end;

end.

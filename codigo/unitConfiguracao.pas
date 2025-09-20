unit unitConfiguracao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinOffice2007Blue, dxSkinOffice2010Blue, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxDBEdit, cxTimeEdit,
  cxTextEdit, cxMaskEdit, cxSpinEdit, Vcl.StdCtrls, Data.DB,
  FireDAC.Comp.Client, FireDAC.Comp.DataSet, dxCore, Vcl.ExtCtrls,
  dxGalleryControl, dxColorGallery, dxDBColorGallery, cxDropDownEdit,
  dxColorEdit, dxDBColorEdit, cxColorComboBox, cxDBColorComboBox, frxDesgnCtrls,
  Vcl.Mask, AdvDropDown, AdvColorPickerDropDown, DBAdvColorPickerDropDown,
  AdvGlowButton, AdvOfficeSelectors, AdvSelectors, AsgCombo, ColorCombo,
  cxClasses, dxColorDialog, dxColorPicker;

type
  TformConfiguracao = class(TForm)
    qry: TFDQuery;
    upd: TFDUpdateSQL;
    qryi_fs_relatorio_config: TIntegerField;
    qrytempo_maximo: TTimeField;
    qryaviso_tamanho: TIntegerField;
    qrymaster_cor_par: TStringField;
    qrymaster_cor_impar: TStringField;
    qrycor_cabecalho: TStringField;
    qrycor_header: TStringField;
    qrycor_rodape: TStringField;
    qrytexto_tam_fonte: TIntegerField;
    qrytexto_cor_fonte: TStringField;
    ds: TDataSource;
    Label3: TLabel;
    cxDBSpinEdit2: TcxDBSpinEdit;
    Label4: TLabel;
    dbeMasterCorPar: TcxDBTextEdit;
    Label5: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label7: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    Label8: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label9: TLabel;
    cxDBSpinEdit3: TcxDBSpinEdit;
    Label10: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    dxColorEdit1: TdxColorEdit;
    ColorBox1: TColorBox;
    cxColorComboBox1: TcxColorComboBox;
    frxColorComboBox1: TfrxColorComboBox;
    Panel1: TPanel;
    dbeTempo: TcxDBTimeEdit;
    Label2: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formConfiguracao: TformConfiguracao;

implementation

{$R *.dfm}

uses unitDM;

end.

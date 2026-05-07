unit ufrmBrowseFP;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ufrmCxBrowse, Menus, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkSide, dxSkinGlassOceans, dxSkiniMaginary,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, FMTBcd, Provider, SqlExpr, ImgList,
  ComCtrls, StdCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxButtons, ExtCtrls, AdvPanel, DBClient, cxLookAndFeels, frxClass,
  frxExportPDF, frxDMPExport;

type
  TfrmBrowseFP = class(TfrmCxBrowse)
    cxButton5: TcxButton;
    PopupMenu1: TPopupMenu;
    HistoryPembayaran1: TMenuItem;
    cxButton9: TcxButton;
    UpdateStatusKembali1: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxButton10: TcxButton;
    frxDotMatrixExport1: TfrxDotMatrixExport;
  procedure btnRefreshClick(Sender: TObject);
  procedure FormShow(Sender: TObject);
  procedure cxButton6Click(Sender: TObject);
    function cekbayar(anomor:string) : integer;
    procedure cxGrdMasterStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBrowseFP: TfrmBrowseFP;

implementation
   uses Ulib, MAIN, uModuleConnection,uFrmbantuan;
{$R *.dfm}

procedure TfrmBrowseFP.btnRefreshClick(Sender: TObject);
begin
  Self.SQLMaster := 'select Nomor,Tanggal ,JthTempo, Memo ,Tax,Salesman,Kode_Cust,Customer, '
                  + ' Total,Ppn, '
                  + ' Disc_Faktur,'
                  + ' Biaya_Promosi,'
                  + ' Kontrak,Freight,Bayar,Status_Bayar,'
                  + ' Kembali,'
                  + ' Retur ,'
                  + ' Keterangan '
                  + ' , status_faktur '
                  + ' from allfp'
                  + ' where tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime)
                  + ' group by Nomor ,Tanggal ,Memo ,Customer ';


  Self.SQLDetail := 'select Nomor,Kode , Nama,Satuan,Jumlah,Harga,Disc,'
                    + ' Nilai,Kontrak'
                    + ' from allfpdtl'
                    + ' where fp_tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime)
                    + ' and jumlah > 0 '
                    + ' order by nomor ' ;
 Self.MasterKeyField := 'Nomor';
   inherited;
    cxGrdMaster.ApplyBestFit();
    cxGrdMaster.Columns[0].Width :=100;
    cxGrdMaster.Columns[1].Width :=100;
    cxGrdMaster.Columns[2].Width :=100;
    cxGrdMaster.Columns[3].Width :=100;
    cxGrdMaster.Columns[4].Width :=60;

    cxGrdMaster.Columns[8].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[8].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[9].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[9].Summary.FooterFormat:='###,###,###,###';

    cxGrdMaster.Columns[10].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[10].Summary.FooterFormat:='###,###,###,###';

    cxGrdMaster.Columns[11].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[11].Summary.FooterFormat:='###,###,###,###';

    cxGrdMaster.Columns[12].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[12].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[13].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[13].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[17].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[17].Summary.FooterFormat:='###,###,###,###';

    cxGrdDetail.Columns[2].Width :=200;
    cxGrdDetail.Columns[3].Width :=80;

end;

procedure TfrmBrowseFP.FormShow(Sender: TObject);
begin
    ShowWindowAsync(Handle, SW_MAXIMIZE);
  inherited;
  btnRefreshClick(Self);
end;

procedure TfrmBrowseFP.cxButton6Click(Sender: TObject);
begin
  inherited;
  refreshdata;
end;

function TfrmbrowseFP.cekbayar(anomor:string) : integer;
var
  s:string;
  tsql:TSQLQuery;
begin
  Result := 0;
  s:='select fp_isbayar from tfp_hdr where fp_nomor =' + Quot(anomor) ;
  tsql:=xOpenQuery(s,frmMenu.conn);
  with tsql do
  begin
    try
      if not Eof then
         Result := Fields[0].AsInteger;

    finally
      Free;
    end;
  end;
end;

procedure TfrmBrowseFP.cxGrdMasterStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var
  AColumn : TcxCustomGridTableItem;
begin
  AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Kembali');

  if (AColumn <> nil)  and (ARecord <> nil) and (AItem <> nil) and
     (cVarToFloat(ARecord.Values[AColumn.Index]) > 0) then
    AStyle := cxStyle1;
end;


end.

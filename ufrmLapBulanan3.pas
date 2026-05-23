unit ufrmLapBulanan3;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, SqlExpr,  cxGraphics,
  cxControls, dxStatusBar, te_controls, Menus, cxLookAndFeelPainters,
  cxButtons, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxClasses, cxGridCustomView, cxGrid ,
  Grids, BaseGrid, AdvGrid, AdvCGrid, ComCtrls, Mask, ImgList, FMTBcd,
  Provider, DB, DBClient, DBGrids, cxLookAndFeels, cxDBData,
  cxGridBandedTableView, cxGridDBTableView,
  cxGridChartView, cxCustomPivotGrid, cxDBPivotGrid, cxPC,
  cxPivotGridChartConnection, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPScxPageControlProducer,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxCommon, dxPSCore,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinsdxBarPainter, AdvCombo,
  cxCurrencyEdit, cxGridDBBandedTableView, dxPScxGrid6Lnk,DateUtils,
  MyAccess, MemDS, DBAccess;

type
  TfrmLapBulanan3 = class(TForm)
    tscrlbx1: TTeScrollBox;
    TePanel4: TTePanel;
    ilMenu: TImageList;
    TePanel1: TTePanel;
    ilToolbar: TImageList;
    TePanel2: TTePanel;
    TeLabel1: TTeLabel;
    SaveDialog1: TSaveDialog;
    TePanel3: TTePanel;
    dtstprvdr1: TDataSetProvider;
    sqlqry2: TSQLQuery;
    ds2: TDataSource;
    ds3: TClientDataSet;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxstyl1: TcxStyle;
    cxVCLPrinter: TdxComponentPrinter;
    cxVCLPrinterChart: TdxGridReportLink;
    btnRefresh: TcxButton;
    Label1: TLabel;
    TePanel5: TTePanel;
    cxButton8: TcxButton;
    cxButton7: TcxButton;
    cbbBulan: TAdvComboBox;
    cxGrid1: TcxGrid;
    cxGrid1DBBandedTableView1: TcxGridDBBandedTableView;
    cxGrid1DBBandedTableView1Column1: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column2: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column3: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column4: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column5: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column6: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column7: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column8: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column9: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column10: TcxGridDBBandedColumn;
    cxGrid1Level1: TcxGridLevel;
    Label2: TLabel;
    edtTahun: TComboBox;
    cxGrid1DBBandedTableView1Column11: TcxGridDBBandedColumn;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle2: TcxStyle;
    cxGrid1DBBandedTableView1Column12: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column13: TcxGridDBBandedColumn;
    growth: TcxGridDBBandedColumn;
    growth2: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column16: TcxGridDBBandedColumn;
    cxStyleRepository3: TcxStyleRepository;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxGrid1DBBandedTableView1Column14: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column15: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column17: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column18: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column19: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column20: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column21: TcxGridDBBandedColumn;
    sqlqry1: TMyQuery;
    Label3: TLabel;
    cbbfilter: TComboBox;
    Label4: TLabel;
    lastday: TDateTimePicker;
    cxButton1: TcxButton;
    Label5: TLabel;
    cbCabang: TAdvComboBox;
    procedure FormDblClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure sbNewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);

    procedure FormKeyPress(Sender: TObject; var Key: Char);

    procedure sbPrintClick(Sender: TObject);
    procedure btnTampilClick(Sender: TObject);
    procedure TeSpeedButton1Click(Sender: TObject);
    procedure cxGrid1DBBandedTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems12GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant;
      AIsFooter: Boolean; var AText: String);
    procedure cxButton1Click(Sender: TObject);
    procedure cbCabangChange(Sender: TObject);

  private
    flagedit : Boolean;
    fid : integer;
    fnomorjual : string ;
    FPivotChartLink: TcxPivotGridChartConnection;
    xtotal,xhpp : Double;
    iskupon : Integer;
    ntotalpremium , ntotalsolar , ntotalpertamax, ntotalpertamaxplus , ntotalpenjualan : double;
    ntotaljpremium , ntotaljsolar , ntotaljpertamax, ntotaljpertamaxplus  : double;
    ntotalbayar : double;
    xhppPremium,xhppsolar,xhpppertamaxplus,xhpppertamax : double ;
    function GetPivotChartLink: TcxPivotGridChartConnection;
  public

    procedure loaddata;
    procedure refreshdata;
    property PivotChartLink: TcxPivotGridChartConnection read GetPivotChartLink
        write FPivotChartLink;

    { Public declarations }
  end;

var

  frmLapBulanan3: TfrmLapBulanan3;

implementation
   uses Ulib, MAIN, uModuleConnection, cxgridExportlink,ufrmCetak;
{$R *.dfm}



procedure TfrmLapBulanan3.FormDblClick(Sender: TObject);
begin
  WindowState := wsMaximized;
end;

procedure TfrmLapBulanan3.btnExitClick(Sender: TObject);
begin
      Release;
end;

procedure TfrmLapBulanan3.refreshdata;
begin
  cbbBulan.ItemIndex :=StrToInt(FormatDateTime('mm',date))-1;
  edttahun.text :=  FormatDateTime('yyyy',Date);
end;

procedure TfrmLapBulanan3.sbNewClick(Sender: TObject);
begin
   refreshdata;

end;




procedure TfrmLapBulanan3.FormShow(Sender: TObject);
var
  s:String;
  tsql:TSQLQuery;
begin
  flagedit := False;
  refreshdata;
  cbCabang.ItemIndex := 0;
  s:='use entri3;';
  xExecQuery(s,frmMenu.conn); 
  s:='select max(tanggal) from produksi where MONTH(tanggal)='+ IntToStr(cbbBulan.itemindex+1)
  + ' AND YEAR(tanggal)='+ edtTahun.Text;
    tsql := xOpenQuery(s,frmmenu.conn);
   with tsql do
   begin
   try
     if not eof then
     begin
       lastday.DateTime := Fields[0].AsDateTime;
     end;
    finally
    Free;
   end;
   end;

end;





procedure TfrmLapBulanan3.FormKeyPress(Sender: TObject; var Key: Char);
begin
    if Key = #13 then
      SelectNext(ActiveControl,True,True);

end;


procedure TfrmLapBulanan3.sbPrintClick(Sender: TObject);
begin
  refreshdata;
end;

procedure TfrmLapBulanan3.loaddata;
var
  s:string;
  capaibulanini : double;
  totaltarget : double;
  tsql : TsqlQuery;
akhir,akhir2 : TDateTime;
begin
 s := 'SET @bulan=' +inttostr(cbbBulan.itemindex+1);
//  EnsureConnected(frmMenu.conn);
  xExecQuery(s,frmmenu.conn);

  s := 'SET @tahun=' + edtTahun.Text;
  xExecQuery(s,frmmenu.conn);

  s:='select max(tanggal) from produksi where MONTH(tanggal)=bulan() AND YEAR(tanggal)=tahun()';
    tsql := xOpenQuery(s,frmmenu.conn);
   with tsql do
   begin
   try
     if not eof then
     begin
       lastday.DateTime := Fields[0].AsDateTime;
     end;
    finally
    Free;
   end;
   end;

if cbbfilter.ItemIndex=0 then
s:= '  SELECT brg_nama Nama,'
+ ' SUM(qtybulanini) qtybulanini, SUM(valuebulanini) valuebulanini,'
+ ' SUM(qtybulanlalu) qtybulanlalu,SUM(valuebulanlalu) valuebulanlalu ,0 growth ,'
+ ' (SELECT SUM(qty) FROM produksi WHERE kode=brg_Kode AND tanggal=' + quotd(lastday.datetime) + ') qtyhariini,'
+ ' (SELECT SUM(qty*harga) FROM produksi WHERE kode=brg_Kode AND tanggal=' + quotd(lastday.datetime) + ') valuehariini'
+ ' FROM rekapproduksi a'
+ ' GROUP BY brg_nama';

if cbbfilter.itemindex=1 then
s:= ' SELECT kategori Nama,'
+ ' SUM(qtybulanini) qtybulanini, SUM(valuebulanini) valuebulanini,'
+ ' SUM(qtybulanlalu) qtybulanlalu,SUM(valuebulanlalu) valuebulanlalu ,0 growth ,'
+ ' (SELECT SUM(qty) FROM produksi WHERE kategori=a.kategori AND tanggal=' + quotd(lastday.datetime) + ') qtyhariini,'
+ ' (SELECT SUM(qty*harga) FROM produksi WHERE kategori=a.kategori AND tanggal=' + quotd(lastday.datetime) + ') valuehariini'
+ ' FROM rekapproduksi a '
+ ' GROUP BY kategori';

if cbbfilter.itemindex=2 then
s:= 'SELECT Subdepartemen Nama,'
+ ' SUM(qtybulanini) qtybulanini, SUM(valuebulanini) valuebulanini,'
+ ' SUM(qtybulanlalu) qtybulanlalu,SUM(valuebulanlalu) valuebulanlalu ,0 growth ,'
+ ' (SELECT SUM(qty) FROM produksi WHERE Subdepartemen=a.Subdepartemen AND tanggal=' + quotd(lastday.datetime) + ') qtyhariini,'
+ ' (SELECT SUM(qty*harga) FROM produksi WHERE Subdepartemen=a.Subdepartemen AND tanggal=' + quotd(lastday.datetime) + ') valuehariini'
+ ' FROM rekapproduksi a'
+ ' GROUP BY Subdepartemen';
        ds3.Close;
        sqlqry2.SQLConnection := frmMenu.conn;
        sqlqry2.SQL.Text := s;
        ds3.open;
            ds3.first;
            while not ds3.Eof do
            begin

              if ds3.FieldByName('valuebulanlalu').AsFloat > 0 then
              begin
               If ds3.State <> dsEdit then ds3.Edit;

                ds3.FieldByName('growth').AsFloat := ds3.FieldByName('valuebulanini').AsFloat/ds3.FieldByName('valuebulanlalu').AsFloat*100;
                ds3.Post;
              end;
             ds3.Next;
             end;
end;

procedure TfrmLapBulanan3.btnTampilClick(Sender: TObject);
begin
    loaddata;

end;

procedure TfrmLapBulanan3.TeSpeedButton1Click(Sender: TObject);
begin

     if SaveDialog1.Execute then
     begin
       ExportGridToExcel(SaveDialog1.FileName, cxGrid1);
     end;

end;


function TfrmLapBulanan3.GetPivotChartLink: TcxPivotGridChartConnection;
begin
  If not Assigned(FPivotChartLink) then
    FPivotChartLink := TcxPivotGridChartConnection.Create(Self);
  Result := FPivotChartLink;
end;

procedure TfrmLapBulanan3.cxGrid1DBBandedTableView1TcxGridDBDataControllerTcxDataSummaryFooterSummaryItems12GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: String);
var
    capaibulanini :double;
begin
  capaibulanini := 0;
  try
    if cVarToFloat(TcxDBGridHelper(cxGrid1DBBandedTableView1).GetFooterSummary('valuebulanlalu')) > 0  then
            capaibulanini :=cVarToFloat(TcxDBGridHelper(cxGrid1DBBandedTableView1).GetFooterSummary('valuebulanini'))/ cVarToFloat(TcxDBGridHelper(cxGrid1DBBandedTableView1).GetFooterSummary('valuebulanlalu'))*100;
    AText := FormatFloat('###.##',capaibulanini);
  except
  end;
end;

procedure TfrmLapBulanan3.cxButton1Click(Sender: TObject);
var
  s:String;
  tsql:TsqlQuery;
  i:integer;
  agrowth:Double;
begin
    Application.CreateForm(TfrmCetak,frmCetak);
  i:=0;
 with frmCetak do
 begin
    memo.Clear;

    memo.Lines.Add('Laporan Produksi by Kategori Tanggal ' + FormatDateTime('dd-mm-yyyy',lastday.DateTime));
     memo.Lines.Add('');
     memo.Lines.Add('NO | HARIINI | BLNINI | BLNLALU | GROWTH');




         s:= ' select * from (SELECT kategori Nama,'
        + ' SUM(qtybulanini) qtybulanini, SUM(valuebulanini) valuebulanini,'
        + ' SUM(qtybulanlalu) qtybulanlalu,SUM(valuebulanlalu) valuebulanlalu ,0 growth ,'
        + ' (SELECT SUM(qty) FROM produksi WHERE kategori=a.kategori AND tanggal=' + quotd(lastday.datetime) + ') qtyhariini,'
        + ' (SELECT SUM(qty*harga) FROM produksi WHERE kategori=a.kategori AND tanggal=' + quotd(lastday.datetime) + ') valuehariini'
        + ' FROM rekapproduksi a '
        + ' GROUP BY kategori) final order by qtyhariini desc';


  tsql := xOpenQuery(s,frmMenu.conn);
  with tsql do
  begin
  try
     memo.Lines.Add(StrPadRight('', 80, '-'));
     while not eof do
     begin
       i:=i+1;
       agrowth:=0;
       if fieldbyname('qtybulanlalu').asfloat > 0 then
       agrowth := fieldbyname('qtybulanini').asfloat/fieldbyname('qtybulanlalu').asfloat*100;

       memo.Lines.Add(StrPadRight(IntToStr(i), 3, ' ') +' '
       +StrPadRight(fieldbyname('nama').AsString, 30, ' ')+' | '
       +StrPadRight(FormatFloat('#,###,###', fieldbyname('qtyhariini').asfloat), 9, ' ')+' | '
       +StrPadRight(FormatFloat('#,###,###', fieldbyname('qtybulanini').asfloat), 9, ' ')+' | '
       +StrPadRight(FormatFloat('#,###,###', fieldbyname('qtybulanlalu').asfloat), 9, ' ')+' | '
       +StrPadRight(FormatFloat('###,###.##', agrowth), 10, ' '));
       Next;
     end;
     memo.Lines.Add(StrPadRight('', 80, '-'));
  finally
     free;
  end
  end;
  end;
    frmCetak.ShowModal;
END;
procedure TfrmLapBulanan3.cbCabangChange(Sender: TObject);
var
  s:String;
begin
if cbCabang.ItemIndex =0  then
   s:='use entri3;';
if cbCabang.ItemIndex =1  then
   s:='use entri2;';
if cbCabang.ItemIndex =2  then
   s:='use entri4;';

 xExecQuery(s,frmMenu.conn);
end;

end.

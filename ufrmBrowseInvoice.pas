unit ufrmBrowseInvoice;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ufrmCxBrowse, Menus, cxLookAndFeelPainters, cxStyles,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkSide,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, FMTBcd, Provider, SqlExpr, ImgList,
  ComCtrls, StdCtrls, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxButtons, ExtCtrls, AdvPanel, DBClient, cxLookAndFeels,
  dxSkinsDefaultPainters, cxTextEdit, cxContainer, cxLabel, frxClass,
  frxDMPExport;

type
  TfrmBrowseInvoice = class(TfrmCxBrowse)
    PopupMenu1: TPopupMenu;
    HistoryPembayaran1: TMenuItem;
    PopupMenu2: TPopupMenu;
    UpdateStatusKembali1: TMenuItem;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    InputNoPajak1: TMenuItem;
    AdvPanel4: TAdvPanel;
    AdvPanel5: TAdvPanel;
    AdvPanel6: TAdvPanel;
    cxLabel1: TcxLabel;
    edtNopajak: TcxTextEdit;
    cxButton5: TcxButton;
    cxLabel2: TcxLabel;
    edtInvoice: TcxTextEdit;
    cxLabel3: TcxLabel;
    frxDotMatrixExport1: TfrxDotMatrixExport;
  procedure btnRefreshClick(Sender: TObject);
  procedure FormShow(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  procedure cxButton6Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    function cekbayar(anomor:string) : integer;
    procedure HistoryPembayaran1Click(Sender: TObject);
    procedure UpdateStatusKembali1Click(Sender: TObject);
    procedure cxGrdMasterStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
    procedure InputNoPajak1Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBrowseInvoice: TfrmBrowseInvoice;

implementation
   uses ufrmInvoice,Ulib, MAIN, uModuleConnection, uFrmbantuan,
  ufrmBayarSupplier;
{$R *.dfm}

procedure TfrmBrowseInvoice.btnRefreshClick(Sender: TObject);
begin
  Self.SQLMaster := 'select Nomor,Nobukti,Tanggal,Jthtempo,Memo,Supplier,NoPajak,Total,Retur,Ppn,(total-ifnull(ppn,0))-(ifnull(retur,0)/(if(ppn>0,if(tanggal<"2022/04/01",1.1,1.11),1))) Dpp,Bayar,Status_Bayar,Pajak '
                  + ' from (select Nomor,Nobukti,Tanggal ,Jthtempo,Memo ,Supplier, '
                  + ' NoPajak,Total,'
                  + '  Retur ,'
                  + ' Ppn,Bayar,Status_Bayar,Pajak'
                  + ' from allinv'
                  + ' where tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime)
                  + ' group by nomor ,tanggal ,memo ,supplier) final ';


  Self.SQLDetail := 'select Nomor,Kode , Nama,Satuan,Jumlah,Harga,Disc,'
                    + ' Nilai'
                    + ' from allinvdtl'
                    + ' where inv_tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime) ;
 Self.MasterKeyField := 'Nomor';
   inherited;
    cxGrdMaster.ApplyBestFit();
    cxGrdMaster.Columns[0].Width :=100;
    cxGrdMaster.Columns[1].Width :=100;
    cxGrdMaster.Columns[2].Width :=100;
    cxGrdMaster.Columns[3].Width :=100;
    cxGrdMaster.Columns[4].Width :=200;
    cxGrdMaster.Columns[5].Width :=200;
    cxGrdMaster.Columns[6].Width :=200;



    cxGrdMaster.Columns[8].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[8].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[9].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[9].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[7].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[7].Summary.FooterFormat:='###,###,###,###';
    cxGrdMaster.Columns[10].Summary.FooterKind:=skSum;
    cxGrdMaster.Columns[10  ].Summary.FooterFormat:='###,###,###,###';


    cxGrdDetail.Columns[2].Width :=200;
    cxGrdDetail.Columns[3].Width :=80;

end;

procedure TfrmBrowseInvoice.FormShow(Sender: TObject);
begin
    ShowWindowAsync(Handle, SW_MAXIMIZE);
  inherited;
  btnRefreshClick(Self);
end;

procedure TfrmBrowseInvoice.cxButton2Click(Sender: TObject);
var
  frmInvoice: TfrmInvoice;
begin
  inherited;
    if ActiveMDIChild.Caption <> 'Invoice' then
   begin
      frmInvoice  := frmmenu.ShowForm(TfrmInvoice) as TfrmInvoice;
      if frmInvoice.FLAGEDIT = false then 
      frmInvoice.edtNomor.Text := frmInvoice.getmaxkode;
   end;
   frmInvoice.Show;
end;

procedure TfrmBrowseInvoice.cxButton1Click(Sender: TObject);
var
  frmInvoice: TfrmInvoice;
begin
  inherited;
  If CDSMaster.FieldByname('Nomor').IsNull then exit;
  if ActiveMDIChild.Caption <> 'Invoice' then
   begin
//      ShowForm(TfrmBrowseBarang).Show;
      frmInvoice  := frmmenu.ShowForm(TfrmInvoice) as TfrmInvoice;
      frmInvoice.ID := CDSMaster.FieldByname('Nomor').AsString;
      frmInvoice.FLAGEDIT := True;
      frmInvoice.edtnOMOR.Text := CDSMaster.FieldByname('Nomor').AsString;
      frmInvoice.loaddataall(CDSMaster.FieldByname('Nomor').AsString);
      if cekbayar(CDSMaster.FieldByname('Nomor').AsString)=1 then
      begin
        ShowMessage('Transaksi ini sudah ada pembayaran,Tidak dapat di edit');
        frmInvoice.cxButton2.Enabled :=False;
        frmInvoice.cxButton1.Enabled :=False;
      end;
   end;
   frmInvoice.Show;
end;

procedure TfrmBrowseInvoice.cxButton6Click(Sender: TObject);
begin
  inherited;
  refreshdata;
end;

procedure TfrmBrowseInvoice.cxButton3Click(Sender: TObject);
begin
  inherited;
  frmInvoice.doslipInv(CDSMaster.FieldByname('Nomor').AsString);
end;

function TfrmBrowseInvoice.cekbayar(anomor:string) : integer;
var
  s:string;
  tsql:TSQLQuery;
begin
  Result := 0;
  s:='select inv_isbayar from tinv_hdr where inv_nomor =' + Quot(anomor) ;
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


procedure TfrmBrowseInvoice.HistoryPembayaran1Click(Sender: TObject);
var
    SQLbantuan :string;
    frmBayarsupplier: TfrmBayarsupplier;
begin
 sqlbantuan := ' select bysd_bys_nomor Nomor,bysd_inv_nomor NomorInv,bysD_bayar Bayar,bys_nilai Nilai '
+ ' from tbayarsup_dtl inner join tinv_hdr on bysd_inv_nomor=inv_nomor '
+ ' inner join tbayarsup_hdr on bysd_bys_nomor=bys_nomor '
+ ' where bysd_inv_nomor ='+ quot(CDSMaster.FieldByname('Nomor').AsString) ;
 Application.CreateForm(Tfrmbantuan,frmbantuan);
 frmBantuan.SQLMaster := SQLbantuan;
  frmBantuan.ShowModal;
  if varglobal <> '' then
  begin
      if ActiveMDIChild.Caption <> 'Pembayaran Supplier' then
   begin
//      ShowForm(TfrmBrowseBarang).Show;
      frmbayarsupplier  := frmmenu.ShowForm(Tfrmbayarsupplier) as Tfrmbayarsupplier;
      frmbayarsupplier.ID := varglobal;
      frmbayarsupplier.FLAGEDIT := True;
      frmbayarsupplier.edtnOMOR.Text := varglobal;
      frmbayarsupplier.loaddataall(varglobal);

   end;
   frmbayarsupplier.Show;

  end;
end;

procedure TfrmBrowseInvoice.UpdateStatusKembali1Click(Sender: TObject);
var
  s:string;
  tsql:TSQLQuery;
begin
    If CDSMaster.FieldByname('Nomor').IsNull then exit;
   if CDSMaster.FieldByname('pajak').AsString='0' then
   begin
     s:= 'Update tinv_hdr set inv_ispajak=1 where inv_nomor='+ Quot(CDSMaster.FieldByname('Nomor').AsString)+';';
       If CDSMaster.State <> dsEdit then CDSMaster.Edit;
          CDSMaster.FieldByname('pajak').AsString:='1';
          CDSMaster.Post;
   end
   else
   begin
     s:= 'Update tinv_hdr set inv_ispajak=0 where inv_nomor='+ Quot(CDSMaster.FieldByname('Nomor').AsString)+';';
     If CDSMaster.State <> dsEdit then CDSMaster.Edit;
     CDSMaster.FieldByname('pajak').AsString:='0';
     CDSMaster.Post;
   end;

   xExecQuery(s,frmMenu.conn);
   xCommit(frmMenu.conn);
   ShowMessage('Update Status Berhasil');


end;


procedure TfrmBrowseInvoice.cxGrdMasterStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var
  AColumn : TcxCustomGridTableItem;
begin
  AColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Pajak');

  if (AColumn <> nil)  and (ARecord <> nil) and (AItem <> nil) and
     (cVarToFloat(ARecord.Values[AColumn.Index]) > 0) then
    AStyle := cxStyle1;
end;


procedure TfrmBrowseInvoice.InputNoPajak1Click(Sender: TObject);
begin
  inherited;
   AdvPanel4.Visible := True;
    If CDSMaster.FieldByname('Nomor').IsNull then exit;
  edtInvoice.Text :=CDSMaster.FieldByname('Nomor').AsString;
  edtNopajak.text := CDSMaster.FieldByname('NoPajak').AsString;
  edtNopajak.setfocus;

end;

procedure TfrmBrowseInvoice.cxButton5Click(Sender: TObject);
var
  s:string;
begin
  inherited;
       s:= 'Update tinv_hdr set inv_nopajak='+quot(edtNopajak.Text)+' where inv_nomor='+ Quot(CDSMaster.FieldByname('Nomor').AsString)+';';
       If CDSMaster.State <> dsEdit then CDSMaster.Edit;
          CDSMaster.FieldByname('Nopajak').AsString:=edtNopajak.Text;
          CDSMaster.Post;
   xExecQuery(s,frmMenu.conn);
   xCommit(frmMenu.conn);
   ShowMessage('Update No Pajak Berhasil');

  AdvPanel4.Visible := False;
  edtNopajak.Clear;
  edtInvoice.Clear;
end;

end.

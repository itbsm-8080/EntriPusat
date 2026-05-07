unit ufrmBrowseHitungStok;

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
  cxButtons, ExtCtrls, AdvPanel, DBClient, cxLookAndFeels;

type
  TfrmBrowseHitungStok = class(TfrmCxBrowse)
    cxButton5: TcxButton;
    SaveDialog1: TSaveDialog;
    OpenDialog1: TOpenDialog;
  procedure btnRefreshClick(Sender: TObject);
  procedure FormShow(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  procedure cxButton6Click(Sender: TObject);
    procedure cxButton4Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmBrowseHitungStok: TfrmBrowseHitungStok;

implementation
   uses ufrmHitungStok,Ulib, MAIN, uModuleConnection;
{$R *.dfm}

procedure TfrmBrowseHitungStok.btnRefreshClick(Sender: TObject);
begin
  Self.SQLMaster := 'select hit_nomor Nomor,hit_tanggal Tanggal ,gdg_nama Gudang,hit_lokasi Lokasi '
                  + ' from thitungstok'
                  + ' inner join tgudang on hit_gdg_kode=gdg_kode'
                  + ' where hit_tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime)
                  + ' group by hit_nomor ';

  Self.SQLDetail := 'select hitd_hit_nomor Nomor,hitd_brg_kode Kode , brg_nama Nama,hitd_qty Jumlah,hitd_satuan Satuan,hitd_expired Expired'
                    + ' from thitungstok_dtl'
                    + ' inner join thitungstok on hitd_hit_nomor =hit_nomor'
                    + ' inner join tbarang on hitd_brg_kode=brg_kode'
                    + ' where hit_tanggal between ' + QuotD(startdate.DateTime) + ' and ' + QuotD(enddate.DateTime) ;
 Self.MasterKeyField := 'Nomor';
   inherited;
    cxGrdMaster.ApplyBestFit();
    cxGrdMaster.Columns[0].Width :=100;
    cxGrdMaster.Columns[1].Width :=100;
    cxGrdMaster.Columns[2].Width :=200;
    cxGrdMaster.Columns[3].Width :=200;



    cxGrdDetail.Columns[2].Width :=200;
    cxGrdDetail.Columns[3].Width :=80;

end;

procedure TfrmBrowseHitungStok.FormShow(Sender: TObject);
begin
    ShowWindowAsync(Handle, SW_MAXIMIZE);
  inherited;
  btnRefreshClick(Self);
end;

procedure TfrmBrowseHitungStok.cxButton2Click(Sender: TObject);
var
  frmHitungstok: TfrmHitungstok;
begin
  inherited;
    if ActiveMDIChild.Caption <> 'HITUNG STOK' then
   begin
      frmHitungstok  := frmmenu.ShowForm(TfrmHitungstok) as TfrmHitungstok;
      if frmHitungstok.FLAGEDIT = False then 
      frmHitungstok.edtNomor.Text := frmHitungstok.getmaxkode;
   end;
   frmHitungstok.Show;
end;

procedure TfrmBrowseHitungStok.cxButton1Click(Sender: TObject);
var
  frmHitungstok: TfrmHitungstok;
begin
  inherited;
  If CDSMaster.FieldByname('Nomor').IsNull then exit;
  if ActiveMDIChild.Caption <> 'HITUNGSTOK' then
   begin
//      ShowForm(TfrmBrowseBarang).Show;
      frmHitungstok  := frmmenu.ShowForm(TfrmHitungstok) as TfrmHitungstok;
      frmHitungstok.ID := CDSMaster.FieldByname('Nomor').AsString;
      frmHitungstok.FLAGEDIT := True;
      frmHitungstok.edtnOMOR.Text := CDSMaster.FieldByname('Nomor').AsString;
      frmHitungstok.loaddataALL(CDSMaster.FieldByname('Nomor').AsString);
   end;
   frmHitungstok.Show;
end;

procedure TfrmBrowseHitungStok.cxButton6Click(Sender: TObject);
begin
  inherited;
  refreshdata;
end;


procedure TfrmBrowseHitungStok.cxButton4Click(Sender: TObject);
var
  s:string;
begin
     try
       if not cekdelete(frmMenu.KDUSER,'frmHitungStok') then
      begin
         MessageDlg('Anda tidak berhak Menghapus di Modul ini',mtWarning, [mbOK],0);
         Exit;
      End;
      if MessageDlg('Yakin ingin hapus ?',mtCustom,
                                  [mbYes,mbNo], 0)= mrNo
      then Exit ;
       s:='delete from thitungstok '
        + ' where hit_nomor = ' + quot(CDSMaster.FieldByname('nomor').AsString) + ';' ;
      xExecQuery(s,frmmenu.conn);

       s:='delete from thitungstok_dtl '
        + ' where hitd_hit_nomor = ' + quot(CDSMaster.FieldByname('nomor').AsString) + ';' ;
      xExecQuery(s,frmmenu.conn);

      CDSMaster.Delete;
   except
     MessageDlg('Gagal Hapus',mtError, [mbOK],0);
     xRollback(frmMenu.conn);
     Exit;
   end;
    xCommit(frmMenu.conn);
end;
procedure TfrmBrowseHitungStok.cxButton5Click(Sender: TObject);
var
  s:string;
  tt :TStrings;
   i:integer;
begin
  inherited;
  if OpenDialog1.Execute then
  begin
  tt:=TStringList.Create;
  tt.LoadFromFile(OpenDialog1.FileName);
  try
    try
        for i:=0 to tt.Count -1 do
        begin
            xExecQuery(tt[i],frmMenu.conn);
        end;
      finally
        tt.Free
      end;
  except
     ShowMessage('Gagal Import');
     xRollback(frmMenu.conn);
     Exit;
  end;
        xCommit(frmMenu.conn);
        ShowMessage('Import data berhasil');

  end;
end;

end.

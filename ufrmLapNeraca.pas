unit ufrmLapNeraca;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids,  AdvGrid, ComCtrls, StdCtrls, AdvEdit, ExtCtrls,
  AdvPanel, AdvCGrid, BaseGrid,SqlExpr, DBAdvGrd, DB, DBClient, Provider,
  FMTBcd, RAWPrinter, StrUtils, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinsDefaultPainters, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBExtLookupComboBox, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxDBData, cxSpinEdit, cxCalendar, Menus, cxButtons, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxButtonEdit, cxCurrencyEdit,ExcelXP,ComObj,
  AdvCombo,DateUtils, cxPC, cxGridBandedTableView, cxGridDBBandedTableView;

type
  TfrmLapNeraca = class(TForm)
    AdvPanel1: TAdvPanel;
    lbljudul: TLabel;
    AdvPanel2: TAdvPanel;
    AdvPanel3: TAdvPanel;
    RAWPrinter1: TRAWPrinter;
    AdvPanel4: TAdvPanel;
    cxButton8: TcxButton;
    PopupMenu1: TPopupMenu;
    HapusRecord1: TMenuItem;
    OpenDialog1: TOpenDialog;
    edtTahun: TComboBox;
    Button2: TButton;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle2: TcxStyle;
    MainMenu1: TMainMenu;
    cxButton7: TcxButton;
    SaveDialog1: TSaveDialog;
    cxGrid1: TcxGrid;
    cxGrid1DBBandedTableView1: TcxGridDBBandedTableView;
    cxGrid1Level1: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    dtstprvdr1: TDataSetProvider;
    ds2: TDataSource;
    ds3: TClientDataSet;
    sqlqry1: TSQLQuery;
    cxStyle3: TcxStyle;
    clPasiva: TcxGridDBBandedColumn;
    clNilaiPasiva: TcxGridDBBandedColumn;
    Label1: TLabel;
    cbbBulan: TAdvComboBox;
    cxGrid2: TcxGrid;
    cxGridDBBandedTableView1: TcxGridDBBandedTableView;
    cxGridDBBandedColumn1: TcxGridDBBandedColumn;
    cxGridDBBandedColumn2: TcxGridDBBandedColumn;
    cxGridLevel1: TcxGridLevel;
    DataSetProvider1: TDataSetProvider;
    DataSource1: TDataSource;
    ClientDataSet1: TClientDataSet;
    SQLQuery1: TSQLQuery;
    MainMenu2: TMainMenu;
    Label2: TLabel;
    Label3: TLabel;
    cbbbulan2: TAdvComboBox;
    edttahun2: TComboBox;
    cxGridDBBandedTableView1Column1: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column1: TcxGridDBBandedColumn;
    cxGridDBBandedTableView1Column2: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column2: TcxGridDBBandedColumn;
    cxGridDBBandedTableView1Column3: TcxGridDBBandedColumn;
    cxGrid1DBBandedTableView1Column3: TcxGridDBBandedColumn;
    cxButton1: TcxButton;
    procedure Button2Click(Sender: TObject);
    procedure loaddata ;
    procedure cxButton7Click(Sender: TObject);
    procedure cxButton8Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    private
     buttonSelected  : integer;
     FID : STRING;
     FFLAGEDIT: Boolean;
     xtotal : Double;
      { Private declarations }
     protected
  public
    property ID: string read FID write FID;
    property FLAGEDIT: Boolean read FFLAGEDIT write FFLAGEDIT;
    { Public declarations }
  end;

var
  frmLapNeraca: TfrmLapNeraca;

implementation

uses MAIN,uModuleConnection,uFrmbantuan,Ulib,uReport,cxgridExportlink;

{$R *.dfm}


procedure TfrmLapNeraca.Button2Click(Sender: TObject);
begin
loaddata;
end;

procedure TfrmLapNeraca.loaddata ;
var
  s,ssql :string;
  tsql : TSQLQuery;
  i:integer;
  atotal :Double;
begin
  s:='set @p1='+IntToStr(cbbBulan.ItemIndex+1)+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @p2='+edttahun.Text+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @l1='+IntToStr(cbbBulan2.ItemIndex+1)+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @l2='+edttahun2.Text+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @tipe="D";';
   xExecQuery(s,frmmenu.conn);

  ssql := 'select *,nilai2/nilai*100 ratio from (SELECT cabang,kol_id,rek_kode,keterangan,akun,nilai,'
+ ' (SELECT nilai FROM jurnallalu WHERE rek_kode=y.rek_kode AND cabang=y.cabang) nilai2 '
+ '  FROM jurnal y ) final ';

        ds3.Close;
        sqlqry1.SQLConnection := frmMenu.conn;
        sqlqry1.SQL.Text := ssql;
        ds3.open;

 s:='set @p1='+IntToStr(cbbBulan.ItemIndex+1)+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @p2='+edttahun.Text+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @l1='+IntToStr(cbbBulan2.ItemIndex+1)+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @l2='+edttahun2.Text+';';
   xExecQuery(s,frmmenu.conn);
  s:='set @tipe="K";';
   xExecQuery(s,frmmenu.conn);

  ssql := 'select *,nilai2/nilai*100 ratio from (SELECT cabang,kol_id,rek_kode,keterangan,akun,nilai,'
+ ' (SELECT nilai FROM jurnallalu WHERE rek_kode=y.rek_kode AND cabang=y.cabang) nilai2 '
+ '  FROM jurnal y ) final ';
        ClientDataSet1.Close;
        SQLQuery1.SQLConnection := frmMenu.conn;
        SQLQuery1.SQL.Text := ssql;
        ClientDataSet1.open;


end;

procedure TfrmLapNeraca.cxButton7Click(Sender: TObject);
var
  Save_Cursor:TCursor;
  XLApp: Variant;
  Sheet: Variant;
  i,acol, iCol,jRow : Integer;
  v   : Variant;
  S:string;

begin
if SaveDialog1.Execute then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1,True,True,True);

//  acol:=0;
//   Save_Cursor := Screen.Cursor;
//   Screen.Cursor := crHourglass;
//   try
//      XLApp := CreateOLEObject('Excel.Application');
//      XLApp.Visible := True;
//      XLApp.Workbooks.Add[XLWBatWorksheet];
//      XLApp.Workbooks[1].Worksheets[1].Name := 'Sheet1';
//      Sheet := XLApp.Workbooks[1].Worksheets['Sheet1'];
//      // aktiva
//      jRow := 1;
//         Sheet.Cells[1,1] := Self.Caption;
//         Sheet.Cells[2,1] := 'Periode     :' + cbbBulan.Text + ' Tahun : ' + edtTahun.Text ;
//         Sheet.Cells[3,1] := 'AKTIVA';
//         Sheet.Cells[3,5] := 'PASIVA';
//
//
//
//
//         for i:=4 to ds3.FieldList.Count-1 do
//         begin
//            Sheet.Cells[4,i-3] := ds3.FieldList.Fields[i].FieldName;
//         end;
//      ds3.First;
//
//      jRow:=5;
//
//      while not ds3.EOF do
//      begin
//         for iCol := 5 to ds3.FieldCount do
//         begin
//            v := ds3.Fields[iCol-1].Text;
//            Sheet.Cells[jRow, iCol-4] := v;
//         end;
//         Inc(jRow);
//         ds3.Next;
//      end;
//      if acol =0 then
//         acol :=i;
//            Sheet.Range[Sheet.cells[4,1],Sheet.cells[jrow-1,acol-5]].Borders.Weight := 2;
//       for i := 1 to acol do
//         XLApp.Workbooks[1].WorkSheets['Sheet1'].Columns[i].EntireColumn.Autofit;
//
//    // pasiva
//      jRow := 1;
//
//         for i:=4 to ClientDataSet1.FieldList.Count-1 do
//         begin
//            Sheet.Cells[4,i-1] := ClientDataSet1.FieldList.Fields[i].FieldName;
//         end;
//      ClientDataSet1.First;
//
//      jRow:=5;
//
//      while not ClientDataSet1.EOF do
//      begin
//         for iCol := 7 to ClientDataSet1.FieldCount do
//         begin
//            v := ClientDataSet1.Fields[iCol-1].Text;
//            Sheet.Cells[jRow, iCol-2] := v;
//         end;
//         Inc(jRow);
//         ClientDataSet1.Next;
//      end;
//      if acol =0 then
//         acol :=i;
//            Sheet.Range[Sheet.cells[4,4],Sheet.cells[jrow-1,acol-2]].Borders.Weight := 2;
//       for i := 1 to acol do
//         XLApp.Workbooks[1].WorkSheets['Sheet1'].Columns[i].EntireColumn.Autofit;
//
//
//   finally
//      Screen.Cursor := Save_Cursor;
//   end;
end;



procedure TfrmLapNeraca.cxButton8Click(Sender: TObject);
begin
Release;
end;

procedure TfrmLapNeraca.cxButton1Click(Sender: TObject);
begin
if SaveDialog1.Execute then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid2,True,True,True);


//  cxGrdMaster.DataController.CollapseDetails;
end;

end.

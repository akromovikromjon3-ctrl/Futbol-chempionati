//---------------------------------------------------------------------------
// Unit1.h - Futbolchilar formasi (C++ Builder 6 + ADO + MySQL ODBC)
//---------------------------------------------------------------------------
#ifndef Unit1H
#define Unit1H
//---------------------------------------------------------------------------
#include <Classes.hpp>
#include <Controls.hpp>
#include <StdCtrls.hpp>
#include <Forms.hpp>
#include <ADODB.hpp>
#include <DB.hpp>
#include <DBCtrls.hpp>
#include <DBGrids.hpp>
#include <ExtCtrls.hpp>
#include <Grids.hpp>
#include <ComCtrls.hpp>
//---------------------------------------------------------------------------
class TForm1 : public TForm
{
__published:    // IDE boshqaradigan komponentalar (Unit1.dfm bilan mos)
    TADOConnection *ADOConnection1;
    TADOQuery      *ADOQuery1;
    TDataSource    *DataSource1;
    TPanel         *Panel1;
    TLabel         *Label1;
    TLabel         *Label2;
    TLabel         *Label3;
    TLabel         *Label4;
    TEdit          *EditQidir;
    TComboBox      *CmbUstun;
    TEdit          *EditMin;
    TEdit          *EditMax;
    TComboBox      *CmbSaralash;
    TButton        *BtnQidir;
    TButton        *BtnTozala;
    TDBGrid        *DBGrid1;
    TDBNavigator   *DBNavigator1;
    TStatusBar     *StatusBar1;

private:        // ichki funksiyalar
    bool FYuklanmoqda;                          // qayta-qayta yuklanishdan himoya
    void __fastcall MalumotYukla();             // SQL so'rovni qurib, ma'lumotni yuklaydi
    void __fastcall UstunlarniSozla();          // grid sarlavhalari, kenglik, format
    void __fastcall HolatniYangila();           // status bar

    // Hodisa ishlovchilari (konstruktorda kod orqali ulanadi)
    void __fastcall BtnQidirClick(TObject *Sender);
    void __fastcall BtnTozalaClick(TObject *Sender);
    void __fastcall EditQidirChange(TObject *Sender);
    void __fastcall EditQidirKeyPress(TObject *Sender, char &Key);
    void __fastcall RaqamKeyPress(TObject *Sender, char &Key);
    void __fastcall CmbChange(TObject *Sender);
    void __fastcall ADOQuery1NewRecord(TDataSet *DataSet);
    void __fastcall ADOQuery1AfterPostDelete(TDataSet *DataSet);

public:
    __fastcall TForm1(TComponent* Owner);
};
//---------------------------------------------------------------------------
extern PACKAGE TForm1 *Form1;
//---------------------------------------------------------------------------
#endif

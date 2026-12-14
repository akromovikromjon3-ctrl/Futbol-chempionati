//---------------------------------------------------------------------------
// Unit1.cpp - Futbolchilar: ko'rish, qo'shish, tahrirlash, o'chirish,
//             ustun bo'yicha qidirish, narx oralig'i bo'yicha filtr, saralash.
// C++ Builder 6 + ADO (MSDASQL) + MySQL ODBC ANSI Driver (DSN: futbol_dsn)
//---------------------------------------------------------------------------
#include <vcl.h>
#include <stdlib.h>
#pragma hdrstop

#include "Unit1.h"
//---------------------------------------------------------------------------
#pragma package(smart_init)
#pragma resource "*.dfm"

TForm1 *Form1;

//---------------------------------------------------------------------------
// Ruxsat etilgan ustunlar ("oq ro'yxat"). SQL'ga faqat shu nomlar qo'shiladi,
// foydalanuvchi matni esa faqat PARAMETR orqali uzatiladi (SQL injection yo'q).
//---------------------------------------------------------------------------
static const int   USTUN_SONI = 4;
static const char* USTUNLAR[USTUN_SONI]      = { "ism", "familiya", "pozitsiya", "millati" };
static const char* USTUN_NOMLARI[USTUN_SONI] = { "Ism", "Familiya", "Pozitsiya", "Millati" };

static const int   SARALASH_SONI = 6;
static const char* SARALASH_SQL[SARALASH_SONI] = {
    "id ASC",
    "narxi_eur ASC",
    "narxi_eur DESC",
    "familiya ASC, ism ASC",
    "pozitsiya ASC, familiya ASC",
    "raqam ASC"
};
static const char* SARALASH_NOMLARI[SARALASH_SONI] = {
    "ID bo'yicha",
    "Narxi: o'sish (ASC)",
    "Narxi: kamayish (DESC)",
    "Familiya (A-Z)",
    "Pozitsiya (A-Z)",
    "Raqam bo'yicha"
};

//---------------------------------------------------------------------------
// Konstruktor: .dfm yuklangandan keyin ishlaydi - shu yerda sozlaymiz
//---------------------------------------------------------------------------
__fastcall TForm1::TForm1(TComponent* Owner)
    : TForm(Owner), FYuklanmoqda(false)
{
    // 1) Login oynasi chiqmasin (Object Inspector'da ham false qilingan)
    ADOConnection1->LoginPrompt = false;

    // 2) ComboBox'larni to'ldirish
    CmbUstun->Style = csDropDownList;
    CmbUstun->Items->Clear();
    for (int i = 0; i < USTUN_SONI; i++)
        CmbUstun->Items->Add(USTUN_NOMLARI[i]);
    CmbUstun->ItemIndex = 0;

    CmbSaralash->Style = csDropDownList;
    CmbSaralash->Items->Clear();
    for (int i = 0; i < SARALASH_SONI; i++)
        CmbSaralash->Items->Add(SARALASH_NOMLARI[i]);
    CmbSaralash->ItemIndex = 0;

    // 3) Hodisalarni kod orqali ulash (Object Inspector'da qo'lda ulash shart emas)
    BtnQidir->OnClick       = BtnQidirClick;
    BtnTozala->OnClick      = BtnTozalaClick;
    EditQidir->OnChange     = EditQidirChange;     // yozish bilan jonli qidiruv
    EditQidir->OnKeyPress   = EditQidirKeyPress;   // Enter bosilganda qidirish
    EditMin->OnKeyPress     = RaqamKeyPress;       // faqat raqam
    EditMax->OnKeyPress     = RaqamKeyPress;
    CmbUstun->OnChange      = CmbChange;
    CmbSaralash->OnChange   = CmbChange;
    ADOQuery1->OnNewRecord  = ADOQuery1NewRecord;
    ADOQuery1->AfterPost    = ADOQuery1AfterPostDelete;
    ADOQuery1->AfterDelete  = ADOQuery1AfterPostDelete;

    // 4) Bazaga ulanish va birinchi yuklash
    try
    {
        if (!ADOConnection1->Connected)
            ADOConnection1->Connected = true;
        MalumotYukla();
    }
    catch (Exception &e)
    {
        ShowMessage("Bazaga ulanishda xatolik:\n" + e.Message +
                    "\n\nODBC DSN (futbol_dsn, 32-bit) va MySQL server ishlayotganini tekshiring.");
    }
}

//---------------------------------------------------------------------------
// Asosiy funksiya: filtr shartlaridan xavfsiz SQL quradi va ma'lumotni yuklaydi
//---------------------------------------------------------------------------
void __fastcall TForm1::MalumotYukla()
{
    if (FYuklanmoqda) return;
    FYuklanmoqda = true;

    try
    {
        // Gridda tahrirlanayotgan yozuv bo'lsa - avval saqlaymiz
        if (ADOQuery1->Active &&
            (ADOQuery1->State == dsEdit || ADOQuery1->State == dsInsert))
            ADOQuery1->Post();

        AnsiString matn = EditQidir->Text.Trim();
        AnsiString minS = EditMin->Text.Trim();
        AnsiString maxS = EditMax->Text.Trim();

        int u = CmbUstun->ItemIndex;
        if (u < 0 || u >= USTUN_SONI) u = 0;
        int s = CmbSaralash->ItemIndex;
        if (s < 0 || s >= SARALASH_SONI) s = 0;

        // --- SQL so'rovni qurish (qiymatlar faqat :parametr orqali) ---
        AnsiString sql =
            "SELECT id, jamoa_id, ism, familiya, pozitsiya, raqam, millati, tugilgan_kuni, narxi_eur "
            "FROM futbolchilar WHERE 1=1";

        if (!matn.IsEmpty())
            sql += AnsiString(" AND ") + USTUNLAR[u] + " LIKE :qidiruv";
        if (!minS.IsEmpty())
            sql += " AND narxi_eur >= :minnarx";
        if (!maxS.IsEmpty())
            sql += " AND narxi_eur <= :maxnarx";

        sql += AnsiString(" ORDER BY ") + SARALASH_SQL[s];

        ADOQuery1->DisableControls();
        try
        {
            ADOQuery1->Close();
            ADOQuery1->SQL->Text = sql;   // parametrlar avtomatik aniqlanadi

            if (!matn.IsEmpty())
                ADOQuery1->Parameters->ParamByName("qidiruv")->Value = "%" + matn + "%";
            if (!minS.IsEmpty())
                ADOQuery1->Parameters->ParamByName("minnarx")->Value = atof(minS.c_str());
            if (!maxS.IsEmpty())
                ADOQuery1->Parameters->ParamByName("maxnarx")->Value = atof(maxS.c_str());

            ADOQuery1->Open();
            UstunlarniSozla();
        }
        __finally
        {
            ADOQuery1->EnableControls();
        }

        HolatniYangila();
    }
    catch (Exception &e)
    {
        ShowMessage("So'rovni bajarishda xatolik:\n" + e.Message);
    }

    FYuklanmoqda = false;
}

//---------------------------------------------------------------------------
// Grid ustunlarining sarlavhasi, kengligi va narx formati
//---------------------------------------------------------------------------
void __fastcall TForm1::UstunlarniSozla()
{
    const char* maydon[]   = { "id", "jamoa_id", "ism", "familiya", "pozitsiya", "raqam", "millati", "tugilgan_kuni", "narxi_eur" };
    const char* sarlavha[] = { "ID", "Jamoa ID", "Ism", "Familiya", "Pozitsiya", "Raqam", "Millati", "Tug'ilgan kuni", "Narxi (EUR)" };
    const int   kenglik[]  = { 5, 9, 14, 16, 16, 7, 15, 13, 15 };

    for (int i = 0; i < 9; i++)
    {
        TField *f = ADOQuery1->FindField(maydon[i]);
        if (f)
        {
            f->DisplayLabel = sarlavha[i];
            f->DisplayWidth = kenglik[i];
        }
    }

    // id - AUTO_INCREMENT, qo'lda o'zgartirilmaydi
    TField *fid = ADOQuery1->FindField("id");
    if (fid)
    {
        fid->ReadOnly = true;
        fid->Required = false;
    }

    // Narxni 180 000 000 ko'rinishida chiqarish
    TNumericField *fm = dynamic_cast<TNumericField*>(ADOQuery1->FindField("narxi_eur"));
    if (fm)
        fm->DisplayFormat = "#,##0";
}

//---------------------------------------------------------------------------
void __fastcall TForm1::HolatniYangila()
{
    StatusBar1->SimplePanel = true;
    StatusBar1->SimpleText  = "  Topilgan futbolchilar: " + IntToStr(ADOQuery1->RecordCount) +
                              "   |   Baza: futbol_chempionati.futbolchilar";
}

//---------------------------------------------------------------------------
// Hodisalar
//---------------------------------------------------------------------------
void __fastcall TForm1::BtnQidirClick(TObject *Sender)
{
    MalumotYukla();
}

void __fastcall TForm1::BtnTozalaClick(TObject *Sender)
{
    // OnChange vaqtincha o'chiriladi, aks holda har bir tozalashda qayta yuklanadi
    EditQidir->OnChange = NULL;
    EditQidir->Clear();
    EditMin->Clear();
    EditMax->Clear();
    CmbUstun->ItemIndex    = 0;
    CmbSaralash->ItemIndex = 0;
    EditQidir->OnChange = EditQidirChange;

    MalumotYukla();
    EditQidir->SetFocus();
}

void __fastcall TForm1::EditQidirChange(TObject *Sender)
{
    MalumotYukla();               // jonli qidiruv
}

void __fastcall TForm1::EditQidirKeyPress(TObject *Sender, char &Key)
{
    if (Key == 13)                // Enter
    {
        Key = 0;
        MalumotYukla();
    }
}

void __fastcall TForm1::RaqamKeyPress(TObject *Sender, char &Key)
{
    // Faqat raqam, Backspace va Enter
    if (Key == 13) { Key = 0; MalumotYukla(); return; }
    if (!((Key >= '0' && Key <= '9') || Key == 8))
        Key = 0;
}

void __fastcall TForm1::CmbChange(TObject *Sender)
{
    MalumotYukla();
}

void __fastcall TForm1::ADOQuery1NewRecord(TDataSet *DataSet)
{
    // Yangi futbolchi uchun majburiy maydonlarga standart qiymatlar
    // (jamoa_id = 1 Manchester City — jamoalar jadvalida mavjud ID)
    DataSet->FieldByName("jamoa_id")->AsInteger = 1;
    DataSet->FieldByName("raqam")->AsInteger = 10;
    DataSet->FieldByName("tugilgan_kuni")->AsDateTime = EncodeDate(2000, 1, 1);
    DataSet->FieldByName("narxi_eur")->AsFloat = 0;
}

void __fastcall TForm1::ADOQuery1AfterPostDelete(TDataSet *DataSet)
{
    HolatniYangila();
}
//---------------------------------------------------------------------------

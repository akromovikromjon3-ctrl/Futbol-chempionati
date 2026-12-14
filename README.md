# Futbol chempionati: C++ Builder 6 + MySQL va PHP + MySQL

Ushbu loyiha **15-amaliy mashg‘ulot (C++ Builder 6 + MySQL)** va **9.2-amaliy mashg‘ulot (PHP + MySQL)** talablari asosida **`futbol_chempionati`** ma’lumotlar bazasi uchun tayyorlangan.

## Umumiy ma’lumotlar

| Parametr | Qiymat |
|---|---|
| Server | `localhost`, port `3306`, foydalanuvchi `root`, parol `root` |
| Baza | `futbol_chempionati` |
| Asosiy jadval | `futbolchilar` (`id`, `jamoa_id`, `ism`, `familiya`, `pozitsiya`, `raqam`, `millati`, `tugilgan_kuni`, `narxi_eur`) |
| Bog‘langan jadvallar | `jamoalar`, `ligalar` |

## Papka tarkibi

```text
futbol_loyiha/
├── README.md                     <- shu yo‘riqnoma
├── 1-qism_CppBuilder6/
│   ├── Project1.cpp              <- dastur kirish nuqtasi
│   ├── Unit1.h                   <- forma sinfi (komponentalar e’loni)
│   ├── Unit1.cpp                 <- to‘liq kod: yuklash, qidirish, narx filtri, saralash
│   └── Unit1.dfm                 <- tayyor forma (barcha komponentalar sozlangan)
└── 2-qism_PHP/
    └── futbol_web/               <- shu papkani C:\xampp\htdocs\ ga ko‘chiring
        ├── database.sql          <- futbol_chempionati to‘liq bazasi (6 liga, 110 klub, futbolchilar...)
        ├── db.php                <- mysqli_connect, xatolarni tekshirish, UTF-8 (utf8mb4)
        └── index.php             <- CRUD + JOIN + qidirish + liga filtri + saralash + CSS
```

> ⚠️ **AVVAL BAZANI TEKSHIRING.** Agar kompyuteringizda `futbol_chempionati` bazasi hali yaratilmagan bo‘lsa:
> XAMPP Control Panel → **Apache** va **MySQL** → **Start** →
> `http://localhost/phpmyadmin` → **Import** → `2-qism_PHP/futbol_web/database.sql` → **Import**.
> *(Agar baza oldindan yaratilgan bo‘lsa, qayta import qilish shart emas).*

---

## 1-QISM: C++ BUILDER 6 + MYSQL (DESKTOP)

### 1.1. ODBC ulanish (bosqichma-bosqich)

C++ Builder 6 — **32-bitli** dastur, shuning uchun drayver ham, DSN ham **32-bitli** bo‘lishi shart.

1. **MySQL Connector/ODBC**ning **32-bit (x86)** MSI'sini o‘rnating (masalan 8.0.x yoki 5.2; **Visual C++ Redistributable (x86)** ham kerak bo‘lishi mumkin).
2. `Win + R` → `C:\Windows\SysWOW64\odbcad32.exe` (bu **32-bitli** ODBC administratori).
3. **User DSN** → **Add…** → **MySQL ODBC 8.0 ANSI Driver** (yoki 5.x ANSI Driver) → **Finish**.
4. Oynani to‘ldiring:

   | Maydon | Qiymat |
   |---|---|
   | Data Source Name | `futbol_dsn` |
   | TCP/IP Server | `localhost` |
   | Port | `3306` |
   | User | `root` |
   | Password | `root` |
   | Database | `futbol_chempionati` |

5. **Details >>**:
   - ✔ **Return matched rows instead of affected rows** *(busiz DBGrid'da tahrirlaganda "Row cannot be located for updating" xatosi chiqadi)*;
   - **Character Set** = `utf8` (yoki kirill uchun `cp1251`).
6. **Test** → *Connection successful* → **OK**.

### 1.2. Loyihani ochish

**1-usul — tayyor fayllar bilan (tezroq):**

1. C++ Builder 6 → **File → New → Application**.
2. **File → Save Project As…** → bo‘sh papkaga saqlang (`Unit1.cpp` va `Project1.bpr` nomlari bilan).
3. C++ Builder'ni yoping. `1-qism_CppBuilder6/` ichidagi `Unit1.h`, `Unit1.cpp`, `Unit1.dfm` (va xohlasangiz `Project1.cpp`) fayllarini shu papkadagilarning **ustiga ko‘chiring**.
4. `Project1.bpr` ni qayta oching → **`F9`**.

**2-usul — qo‘lda (darsda ko‘rsatish uchun):** komponentalarni palitradan qo‘yib, quyidagi jadval bo‘yicha sozlang, so‘ng `Unit1.h` va `Unit1.cpp` kodini joylang.

### 1.3. Komponentalar va Object Inspector sozlamalari

| Palitra | Komponenta (Name) | Xususiyat | Qiymat |
|---|---|---|---|
| **ADO** | `ADOConnection1` | `ConnectionString` | `…` → *Build* → **Microsoft OLE DB Provider for ODBC Drivers** → *Use data source name*: `futbol_dsn`, User: `root` → *Test Connection* |
| | | `LoginPrompt` | `false` |
| | | `Connected` | `true` *(yoki kod orqali ulanadi)* |
| **ADO** | `ADOQuery1` | `Connection` | `ADOConnection1` |
| | | `SQL` | `SELECT * FROM futbolchilar` |
| | | `CursorLocation` / `LockType` | `clUseClient` / `ltOptimistic` |
| | | `Active` | `true` *(dastur ishga tushganda kod o‘zi ochadi)* |
| **Data Access** | `DataSource1` | `DataSet` | `ADOQuery1` |
| **Data Controls** | `DBGrid1` | `DataSource` / `Align` | `DataSource1` / `alClient` |
| **Data Controls** | `DBNavigator1` | `DataSource` / `Align` | `DataSource1` / `alBottom`, `ConfirmDelete = true` |
| **Standard** | `Panel1` | `Align` / `Height` | `alTop` / `48` |
| **Standard** | `EditQidir`, `EditMin`, `EditMax` | `Text` | bo‘sh |
| **Standard** | `CmbUstun`, `CmbSaralash` | `Style` | `csDropDownList` (elementlari kodda to‘ldiriladi) |
| **Standard** | `BtnQidir` / `BtnTozala` | `Caption` | `Qidirish` / `Tozalash` |
| **Win32** | `StatusBar1` | `SimplePanel` | `true` |

### 1.4. Dastur imkoniyatlari

- `futbolchilar` jadvalini `DBGrid` da ko‘rish; `DBNavigator` orqali qo‘shish (`+`), tahrirlash (`▲`), saqlash (`✔`) va o‘chirish (`−`).
- Yangi futbolchi qo‘shilganda `jamoa_id = 1`, `raqam = 10`, `tugilgan_kuni = 2000-01-01`, `narxi_eur = 0` standart qiymatlari avtomatik qo‘yiladi (foreign key xatosi chiqmasligi uchun).
  - Masalan, tez-tez kerak bo‘ladigan `jamoa_id` lar: `1` (Manchester City), `2` (Arsenal), `3` (Liverpool), `21` (Real Madrid), `22` (FC Barcelona), `97` (Nasaf Qarshi), `101` (Paxtakor Toshkent), `102` (Neftchi Farg`ona). Jami `1` dan `110` gacha.
- **Qidirish:** tanlangan ustun (`ism`, `familiya`, `pozitsiya`, `millati`) bo‘yicha jonli `LIKE` qidiruv.
- **Filtr:** transfer narxi oralig‘i (`min`–`max` EUR).
- **Saralash:** ID, Narxi ASC/DESC, Familiya, Pozitsiya, Raqam bo‘yicha.

---

## 2-QISM: PHP + MYSQL (VEB)

1. `2-qism_PHP/futbol_web` papkasini `C:\xampp\htdocs\futbol_web` ga ko‘chiring.
2. Agar MySQL parolingiz bo‘sh bo‘lmasa, `db.php` ichidagi `DB_PASS` qatoriga parolingizni yozing.
3. Brauzerda oching: **http://localhost/futbol_web/**

### Imkoniyatlar:

- **CRUD:** `INSERT` (qo‘shish), `SELECT` (ro‘yxat), `UPDATE` (tahrirlash), `DELETE` (tasdiqlab o‘chirish) — hammasi bitta sahifada.
- **Jamoalar ro‘yxati (`JOIN`):** yangi futbolchi qo‘shishda jamoa ID sini yodlash shart emas — ligalar bo‘yicha guruhlangan tayyor ro‘yxatdan tanlanadi.
- **Qidirish va Filtr:** ism, familiya, jamoa yoki millat bo‘yicha qidirish (sariq `<mark>` bilan ajratadi) + liga bo‘yicha filtr.
- **Saralash:** Narxi ASC/DESC (ustun sarlavhasini bosing yoki ro‘yxatdan tanlang), ID, Ism, Raqam.
- **Statistika:** futbolchilar soni, jami transfer qiymati (€) va o‘rtacha narx (€).

---

## Tez-tez uchraydigan xatolar

| Xato | Sababi va yechimi |
|---|---|
| *Data source name not found and no default driver specified* | DSN 64-bitli administratorda yaratilgan. `SysWOW64\odbcad32.exe` orqali `futbol_dsn` ni qayta yarating. |
| *Row cannot be located for updating* | DSN'da **Return matched rows instead of affected rows** belgilanmagan. |
| Login/parol oynasi chiqyapti | `ADOConnection1 → LoginPrompt = false`. |
| *Cannot add or update a child row: a foreign key constraint fails* | C++ Builder'da `jamoa_id` ustuniga `jamoalar` jadvalida mavjud bo‘lgan ID (`1` dan `110` gacha) kiriting. |
| PHP: *Ma’lumotlar bazasiga ulanib bo‘lmadi* | XAMPP'da MySQL ishlamayapti, `futbol_chempionati` bazasi yaratilmagan yoki `db.php` dagi parol/port noto‘g‘ri. |
| MySQL 3306-portda ishga tushmayapti | Kompyuteringizdagi boshqa MySQL xizmati portni band qilgan. Services'dan uni to‘xtating yoki `my.ini` da portni o‘zgartiring. |

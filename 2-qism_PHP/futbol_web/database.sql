-- =====================================================================
-- KURS ISHI / AMALIY ISH: FUTBOL CHEMPIONATI MA'LUMOTLAR BAZASI
-- Mavzu: Top 5 Yevropa ligalari va O'zbekiston Superligasi
-- Muallif: Talaba
-- Baza turi: MySQL
-- =====================================================================

-- 1. Avval mavjud bo'lsa bazani o'chirib, yangidan yaratamiz
DROP DATABASE IF EXISTS futbol_chempionati;
CREATE DATABASE futbol_chempionati
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE futbol_chempionati;

-- =====================================================================
-- 2. JADVALLARNI YARATISH (TABLES)
-- =====================================================================

-- 2.1. Ligalar jadvali (Top 5 Yevropa ligalari va O'zbekiston ligasi)
CREATE TABLE ligalar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nomi VARCHAR(100) NOT NULL,
    davlat VARCHAR(50) NOT NULL,
    mavsum VARCHAR(20) NOT NULL
);

-- 2.2. Klublar (Jamoalar) jadvali
CREATE TABLE jamoalar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    liga_id INT NOT NULL,
    nomi VARCHAR(100) NOT NULL,
    qisqartma VARCHAR(10) NOT NULL,
    shahar VARCHAR(50) NOT NULL,
    stadion VARCHAR(100) NOT NULL,
    tashkil_topgan_yil INT,
    FOREIGN KEY (liga_id) REFERENCES ligalar(id) ON DELETE CASCADE
);

-- 2.3. Murabbiylar jadvali (Har bir klubga bitta bosh murabbiy)
CREATE TABLE murabbiylar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jamoa_id INT NOT NULL UNIQUE,
    ism VARCHAR(50) NOT NULL,
    familiya VARCHAR(50) NOT NULL,
    millati VARCHAR(50) NOT NULL,
    tugilgan_kuni DATE NOT NULL,
    FOREIGN KEY (jamoa_id) REFERENCES jamoalar(id) ON DELETE CASCADE
);

-- 2.4. Hakamlar jadvali (O'yinlarni boshqaruvchi hakamlar)
CREATE TABLE hakamlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ism VARCHAR(50) NOT NULL,
    familiya VARCHAR(50) NOT NULL,
    millati VARCHAR(50) NOT NULL,
    tugilgan_kuni DATE NOT NULL,
    fifa_toifasi BOOLEAN DEFAULT TRUE
);

-- 2.5. Futbolchilar jadvali
CREATE TABLE futbolchilar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    jamoa_id INT NOT NULL,
    ism VARCHAR(50) NOT NULL,
    familiya VARCHAR(50) NOT NULL,
    pozitsiya VARCHAR(30) NOT NULL,
    raqam INT NOT NULL,
    millati VARCHAR(50) NOT NULL,
    tugilgan_kuni DATE NOT NULL,
    narxi_eur DECIMAL(12, 2) DEFAULT 0,
    FOREIGN KEY (jamoa_id) REFERENCES jamoalar(id) ON DELETE CASCADE
);

-- 2.6. Turnir jadvali (Jamoalarning ochkolari va natijalari)
CREATE TABLE turnir_jadvali (
    id INT AUTO_INCREMENT PRIMARY KEY,
    liga_id INT NOT NULL,
    jamoa_id INT NOT NULL UNIQUE,
    oyinlarsoni INT DEFAULT 0,
    galaba INT DEFAULT 0,
    durang INT DEFAULT 0,
    maglubiyat INT DEFAULT 0,
    urilgan_gol INT DEFAULT 0,
    otkazilgan_gol INT DEFAULT 0,
    toflar_farqi INT DEFAULT 0,
    ochko INT DEFAULT 0,
    FOREIGN KEY (liga_id) REFERENCES ligalar(id) ON DELETE CASCADE,
    FOREIGN KEY (jamoa_id) REFERENCES jamoalar(id) ON DELETE CASCADE
);

-- 2.7. O'yinlar jadvali
CREATE TABLE oyinlar (
    id INT AUTO_INCREMENT PRIMARY KEY,
    liga_id INT NOT NULL,
    mezbon_jamoa_id INT NOT NULL,
    mehmon_jamoa_id INT NOT NULL,
    hakam_id INT,
    oyin_sanasi DATETIME NOT NULL,
    mezbon_gol INT DEFAULT NULL,
    mehmon_gol INT DEFAULT NULL,
    holati VARCHAR(20) DEFAULT 'Tugagan',
    FOREIGN KEY (liga_id) REFERENCES ligalar(id) ON DELETE CASCADE,
    FOREIGN KEY (mezbon_jamoa_id) REFERENCES jamoalar(id) ON DELETE CASCADE,
    FOREIGN KEY (mehmon_jamoa_id) REFERENCES jamoalar(id) ON DELETE CASCADE,
    FOREIGN KEY (hakam_id) REFERENCES hakamlar(id) ON DELETE SET NULL
);

-- =====================================================================
-- 3. MA'LUMOTLARNI KIRITISH (INSERT INTO)
-- =====================================================================

-- 3.1. 6 ta liga
INSERT INTO ligalar (id, nomi, davlat, mavsum) VALUES
(1, 'Premier League', 'Angliya', '2025/2026'),
(2, 'La Liga', 'Ispaniya', '2025/2026'),
(3, 'Serie A', 'Italiya', '2025/2026'),
(4, 'Bundesliga', 'Germaniya', '2025/2026'),
(5, 'Ligue 1', 'Fransiya', '2025/2026'),
(6, 'O`zbekiston Superligasi', 'O`zbekiston', '2025/2026');

-- 3.2. Barcha 110 ta jamoalar
-- 1-liga: Angliya (20 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(1, 1, 'Manchester City', 'MCI', 'Manchester', 'Etihad Stadium', 1880),
(2, 1, 'Arsenal', 'ARS', 'London', 'Emirates Stadium', 1886),
(3, 1, 'Liverpool', 'LIV', 'Liverpool', 'Anfield', 1892),
(4, 1, 'Aston Villa', 'AVL', 'Birmingem', 'Villa Park', 1874),
(5, 1, 'Tottenham Hotspur', 'TOT', 'London', 'Tottenham Stadium', 1882),
(6, 1, 'Chelsea', 'CHE', 'London', 'Stamford Bridge', 1905),
(7, 1, 'Newcastle United', 'NEW', 'Nyukasl', 'St James Park', 1892),
(8, 1, 'Manchester United', 'MUN', 'Manchester', 'Old Trafford', 1878),
(9, 1, 'West Ham United', 'WHU', 'London', 'London Stadium', 1895),
(10, 1, 'Crystal Palace', 'CRY', 'London', 'Selhurst Park', 1905),
(11, 1, 'Brighton & Hove Albion', 'BHA', 'Brayton', 'Amex Stadium', 1901),
(12, 1, 'AFC Bournemouth', 'BOU', 'Bornmut', 'Vitality Stadium', 1899),
(13, 1, 'Fulham', 'FUL', 'London', 'Craven Cottage', 1879),
(14, 1, 'Wolverhampton Wanderers', 'WOL', 'Vulverxempton', 'Molineux', 1877),
(15, 1, 'Everton', 'EVE', 'Liverpul', 'Goodison Park', 1878),
(16, 1, 'Brentford', 'BRE', 'London', 'Gtech Stadium', 1889),
(17, 1, 'Nottingham Forest', 'NFO', 'Nottingem', 'City Ground', 1865),
(18, 1, 'Leicester City', 'LEI', 'Lester', 'King Power Stadium', 1884),
(19, 1, 'Ipswich Town', 'IPS', 'Ipsvich', 'Portman Road', 1878),
(20, 1, 'Southampton', 'SOU', 'Sautgempton', 'St Marys', 1885);

-- 2-liga: Ispaniya (20 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(21, 2, 'Real Madrid', 'RMA', 'Madrid', 'Santiago Bernabeu', 1902),
(22, 2, 'FC Barcelona', 'BAR', 'Barselona', 'Camp Nou', 1899),
(23, 2, 'Girona FC', 'GIR', 'Jirona', 'Montilivi', 1930),
(24, 2, 'Atletico Madrid', 'ATM', 'Madrid', 'Metropolitano', 1903),
(25, 2, 'Athletic Bilbao', 'ATH', 'Bilbao', 'San Mames', 1898),
(26, 2, 'Real Sociedad', 'RSO', 'San-Sebastyan', 'Reale Arena', 1909),
(27, 2, 'Real Betis', 'BET', 'Sevilya', 'Benito Villamarin', 1907),
(28, 2, 'Villarreal CF', 'VIL', 'Vilyarreal', 'Ceramica', 1923),
(29, 2, 'Valencia CF', 'VAL', 'Valensiya', 'Mestalla', 1919),
(30, 2, 'Deportivo Alaves', 'ALA', 'Vitoriya', 'Mendizorrotza', 1921),
(31, 2, 'CA Osasuna', 'OSA', 'Pamplona', 'El Sadar', 1920),
(32, 2, 'Getafe CF', 'GET', 'Getafe', 'Coliseum', 1983),
(33, 2, 'Celta Vigo', 'CEL', 'Vigo', 'Balaidos', 1923),
(34, 2, 'Sevilla FC', 'SEV', 'Sevilya', 'Sanchez-Pizjuan', 1890),
(35, 2, 'RCD Mallorca', 'MLL', 'Palma', 'Son Moix', 1916),
(36, 2, 'UD Las Palmas', 'LPA', 'Las-Palmas', 'Gran Canaria', 1949),
(37, 2, 'Rayo Vallecano', 'RAY', 'Madrid', 'Vallecas', 1924),
(38, 2, 'CD Leganes', 'LEG', 'Leganes', 'Butarque', 1928),
(39, 2, 'Real Valladolid', 'VLL', 'Valyadolid', 'Jose Zorrilla', 1928),
(40, 2, 'RCD Espanyol', 'ESP', 'Barselona', 'Stage Front Stadium', 1900);

-- 3-liga: Italiya (20 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(41, 3, 'Inter Milan', 'INT', 'Milan', 'San Siro', 1908),
(42, 3, 'AC Milan', 'MIL', 'Milan', 'San Siro', 1899),
(43, 3, 'Juventus', 'JUV', 'Turin', 'Allianz Stadium', 1897),
(44, 3, 'Atalanta', 'ATA', 'Bergamo', 'Gewiss Stadium', 1907),
(45, 3, 'Bologna FC', 'BOL', 'Bolonya', 'DallAra', 1909),
(46, 3, 'AS Roma', 'ROM', 'Rim', 'Stadio Olimpico', 1927),
(47, 3, 'SS Lazio', 'LAZ', 'Rim', 'Stadio Olimpico', 1900),
(48, 3, 'ACF Fiorentina', 'FIO', 'Florensiya', 'Artemio Franchi', 1926),
(49, 3, 'Torino FC', 'TOR', 'Turin', 'Olimpico Torino', 1906),
(50, 3, 'SSC Napoli', 'NAP', 'Neapol', 'Maradona Stadium', 1926),
(51, 3, 'Genoa CFC', 'GEN', 'Genuya', 'Luigi Ferraris', 1893),
(52, 3, 'AC Monza', 'MON', 'Montsa', 'U-Power Stadium', 1912),
(53, 3, 'Hellas Verona', 'VER', 'Verona', 'Bentegodi', 1903),
(54, 3, 'US Lecce', 'LEC', 'Lechche', 'Via del Mare', 1908),
(55, 3, 'Udinese Calcio', 'UDI', 'Udine', 'Bluenergy Stadium', 1896),
(56, 3, 'Cagliari Calcio', 'CAG', 'Kalyari', 'Unipol Domus', 1920),
(57, 3, 'Empoli FC', 'EMP', 'Empoli', 'Carlo Castellani', 1920),
(58, 3, 'Parma Calcio', 'PAR', 'Parma', 'Ennio Tardini', 1913),
(59, 3, 'Como 1907', 'COM', 'Komo', 'Sinigaglia', 1907),
(60, 3, 'Venezia FC', 'VEN', 'Venetsiya', 'Pier Luigi Penzo', 1907);

-- 4-liga: Germaniya (18 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(61, 4, 'Bayer Leverkusen', 'B04', 'Leverkuzen', 'BayArena', 1904),
(62, 4, 'VfB Stuttgart', 'VFB', 'Shtutgart', 'MHPArena', 1893),
(63, 4, 'Bayern Munich', 'BAY', 'Myunxen', 'Allianz Arena', 1900),
(64, 4, 'RB Leipzig', 'RBL', 'Leypsig', 'Red Bull Arena', 2009),
(65, 4, 'Borussia Dortmund', 'BVB', 'Dortmund', 'Signal Iduna Park', 1909),
(66, 4, 'Eintracht Frankfurt', 'SGE', 'Frankfurt', 'Deutsche Bank Park', 1899),
(67, 4, 'TSG Hoffenheim', 'TSG', 'Zinsxaym', 'PreZero Arena', 1899),
(68, 4, 'FC Heidenheim', 'FCH', 'Xaydenxaym', 'Voith-Arena', 1846),
(69, 4, 'Werder Bremen', 'SVW', 'Bremen', 'Weserstadion', 1899),
(70, 4, 'SC Freiburg', 'SCF', 'Frayburg', 'Europa-Park', 1904),
(71, 4, 'FC Augsburg', 'FCA', 'Augsburg', 'WWK Arena', 1907),
(72, 4, 'VfL Wolfsburg', 'WOB', 'Volfsburg', 'Volkswagen Arena', 1945),
(73, 4, 'Mainz 05', 'M05', 'Mayns', 'Mewa Arena', 1905),
(74, 4, 'Borussia Mgladbach', 'BMG', 'Myonxengladbax', 'Borussia-Park', 1900),
(75, 4, 'Union Berlin', 'FCU', 'Berlin', 'Alte Forsterei', 1966),
(76, 4, 'VfL Bochum', 'BOC', 'Boxum', 'Ruhrstadion', 1848),
(77, 4, 'FC St. Pauli', 'STP', 'Gamburg', 'Millerntor', 1910),
(78, 4, 'Holstein Kiel', 'KSV', 'Kil', 'Holstein-Stadion', 1900);

-- 5-liga: Fransiya (18 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(79, 5, 'Paris Saint-Germain', 'PSG', 'Parij', 'Parc des Princes', 1970),
(80, 5, 'AS Monaco', 'ASM', 'Monako', 'Stade Louis II', 1924),
(81, 5, 'Stade Brestois', 'BRE', 'Brest', 'Francis-Le Ble', 1950),
(82, 5, 'Lille OSC', 'LIL', 'Lil', 'Decathlon Arena', 1944),
(83, 5, 'OGC Nice', 'NIC', 'Nitstsa', 'Allianz Riviera', 1904),
(84, 5, 'Olympique Lyonnais', 'OL', 'Lion', 'Groupama Stadium', 1950),
(85, 5, 'RC Lens', 'RCL', 'Lans', 'Bollaert-Delelis', 1906),
(86, 5, 'Olympique Marseille', 'OM', 'Marsel', 'Velodrome', 1899),
(87, 5, 'Stade de Reims', 'SDR', 'Reyms', 'Auguste-Delaune', 1931),
(88, 5, 'Stade Rennais', 'SRFC', 'Renn', 'Roazhon Park', 1901),
(89, 5, 'Toulouse FC', 'TFC', 'Tuluza', 'Stadium de Toulouse', 1970),
(90, 5, 'Montpellier HSC', 'MHSC', 'Monpelye', 'Stade de la Mosson', 1974),
(91, 5, 'RC Strasbourg', 'RCSA', 'Strasburg', 'Stade de la Meinau', 1906),
(92, 5, 'FC Nantes', 'FCN', 'Nant', 'Beaujoire', 1943),
(93, 5, 'Le Havre AC', 'HAC', 'Gavr', 'Stade Oceane', 1872),
(94, 5, 'AJ Auxerre', 'AJA', 'Oser', 'Abbe-Deschamps', 1905),
(95, 5, 'Angers SCO', 'SCO', 'Anje', 'Raymond Kopa', 1919),
(96, 5, 'AS Saint-Etienne', 'ASSE', 'Sent-Eten', 'Geoffroy-Guichard', 1933);

-- 6-liga: O'zbekiston Superligasi (14 ta klub)
INSERT INTO jamoalar (id, liga_id, nomi, qisqartma, shahar, stadion, tashkil_topgan_yil) VALUES
(97, 6, 'Nasaf Qarshi', 'NAS', 'Qarshi', 'Markaziy Qarshi', 1986),
(98, 6, 'So`g`diyona Jizzax', 'SOG', 'Jizzax', 'So`g`diyona Stadioni', 1970),
(99, 6, 'Navbahor Namangan', 'NAV', 'Namangan', 'Markaziy Namangan', 1978),
(100, 6, 'OKMK Olmaliq', 'AGMK', 'Olmaliq', 'OKMK Stadioni', 2004),
(101, 6, 'Paxtakor Toshkent', 'PAK', 'Toshkent', 'Paxtakor Markaziy', 1956),
(102, 6, 'Neftchi Farg`ona', 'NEF', 'Farg`ona', 'Istiqlol Stadioni', 1962),
(103, 6, 'Andijon', 'AND', 'Andijon', 'Bobur Arena', 1964),
(104, 6, 'Dinamo Samarqand', 'DIN', 'Samarqand', 'Dinamo Stadioni', 1960),
(105, 6, 'Surxon Termiz', 'SUR', 'Termiz', 'Surxon Arena', 1968),
(106, 6, 'Qizilqum Navoiy', 'QIZ', 'Navoiy', 'Yoshlar Stadioni', 1967),
(107, 6, 'Bunyodkor Toshkent', 'BUN', 'Toshkent', 'Bunyodkor Stadioni', 2005),
(108, 6, 'Olimpik Toshkent', 'OLI', 'Toshkent', 'Jar Stadioni', 2021),
(109, 6, 'Metallurg Bekobod', 'MET', 'Bekobod', 'Metallurg Stadioni', 1945),
(110, 6, 'Lokomotiv Toshkent', 'LOK', 'Toshkent', 'Lokomotiv Stadioni', 2002),
(112, 6, 'Qoqon1912', 'QOQ1912', 'Qoqon', 'Qoqon stadioni', 1912);

-- 3.3. Murabbiylar (Barcha 110 ta klubning murabbiylari)
INSERT INTO murabbiylar (jamoa_id, ism, familiya, millati, tugilgan_kuni) VALUES
(1, 'Pep', 'Guardiola', 'Ispaniya', '1971-01-18'),
(2, 'Mikel', 'Arteta', 'Ispaniya', '1982-03-26'),
(3, 'Arne', 'Slot', 'Niderlandiya', '1978-09-17'),
(4, 'Unai', 'Emery', 'Ispaniya', '1971-11-03'),
(5, 'Ange', 'Postecoglou', 'Avstraliya', '1965-08-27'),
(6, 'Enzo', 'Maresca', 'Italiya', '1980-02-10'),
(7, 'Eddie', 'Howe', 'Angliya', '1977-11-29'),
(8, 'Ruben', 'Amorim', 'Portugaliya', '1985-01-27'),
(9, 'Julen', 'Lopetegui', 'Ispaniya', '1966-08-28'),
(10, 'Oliver', 'Glasner', 'Avstriya', '1974-08-28'),
(11, 'Fabian', 'Hurzeler', 'Germaniya', '1993-02-26'),
(12, 'Andoni', 'Iraola', 'Ispaniya', '1982-06-22'),
(13, 'Marco', 'Silva', 'Portugaliya', '1977-07-12'),
(14, 'Gary', 'ONeil', 'Angliya', '1983-05-18'),
(15, 'Sean', 'Dyche', 'Angliya', '1971-06-28'),
(16, 'Thomas', 'Frank', 'Daniya', '1973-10-09'),
(17, 'Nuno', 'Espirito Santo', 'Portugaliya', '1974-01-25'),
(18, 'Steve', 'Cooper', 'Uels', '1979-12-10'),
(19, 'Kieran', 'McKenna', 'Shimoliy Irlandiya', '1986-05-14'),
(20, 'Russell', 'Martin', 'Shotlandiya', '1986-01-04'),

(21, 'Carlo', 'Ancelotti', 'Italiya', '1959-06-10'),
(22, 'Hansi', 'Flick', 'Germaniya', '1965-02-24'),
(23, 'Michel', 'Sanchez', 'Ispaniya', '1975-10-30'),
(24, 'Diego', 'Simeone', 'Argentina', '1970-04-28'),
(25, 'Ernesto', 'Valverde', 'Ispaniya', '1964-02-09'),
(26, 'Imanol', 'Alguacil', 'Ispaniya', '1971-07-04'),
(27, 'Manuel', 'Pellegrini', 'Chili', '1953-09-16'),
(28, 'Marcelino', 'Garcia Toral', 'Ispaniya', '1965-08-14'),
(29, 'Ruben', 'Baraja', 'Ispaniya', '1975-07-11'),
(30, 'Luis', 'Garcia Plaza', 'Ispaniya', '1972-12-01'),
(31, 'Vicente', 'Moreno', 'Ispaniya', '1974-10-26'),
(32, 'Jose', 'Bordalas', 'Ispaniya', '1964-03-05'),
(33, 'Claudio', 'Giraldez', 'Ispaniya', '1988-02-24'),
(34, 'Francisco', 'Garcia Pimienta', 'Ispaniya', '1974-08-03'),
(35, 'Jagoba', 'Arrasate', 'Ispaniya', '1978-04-22'),
(36, 'Luis', 'Carrion', 'Ispaniya', '1979-05-07'),
(37, 'Inigo', 'Perez', 'Ispaniya', '1988-01-18'),
(38, 'Borja', 'Jimenez', 'Ispaniya', '1985-01-21'),
(39, 'Paulo', 'Pezzolano', 'Urugvay', '1983-04-25'),
(40, 'Manolo', 'Gonzalez', 'Ispaniya', '1979-01-14'),

(41, 'Simone', 'Inzaghi', 'Italiya', '1976-04-05'),
(42, 'Paulo', 'Fonseca', 'Portugaliya', '1973-03-05'),
(43, 'Thiago', 'Motta', 'Italiya', '1982-08-28'),
(44, 'Gian Piero', 'Gasperini', 'Italiya', '1958-01-26'),
(45, 'Vincenzo', 'Italiano', 'Italiya', '1977-12-10'),
(46, 'Ivan', 'Juric', 'Xorvatiya', '1975-08-25'),
(47, 'Marco', 'Baroni', 'Italiya', '1963-09-11'),
(48, 'Raffaele', 'Palladino', 'Italiya', '1984-04-17'),
(49, 'Paolo', 'Vanoli', 'Italiya', '1972-08-12'),
(50, 'Antonio', 'Conte', 'Italiya', '1969-07-31'),
(51, 'Alberto', 'Gilardino', 'Italiya', '1982-07-05'),
(52, 'Alessandro', 'Nesta', 'Italiya', '1976-03-19'),
(53, 'Paolo', 'Zanetti', 'Italiya', '1982-12-16'),
(54, 'Luca', 'Gotti', 'Italiya', '1967-09-13'),
(55, 'Kosta', 'Runjaic', 'Germaniya', '1971-06-04'),
(56, 'Davide', 'Nicola', 'Italiya', '1973-03-05'),
(57, 'Roberto', 'DAversa', 'Italiya', '1975-08-12'),
(58, 'Fabio', 'Pecchia', 'Italiya', '1973-08-24'),
(59, 'Cesc', 'Fabregas', 'Ispaniya', '1987-05-04'),
(60, 'Eusebio', 'Di Francesco', 'Italiya', '1969-09-08'),

(61, 'Xabi', 'Alonso', 'Ispaniya', '1981-11-25'),
(62, 'Sebastian', 'Hoeness', 'Germaniya', '1982-05-12'),
(63, 'Vincent', 'Kompany', 'Belgiya', '1986-04-10'),
(64, 'Marco', 'Rose', 'Germaniya', '1976-09-11'),
(65, 'Nuri', 'Sahin', 'Turkiya', '1988-09-05'),
(66, 'Dino', 'Toppmoller', 'Germaniya', '1980-11-23'),
(67, 'Pellegrino', 'Matarazzo', 'AQSH', '1977-11-28'),
(68, 'Frank', 'Schmidt', 'Germaniya', '1974-01-03'),
(69, 'Ole', 'Werner', 'Germaniya', '1988-05-04'),
(70, 'Julian', 'Schuster', 'Germaniya', '1985-04-15'),
(71, 'Jess', 'Thorup', 'Daniya', '1970-02-21'),
(72, 'Ralph', 'Hasenhuttl', 'Avstriya', '1967-08-09'),
(73, 'Bo', 'Henriksen', 'Daniya', '1975-02-07'),
(74, 'Gerardo', 'Seoane', 'Shveytsariya', '1978-10-30'),
(75, 'Bo', 'Svensson', 'Daniya', '1979-08-04'),
(76, 'Peter', 'Zeidler', 'Germaniya', '1962-08-08'),
(77, 'Alexander', 'Blessin', 'Germaniya', '1973-05-28'),
(78, 'Marcel', 'Rapp', 'Germaniya', '1979-04-16'),

(79, 'Luis', 'Enrique', 'Ispaniya', '1970-05-08'),
(80, 'Adi', 'Hutter', 'Avstriya', '1970-02-11'),
(81, 'Eric', 'Roy', 'Fransiya', '1967-09-26'),
(82, 'Bruno', 'Genesio', 'Fransiya', '1966-09-01'),
(83, 'Franck', 'Haise', 'Fransiya', '1971-04-15'),
(84, 'Pierre', 'Sage', 'Fransiya', '1979-05-05'),
(85, 'Will', 'Still', 'Belgiya', '1992-10-14'),
(86, 'Roberto', 'De Zerbi', 'Italiya', '1979-06-06'),
(87, 'Luka', 'Elsner', 'Sloveniya', '1982-08-02'),
(88, 'Julien', 'Stephan', 'Fransiya', '1980-09-18'),
(89, 'Carles', 'Martinez Novell', 'Ispaniya', '1984-05-18'),
(90, 'Michel', 'Der Zakarian', 'Armaniston', '1963-02-18'),
(91, 'Liam', 'Rosenior', 'Angliya', '1984-07-09'),
(92, 'Antoine', 'Kombouare', 'Fransiya', '1963-11-16'),
(93, 'Didier', 'Digard', 'Fransiya', '1986-07-12'),
(94, 'Christophe', 'Pelissier', 'Fransiya', '1965-10-05'),
(95, 'Alexandre', 'Dujoux', 'Fransiya', '1976-01-18'),
(96, 'Olivier', 'DallOglio', 'Fransiya', '1964-05-16'),

-- O'zbekiston klublari murabbiylari
(97, 'Ro`ziqul', 'Berdiyev', 'O`zbekiston', '1971-10-22'),
(98, 'Ivan', 'Boskovic', 'Chernogoriya', '1982-01-01'),
(99, 'Sergey', 'Lushan', 'O`zbekiston', '1973-06-14'),
(100, 'Mirjalol', 'Qosimov', 'O`zbekiston', '1970-09-17'),
(101, 'Kamoliddin', 'Tojiyev', 'O`zbekiston', '1983-05-03'),
(102, 'Vitaliy', 'Levchenko', 'Tojikiston', '1972-03-28'),
(103, 'Aleksandr', 'Xomyakov', 'Rossiya', '1969-07-15'),
(104, 'Vadim', 'Abramov', 'O`zbekiston', '1962-08-05'),
(105, 'Fevzi', 'Davletov', 'O`zbekiston', '1972-09-20'),
(106, 'Jamshid', 'Saidov', 'O`zbekiston', '1975-12-14'),
(107, 'Ilyos', 'Zeytulayev', 'O`zbekiston', '1984-08-13'),
(108, 'Temur', 'Kapadze', 'O`zbekiston', '1981-09-05'),
(109, 'Grigoriy', 'Kolosovskiy', 'O`zbekiston', '1971-11-26'),
(110, 'Aleksandr', 'Krestinin', 'Rossiya', '1978-09-19');

-- 3.4. Hakamlar
INSERT INTO hakamlar (id, ism, familiya, millati, tugilgan_kuni, fifa_toifasi) VALUES
(1, 'Ravshan', 'Irmatov', 'O`zbekiston', '1977-08-09', TRUE),
(2, 'Ilgiz', 'Tantashev', 'O`zbekiston', '1984-04-05', TRUE),
(3, 'Rustam', 'Lutfullin', 'O`zbekiston', '1991-04-05', TRUE),
(4, 'Szymon', 'Marciniak', 'Polsha', '1981-01-07', TRUE),
(5, 'Anthony', 'Taylor', 'Angliya', '1978-10-20', TRUE),
(6, 'Clement', 'Turpin', 'Fransiya', '1982-05-16', TRUE);

-- 3.5. Futbolchilar (2025/2026 mavsum, barcha 111 ta klub va Transfermarkt narxlari)
INSERT INTO futbolchilar (jamoa_id, ism, familiya, pozitsiya, raqam, millati, tugilgan_kuni, narxi_eur) VALUES
(1, 'Erling', 'Haaland', 'Hujumchi', 9, 'Norvegiya', '2000-07-21', 220000000),
(50, 'Kevin', 'De Bruyne', 'Yarim himoyachi', 17, 'Belgiya', '1991-06-28', 8500000),
(2, 'Bukayo', 'Saka', 'Hujumchi', 7, 'Angliya', '2001-09-05', 140000000),
(3, 'Mohamed', 'Salah', 'Hujumchi', 11, 'Misr', '1992-06-15', 55000000),
(21, 'Jude', 'Bellingham', 'Yarim himoyachi', 5, 'Angliya', '2003-06-29', 160000000),
(21, 'Vinicius', 'Junior', 'Hujumchi', 7, 'Braziliya', '2000-07-12', 170000000),
(21, 'Kylian', 'Mbappe', 'Hujumchi', 9, 'Fransiya', '1998-12-20', 200000000),
(22, 'Lamine', 'Yamal', 'Hujumchi', 19, 'Ispaniya', '2007-07-13', 220000000),
(22, 'Robert', 'Lewandowski', 'Hujumchi', 9, 'Polsha', '1988-08-21', 12000000),
(41, 'Lautaro', 'Martinez', 'Hujumchi', 10, 'Argentina', '1997-08-22', 85000000),
(3, 'Florian', 'Wirtz', 'Yarim himoyachi', 10, 'Germaniya', '2003-05-03', 95000000),
(63, 'Harry', 'Kane', 'Hujumchi', 9, 'Angliya', '1993-07-28', 90000000),
(79, 'Ousmane', 'Dembele', 'Hujumchi', 10, 'Fransiya', '1997-05-15', 75000000),
(101, 'Oybek', 'Bozorov', 'Hujumchi', 77, 'O`zbekiston', '1997-08-07', 900000),
(97, 'Zafarmurod', 'Abdirahmatov', 'Himoyachi', 34, 'O`zbekiston', '2003-04-28', 800000),
(98, 'Lyupcho', 'Doriev', 'Hujumchi', 10, 'Shimoliy Makedoniya', '1995-05-02', 800000),
(102, 'Jamshid', 'Iskanderov', 'Yarim himoyachi', 10, 'O`zbekiston', '1993-10-16', 750000),
(102, 'Xurshid', 'G`iyosov', 'Yarim himoyachi', 7, 'O`zbekiston', '1995-04-13', 850000),
(103, 'Dragan', 'Ceran', 'Hujumchi', 10, 'Serbiya', '1987-10-06', 400000),
(99, 'Diyor', 'Xolmatov', 'Yarim himoyachi', 8, 'O`zbekiston', '2002-07-22', 750000),
(102, 'Jamshid', 'G`iyosov', 'Yarim himoyachi', 70, 'O`zbekiston', '1996-01-20', 600000),
-- 1. PREMIER LEAGUE (1..20)
(1, 'Phil', 'Foden', 'Yarim himoyachi', 47, 'Angliya', '2000-05-28', 110000000),
(1, 'Josko', 'Gvardiol', 'Himoyachi', 24, 'Xorvatiya', '2002-01-23', 75000000),
(2, 'Viktor', 'Gyokeres', 'Hujumchi', 14, 'Shvetsiya', '1998-06-04', 65000000),
(2, 'Declan', 'Rice', 'Yarim himoyachi', 41, 'Angliya', '1999-01-14', 110000000),
(2, 'William', 'Saliba', 'Himoyachi', 2, 'Fransiya', '2001-03-24', 80000000),
(3, 'Alexander', 'Isak', 'Hujumchi', 9, 'Shvetsiya', '1999-09-21', 95000000),
(3, 'Virgil', 'van Dijk', 'Himoyachi', 4, 'Niderlandiya', '1991-07-08', 28000000),
(4, 'Ollie', 'Watkins', 'Hujumchi', 11, 'Angliya', '1995-12-30', 55000000),
(4, 'Morgan', 'Rogers', 'Yarim himoyachi', 27, 'Angliya', '2002-07-26', 50000000),
(5, 'Richarlison', 'de Andrade', 'Hujumchi', 9, 'Braziliya', '1997-05-10', 32000000),
(5, 'Destiny', 'Udogie', 'Himoyachi', 13, 'Italiya', '2002-11-28', 45000000),
(5, 'Guglielmo', 'Vicario', 'Darvozabon', 1, 'Italiya', '1996-10-07', 35000000),
(6, 'Cole', 'Palmer', 'Yarim himoyachi', 20, 'Angliya', '2002-05-06', 100000000),
(6, 'Moises', 'Caicedo', 'Yarim himoyachi', 25, 'Ekvador', '2001-11-02', 80000000),
(7, 'Anthony', 'Gordon', 'Hujumchi', 10, 'Angliya', '2001-02-24', 60000000),
(7, 'Bruno', 'Guimaraes', 'Yarim himoyachi', 39, 'Braziliya', '1997-11-16', 80000000),
(8, 'Bruno', 'Fernandes', 'Yarim himoyachi', 8, 'Portugaliya', '1994-09-08', 55000000),
(8, 'Benjamin', 'Sesko', 'Hujumchi', 30, 'Sloveniya', '2003-05-31', 65000000),
(8, 'Bryan', 'Mbeumo', 'Hujumchi', 19, 'Kamerun', '1999-08-07', 55000000),
(9, 'Jarrod', 'Bowen', 'Hujumchi', 20, 'Angliya', '1996-12-20', 45000000),
(9, 'Lucas', 'Paqueta', 'Yarim himoyachi', 10, 'Braziliya', '1997-08-27', 40000000),
(10, 'Eberechi', 'Eze', 'Yarim himoyachi', 10, 'Angliya', '1998-06-29', 55000000),
(10, 'Marc', 'Guehi', 'Himoyachi', 6, 'Angliya', '2000-07-13', 45000000),
(11, 'Kaoru', 'Mitoma', 'Hujumchi', 22, 'Yaponiya', '1997-05-20', 45000000),
(11, 'Danny', 'Welbeck', 'Hujumchi', 18, 'Angliya', '1990-11-26', 5000000),
(12, 'Antoine', 'Semenyo', 'Hujumchi', 24, 'Gana', '2000-01-07', 45000000),
(12, 'Francisco', 'Evanilson', 'Hujumchi', 9, 'Braziliya', '1999-10-06', 38000000),
(13, 'Antonee', 'Robinson', 'Himoyachi', 33, 'AQSH', '1997-08-08', 35000000),
(13, 'Harry', 'Wilson', 'Yarim himoyachi', 8, 'Uels', '1997-03-22', 20000000),
(14, 'Matheus', 'Cunha', 'Hujumchi', 10, 'Braziliya', '1999-05-27', 55000000),
(14, 'Joao', 'Gomes', 'Yarim himoyachi', 8, 'Braziliya', '2001-02-12', 40000000),
(15, 'Jordan', 'Pickford', 'Darvozabon', 1, 'Angliya', '1994-03-07', 22000000),
(15, 'James', 'Garner', 'Yarim himoyachi', 37, 'Angliya', '2001-03-13', 25000000),
(16, 'Igor', 'Thiago', 'Hujumchi', 9, 'Braziliya', '2001-06-26', 35000000),
(16, 'Mikkel', 'Damsgaard', 'Yarim himoyachi', 24, 'Daniya', '2000-07-03', 28000000),
(17, 'Morgan', 'Gibbs-White', 'Yarim himoyachi', 10, 'Angliya', '2000-01-27', 50000000),
(17, 'Matz', 'Sels', 'Darvozabon', 26, 'Belgiya', '1992-02-26', 12000000),
(18, 'Bilal', 'El Khannouss', 'Yarim himoyachi', 11, 'Marokash', '2004-05-10', 30000000),
(18, 'Abdul', 'Fatawu', 'Hujumchi', 7, 'Gana', '2004-03-08', 20000000),
(19, 'Leif', 'Davis', 'Himoyachi', 3, 'Angliya', '1999-12-31', 22000000),
(19, 'Omari', 'Hutchinson', 'Yarim himoyachi', 20, 'Angliya', '2003-10-29', 22000000),
(20, 'Tyler', 'Dibling', 'Yarim himoyachi', 33, 'Angliya', '2006-02-17', 25000000),
(20, 'Aaron', 'Ramsdale', 'Darvozabon', 30, 'Angliya', '1998-05-14', 20000000),
-- 2. LA LIGA (21..40)
(21, 'Trent', 'Alexander-Arnold', 'Himoyachi', 12, 'Angliya', '1998-10-07', 58000000),
(21, 'Federico', 'Valverde', 'Yarim himoyachi', 8, 'Urugvay', '1998-07-22', 130000000),
(22, 'Rodrigo', 'Hernandez (Rodri)', 'Yarim himoyachi', 16, 'Ispaniya', '1996-06-22', 55000000),
(22, 'Pedri', 'Gonzalez', 'Yarim himoyachi', 8, 'Ispaniya', '2002-11-25', 120000000),
(22, 'Raphinha', 'Belloli', 'Hujumchi', 11, 'Braziliya', '1996-12-14', 80000000),
(23, 'Viktor', 'Tsygankov', 'Hujumchi', 8, 'Ukraina', '1997-11-15', 22000000),
(23, 'Yangel', 'Herrera', 'Yarim himoyachi', 21, 'Venesuela', '1998-01-07', 20000000),
(24, 'Julian', 'Alvarez', 'Hujumchi', 19, 'Argentina', '2000-01-31', 90000000),
(24, 'Antoine', 'Griezmann', 'Hujumchi', 7, 'Fransiya', '1991-03-21', 20000000),
(25, 'Nico', 'Williams', 'Hujumchi', 10, 'Ispaniya', '2002-07-12', 70000000),
(25, 'Oihan', 'Sancet', 'Yarim himoyachi', 8, 'Ispaniya', '2000-04-25', 50000000),
(25, 'Unai', 'Simon', 'Darvozabon', 1, 'Ispaniya', '1997-06-11', 28000000),
(26, 'Takefusa', 'Kubo', 'Hujumchi', 14, 'Yaponiya', '2001-06-04', 40000000),
(26, 'Mikel', 'Oyarzabal', 'Hujumchi', 10, 'Ispaniya', '1997-04-21', 35000000),
(27, 'Isco', 'Alarcon', 'Yarim himoyachi', 22, 'Ispaniya', '1992-04-21', 10000000),
(27, 'Pablo', 'Fornals', 'Yarim himoyachi', 18, 'Ispaniya', '1996-02-22', 14000000),
(28, 'Alex', 'Baena', 'Yarim himoyachi', 16, 'Ispaniya', '2001-07-20', 50000000),
(28, 'Ayoze', 'Perez', 'Hujumchi', 22, 'Ispaniya', '1993-07-29', 15000000),
(29, 'Hugo', 'Duro', 'Hujumchi', 9, 'Ispaniya', '1999-11-10', 18000000),
(29, 'Jose Luis', 'Gaya', 'Himoyachi', 14, 'Ispaniya', '1995-05-25', 20000000),
(30, 'Antonio', 'Sivera', 'Darvozabon', 1, 'Ispaniya', '1996-08-11', 8000000),
(30, 'Carlos', 'Vicente', 'Hujumchi', 7, 'Ispaniya', '1999-04-23', 10000000),
(31, 'Ante', 'Budimir', 'Hujumchi', 17, 'Xorvatiya', '1991-07-22', 5000000),
(31, 'Aimar', 'Oroz', 'Yarim himoyachi', 10, 'Ispaniya', '2001-11-27', 18000000),
(32, 'Mauro', 'Arambarri', 'Yarim himoyachi', 8, 'Urugvay', '1995-09-30', 12000000),
(32, 'David', 'Soria', 'Darvozabon', 13, 'Ispaniya', '1993-04-04', 8000000),
(33, 'Iago', 'Aspas', 'Hujumchi', 10, 'Ispaniya', '1987-08-01', 2500000),
(33, 'Oscar', 'Mingueza', 'Himoyachi', 3, 'Ispaniya', '1999-05-13', 20000000),
(34, 'Dodi', 'Lukebakio', 'Hujumchi', 11, 'Belgiya', '1997-09-24', 20000000),
(34, 'Juanlu', 'Sanchez', 'Himoyachi', 26, 'Ispaniya', '2003-08-15', 15000000),
(35, 'Vedat', 'Muriqi', 'Hujumchi', 7, 'Kosovo', '1994-04-24', 10000000),
(35, 'Sergi', 'Darder', 'Yarim himoyachi', 10, 'Ispaniya', '1993-12-22', 7000000),
(36, 'Alberto', 'Moleiro', 'Yarim himoyachi', 10, 'Ispaniya', '2003-09-30', 25000000),
(36, 'Kirian', 'Rodriguez', 'Yarim himoyachi', 20, 'Ispaniya', '1996-03-05', 12000000),
(37, 'Isi', 'Palazon', 'Hujumchi', 7, 'Ispaniya', '1994-12-27', 10000000),
(37, 'Alvaro', 'Garcia', 'Hujumchi', 18, 'Ispaniya', '1992-10-27', 6000000),
(38, 'Juan', 'Cruz', 'Hujumchi', 11, 'Ispaniya', '2000-04-25', 8000000),
(38, 'Marko', 'Dmitrovic', 'Darvozabon', 13, 'Serbiya', '1992-01-24', 2500000),
(39, 'Luis', 'Perez', 'Himoyachi', 2, 'Ispaniya', '1995-02-04', 2500000),
(39, 'Ivan', 'Sanchez', 'Yarim himoyachi', 10, 'Ispaniya', '1992-09-23', 1800000),
(40, 'Javi', 'Puado', 'Hujumchi', 7, 'Ispaniya', '1998-05-25', 12000000),
(40, 'Leandro', 'Cabrera', 'Himoyachi', 6, 'Urugvay', '1991-06-17', 2500000),
-- 3. SERIE A (41..60)
(41, 'Alessandro', 'Bastoni', 'Himoyachi', 95, 'Italiya', '1999-04-13', 75000000),
(41, 'Marcus', 'Thuram', 'Hujumchi', 9, 'Fransiya', '1997-08-06', 75000000),
(42, 'Rafael', 'Leao', 'Hujumchi', 10, 'Portugaliya', '1999-06-10', 70000000),
(42, 'Christian', 'Pulisic', 'Hujumchi', 11, 'AQSH', '1998-09-18', 70000000),
(43, 'Kenan', 'Yildiz', 'Hujumchi', 10, 'Turkiya', '2005-05-04', 75000000),
(43, 'Gleison', 'Bremer', 'Himoyachi', 3, 'Braziliya', '1997-03-18', 55000000),
(44, 'Ademola', 'Lookman', 'Hujumchi', 11, 'Nigeriya', '1997-10-20', 55000000),
(44, 'Ederson', 'dos Santos', 'Yarim himoyachi', 13, 'Braziliya', '1999-07-07', 50000000),
(45, 'Riccardo', 'Orsolini', 'Hujumchi', 7, 'Italiya', '1997-01-24', 25000000),
(45, 'Lewis', 'Ferguson', 'Yarim himoyachi', 19, 'Shotlandiya', '1999-08-24', 24000000),
(46, 'Paulo', 'Dybala', 'Hujumchi', 21, 'Argentina', '1993-11-15', 15000000),
(46, 'Donyell', 'Malen', 'Hujumchi', 14, 'Niderlandiya', '1999-01-19', 28000000),
(46, 'Mile', 'Svilar', 'Darvozabon', 99, 'Serbiya', '1999-08-27', 22000000),
(47, 'Mattia', 'Zaccagni', 'Hujumchi', 10, 'Italiya', '1995-06-16', 20000000),
(47, 'Valentin', 'Castellanos', 'Hujumchi', 11, 'Argentina', '1998-10-03', 25000000),
(48, 'David', 'de Gea', 'Darvozabon', 43, 'Ispaniya', '1990-11-07', 5000000),
(48, 'Nicolo', 'Fagioli', 'Yarim himoyachi', 44, 'Italiya', '2001-02-12', 20000000),
(49, 'Samuele', 'Ricci', 'Yarim himoyachi', 28, 'Italiya', '2001-08-21', 30000000),
(49, 'Duvan', 'Zapata', 'Hujumchi', 91, 'Kolumbiya', '1991-04-01', 6000000),
(50, 'Romelu', 'Lukaku', 'Hujumchi', 11, 'Belgiya', '1993-05-13', 22000000),
(50, 'Scott', 'McTominay', 'Yarim himoyachi', 8, 'Shotlandiya', '1996-12-08', 45000000),
(51, 'Leo', 'Ostigard', 'Himoyachi', 55, 'Norvegiya', '1999-11-28', 8000000),
(51, 'Vitinha', 'Oliveira', 'Hujumchi', 9, 'Portugaliya', '2000-03-15', 14000000),
(52, 'Dany', 'Mota', 'Hujumchi', 47, 'Portugaliya', '1998-05-02', 7000000),
(52, 'Stefano', 'Turati', 'Darvozabon', 30, 'Italiya', '2001-09-05', 8000000),
(53, 'Suat', 'Serdar', 'Yarim himoyachi', 25, 'Germaniya', '1997-04-11', 6500000),
(53, 'Darko', 'Lazovic', 'Yarim himoyachi', 8, 'Serbiya', '1990-09-15', 1500000),
(54, 'Nikola', 'Krstovic', 'Hujumchi', 9, 'Chernogoriya', '2000-04-05', 12000000),
(54, 'Wladimiro', 'Falcone', 'Darvozabon', 30, 'Italiya', '1995-04-12', 8000000),
(55, 'Lorenzo', 'Lucca', 'Hujumchi', 17, 'Italiya', '2000-09-10', 22000000),
(55, 'Florian', 'Thauvin', 'Hujumchi', 10, 'Fransiya', '1993-01-26', 4500000),
(56, 'Elia', 'Caprile', 'Darvozabon', 25, 'Italiya', '2001-08-25', 10000000),
(56, 'Zito', 'Luvumbo', 'Hujumchi', 77, 'Angola', '2002-03-09', 8000000),
(57, 'Sebastiano', 'Esposito', 'Hujumchi', 99, 'Italiya', '2002-07-02', 10000000),
(57, 'Jacopo', 'Fazzini', 'Yarim himoyachi', 10, 'Italiya', '2003-03-16', 10000000),
(58, 'Ange-Yoan', 'Bonny', 'Hujumchi', 13, 'Fransiya', '2003-10-25', 20000000),
(58, 'Dennis', 'Man', 'Hujumchi', 98, 'Ruminiya', '1998-08-26', 17000000),
(59, 'Nico', 'Paz', 'Yarim himoyachi', 79, 'Argentina', '2004-09-08', 35000000),
(59, 'Anastasios', 'Douvikas', 'Hujumchi', 11, 'Gretsiya', '1999-08-02', 10000000),
(60, 'Joel', 'Pohjanpalo', 'Hujumchi', 20, 'Finlyandiya', '1994-09-13', 4500000),
(60, 'Gaetano', 'Oristanio', 'Yarim himoyachi', 11, 'Italiya', '2002-09-28', 8000000),
-- 4. BUNDESLIGA (61..78)
(61, 'Patrik', 'Schick', 'Hujumchi', 14, 'Chexiya', '1996-01-24', 27000000),
(61, 'Alejandro', 'Grimaldo', 'Himoyachi', 20, 'Ispaniya', '1995-09-20', 40000000),
(62, 'Deniz', 'Undav', 'Hujumchi', 26, 'Germaniya', '1996-07-19', 28000000),
(62, 'Ermedin', 'Demirovic', 'Hujumchi', 9, 'Bosniya', '1998-03-25', 25000000),
(63, 'Michael', 'Olise', 'Hujumchi', 17, 'Fransiya', '2001-12-12', 200000000),
(63, 'Aleksandar', 'Pavlovic', 'Yarim himoyachi', 45, 'Germaniya', '2004-05-03', 100000000),
(63, 'Jamal', 'Musiala', 'Yarim himoyachi', 42, 'Germaniya', '2003-02-26', 50000000),
(64, 'Antonio', 'Nusa', 'Hujumchi', 7, 'Norvegiya', '2005-04-17', 70000000),
(64, 'Lois', 'Openda', 'Hujumchi', 11, 'Belgiya', '2000-02-16', 55000000),
(65, 'Felix', 'Nmecha', 'Yarim himoyachi', 8, 'Germaniya', '2000-10-10', 70000000),
(65, 'Serhou', 'Guirassy', 'Hujumchi', 9, 'Gvineya', '1996-03-12', 40000000),
(66, 'Can', 'Uzun', 'Yarim himoyachi', 20, 'Turkiya', '2005-11-11', 25000000),
(66, 'Jonathan', 'Burkardt', 'Hujumchi', 9, 'Germaniya', '2000-07-11', 30000000),
(67, 'Andrej', 'Kramaric', 'Hujumchi', 27, 'Xorvatiya', '1991-06-19', 6000000),
(67, 'Fisnik', 'Asllani', 'Hujumchi', 11, 'Kosovo', '2002-08-08', 12000000),
(68, 'Kevin', 'Muller', 'Darvozabon', 1, 'Germaniya', '1991-03-15', 2000000),
(68, 'Marvin', 'Pieringer', 'Hujumchi', 8, 'Germaniya', '1999-10-04', 5000000),
(69, 'Jens', 'Stage', 'Yarim himoyachi', 6, 'Daniya', '1996-11-08', 12000000),
(69, 'Marco', 'Grull', 'Hujumchi', 17, 'Avstriya', '1998-07-06', 5500000),
(70, 'Noah', 'Atubolu', 'Darvozabon', 1, 'Germaniya', '2002-05-25', 18000000),
(70, 'Yuito', 'Suzuki', 'Yarim himoyachi', 14, 'Yaponiya', '2001-10-25', 12000000),
(71, 'Finn', 'Dahmen', 'Darvozabon', 1, 'Germaniya', '1998-03-27', 9000000),
(71, 'Fabian', 'Rieder', 'Yarim himoyachi', 32, 'Shveytsariya', '2002-02-16', 10000000),
(72, 'Mohamed', 'Amoura', 'Hujumchi', 9, 'Jazoir', '2000-05-09', 30000000),
(72, 'Maximilian', 'Arnold', 'Yarim himoyachi', 27, 'Germaniya', '1994-05-27', 8000000),
(73, 'Nadiem', 'Amiri', 'Yarim himoyachi', 18, 'Germaniya', '1996-10-27', 20000000),
(73, 'Phillip', 'Tietz', 'Hujumchi', 21, 'Germaniya', '1997-07-09', 6000000),
(74, 'Tim', 'Kleindienst', 'Hujumchi', 11, 'Germaniya', '1995-08-31', 17000000),
(74, 'Franck', 'Honorat', 'Hujumchi', 9, 'Fransiya', '1996-08-11', 14000000),
(75, 'Frederik', 'Ronnow', 'Darvozabon', 1, 'Daniya', '1992-08-04', 5000000),
(75, 'Diogo', 'Leite', 'Himoyachi', 4, 'Portugaliya', '1999-01-23', 17000000),
(76, 'Bernardo', 'Fernandes', 'Himoyachi', 5, 'Braziliya', '1995-05-14', 5500000),
(76, 'Myron', 'Boadu', 'Hujumchi', 9, 'Niderlandiya', '2001-01-14', 6000000),
(77, 'Jackson', 'Irvine', 'Yarim himoyachi', 7, 'Avstraliya', '1993-03-07', 3500000),
(77, 'Nikola', 'Vasilj', 'Darvozabon', 22, 'Bosniya', '1995-12-02', 4000000),
(78, 'Shuto', 'Machino', 'Hujumchi', 18, 'Yaponiya', '1999-09-30', 5000000),
(78, 'Phil', 'Harres', 'Hujumchi', 19, 'Germaniya', '2002-03-25', 4000000),
-- 5. LIGUE 1 (79..96)
(79, 'Khvicha', 'Kvaratskhelia', 'Hujumchi', 7, 'Gruziya', '2001-02-12', 85000000),
(79, 'Desire', 'Doue', 'Yarim himoyachi', 14, 'Fransiya', '2005-06-03', 80000000),
(80, 'Denis', 'Zakaria', 'Yarim himoyachi', 6, 'Shveytsariya', '1996-11-20', 30000000),
(80, 'Folarin', 'Balogun', 'Hujumchi', 9, 'AQSH', '2001-07-03', 25000000),
(81, 'Ludovic', 'Ajorque', 'Hujumchi', 19, 'Fransiya', '1994-02-25', 6000000),
(81, 'Pierre', 'Lees-Melou', 'Yarim himoyachi', 20, 'Fransiya', '1993-05-25', 10000000),
(82, 'Jonathan', 'David', 'Hujumchi', 9, 'Kanada', '2000-01-14', 45000000),
(82, 'Berke', 'Ozer', 'Darvozabon', 1, 'Turkiya', '2000-05-25', 10000000),
(83, 'Jonathan', 'Clauss', 'Himoyachi', 92, 'Fransiya', '1992-09-25', 10000000),
(83, 'Evann', 'Guessand', 'Hujumchi', 29, 'Kot-d`Ivuar', '2001-07-01', 25000000),
(84, 'Rayan', 'Cherki', 'Yarim himoyachi', 18, 'Fransiya', '2003-08-17', 35000000),
(84, 'Dominik', 'Greif', 'Darvozabon', 1, 'Slovakiya', '1997-04-06', 6000000),
(85, 'Adrien', 'Thomasson', 'Yarim himoyachi', 28, 'Fransiya', '1993-12-10', 5000000),
(85, 'Mamadou', 'Sangare', 'Yarim himoyachi', 8, 'Mali', '2002-06-26', 8000000),
(86, 'Mason', 'Greenwood', 'Hujumchi', 10, 'Angliya', '2001-10-01', 40000000),
(86, 'Geronimo', 'Rulli', 'Darvozabon', 1, 'Argentina', '1992-05-20', 8000000),
(87, 'Keito', 'Nakamura', 'Hujumchi', 17, 'Yaponiya', '2000-07-28', 12000000),
(87, 'Junya', 'Ito', 'Hujumchi', 7, 'Yaponiya', '1993-03-09', 7000000),
(88, 'Esteban', 'Lepaul', 'Hujumchi', 9, 'Fransiya', '2000-04-18', 15000000),
(88, 'Brice', 'Samba', 'Darvozabon', 30, 'Fransiya', '1994-04-25', 15000000),
(89, 'Zakaria', 'Aboukhlal', 'Hujumchi', 7, 'Marokash', '2000-02-18', 12000000),
(89, 'Guillaume', 'Restes', 'Darvozabon', 50, 'Fransiya', '2005-03-11', 20000000),
(90, 'Teji', 'Savanier', 'Yarim himoyachi', 11, 'Fransiya', '1991-12-22', 4000000),
(90, 'Mousa', 'Tamari', 'Hujumchi', 9, 'Iordaniya', '1997-06-10', 7000000),
(91, 'Joaquin', 'Panichelli', 'Hujumchi', 9, 'Argentina', '2002-10-07', 12000000),
(91, 'Andrey', 'Santos', 'Yarim himoyachi', 8, 'Braziliya', '2004-05-03', 28000000),
(92, 'Moses', 'Simon', 'Hujumchi', 27, 'Nigeriya', '1995-07-12', 12000000),
(92, 'Matthis', 'Abline', 'Hujumchi', 10, 'Fransiya', '2003-03-28', 14000000),
(93, 'Mory', 'Diaw', 'Darvozabon', 99, 'Senegal', '1993-06-22', 2500000),
(93, 'Issa', 'Soumare', 'Hujumchi', 11, 'Senegal', '2000-10-10', 4000000),
(94, 'Donovan', 'Leon', 'Darvozabon', 16, 'Fransiya', '1992-11-03', 2000000),
(94, 'Hamed', 'Traore', 'Yarim himoyachi', 25, 'Kot-d`Ivuar', '2000-02-16', 18000000),
(95, 'Herve', 'Koffi', 'Darvozabon', 16, 'Burkina-Faso', '1996-10-16', 3000000),
(95, 'Jordan', 'Lefort', 'Himoyachi', 21, 'Fransiya', '1993-08-09', 2000000),
(96, 'Zuriko', 'Davitashvili', 'Hujumchi', 22, 'Gruziya', '2001-02-15', 10000000),
(96, 'Lucas', 'Stassin', 'Hujumchi', 32, 'Belgiya', '2004-11-29', 15000000),
-- 6. O'ZBEKISTON SUPERLIGASI (97..110, 112)
(97, 'Abduvohid', 'Ne`matov', 'Darvozabon', 35, 'O`zbekiston', '2001-04-20', 1500000),
(97, 'Paata', 'Gudushauri', 'Yarim himoyachi', 7, 'Gruziya', '1997-07-07', 450000),
(98, 'Zoran', 'Petrovic', 'Hujumchi', 9, 'Chernogoriya', '1997-07-14', 450000),
(98, 'Jasur', 'Yoqubov', 'Himoyachi', 4, 'O`zbekiston', '1999-03-26', 350000),
(99, 'Ruslanbek', 'Jiyanov', 'Hujumchi', 7, 'O`zbekiston', '2001-06-05', 900000),
(99, 'Vanya', 'Ilich', 'Yarim himoyachi', 10, 'Serbiya', '1999-01-12', 500000),
(100, 'Giorgi', 'Papava', 'Yarim himoyachi', 15, 'Gruziya', '1993-02-16', 400000),
(100, 'Javohir', 'Ilyosov', 'Darvozabon', 35, 'O`zbekiston', '1994-06-02', 450000),
(101, 'Akmal', 'Mozgovoy', 'Yarim himoyachi', 8, 'O`zbekiston', '1999-04-02', 1500000),
(101, 'Sherzod', 'Nasrullayev', 'Himoyachi', 34, 'O`zbekiston', '1998-07-23', 1200000),
(101, 'Hojiakbar', 'Alijonov', 'Himoyachi', 7, 'O`zbekiston', '1997-04-19', 1000000),
(101, 'Muhammadrasul', 'Abdumajidov', 'Himoyachi', 5, 'O`zbekiston', '2004-07-23', 1000000),
(102, 'Koffi', 'Kouao', 'Himoyachi', 22, 'Kot-d`Ivuar', '1998-05-20', 2000000),
(102, 'Jan', 'Sasse', 'Hujumchi', 11, 'Germaniya', '1999-03-14', 1200000),
(102, 'Marcus', 'Forss', 'Hujumchi', 9, 'Finlyandiya', '1999-06-18', 1000000),
(103, 'Bektemir', 'Abdumannonov', 'Hujumchi', 77, 'O`zbekiston', '2002-07-12', 450000),
(103, 'Islom', 'Mamatkazin', 'Himoyachi', 5, 'O`zbekiston', '2002-02-14', 350000),
(104, 'Anvar', 'Xojimirzayev', 'Hujumchi', 10, 'O`zbekiston', '1994-10-21', 500000),
(104, 'Ratinho', 'da Silva', 'Yarim himoyachi', 8, 'Braziliya', '1996-05-12', 450000),
(105, 'Jahongir', 'Abdusalomov', 'Hujumchi', 10, 'O`zbekiston', '1999-05-21', 400000),
(105, 'Behzod', 'Shamsiyev', 'Himoyachi', 4, 'O`zbekiston', '2001-06-04', 350000),
(106, 'Elguja', 'Lobjanidze', 'Hujumchi', 9, 'Gruziya', '1992-09-17', 400000),
(106, 'Shakhzod', 'Rahmatullayev', 'Yarim himoyachi', 7, 'O`zbekiston', '2003-05-07', 350000),
(107, 'Hamidullo', 'Abdunabiyev', 'Darvozabon', 1, 'O`zbekiston', '2002-08-20', 450000),
(107, 'Usmonali', 'Ismonaliyev', 'Yarim himoyachi', 7, 'O`zbekiston', '1998-02-09', 450000),
(108, 'Otabek', 'Boymurodov', 'Darvozabon', 13, 'O`zbekiston', '2003-06-05', 300000),
(108, 'Sunnatillo', 'Abdullajonov', 'Hujumchi', 11, 'O`zbekiston', '1996-10-22', 250000),
(109, 'Shahzodbek', 'Ubaydullayev', 'Hujumchi', 9, 'O`zbekiston', '1998-03-02', 350000),
(109, 'Davron', 'Ergashev', 'Himoyachi', 5, 'Tojikiston', '1988-03-19', 200000),
(110, 'Temurxo`ja', 'Abduxoliqov', 'Hujumchi', 11, 'O`zbekiston', '1991-09-25', 250000),
(110, 'Bilol', 'To`pliyev', 'Yarim himoyachi', 7, 'O`zbekiston', '2003-08-28', 400000),
(112, 'Muhammadanas', 'Hasanov', 'Yarim himoyachi', 10, 'O`zbekiston', '1996-01-23', 350000),
(112, 'Javohir', 'Qahramonov', 'Hujumchi', 7, 'O`zbekiston', '1996-03-21', 350000);

-- 3.6. Turnir jadvali (Barcha 110 ta klubning ochkolari)
INSERT INTO turnir_jadvali (liga_id, jamoa_id, oyinlarsoni, galaba, durang, maglubiyat, urilgan_gol, otkazilgan_gol, toflar_farqi, ochko) VALUES
-- Angliya (1-20)
(1, 1, 38, 28, 7, 3, 96, 34, 62, 91),
(1, 2, 38, 28, 5, 5, 91, 29, 62, 89),
(1, 3, 38, 24, 10, 4, 86, 41, 45, 82),
(1, 4, 38, 20, 8, 10, 76, 61, 15, 68),
(1, 5, 38, 20, 6, 12, 74, 61, 13, 66),
(1, 6, 38, 18, 9, 11, 77, 63, 14, 63),
(1, 7, 38, 18, 6, 14, 85, 62, 23, 60),
(1, 8, 38, 18, 6, 14, 57, 58, -1, 60),
(1, 9, 38, 14, 10, 14, 60, 74, -14, 52),
(1, 10, 38, 13, 10, 15, 57, 58, -1, 49),
(1, 11, 38, 12, 12, 14, 55, 62, -7, 48),
(1, 12, 38, 13, 9, 16, 54, 67, -13, 48),
(1, 13, 38, 13, 8, 17, 55, 61, -6, 47),
(1, 14, 38, 13, 7, 18, 50, 65, -15, 46),
(1, 15, 38, 13, 9, 16, 40, 51, -11, 40),
(1, 16, 38, 10, 9, 19, 56, 65, -9, 39),
(1, 17, 38, 9, 9, 20, 49, 67, -18, 32),
(1, 18, 38, 8, 8, 22, 41, 69, -28, 32),
(1, 19, 38, 6, 10, 22, 39, 78, -39, 28),
(1, 20, 38, 5, 9, 24, 35, 82, -47, 24),

-- Ispaniya (21-40)
(2, 21, 38, 29, 8, 1, 87, 26, 61, 95),
(2, 22, 38, 26, 7, 5, 79, 44, 35, 85),
(2, 23, 38, 25, 6, 7, 85, 46, 39, 81),
(2, 24, 38, 24, 4, 10, 70, 43, 27, 76),
(2, 25, 38, 19, 11, 8, 61, 37, 24, 68),
(2, 26, 38, 16, 12, 10, 51, 39, 12, 60),
(2, 27, 38, 14, 15, 9, 48, 45, 3, 57),
(2, 28, 38, 14, 11, 13, 65, 65, 0, 53),
(2, 29, 38, 13, 10, 15, 40, 45, -5, 49),
(2, 30, 38, 12, 10, 16, 36, 46, -10, 46),
(2, 31, 38, 12, 9, 17, 45, 56, -11, 45),
(2, 32, 38, 10, 13, 15, 42, 54, -12, 43),
(2, 33, 38, 10, 11, 17, 46, 57, -11, 41),
(2, 34, 38, 10, 11, 17, 48, 54, -6, 41),
(2, 35, 38, 8, 16, 14, 33, 44, -11, 40),
(2, 36, 38, 10, 10, 18, 33, 47, -14, 40),
(2, 37, 38, 8, 14, 16, 29, 48, -19, 38),
(2, 38, 38, 8, 12, 18, 32, 52, -20, 36),
(2, 39, 38, 7, 10, 21, 30, 60, -30, 31),
(2, 40, 38, 5, 11, 22, 28, 66, -38, 26),

-- Italiya (41-60)
(3, 41, 38, 29, 7, 2, 89, 22, 67, 94),
(3, 42, 38, 22, 9, 7, 76, 49, 27, 75),
(3, 43, 38, 19, 14, 5, 54, 31, 23, 71),
(3, 44, 38, 21, 6, 11, 72, 42, 30, 69),
(3, 45, 38, 18, 14, 6, 54, 32, 22, 68),
(3, 46, 38, 18, 9, 11, 65, 46, 19, 63),
(3, 47, 38, 18, 7, 13, 49, 39, 10, 61),
(3, 48, 38, 17, 9, 12, 61, 46, 15, 60),
(3, 49, 38, 13, 14, 11, 36, 36, 0, 53),
(3, 50, 38, 13, 14, 11, 55, 48, 7, 53),
(3, 51, 38, 12, 13, 13, 45, 45, 0, 49),
(3, 52, 38, 11, 12, 15, 39, 51, -12, 45),
(3, 53, 38, 9, 11, 18, 38, 51, -13, 38),
(3, 54, 38, 8, 14, 16, 32, 54, -22, 38),
(3, 55, 38, 6, 19, 13, 37, 53, -16, 37),
(3, 56, 38, 8, 12, 18, 42, 68, -26, 36),
(3, 57, 38, 9, 9, 20, 29, 54, -25, 36),
(3, 58, 38, 7, 12, 19, 35, 58, -23, 33),
(3, 59, 38, 6, 13, 19, 31, 62, -31, 31),
(3, 60, 38, 5, 11, 22, 27, 65, -38, 26),

-- Germaniya (61-78)
(4, 61, 34, 28, 6, 0, 89, 24, 65, 90),
(4, 62, 34, 23, 4, 7, 78, 39, 39, 73),
(4, 63, 34, 23, 3, 8, 94, 45, 49, 72),
(4, 64, 34, 19, 8, 7, 77, 39, 38, 65),
(4, 65, 34, 18, 9, 7, 68, 43, 25, 63),
(4, 66, 34, 11, 14, 9, 51, 50, 1, 47),
(4, 67, 34, 13, 7, 14, 66, 66, 0, 46),
(4, 68, 34, 10, 12, 12, 50, 55, -5, 42),
(4, 69, 34, 11, 9, 14, 48, 54, -6, 42),
(4, 70, 34, 11, 9, 14, 45, 58, -13, 42),
(4, 71, 34, 10, 9, 15, 50, 60, -10, 39),
(4, 72, 34, 10, 7, 17, 41, 56, -15, 37),
(4, 73, 34, 7, 14, 13, 39, 51, -12, 35),
(4, 74, 34, 7, 13, 14, 56, 67, -11, 34),
(4, 75, 34, 9, 6, 19, 33, 58, -25, 33),
(4, 76, 34, 7, 12, 15, 42, 74, -32, 33),
(4, 77, 34, 6, 10, 18, 32, 60, -28, 28),
(4, 78, 34, 5, 8, 21, 30, 68, -38, 23),

-- Fransiya (79-96)
(5, 79, 34, 22, 10, 2, 81, 33, 48, 76),
(5, 80, 34, 20, 7, 7, 68, 42, 26, 67),
(5, 81, 34, 17, 10, 7, 53, 34, 19, 61),
(5, 82, 34, 16, 11, 7, 52, 34, 18, 59),
(5, 83, 34, 15, 10, 9, 40, 29, 11, 55),
(5, 84, 34, 16, 5, 13, 61, 55, 6, 53),
(5, 85, 34, 15, 6, 13, 45, 37, 8, 51),
(5, 86, 34, 13, 11, 10, 52, 41, 11, 50),
(5, 87, 34, 13, 8, 13, 42, 47, -5, 47),
(5, 88, 34, 12, 10, 12, 53, 46, 7, 46),
(5, 89, 34, 11, 10, 13, 42, 46, -4, 43),
(5, 90, 34, 10, 12, 12, 43, 48, -5, 41),
(5, 91, 34, 10, 9, 15, 38, 50, -12, 39),
(5, 92, 34, 9, 6, 19, 30, 55, -25, 33),
(5, 93, 34, 7, 11, 16, 34, 45, -11, 32),
(5, 94, 34, 7, 10, 17, 31, 54, -23, 31),
(5, 95, 34, 6, 11, 17, 28, 56, -28, 29),
(5, 96, 34, 5, 9, 20, 26, 62, -36, 24),

-- O'zbekiston Superligasi (97-110)
(6, 97, 26, 17, 7, 2, 45, 17, 28, 58),
(6, 98, 26, 15, 6, 5, 41, 23, 18, 51),
(6, 99, 26, 14, 8, 4, 40, 20, 20, 50),
(6, 100, 26, 14, 6, 6, 44, 28, 16, 48),
(6, 101, 26, 13, 7, 6, 42, 27, 15, 46),
(6, 102, 26, 12, 7, 7, 33, 22, 11, 43),
(6, 103, 26, 10, 8, 8, 35, 32, 3, 38),
(6, 104, 26, 9, 7, 10, 36, 37, -1, 34),
(6, 105, 26, 8, 8, 10, 27, 30, -3, 32),
(6, 106, 26, 7, 9, 10, 27, 34, -7, 30),
(6, 107, 26, 6, 9, 11, 28, 38, -10, 27),
(6, 108, 26, 5, 7, 14, 22, 41, -19, 22),
(6, 109, 26, 3, 10, 13, 21, 38, -17, 19),
(6, 110, 26, 4, 5, 17, 24, 48, -24, 17);

-- 3.7. O'yinlar
INSERT INTO oyinlar (liga_id, mezbon_jamoa_id, mehmon_jamoa_id, hakam_id, oyin_sanasi, mezbon_gol, mehmon_gol) VALUES
(1, 1, 2, 5, '2025-10-15 19:30:00', 3, 1),
(2, 21, 22, 6, '2025-10-20 21:00:00', 3, 2),
(3, 41, 42, 4, '2025-10-22 20:45:00', 2, 1),
(6, 101, 97, 2, '2025-11-02 18:00:00', 1, 2);

-- =====================================================================
-- 4. ODDDIY VA TUSHUNARLI VIEW-LAR (KO'RINISHLAR)
-- =====================================================================

-- 4.1. Barcha jamoalar va ularning murabbiylari ro'yxati
CREATE VIEW view_jamoalar_va_murabbiylar AS
SELECT 
    j.nomi AS jamoa,
    l.nomi AS liga,
    l.davlat,
    j.shahar,
    j.stadion,
    CONCAT(m.ism, ' ', m.familiya) AS murabbiy,
    m.millati AS murabbiy_millati,
    m.tugilgan_kuni AS murabbiy_tugilgan_kuni,
    t.ochko
FROM jamoalar j
JOIN ligalar l ON j.liga_id = l.id
LEFT JOIN murabbiylar m ON j.id = m.jamoa_id
JOIN turnir_jadvali t ON j.id = t.jamoa_id;

-- 4.2. Kuchli 15 talik jamoa (Ochkolari bo'yicha saralangan)
CREATE VIEW view_kuchli_15_talik_kubok AS
SELECT 
    j.nomi AS jamoa,
    l.nomi AS liga,
    l.davlat,
    CONCAT(m.ism, ' ', m.familiya) AS murabbiy,
    t.oyinlarsoni AS oyinlar,
    t.galaba,
    t.durang,
    t.maglubiyat,
    t.toflar_farqi,
    t.ochko
FROM turnir_jadvali t
JOIN jamoalar j ON t.jamoa_id = j.id
JOIN ligalar l ON t.liga_id = l.id
LEFT JOIN murabbiylar m ON j.id = m.jamoa_id
ORDER BY t.ochko DESC, t.toflar_farqi DESC
LIMIT 15;

-- =====================================================================
-- 5. O'QITUVCHIGA TOPSHIRISH UCHUN ASOSIY SO'ROVLAR (QUERIES)
-- =====================================================================

-- 1-vazifa: Kuchli 15 talik kubokka saralangan jamoalarni ko'rish
SELECT * FROM view_kuchli_15_talik_kubok;

-- 2-vazifa: O'zbekiston Superligasining turnir jadvalini ko'rish
SELECT 
    j.nomi AS jamoa,
    CONCAT(m.ism, ' ', m.familiya) AS murabbiy,
    t.oyinlarsoni AS oyin,
    t.galaba,
    t.durang,
    t.maglubiyat,
    t.ochko
FROM turnir_jadvali t
JOIN jamoalar j ON t.jamoa_id = j.id
LEFT JOIN murabbiylar m ON j.id = m.jamoa_id
WHERE t.liga_id = 6
ORDER BY t.ochko DESC;

-- 3-vazifa: Har bir ligada nechta jamoa borligini hisoblash
SELECT 
    l.nomi AS liga,
    l.davlat,
    COUNT(j.id) AS jamoalar_soni
FROM ligalar l
JOIN jamoalar j ON l.id = j.liga_id
GROUP BY l.nomi, l.davlat;

-- 4-vazifa: Barcha hakamlar ro'yxatini ko'rish (millati va tug'ilgan kuni bilan)
SELECT 
    CONCAT(ism, ' ', familiya) AS hakam,
    millati,
    tugilgan_kuni,
    IF(fifa_toifasi = 1, 'FIFA Hakami', 'Milliy toifa') AS toifasi
FROM hakamlar;

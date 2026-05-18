USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'MagazaYonetimDB')
BEGIN
    ALTER DATABASE MagazaYonetimDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MagazaYonetimDB;
END
GO

CREATE DATABASE MagazaYonetimDB;
GO

USE MagazaYonetimDB;
GO

CREATE TABLE Departmanlar (
    DepartmanID INT PRIMARY KEY IDENTITY(1,1),
    DepartmanAdi NVARCHAR(100) NOT NULL,
    BolumKodu NVARCHAR(20) UNIQUE,
    YoneticiAdi NVARCHAR(50),
    KatNo INT,
    OdaSayisi INT,
    TelefonNo NVARCHAR(20),
    Eposta NVARCHAR(100),
    YillikButce DECIMAL(18,2),
    KurulusTarihi DATE,
    PersonelKotasi INT,
    DahiliHatNo NVARCHAR(10),
    MasrafMerkeziNo NVARCHAR(20),
    SonDenetimTarihi DATE,
    SorumluMudurYardimcisi NVARCHAR(50),
    LokasyonBlok NVARCHAR(10),
    DemirbasSayisi INT,
    GirisYetkiKodu NVARCHAR(10),
    ProjeKodu NVARCHAR(20),
    AktiflikDurumu BIT DEFAULT 1
);

CREATE TABLE Subeler (
    SubeID INT PRIMARY KEY IDENTITY(1,1),
    SubeIsmi NVARCHAR(100) NOT NULL,
    SubeKodu NVARCHAR(20) UNIQUE,
    SubeMuduru NVARCHAR(100),
    SubeTelefon NVARCHAR(20),
    SubeAdres NVARCHAR(MAX),
    Sehir NVARCHAR(50),
    AcilisTarihi DATE,
    VergiDairesi NVARCHAR(100),
    KiraGideri DECIMAL(18,2),
    KasaSayisi INT,
    PersonelMevcudu INT,
    MagazaAlaniM2 INT,
    DepoAlaniM2 INT,
    ElektrikAboneNo NVARCHAR(50),
    SuAboneNo NVARCHAR(50),
    GuvenlikFirma NVARCHAR(50),
    RuhsatNo NVARCHAR(50),
    SubeTipi NVARCHAR(50),
    Aktiflik BIT DEFAULT 1
);

CREATE TABLE Personeller (
    PersonelID INT PRIMARY KEY IDENTITY(1,1),
    DepartmanID INT FOREIGN KEY REFERENCES Departmanlar(DepartmanID),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    TCNo CHAR(11) UNIQUE,
    Maas DECIMAL(18,2) CHECK (Maas > 0),
    IseGirisTarihi DATE,
    DogumTarihi DATE,
    Cinsiyet CHAR(1),
    Telefon NVARCHAR(20),
    Adres NVARCHAR(250),
    KanGrubu NVARCHAR(5),
    EgitimDurumu NVARCHAR(50),
    MedeniHal NVARCHAR(20),
    CocukSayisi INT,
    SicilNo NVARCHAR(20),
    IBAN NVARCHAR(34),
    Unvan NVARCHAR(50),
    AcilDurumTelefon NVARCHAR(20)
);

CREATE TABLE Kategoriler (
    KategoriID INT PRIMARY KEY IDENTITY(1,1),
    KategoriAdi NVARCHAR(100) NOT NULL,
    KategoriKodu NVARCHAR(20) UNIQUE,
    UstKategoriID INT,
    SiraNo INT,
    ResimYolu NVARCHAR(250),
    KdvOrani INT CHECK (KdvOrani >= 0),
    KarOrani DECIMAL(5,2),
    Aciklama NVARCHAR(500),
    WebdeGoster BIT,
    StokTakibiVarMi BIT,
    SEO_Baslik NVARCHAR(100),
    SEO_Keywords NVARCHAR(250),
    MenuIkonu NVARCHAR(50),
    IcerikMetni NVARCHAR(MAX),
    KatalogSayfaNo INT,
    MuhasebeKodu NVARCHAR(20),
    KategoriUzmani NVARCHAR(50),
    SeoAciklamasi NVARCHAR(200),
    AktifDurum BIT DEFAULT 1
);

CREATE TABLE Tedarikciler (
    TedarikciID INT PRIMARY KEY IDENTITY(1,1),
    FirmaAdi NVARCHAR(200) NOT NULL,
    VergiNo NVARCHAR(15) UNIQUE,
    VergiDairesi NVARCHAR(100),
    YetkiliAdSoyad NVARCHAR(100),
    Telefon1 NVARCHAR(20),
    Telefon2 NVARCHAR(20),
    Eposta NVARCHAR(100),
    WebSitesi NVARCHAR(150),
    Adres NVARCHAR(MAX),
    Sehir NVARCHAR(50),
    Ulke NVARCHAR(50),
    PostaKodu NVARCHAR(10),
    BankaAdi NVARCHAR(100),
    SubeKodu NVARCHAR(20),
    HesapNo NVARCHAR(30),
    OdemeVadesiGun INT,
    RiskLimiti DECIMAL(18,2),
    TedarikciPuani INT,
    KayitTarihi DATETIME DEFAULT GETDATE()
);

CREATE TABLE Markalar (
    MarkaID INT PRIMARY KEY IDENTITY(1,1),
    MarkaAdi NVARCHAR(100) NOT NULL,
    MenseiUlke NVARCHAR(50),
    WebAdresi NVARCHAR(150),
    DestekHatti NVARCHAR(20),
    MarkaBilinirligi NVARCHAR(50),
    LogoYolu NVARCHAR(250),
    GarantiSartlari NVARCHAR(MAX),
    SosyalMedyaHesabi NVARCHAR(100),
    YetkiliTemsilci NVARCHAR(50),
    TemsilciTelefon NVARCHAR(20),
    PazarYili INT,
    SektorGrubu NVARCHAR(50),
    KaliteBelgeNo NVARCHAR(50),
    UretimKapasitesi INT,
    SatisSorumlusu NVARCHAR(50),
    MarkaPuani DECIMAL(3,1),
    AnlasmaBitis DATE,
    KureselMarkaMi BIT,
    AktifDurum BIT DEFAULT 1
);

CREATE TABLE Kampanyalar (
    KampanyaID INT PRIMARY KEY IDENTITY(1,1),
    KampanyaAdi NVARCHAR(100) NOT NULL,
    KampanyaKodu NVARCHAR(20) UNIQUE,
    IndirimYuzdesi DECIMAL(5,2),
    IndirimTutari DECIMAL(18,2),
    MinSepetTutar DECIMAL(18,2),
    BaslangicTarihi DATETIME,
    BitisTarihi DATETIME,
    KullanimLimiti INT,
    KullanilanAdet INT DEFAULT 0,
    MusteriBazli BIT,
    UrunGrupKisitlamasi NVARCHAR(100),
    MarkaKisitlamasi NVARCHAR(100),
    KampanyaAciklamasi NVARCHAR(250),
    OlusturanPersonel NVARCHAR(50),
    Butce DECIMAL(18,2),
    OnayDurumu BIT,
    GorselUrl NVARCHAR(250),
    HaftaninGunleri NVARCHAR(50),
    Aktiflik BIT DEFAULT 1
);

CREATE TABLE KargoFirmalari (
    KargoID INT PRIMARY KEY IDENTITY(1,1),
    FirmaAdi NVARCHAR(100) NOT NULL,
    VergiNo NVARCHAR(20) UNIQUE,
    Telefon NVARCHAR(20),
    Eposta NVARCHAR(100),
    YetkiliKisi NVARCHAR(100),
    WebAdresi NVARCHAR(150),
    TakipURL NVARCHAR(250),
    AnlasmaBaslangic DATE,
    AnlasmaBitis DATE,
    DesiFiyati DECIMAL(18,2),
    SabitUcret DECIMAL(18,2),
    Aktiflik BIT,
    HizmetAlani NVARCHAR(100),
    PazarGunuTeslimat BIT,
    OrtalamaGun INT,
    FiloSayisi INT,
    API_Entegrasyon BIT,
    MusteriPuani DECIMAL(3,1),
    GenelNotlar NVARCHAR(MAX)
);

CREATE TABLE Urunler (
    UrunID INT PRIMARY KEY IDENTITY(1,1),
    KategoriID INT FOREIGN KEY REFERENCES Kategoriler(KategoriID),
    TedarikciID INT FOREIGN KEY REFERENCES Tedarikciler(TedarikciID),
    MarkaID INT FOREIGN KEY REFERENCES Markalar(MarkaID),
    UrunAdi NVARCHAR(200) NOT NULL,
    Barkod NVARCHAR(50) UNIQUE,
    StokKodu NVARCHAR(50),
    AlisFiyati DECIMAL(18,2),
    SatisFiyati DECIMAL(18,2),
    KritikStokSeviyesi INT,
    Birim NVARCHAR(20),
    AgirlikGram DECIMAL(10,2),
    Renk NVARCHAR(30),
    Beden NVARCHAR(20),
    GarantiSuresiAy INT,
    ModelYili INT,
    UretimYeri NVARCHAR(50),
    KdvOrani INT,
    KisaAciklama NVARCHAR(500),
    SatisDurumu BIT DEFAULT 1
);

CREATE TABLE Depolar (
    DepoID INT PRIMARY KEY IDENTITY(1,1),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    DepoAdi NVARCHAR(100),
    DepoSorumlusu NVARCHAR(100),
    Adres NVARCHAR(250),
    Sehir NVARCHAR(50),
    Telefon NVARCHAR(20),
    KapasiteHacim INT,
    DepoTipi NVARCHAR(50),
    Iklimlendirme BIT,
    RafSayisi INT,
    KatPlaniNo NVARCHAR(50),
    GirisKodu NVARCHAR(20),
    CikisKodu NVARCHAR(20),
    KoordinatX NVARCHAR(50),
    KoordinatY NVARCHAR(50),
    AcilisSaati NVARCHAR(10),
    KapanisSaati NVARCHAR(10),
    AlanM2 INT,
    SigortaNo NVARCHAR(50)
);

CREATE TABLE StokHareketleri (
    HareketID INT PRIMARY KEY IDENTITY(1,1),
    UrunID INT FOREIGN KEY REFERENCES Urunler(UrunID),
    DepoID INT FOREIGN KEY REFERENCES Depolar(DepoID),
    HareketTipi NVARCHAR(20),
    Miktar INT CHECK (Miktar >= 0),
    EvrakNo NVARCHAR(50),
    IslemTarihi DATETIME DEFAULT GETDATE(),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    LotNumarasi NVARCHAR(50),
    UretimPartiKodu DATE,
    RafKonumu NVARCHAR(50),
    PaletNumarasi NVARCHAR(50),
    BirimMaliyet DECIMAL(18,2),
    CikisNedeni NVARCHAR(100),
    AracPlaka NVARCHAR(20),
    KonteynerNo NVARCHAR(50),
    GumrukNo NVARCHAR(50),
    KontrolNotu NVARCHAR(MAX),
    EtiketBIT BIT,
    BarkodBIT BIT
);

CREATE TABLE Musteriler (
    MusteriID INT PRIMARY KEY IDENTITY(1,1),
    MusteriSegmenti NVARCHAR(20),
    Ad NVARCHAR(50),
    Soyad NVARCHAR(50),
    TC_VergiNo NVARCHAR(11) UNIQUE,
    Eposta NVARCHAR(100),
    Telefon NVARCHAR(20),
    AdresBilgisi NVARCHAR(MAX),
    Sehir NVARCHAR(50),
    Ilce NVARCHAR(50),
    Cinsiyet CHAR(1),
    DogumTarihi DATE,
    MeslekGrubu NVARCHAR(50),
    SadakatPuani INT,
    KaraListe BIT DEFAULT 0,
    HaberAboneligi BIT,
    SonAlisverisTarihi DATETIME,
    KayitKaynagi NVARCHAR(50),
    MusteriDili NVARCHAR(10),
    MusteriNotu NVARCHAR(500)
);

CREATE TABLE Siparisler (
    SiparisID INT PRIMARY KEY IDENTITY(1,1),
    MusteriID INT FOREIGN KEY REFERENCES Musteriler(MusteriID),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    KargoID INT FOREIGN KEY REFERENCES KargoFirmalari(KargoID),
    KampanyaID INT FOREIGN KEY REFERENCES Kampanyalar(KampanyaID),
    SiparisTarihi DATETIME DEFAULT GETDATE(),
    SiparisNo NVARCHAR(20) UNIQUE,
    ToplamTutar DECIMAL(18,2),
    IndirimTutari DECIMAL(18,2),
    KdvTutari DECIMAL(18,2),
    NetTutar DECIMAL(18,2),
    OdemeOnayi BIT,
    SiparisDurumu NVARCHAR(50),
    TeslimatAdresi NVARCHAR(MAX),
    KargoTakipNo NVARCHAR(50),
    SatisKanali NVARCHAR(50),
    ParaBirimi NVARCHAR(10),
    TeslimTarihi DATE,
    IptalBIT BIT DEFAULT 0
);

CREATE TABLE SiparisDetaylari (
    DetayID INT PRIMARY KEY IDENTITY(1,1),
    SiparisID INT FOREIGN KEY REFERENCES Siparisler(SiparisID),
    UrunID INT FOREIGN KEY REFERENCES Urunler(UrunID),
    Miktar INT CHECK (Miktar > 0),
    BirimFiyat DECIMAL(18,2),
    KdvTutari DECIMAL(18,2),
    SatirIndirimi DECIMAL(18,2),
    SatirToplam DECIMAL(18,2),
    IadeBIT BIT DEFAULT 0,
    IadeAdedi INT DEFAULT 0,
    IadeGerekcesi NVARCHAR(250),
    SeriNumarasi NVARCHAR(100),
    PaketNotu NVARCHAR(250),
    Desi DECIMAL(10,2),
    HazirlayanID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    KaliteKontrol BIT,
    KampanyaKodu NVARCHAR(20),
    RezervasyonNo NVARCHAR(50),
    HediyeMesaji NVARCHAR(200),
    SatisNotu NVARCHAR(250)
);

CREATE TABLE OdemeYontemleri (
    OdemeYontemID INT PRIMARY KEY IDENTITY(1,1),
    YontemAdi NVARCHAR(50),
    KomisyonOrani DECIMAL(5,2),
    VadeSayisi INT,
    Aktiflik BIT,
    MuhasebeKodu NVARCHAR(50),
    EntegrasyonKodu NVARCHAR(20),
    TerminalNo NVARCHAR(50),
    BankaAdi NVARCHAR(100),
    TaksitImkani NVARCHAR(100),
    ParaBirimi NVARCHAR(10),
    IadeDestegi BIT,
    MinTutar DECIMAL(18,2),
    MaxTutar DECIMAL(18,2),
    GunSonuSaati NVARCHAR(10),
    YetkiliBirim NVARCHAR(50),
    CihazNo NVARCHAR(50),
    YazilimSurumu NVARCHAR(20),
    BakimTarihi DATE,
    Aciklama NVARCHAR(200)
);

CREATE TABLE Tahsilatlar (
    TahsilatID INT PRIMARY KEY IDENTITY(1,1),
    SiparisID INT FOREIGN KEY REFERENCES Siparisler(SiparisID),
    OdemeYontemID INT FOREIGN KEY REFERENCES OdemeYontemleri(OdemeYontemID),
    IslemTarihi DATETIME DEFAULT GETDATE(),
    TahsilEdilenTutar DECIMAL(18,2),
    ParaBirimi NVARCHAR(5),
    FisNo NVARCHAR(50),
    OnayKodu NVARCHAR(50),
    MaskeliKartNo NVARCHAR(20),
    TaksitSirasi INT,
    IslemNotu NVARCHAR(200),
    VezneNo NVARCHAR(20),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    IptalBIT BIT DEFAULT 0,
    IadeTutari DECIMAL(18,2),
    NetTahsilat DECIMAL(18,2),
    FisTarihi DATETIME,
    BankaMesaji NVARCHAR(100),
    KasaID INT,
    Kaynak NVARCHAR(30)
);

CREATE TABLE IadeTalepleri (
    IadeID INT PRIMARY KEY IDENTITY(1,1),
    SiparisID INT FOREIGN KEY REFERENCES Siparisler(SiparisID),
    UrunID INT FOREIGN KEY REFERENCES Urunler(UrunID),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    IadeTarihi DATETIME DEFAULT GETDATE(),
    IadeNedeni NVARCHAR(500),
    Miktar INT,
    BirimIadeFiyati DECIMAL(18,2),
    ToplamIadeTutari DECIMAL(18,2),
    IadeYontemi NVARCHAR(50),
    Durumu NVARCHAR(50),
    HasarAciklamasi NVARCHAR(MAX),
    KargoTakipNo NVARCHAR(50),
    PaketAcildiMi BIT,
    RaporNo NVARCHAR(50),
    IncelemeTarihi DATETIME,
    RedNedeni NVARCHAR(250),
    DepoOnayi BIT,
    KapanisNotu NVARCHAR(500)
);

CREATE TABLE MusteriYorumlari (
    YorumID INT PRIMARY KEY IDENTITY(1,1),
    UrunID INT FOREIGN KEY REFERENCES Urunler(UrunID),
    MusteriID INT FOREIGN KEY REFERENCES Musteriler(MusteriID),
    Puan INT CHECK (Puan BETWEEN 1 AND 5),
    Baslik NVARCHAR(100),
    Icerik NVARCHAR(MAX),
    YorumTarihi DATETIME DEFAULT GETDATE(),
    Onay BIT DEFAULT 0,
    IpAdresi NVARCHAR(50),
    BegeniSayisi INT DEFAULT 0,
    SikayetVarMi BIT DEFAULT 0,
    SatinAlmaOnayi BIT,
    CevapMetni NVARCHAR(MAX),
    CevapTarihi DATETIME,
    Platform NVARCHAR(20),
    CihazBilgisi NVARCHAR(50),
    Dil NVARCHAR(10),
    Etiketler NVARCHAR(100),
    GorselVarMi BIT,
    GizlilikOnayi BIT
);

CREATE TABLE SatinalmaFaturalari (
    FaturaID INT PRIMARY KEY IDENTITY(1,1),
    TedarikciID INT FOREIGN KEY REFERENCES Tedarikciler(TedarikciID),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    FaturaTarihi DATE,
    FaturaNo NVARCHAR(50) UNIQUE,
    Matrah DECIMAL(18,2),
    KdvTutar DECIMAL(18,2),
    ToplamTutar DECIMAL(18,2),
    VadeTarihi DATE,
    OdemeDurumu BIT,
    ParaBirimi NVARCHAR(10),
    DovizKuru DECIMAL(10,4),
    IrsaliyeNo NVARCHAR(50),
    DepoFisNo NVARCHAR(50),
    MuhasebeNo NVARCHAR(50),
    EFatura BIT,
    FaizOrani DECIMAL(5,2),
    IskontoOrani DECIMAL(5,2),
    NakliyeUcreti DECIMAL(18,2),
    Notlar NVARCHAR(MAX)
);

CREATE TABLE KasaIslemleri (
    IslemID INT PRIMARY KEY IDENTITY(1,1),
    SubeID INT FOREIGN KEY REFERENCES Subeler(SubeID),
    PersonelID INT FOREIGN KEY REFERENCES Personeller(PersonelID),
    KasaKodu NVARCHAR(20),
    AcilisBakiyesi DECIMAL(18,2),
    NakitGiris DECIMAL(18,2),
    KartGiris DECIMAL(18,2),
    KasaCikis DECIMAL(18,2),
    KapanisBakiyesi DECIMAL(18,2),
    Fark DECIMAL(18,2),
    MesaiBaslangic DATETIME,
    MesaiBitis DATETIME,
    IslemSayisi INT,
    IptalSayisi INT,
    ZRaporNo NVARCHAR(50),
    PosCihazNo NVARCHAR(50),
    Surum NVARCHAR(20),
    KonumKodu NVARCHAR(10),
    Aktiflik BIT,
    Aciklama NVARCHAR(200)
);
GO

INSERT INTO Departmanlar (DepartmanAdi, BolumKodu, YoneticiAdi) VALUES ('Satýþ', 'SAT-01', 'Ahmet Yýlmaz');
INSERT INTO Subeler (SubeIsmi, SubeKodu, Sehir) VALUES ('Merkez Þube', 'M-001', 'Ýzmir');
INSERT INTO Personeller (DepartmanID, SubeID, Ad, Soyad, TCNo, Maas) VALUES (1, 1, 'Mehmet', 'Demir', '11122233344', 45000);
INSERT INTO Kategoriler (KategoriAdi, KdvOrani, KarOrani) VALUES ('Elektronik', 20, 15.00);
INSERT INTO Tedarikciler (FirmaAdi, VergiNo, Sehir) VALUES ('Lojistik Grup A.Þ.', '9876543210', 'Ýstanbul');
INSERT INTO Markalar (MarkaAdi, MenseiUlke) VALUES ('TechPlus', 'Türkiye');
INSERT INTO Kampanyalar (KampanyaAdi, KampanyaKodu, IndirimYuzdesi) VALUES ('Yýlbaþý Ýndirimi', 'YIL2026', 15.00);
INSERT INTO KargoFirmalari (FirmaAdi, VergiNo, Sehir) VALUES ('Hýzlý Kargo', '1231231234', 'Ankara');
INSERT INTO Urunler (KategoriID, TedarikciID, MarkaID, UrunAdi, SatisFiyati, Barkod) VALUES (1, 1, 1, 'Akýllý Saat', 4500, 'BAR-001');
INSERT INTO Musteriler (Ad, Soyad, TC_VergiNo, Sehir) VALUES ('Can', 'Öztürk', '12345678901', 'Ýzmir');
INSERT INTO Siparisler (MusteriID, PersonelID, SubeID, KargoID, KampanyaID, NetTutar, SiparisNo) VALUES (1, 1, 1, 1, 1, 3825, 'SIP-001');
INSERT INTO SiparisDetaylari (SiparisID, UrunID, Miktar, BirimFiyat, SatirToplam) VALUES (1, 1, 1, 4500, 3825);
INSERT INTO OdemeYontemleri (YontemAdi, Aktiflik) VALUES ('Kredi Kartý', 1);
INSERT INTO Tahsilatlar (SiparisID, OdemeYontemID, TahsilEdilenTutar, PersonelID) VALUES (1, 1, 3825, 1);
INSERT INTO KasaIslemleri (SubeID, PersonelID, KasaKodu, AcilisBakiyesi) VALUES (1, 1, 'K-01', 1000.00);
GO

SELECT S.SiparisNo, M.Ad, M.Soyad, SU.SubeIsmi, K.FirmaAdi as Kargo, KA.KampanyaAdi 
FROM Siparisler S 
JOIN Musteriler M ON S.MusteriID = M.MusteriID 
JOIN Subeler SU ON S.SubeID = SU.SubeID
JOIN KargoFirmalari K ON S.KargoID = K.KargoID
JOIN Kampanyalar KA ON S.KampanyaID = KA.KampanyaID;

SELECT SubeIsmi, SUM(NetTutar) as ToplamCiro 
FROM Siparisler S 
JOIN Subeler SU ON S.SubeID = SU.SubeID 
GROUP BY SubeIsmi;
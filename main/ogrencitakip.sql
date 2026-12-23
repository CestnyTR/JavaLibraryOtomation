-- phpMyAdmin SQL Dump
-- version 5.1.0
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 12 Haz 2021, 10:31:06
-- Sunucu sürümü: 10.4.18-MariaDB
-- PHP Sürümü: 8.0.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `ogrencitakip`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `bolum`
--

CREATE TABLE `bolum` (
  `ID` int(11) NOT NULL,
  `Adi` varchar(50) DEFAULT NULL,
  `Aciklama` varchar(150) DEFAULT NULL,
  `Eposta` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Tablo döküm verisi `bolum`
--

INSERT INTO `bolum` (`ID`, `Adi`, `Aciklama`, `Eposta`) VALUES
(10, 'Bil. Muh.', 'bilgisayar müh', 'bilmuh@isparta.edu.tr'),
(13, 'Elektronik Mühendisliği', 'Kart Tasarımı, Gömülü Sistem, Atmel, Pic, PLC', 'elektronikmuhendislik@isparta.edu.tr'),
(14, 'Jeoloji', 'Jeoloji Mühendisliği', 'jeolojimuh@isparta.edu.tr'),
(15, 'Kimya Müh.', 'Kimya Mühendisliği', 'kimyamuh@isparta.edu.tr');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ders`
--

CREATE TABLE `ders` (
  `ID` int(11) NOT NULL,
  `Adi` varchar(50) DEFAULT NULL,
  `Kodu` varchar(50) DEFAULT NULL,
  `Kredi` int(2) DEFAULT NULL,
  `BolumID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `derssorumluders`
--

CREATE TABLE `derssorumluders` (
  `DersSorumluID` int(11) DEFAULT NULL,
  `DersID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `derssorumlusu`
--

CREATE TABLE `derssorumlusu` (
  `ID` int(11) NOT NULL,
  `Adi` varchar(50) DEFAULT NULL,
  `Soyadi` varchar(50) DEFAULT NULL,
  `DogumYeri` varchar(50) DEFAULT NULL,
  `BolumID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitap`
--

CREATE TABLE `kitap` (
  `ID` int(11) NOT NULL,
  `ISBNo` varchar(50) DEFAULT NULL,
  `Ad` varchar(100) DEFAULT NULL,
  `SayfaSayisi` int(11) NOT NULL,
  `KitapYazarID` int(11) DEFAULT NULL,
  `KitapTurID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Tablo döküm verisi `kitap`
--

INSERT INTO `kitap` (`ID`, `ISBNo`, `Ad`, `SayfaSayisi`, `KitapYazarID`, `KitapTurID`) VALUES
(7, '546464', 'Sefiller', 650, 9, 5),
(8, '4454135', 'Java Programlama', 350, 13, 11),
(9, '12313541351', 'Android Programlama', 100, 13, 11),
(10, '41654641', 'Oyun programlama', 200, 14, 11),
(11, '4244435', 'Yanık buğdaylar', 352, 4, 4),
(12, '265435413', 'Timurlenk', 355, 4, 15),
(13, '465454', 'Devlerin Savaşı', 313, 4, 15);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitapislem`
--

CREATE TABLE `kitapislem` (
  `ID` int(11) NOT NULL,
  `OgrenciNo` varchar(20) DEFAULT NULL,
  `KitapID` int(11) DEFAULT NULL,
  `AlisTarih` date DEFAULT NULL,
  `VerilisTarih` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitaptur`
--

CREATE TABLE `kitaptur` (
  `ID` int(11) NOT NULL,
  `Ad` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Tablo döküm verisi `kitaptur`
--

INSERT INTO `kitaptur` (`ID`, `Ad`) VALUES
(1, 'Anı'),
(2, 'Araştırma-İnceleme'),
(4, 'Edebiyat'),
(5, 'Felsefe'),
(6, 'Gezi'),
(7, 'İnceleme'),
(8, 'Kişisel Gelişim'),
(9, 'Masal'),
(10, 'Mizah'),
(11, 'Teknoloji'),
(12, 'Eğitim'),
(13, 'Hikaye'),
(14, 'Öykü'),
(15, 'Tarih');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `kitapyazar`
--

CREATE TABLE `kitapyazar` (
  `ID` int(11) NOT NULL,
  `Ad` varchar(50) DEFAULT NULL,
  `Soyad` varchar(50) DEFAULT NULL,
  `TCKimlikNo` varchar(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Tablo döküm verisi `kitapyazar`
--

INSERT INTO `kitapyazar` (`ID`, `Ad`, `Soyad`, `TCKimlikNo`) VALUES
(1, 'Bülent', 'Çobanoğlu', '12345678912'),
(4, 'Fahri', 'AYDIN', '2015010013'),
(8, 'Selin', 'Aydın', '46513215464'),
(9, 'Hasan', 'Aydın', '46513215464'),
(10, 'Eylül', 'Aydın', '46513215464'),
(11, 'Ceren', 'Aydın', '46513215464'),
(12, 'Murat', 'Aydın', '46513215464'),
(13, 'Halit', 'ÇETİNER', '46513215464'),
(14, 'Ebru', 'YIlmaz İnce', '326562');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `lisanskitap`
--

CREATE TABLE `lisanskitap` (
  `ID` int(11) NOT NULL,
  `ISBNo` varchar(50) NOT NULL,
  `Ad` varchar(50) NOT NULL,
  `SayfaSayisi` int(11) NOT NULL,
  `KitapYazarID` int(11) NOT NULL,
  `KitapTurID` int(11) NOT NULL,
  `AlimTarih` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Tablo döküm verisi `lisanskitap`
--

INSERT INTO `lisanskitap` (`ID`, `ISBNo`, `Ad`, `SayfaSayisi`, `KitapYazarID`, `KitapTurID`, `AlimTarih`) VALUES
(2, '1254632702', 'Android Programlama', 600, 4, 11, '2021-03-08'),
(3, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(5, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(6, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(7, '546464', 'Sefiller', 650, 9, 5, '2021-06-12'),
(8, '4454135', 'Java Programlama', 350, 13, 11, '2021-06-12'),
(9, '4244435', 'Yanık buğdaylar', 352, 4, 4, '2021-06-12');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ofisyazilimlari`
--

CREATE TABLE `ofisyazilimlari` (
  `ID` int(11) NOT NULL,
  `Icerik` varchar(400) DEFAULT NULL,
  `Hafta` varchar(200) DEFAULT NULL,
  `Not` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ogrenci`
--

CREATE TABLE `ogrenci` (
  `ID` int(11) NOT NULL,
  `OgrenciNo` varchar(20) DEFAULT NULL,
  `Adi` varchar(100) DEFAULT NULL,
  `Soyadi` varchar(100) DEFAULT NULL,
  `DogumTarih` date DEFAULT NULL,
  `DogumYeri` varchar(50) DEFAULT NULL,
  `Cinsiyet` varchar(20) DEFAULT NULL,
  `Adres` varchar(150) DEFAULT NULL,
  `BolumID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Tablo döküm verisi `ogrenci`
--

INSERT INTO `ogrenci` (`ID`, `OgrenciNo`, `Adi`, `Soyadi`, `DogumTarih`, `DogumYeri`, `Cinsiyet`, `Adres`, `BolumID`) VALUES
(1, '0512131', 'Ercan', 'İri', '2021-01-16', 'Isparta', 'Erkek', 'Fatih Mahallesi', 13),
(2, '0512130', 'Fatma', 'İri', '2021-01-16', 'Isparta', 'Kız', 'Fatih Mahallesi', 10),
(3, '0512139', 'Cemile', 'İri', '2021-01-21', 'Isparta', 'Kız', 'Fatih Mahallesi', 10),
(4, '051213058', 'Kamil', 'İri', '2021-01-13', 'Antalya', 'Kız', 'Mersin', 10);

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ogrenciders`
--

CREATE TABLE `ogrenciders` (
  `ID` int(11) NOT NULL,
  `OgrenciNo` varchar(20) DEFAULT NULL,
  `DersID` int(11) DEFAULT NULL,
  `DersNotu` varchar(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `ogrencikitap`
--

CREATE TABLE `ogrencikitap` (
  `OgrenciNo` varchar(20) NOT NULL,
  `Puan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `onlisanskitap`
--

CREATE TABLE `onlisanskitap` (
  `ID` int(11) NOT NULL,
  `ISBNo` varchar(50) NOT NULL,
  `Ad` varchar(50) NOT NULL,
  `SayfaSayisi` int(11) NOT NULL,
  `KitapYazarID` int(11) NOT NULL,
  `KitapTurID` int(11) NOT NULL,
  `AlimTarih` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Tablo döküm verisi `onlisanskitap`
--

INSERT INTO `onlisanskitap` (`ID`, `ISBNo`, `Ad`, `SayfaSayisi`, `KitapYazarID`, `KitapTurID`, `AlimTarih`) VALUES
(1, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(2, '1254632702', 'Android Programlama', 600, 4, 11, '2021-06-10'),
(3, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(4, '1254632702', 'Android Programlama', 600, 4, 11, '2021-06-10'),
(5, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `yukseklisanskitap`
--

CREATE TABLE `yukseklisanskitap` (
  `ID` int(11) NOT NULL,
  `ISBNo` varchar(50) NOT NULL,
  `Ad` varchar(50) NOT NULL,
  `SayfaSayisi` int(11) NOT NULL,
  `KitapYazarID` int(11) NOT NULL,
  `KitapTurID` int(11) NOT NULL,
  `AlimTarih` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Tablo döküm verisi `yukseklisanskitap`
--

INSERT INTO `yukseklisanskitap` (`ID`, `ISBNo`, `Ad`, `SayfaSayisi`, `KitapYazarID`, `KitapTurID`, `AlimTarih`) VALUES
(3, '1254632702', 'Android Programlama', 600, 4, 11, '2021-05-18'),
(14, '9944711104', 'JAVA ile Programlama ve Veri Yapıları', 462, 1, 11, '2021-06-10'),
(15, '1254632702', 'Android Programlama', 600, 4, 11, '2021-06-10'),
(16, '1254632702', 'Android Programlama', 600, 4, 11, '2021-06-10'),
(20, '546464', 'Sefiller', 650, 9, 5, '2021-06-12'),
(21, '4454135', 'Java Programlama', 350, 13, 11, '2021-06-12'),
(22, '4244435', 'Yanık buğdaylar', 352, 4, 4, '2021-06-12'),
(23, '265435413', 'Timurlenk', 355, 4, 15, '2021-06-12'),
(24, '4454135', 'Java Programlama', 350, 13, 11, '2021-06-12'),
(25, '546464', 'Sefiller', 650, 9, 5, '2021-06-12');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `bolum`
--
ALTER TABLE `bolum`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `ders`
--
ALTER TABLE `ders`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `derssorumlusu`
--
ALTER TABLE `derssorumlusu`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `kitap`
--
ALTER TABLE `kitap`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `kitaptur`
--
ALTER TABLE `kitaptur`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `kitapyazar`
--
ALTER TABLE `kitapyazar`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `lisanskitap`
--
ALTER TABLE `lisanskitap`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `ofisyazilimlari`
--
ALTER TABLE `ofisyazilimlari`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `ogrenci`
--
ALTER TABLE `ogrenci`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `ogrenciders`
--
ALTER TABLE `ogrenciders`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `onlisanskitap`
--
ALTER TABLE `onlisanskitap`
  ADD PRIMARY KEY (`ID`);

--
-- Tablo için indeksler `yukseklisanskitap`
--
ALTER TABLE `yukseklisanskitap`
  ADD PRIMARY KEY (`ID`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `bolum`
--
ALTER TABLE `bolum`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Tablo için AUTO_INCREMENT değeri `ders`
--
ALTER TABLE `ders`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `derssorumlusu`
--
ALTER TABLE `derssorumlusu`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `kitap`
--
ALTER TABLE `kitap`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Tablo için AUTO_INCREMENT değeri `kitaptur`
--
ALTER TABLE `kitaptur`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Tablo için AUTO_INCREMENT değeri `kitapyazar`
--
ALTER TABLE `kitapyazar`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Tablo için AUTO_INCREMENT değeri `lisanskitap`
--
ALTER TABLE `lisanskitap`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Tablo için AUTO_INCREMENT değeri `ofisyazilimlari`
--
ALTER TABLE `ofisyazilimlari`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `ogrenci`
--
ALTER TABLE `ogrenci`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Tablo için AUTO_INCREMENT değeri `ogrenciders`
--
ALTER TABLE `ogrenciders`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- Tablo için AUTO_INCREMENT değeri `onlisanskitap`
--
ALTER TABLE `onlisanskitap`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Tablo için AUTO_INCREMENT değeri `yukseklisanskitap`
--
ALTER TABLE `yukseklisanskitap`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

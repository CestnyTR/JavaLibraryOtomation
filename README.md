# 📚 Kütüphane Otomasyonu (Library Automation)

Java Swing ile geliştirilmiş, MySQL veritabanı kullanan masaüstü **kütüphane otomasyonu** uygulaması. Üniversite dönem projesi olarak hazırlanmıştır. Arayüz **Türkçe**'dir.

Uygulama; kitap, öğrenci, yazar, yayınevi, fakülte/bölüm ve ödünç (emanet) işlemlerini yönetir.

---

## ✨ Özellikler

- **Giriş ekranı:** Memur (yönetici) ve öğrenci girişi ayrı ayrı yapılır.
- **Kitap yönetimi:** Kitap ekleme, güncelleme, silme ve listeleme; tür, raf adresi (sütun/raf no) ve ISBN bilgileri.
- **Teslim ayarları:** Teslim süresi, gecikme cezası ve öğrenci başına kitap alma sınırı.
- **Öğrenci yönetimi:** Öğrenci kaydı, fakülte ve bölüm bilgileri, öğrenci listesi.
- **Tanımlar:** Yazar, yayınevi, kitap türü, fakülte ve bölüm ekleme/düzenleme.
- **Ödünç işlemleri:** Kitap verme ve iade alma.
- **Öğrenci paneli:** Öğrenci üzerindeki kitapları görür.
- **Memur kaydı:** Yeni memur hesabı oluşturulur.

---

## 🛠️ Kullanılan Teknolojiler

| Alan | Teknoloji |
|------|-----------|
| Dil | Java 8 (Swing, NetBeans GUI Builder `.form`) |
| Derleme | Apache Ant (NetBeans projesi) |
| Veritabanı | MySQL / MariaDB |
| JDBC sürücüsü | mysql-connector-java 8.0.23 |

---

## 📁 Proje Yapısı

```
libraryOtomation/libraryOtomation/
├── src/
│   ├── userInterface/   # Swing ekranları (.java + .form), giriş noktası: mainScreen
│   ├── Services/        # İş mantığı ve SQL sorguları, DBConnector, texts (arayüz metinleri)
│   ├── DAL/             # Model sınıfları (books, students, author …)
│   └── Images/          # Arayüz ikonları
├── lib/                 # Harici .jar bağımlılıkları (MySQL JDBC sürücüsü)
├── database/            # Veritabanı dökümü (libraryautomation.sql)
├── nbproject/           # NetBeans/Ant proje ayarları
├── build.xml            # Ant derleme betiği
└── README.md
```

### Veritabanı tabloları

`author`, `publisher`, `bookgenre`, `bookaddress`, `books`, `bookdeliverysettings`, `booktransaction`, `faculty`, `department`, `students`, `studentsbook`, `officer`

---

## 🚀 Kurulum ve Çalıştırma

Aşağıdaki komutlar proje klasöründe çalıştırılır:

```bash
cd libraryOtomation/libraryOtomation
```

### Gereksinimler
- JDK 8 veya üstü
- MySQL / MariaDB sunucusu
- (Önerilen) NetBeans IDE

### 1. Veritabanını oluştur

Döküm dosyası veritabanını kendisi oluşturmuyor, bu yüzden önce veritabanını oluşturun:

```bash
mysql -u root -p -e "CREATE DATABASE libraryautomation CHARACTER SET utf8mb4;"
mysql -u root -p libraryautomation < database/libraryautomation.sql
```

Dökümde örnek veriler vardır. Örnek memur girişi: kullanıcı adı `CestnyTR`, şifre `2`.

### 2. Bağlantı ayarını kontrol et

Bağlantı bilgileri [src/Services/DBConnector.java](libraryOtomation/libraryOtomation/src/Services/DBConnector.java) içinde sabit olarak yazılıdır:

```java
DriverManager.getConnection(
    "jdbc:mysql://localhost:3308/libraryautomation", "root", "");
```

> ⚠️ MySQL varsayılan portta (3306) çalışıyorsa portu **3306** yapın. Kullanıcı adı ve şifreyi kendi ortamınıza göre düzenleyin.

### 3a. NetBeans ile çalıştır

1. Projeyi NetBeans'te açın. MySQL sürücüsü (`lib/mysql-connector-java-8.0.23.jar`) proje kütüphanelerinde tanımlıdır, ayrıca eklemeniz gerekmez.
2. **Run** (F6) ile çalıştırın. **Clean and Build** sonrası çıktı `dist/libraryOtomation.jar` olur; sürücü `dist/lib/` altına kopyalanır.

### 3b. Komut satırıyla çalıştır (NetBeans olmadan)

NetBeans kurulu değilse doğrudan `javac` ile derleyip çalıştırabilirsiniz:

```bash
mkdir -p build/classes
javac --release 8 -encoding UTF-8 -d build/classes $(find src -name '*.java')
java -cp "build/classes:src:lib/mysql-connector-java-8.0.23.jar" userInterface.mainScreen
```

> Windows'ta classpath ayıracı olarak `:` yerine `;` kullanın.

---

## 👤 Yazar

**Fahri Aydın** ([CestnyTR](https://github.com/CestnyTR)), üniversite dönem projesi

Depo: <https://github.com/CestnyTR/JavaLibraryOtomation>

---

## 📄 Lisans

Bu proje [MIT Lisansı](libraryOtomation/libraryOtomation/LICENSE) ile lisanslanmıştır.

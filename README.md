# 🛡️ Sanction Manager (Rails + OpenSanctions API)

Bu proje, **Ruby on Rails** kullanılarak geliştirilmiş bir **yaptırım (sanctions) takip uygulamasıdır**.  
Amaç, ülkeler tarafından yaptırım uygulanan kişi ve firmaları **OpenSanctions API** üzerinden sorgulayıp verileri yönetmektir.  

---

## 🚀 Özellikler
- 🔍 **Arama Formu**:  
  - **Person** seçildiğinde → İsim, Ülke, Doğum Tarihi.  
  - **Firma** seçildiğinde → İsim, Ülke, Kayıt No, Kuruluş Tarihi.  
- 📂 **Veritabanı Yönetimi**:  
  - Sorgulanan sonuçlar veritabanına kaydedilebilir, düzenlenebilir, silinebilir.  
- 🌍 **API Entegrasyonu**:  
  - OpenSanctions API’den gerçek zamanlı sonuçlar alınır.  
  - Dataset, skor (% olarak) ve temel bilgiler görüntülenir.  
- 🖥️ **Bootstrap ile Arayüz**: Tablo ve formlar modern ve düzenli görünüyor.  

---

## 🛠️ Teknolojiler
- Ruby on Rails 8  
- PostgreSQL / SQLite (geliştirme için)  
- Bootstrap 5  
- OpenSanctions API  

---

## 📸 Ekran Görüntüsü

### Arama Sonuçları (Person)
![API Sonuçları](docs/screenshots/api_results.png)

---

## ⚙️ Kurulum

### 1. Depoyu Klonla
```bash
git clone https://github.com/kullaniciadiniz/sanction-manager.git
cd sanction-manager


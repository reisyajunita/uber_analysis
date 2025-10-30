<p align="center">
  <img src="https://img.shields.io/badge/🗄️%20SQL-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/🐍%20Python-EDA%20%26%20Visualization-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
  <img src="https://img.shields.io/badge/📊%20Dashboard-Tableau-E97627?style=for-the-badge&logo=tableau&logoColor=white"/>
</p>

# 🚖 **Analisis Perilaku Pemesanan Uber di Wilayah NCR**
### 🎯 *Menganalisis pola perjalanan, pembatalan, dan efisiensi operasional untuk peningkatan layanan.*

---

## 🧭 **Pendahuluan**
Dalam industri *ride-hailing* yang sangat kompetitif, pemahaman mendalam tentang perilaku pelanggan dan efisiensi operasional merupakan kunci utama untuk mempertahankan kualitas layanan.  
Melalui proyek ini, saya menganalisis dataset perjalanan **Uber** di wilayah **National Capital Region (NCR)** untuk menemukan pola waktu sibuk, lokasi populer, faktor pembatalan, serta performa layanan driver.

---

## 📂 **Dataset**
**Sumber Data:** [Uber Ride Analytics Dataset – Kaggle](https://www.kaggle.com/datasets/yashdevladdha/uber-ride-analytics-dashboard)

**Deskripsi Singkat:**
Dataset ini berisi lebih dari **148.000 baris data pemesanan** dengan berbagai variabel, seperti:
- 📅 Tanggal & waktu pemesanan  
- 🚗 Jenis kendaraan (Auto, Bike, Sedan, eBike, dll.)  
- 📍 Lokasi penjemputan dan tujuan  
- 💵 Nilai booking dan jarak perjalanan  
- ⭐ Rating pelanggan dan driver  
- ❌ Alasan pembatalan oleh pelanggan atau driver  

**Entity Relationship Diagram (ERD):**  
![ERD Uber Dataset](images/uber_erd.png)

---

## 💼 **Pertanyaan Bisnis**
| No | Pertanyaan | Tujuan Analisis |
|----|-------------|----------------|
| 1 | Kapan jam tersibuk dalam pemesanan Uber? | Mengidentifikasi waktu dengan permintaan tertinggi untuk optimasi armada |
| 2 | Di mana lokasi penjemputan paling populer? | Menentukan area potensial untuk penempatan driver |
| 3 | Jenis kendaraan mana yang paling menguntungkan? | Mengetahui segmen kendaraan dengan kontribusi pendapatan terbesar |
| 4 | Apa alasan utama pembatalan perjalanan oleh pelanggan? | Mengurangi friksi dan meningkatkan kepuasan pelanggan |
| 5 | Apakah rating driver menurun pada jam sibuk? | Mengevaluasi stabilitas kualitas layanan di kondisi permintaan tinggi |

---

## ⚙️ **Alur Analisis (Analytical Workflow)**

| Tahap | File / Notebook | Tujuan |
|-------|------------------|--------|
| 📦 Import & Cleaning | `data_cleaning.sql` | Standarisasi kolom, perbaikan tipe data, penghapusan duplikasi, pembuatan kolom `booking_datetime`. |
| 🔍 EDA | `EDA.sql` | Eksplorasi data, pemeriksaan nilai unik dan null, serta statistik deskriptif. |
| 📊 Business Analysis | `main_analysis.sql` | Menjawab pertanyaan bisnis dengan query agregasi SQL. |
| 🐍 Python EDA | `uber_eda.ipynb` | Visualisasi pola waktu, lokasi, dan performa layanan dengan Matplotlib & Seaborn. |
| 🎨 Dashboard | Tableau Public | Menyusun visualisasi interaktif untuk stakeholder. |

---

## 📊 **Temuan Utama (Key Findings)**

### 🔹 1. Kualitas Layanan Tetap Stabil Saat Permintaan Tinggi
- Rata-rata **rating driver tetap stabil di angka 4.23** meskipun jumlah pesanan meningkat drastis pada jam sibuk (sekitar pukul 18.00).  
- Mengindikasikan sistem operasional dan manajemen armada yang efisien.

![Kualitas Pelayanan](images/kualitas_pelayanan.png)

---

### 🔹 2. Faktor Eksternal Menjadi Pemicu Utama Pembatalan
- Alasan terbanyak pembatalan oleh pelanggan:
  - “Kesalahan Alamat”
  - “Perubahan Rencana”
- Insight: penting untuk meningkatkan fitur **konfirmasi lokasi penjemputan** di aplikasi agar tingkat pembatalan menurun.

![Alasan Pembatalan](images/alasan_pembatalan.png)

---

### 🔹 3. Segmen “Auto” Menjadi Tulang Punggung Pendapatan
- Jenis kendaraan **“Auto”** menyumbang porsi terbesar dari total pendapatan.  
- Menunjukkan bahwa pelanggan di wilayah NCR lebih sensitif terhadap harga dan cenderung memilih opsi hemat.

![Total Pendapatan per Kendaraan](images/total_pendapatan_kendaraan.png)

---

## 💡 **Rekomendasi Bisnis**
| 🎯 Fokus | 💬 Strategi |
|-----------|-------------|
| Optimasi Armada | Tambah jumlah driver di jam sibuk, khususnya di area bisnis utama. |
| Peningkatan Fitur Aplikasi | Sempurnakan sistem verifikasi lokasi & komunikasi awal customer-driver. |
| Strategi Harga | Pertahankan armada “Auto” dengan penyesuaian harga dinamis agar tetap kompetitif. |

---

## 📈 **Dashboard Visualisasi**
📊 Dashboard interaktif menampilkan tren pemesanan, tingkat pembatalan, dan pendapatan per kendaraan.

> 🔗 **[Lihat Dashboard di Tableau Public](https://public.tableau.com/views/uber_dashboard_17578564618230/Dashboard?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**  

---

## 🛠️ **Tools dan Teknologi**
| Tools | Fungsi |
|--------|--------|
| 🗄️ **MySQL** | Cleaning dan analisis berbasis query |
| 🐍 **Python (Pandas, Seaborn, Matplotlib)** | EDA dan visualisasi pola data |
| 📊 **Tableau Public** | Visualisasi interaktif dan dashboard |
| 💻 **VS Code / Jupyter Notebook** | Lingkungan kerja analisis |
| 🔗 **GitHub** | Dokumentasi dan version control |

---

## 👩‍💻 **Pengembang**
**Nama:** Reisya Junita Putri  
**Peran:** Data Analyst  
🔗 [LinkedIn](https://www.linkedin.com/in/reisyajunita/)

---

## 🚀 **Struktur Folder Proyek**
📁 uber_ride_analytics  
│  
├── data_cleaning.sql  
├── EDA.sql  
├── main_analysis.sql  
├── notebooks/  
│   ├── uber_eda.ipynb  
│   └── final_cleaning_for_tableau.ipynb  
├── images/  
│   ├── uber_erd.png  
│   ├── kualitas_pelayanan.png  
│   ├── alasan_pembatalan.png  
│   └── total_pendapatan_kendaraan.png  
└── README.md  

---

## 🧠 **Kesimpulan**
> 1. Analisis menunjukkan stabilitas operasional Uber di tengah lonjakan permintaan, yang merupakan keunggulan kompetitif penting.  
> 2. Namun, area peningkatan terbesar terletak pada **pengurangan pembatalan akibat faktor eksternal dan lokasi**.  
> 3. Dengan insight berbasis data, perusahaan dapat menyeimbangkan efisiensi operasional dan kepuasan pelanggan melalui optimasi armada serta perbaikan sistem aplikasi.

> ✨ *Proyek ini memperkuat pemahaman saya tentang bagaimana data operasional dapat diterjemahkan menjadi strategi bisnis yang konkret.*

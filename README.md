# West Java Export Analytics Dashboard (2017–2025)

## Latar Belakang & Masalah
Sebagai salah satu pusat industri terbesar di Indonesia, Jawa Barat memegang peran krusial dalam menggerakkan roda ekspor nasional. Namun, potensi data ekspor yang melimpah ini sering kali terkubur dalam baris-baris tabel yang kaku dan rumit, sehingga sulit untuk melihat tren secara cepat dan efisien.
Berangkat dari tantangan tersebut, **West Java Export Dashboard** ini dikembangkan. Dashboard interaktif ini hadir sebagai solusi modern untuk menyulap angka-angka mentah menjadi visualisasi yang intuitif, sehingga arah angin perdagangan Jawa Barat dapat dibaca secara instan dan akurat.

* **Link Dashboard (Tableau Public):** [https://bit.ly/WestJavaExportDashboard]
* **Dokumentasi Interaktif (Notion):** [https://bit.ly/Analitik-Ekspor-Jawa-Barat-Analisis-Nilai-Volume-dan-Pertumbuhan-Ekspor-2017-2025]

---

## Struktur Repository & Dataset
Proyek ini dibangun menggunakan data resmi dari portal **Open Data Jabar** (Dinas Perindustrian dan Perdagangan) yang mencakup data Volume dan Nilai Ekspor Jawa Barat (kode HS 2-digit) periode 2017–2025.

Seluruh file dalam proyek ini telah terorganisasi ke dalam struktur folder berikut:
* `1.Dataset/` : Menyimpan data mentah (*raw*) dan data hasil penyelarasan (*clean*).
* `2.Python/` : Notebook Google Colab untuk proses *Data Processing* dan *Cleaning*.
* `3.Sql/` : File query PostgreSQL untuk pemrosesan database.
* `4.Tableau/` : File proyek `.twbx` dan aset tangkapan layar dashboard.
* `5.Report/` : Laporan teknis formal dalam format PDF.

---

## Tahap Pengolahan Data (Data Processing)
Seluruh proses eksplorasi, transformasi, hingga pembersihan data dikerjakan secara interaktif menggunakan bahasa pemrograman **Python** di platform **Google Colab**. 

Tantangan data yang berhasil diselesaikan meliputi:
1.  **Penyelarasan Rentang Waktu:** Dataset nilai ekspor awal memiliki rentang waktu berbeda (dimulai dari 2016) dibanding volume ekspor (dimulai dari 2017). Dilakukan sinkronisasi data agar kedua dataset konsisten dimulai dari tahun 2017.
2.  **Standardisasi Nama Komoditas:** Menyederhanakan nama komoditas ekspor yang terlalu panjang dan inkonsisten menjadi lebih ringkas tanpa menghilangkan makna asli guna meningkatkan keterbacaan grafik pada dashboard.

---

## Desain & Arsitektur Dashboard
Dashboard dikembangkan menggunakan **Tableau** dengan pendekatan *Business Intelligence* (BI) yang terbagi menjadi beberapa fokus analisis:
* **Halaman Analisis Kategori & Komoditas:** Menggunakan *Horizontal Bar Chart* (Top 10 Komoditas), *Treemap* (Distribusi Kategori), *Line Chart* (Tren Tahunan), dan *Diverging Bar Chart* (Pertumbuhan YoY).
* **Halaman Relationship Analysis:** Menggunakan *Scatter Plot* dilengkapi indikator *Correlation Score* untuk menguji hubungan antara volume ekspor dengan nilai ekonomi yang dihasilkan.

---

## Temuan Utama (Key Insights)
* **Ketahanan Ekonomi:** Sempat terkontraksi pada tahun 2020 akibat pandemi global, nilai ekspor Jabar berhasil bangkit (*rebound*) secara signifikan hingga mencapai puncaknya di tahun 2025 sebesar **USD 38,72 miliar**.
* **Ekspansi Volume:** Volume ekspor bergerak stabil dan cenderung meningkat hingga menyentuh angka **8,84 miliar ton** pada tahun 2025.
* **Raja Komoditas:** Kategori *Machinery & Transportation* (khususnya otomotif) mengukuhkan posisinya sebagai tulang punggung ekonomi dengan menguasai **lebih dari 40%** total nilai ekspor Jawa Barat.
* **Korelasi Variabel:** Angka korelasi sebesar **0,49** menunjukkan adanya korelasi positif tingkat sedang antara volume barang dengan nilai pendapatan devisa.

---

## Kesimpulan & Rekomendasi
Proyek ini berhasil mengimplementasikan pipa pengolahan data *Business Intelligence* secara *end-to-end*. Berdasarkan temuan data, strategi pengembangan jangka panjang yang direkomendasikan adalah:

1.  **Diversifikasi Produk Ekspor:** Mengurangi ketergantungan pada sektor otomotif (>40%) dengan mendorong potensi industri kreatif atau pertanian guna menyebar risiko pasar global.
2.  **Optimasi Nilai Tambah:** Berfokus pada peningkatan kualitas dan nilai jual produk, bukan sekadar mengejar kuantitas volume barang (mengingat angka korelasi berada di tingkat sedang 0,49).
3.  **Roadmap Pengembangan Teknis Selanjutnya:** Mengintegrasikan data negara tujuan ekspor, mengimplementasikan analisis prediktif (*Time Series Forecasting*), serta mengotomatisasi pipa data (ETL) menggunakan *tools* seperti **Apache Airflow**.

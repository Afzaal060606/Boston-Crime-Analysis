Analisis Faktor Tingkat Kriminalitas (Dataset Boston Housing)
Repositori ini berisi proyek analisis data menggunakan bahasa pemrograman R untuk mengidentifikasi variabel-variabel yang secara signifikan memengaruhi tingkat kriminalitas per kapita (crim) di berbagai kota di pinggiran Boston. Fokus utama analisis ini adalah pada area yang tidak berbatasan dengan Sungai Charles (chas == 0) guna mendapatkan estimasi yang lebih spesifik dan akurat.

Tahapan Analisis
Proses pengerjaan proyek ini mengikuti standar operasional yang tertera pada panduan praktikum (labsheet), yang meliputi:

1) EDA & Data Cleansing: Melakukan pengecekan format data menggunakan fungsi str() dan summary() serta identifikasi outlier pada variabel utama seperti crim dan medv melalui visualisasi boxplot.

2) Uji Normalitas: Tahap ini dilewati karena tidak ada uji susulan spesifik yang mensyaratkan asumsi distribusi normal.

3) Uji Multikolinieritas: Mengevaluasi korelasi antar variabel bebas menggunakan nilai Variance Inflation Factor (VIF) untuk memastikan tidak ada redundansi informasi dalam model.

4) Pemilihan Variabel: Menggunakan metode All Possible Regression melalui library olsrr untuk menyeleksi kombinasi variabel independen terbaik bagi model.

5) Uji Heteroskedastisitas: Melakukan Breusch-Pagan Test untuk mengecek stabilitas varians residual. Hasil uji menunjukkan nilai p-value sebesar 0,002386 (< 0,05), yang mengindikasikan adanya masalah heteroskedastisitas.

6) Kesimpulan: Berdasarkan temuan di tahap sebelumnya, kesimpulan diambil menggunakan perhitungan Robust Standard Errors (HC3) untuk memperbaiki akurasi hasil meskipun terdapat heteroskedastisitas.

Hasil Analisis Utama
Berdasarkan model regresi robust (lm_robust), variabel-variabel berikut ditemukan memiliki pengaruh signifikan terhadap tingkat kriminalitas:

Aksesibilitas Jalan Tol (rad): Menjadi faktor paling dominan dengan pengaruh positif yang sangat kuat. Semakin tinggi aksesibilitas jalan tol, semakin tinggi pula tingkat kriminalitas.

Jarak ke Pusat Kerja (dis): Memiliki pengaruh negatif yang signifikan, di mana semakin jauh jarak dari pusat ketenagakerjaan, tingkat kriminalitas cenderung menurun.

Nilai Properti (medv): Menunjukkan hubungan negatif, di mana area dengan harga rumah yang lebih mahal cenderung memiliki tingkat kriminalitas yang lebih rendah.

Proporsi Lahan Hunian (zn) dan Industri (indus): Keduanya terbukti signifikan secara statistik dalam memengaruhi dinamika kriminalitas di wilayah terkait.

Model final ini berhasil menjelaskan sekitar 44,15% variasi dalam tingkat kriminalitas (Adjusted R-squared: 0,4415) setelah melakukan koreksi terhadap standar error.

Teknologi yang Digunakan
Bahasa: R

Library Utama: car, olsrr, lmtest, estimatr (untuk lm_robust), dan psych.
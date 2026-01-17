# Chatbot Mobile berbasis IndoBERT-lite

Repository ini berisi implementasi **Chatbot Akademik berbasis Natural Language Processing (NLP)** yang dikembangkan untuk membantu **adaptasi mahasiswa baru** dalam memperoleh informasi akademik dan non-akademik secara cepat dan mandiri.  
Chatbot menggunakan **IndoBERT-lite** untuk klasifikasi intent pertanyaan mahasiswa, **FastAPI** sebagai backend, dan **Flutter** sebagai aplikasi mobile.

---

## 📂 Penjelasan Folder dan File

### 1. `chatbot_backend/`
Folder ini berisi **backend chatbot** yang dikembangkan menggunakan **FastAPI**.  
Backend berfungsi untuk:
- Menerima pertanyaan dari aplikasi mobile
- Menjalankan model IndoBERT-lite untuk klasifikasi intent
- Menghasilkan output berupa **tag (intent)** dan **confidence score**
- Mengirimkan hasil prediksi ke aplikasi Flutter melalui REST API

---

### 2. `chatbot_nlp/`
Folder ini berisi **frontend chatbot berbasis mobile** yang dikembangkan menggunakan **Flutter**.  
Aplikasi ini berfungsi sebagai:
- Antarmuka pengguna (mahasiswa)
- Pengelola jawaban chatbot berdasarkan tag hasil prediksi
- Penampil informasi akademik, layanan kampus, dan fasilitas universitas
- Pengelola logika threshold confidence untuk menentukan jawaban yang ditampilkan

---

### 3. `train_indobert.ipynb`
Notebook ini digunakan untuk **pelatihan dan fine-tuning model IndoBERT-lite** untuk tugas klasifikasi intent.  
Tahapan utama meliputi:
- Pemuatan dataset JSON
- Preprocessing dan tokenisasi teks
- Pembagian data latih dan data uji
- Fine-tuning model IndoBERT-lite
- Evaluasi model menggunakan metrik accuracy, precision, recall, dan F1-score

---

### 4. `dataset_final_structured_chatbot.json`
File ini berisi **dataset akhir chatbot akademik** yang digunakan dalam pelatihan model.  
Karakteristik dataset:
- Total **805 pertanyaan**
- Dikelompokkan ke dalam **91 tag intent**
- Disusun dari:
  - Data hasil survei mahasiswa baru
  - Data tambahan yang disusun secara manual
- Format JSON berisi pasangan **pertanyaan, tag, dan jawaban**
- Data jawaban tidak digunakan dalam pelatihan model dan dikelola di sisi aplikasi mobile

---

## 🔄 Alur Sistem Chatbot

1. Pengguna mengirim pertanyaan melalui aplikasi Flutter  
2. Pertanyaan dikirim ke backend FastAPI  
3. Model IndoBERT-lite melakukan klasifikasi intent  
4. Backend mengembalikan tag dan confidence score  
5. Aplikasi Flutter menampilkan jawaban sesuai tag dan threshold confidence  

---

## 🎯 Tujuan Pengembangan

- Membantu mahasiswa baru memperoleh informasi akademik dan non-akademik
- Menyediakan layanan informasi kampus yang dapat diakses kapan saja
- Mengimplementasikan NLP berbasis Transformer untuk chatbot akademik berbahasa Indonesia

---

## 🛠️ Teknologi yang Digunakan

- Python
- IndoBERT-lite (Hugging Face Transformers)
- FastAPI
- Flutter
- JSON
- Google Maps (tautan lokasi fasilitas)

---

## 📌 Catatan

Repository ini dikembangkan sebagai bagian dari **skripsi Program Studi Teknik Informatika, Universitas Padjadjaran**, dengan fokus pada klasifikasi intent menggunakan NLP dan implementasi chatbot akademik berbasis mobile.



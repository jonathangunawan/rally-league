# 📄 Product Requirement Document (PRD)
## Product: Badminton Matchmaking App

---

## 1. Overview
Aplikasi ini membantu komunitas badminton bermain lebih seru dengan sistem matchmaking berbasis rating.  
Tujuannya:  
- Menyeimbangkan permainan antara pemain amatir dan berpengalaman.  
- Memberikan motivasi lewat rating & season system.  
- Mendukung mode **single** dan **double** dengan MMR terpisah.  

---

## 2. Objectives
- Memastikan permainan terasa adil.  
- Menyediakan rotasi single & double yang seimbang.  
- Membuat sistem progres yang fun tanpa terlalu kompetitif.  

---

## 3. User Stories
1. Sebagai pemain, saya ingin bisa masuk queue dan langsung dipasangkan dengan lawan setara.  
2. Sebagai pemain, saya ingin punya rating terpisah untuk **single** dan **double**.  
3. Sebagai pemain, saya ingin bisa melihat progres rating saya tiap season.  
4. Sebagai pemain, saya ingin tetap bisa main meskipun rating saya rendah.  
5. Sebagai admin komunitas, saya ingin:  
   - Melihat daftar pemain yang **ready** untuk main single atau double.  
   - **Membuat match** (single atau double) secara manual dengan satu klik.  
   - **Mengupdate skor** setiap match yang berjalan, yang otomatis mengubah MMR pemain.  

---

## 4. Matchmaking Logic

### 4.1 Rating System
- Gunakan **Elo/Glicko-like system**.  
- Dua MMR:  
  - **SingleMMR** → untuk mode 1v1.  
  - **DoubleMMR** → untuk mode 2v2.  

### 4.2 Formula Elo
Rumus dasar:
```
R_new = R_old + K * (S - E)
E = 1 / (1 + 10^((R_opponent - R_player)/400))
```

- **R_old** = rating lama  
- **K** = konstanta (misal 32)  
- **S** = hasil aktual (1 = menang, 0 = kalah, 0.5 = draw)  
- **E** = expected score (probabilitas menang)  

### 4.3 Match Formation
- Semua pemain yang menandai diri sebagai "Ready" masuk ke dalam **queue**.  
- Sistem cek jumlah pemain:  
  - Jika **genap** → bisa dibagi ke single atau double.  
  - Jika **banyak pemain** → sistem lakukan rotasi (misal: 1 ronde main single, ronde berikutnya double).  
- Jika **hanya 4 pemain** dan gap skill besar → sistem pairing **damage control**:  
  - Double: Strong + Weak vs Medium + Medium.  
  - Single: pilih pairing dengan selisih rating terkecil.  
  - Update rating disesuaikan (MMR loss minimal bagi yang kalah lawan pemain lebih kuat).  

### 4.4 Pairing Logic (Double)
- Hitung **team strength** = (MMR Player A + MMR Player B) / 2.  
- Cari kombinasi 4 pemain yang bikin **selisih strength antar tim minimal**.  
- Jika tidak ada balance perfect, pilih kombinasi terbaik (acceptable threshold).  

### 4.5 Match Flow & Score Handling
- Hanya pemain yang menandai diri sebagai "Ready" yang masuk ke queue dan bisa dipasangkan.  
- Setelah match terbentuk, status pertandingan menjadi **In Progress**, dan bisa dilihat oleh semua pemain.  
- **Admin/moderator** yang membuat match juga bertanggung jawab untuk **mengupdate skor** setiap pertandingan.  
- Skor yang sudah di-update langsung memicu perhitungan MMR bagi pemain yang terlibat.  
- Tidak ada mekanisme self-report atau konfirmasi dari pemain lain untuk fase MVP.

---

## 5. Contoh Perhitungan Elo

### 5.1 Single Match
- Player A rating = **1500**  
- Player B rating = **1700**  
- K = 32  
- Player A menang.  

Hitung Expected Score:  
- `E_A = 1 / (1 + 10^((1700-1500)/400)) = 0.36`  
- `E_B = 1 - 0.36 = 0.64`  

Update Rating:  
- Player A (win): `1500 + 32 * (1 - 0.36) = 1520.5`  
- Player B (lose): `1700 + 32 * (0 - 0.64) = 1679.5`  

---

### 5.2 Double Match
- Team 1: Player A (1500) + Player B (1400) → Avg = 1450  
- Team 2: Player C (1600) + Player D (1550) → Avg = 1575  
- K = 32  
- Hasil: Team 1 menang.  

Expected Score:  
- `E_Team1 = 1 / (1 + 10^((1575-1450)/400)) = 0.31`  
- `E_Team2 = 0.69`  

Update tiap pemain:  
- Team 1 (win):  
  - Player A: `1500 + 32 * (1 - 0.31) = 1522`  
  - Player B: `1400 + 32 * (1 - 0.31) = 1422`  
- Team 2 (lose):  
  - Player C: `1600 + 32 * (0 - 0.69) = 1578`  
  - Player D: `1550 + 32 * (0 - 0.69) = 1528`  

---

## 6. Season System
- **Season length:** 3 bulan.  
- **Soft reset:** setelah season, rating ditarik mendekati rata-rata (misal: 60% dari rating lama + 40% baseline).  
- Leaderboard per season.  

---

## 7. Rotasi & Fairness
- Sistem mencatat jumlah match single vs double per user.  
- Jika ada ketidakseimbangan → preferensikan user tersebut di mode yang kurang dimainkan.  
- Admin bisa override mode (jika komunitas mau full double/single).  

---

## 8. Gamification
- Badge & achievement (misalnya: “Main 10x seminggu”, “Streak 5 kemenangan”).  
- Casual mode: main tanpa update rating (biar fun).  
- Ranked mode: main dengan update rating.  

---

## 9. Key Metrics
- Average match balance (selisih rating antar tim < 100 poin).  
- Retention rate pemain per season.  
- Jumlah game per sesi.  

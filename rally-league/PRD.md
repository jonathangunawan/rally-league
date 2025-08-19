# 🏸 PRD: Community Fun League – Americano Badminton System

## 🎯 Goal
Bikin sistem liga badminton berbasis Americano yang:
1. **Fun-first** → semua pemain enjoy, nggak terlalu kompetitif.
2. **Fair** → pemain jago nggak selalu pairing bareng pemain jago.
3. **Flexible** → bisa dipakai untuk liga panjang maupun kalibrasi singkat.
4. **Simple UX** → 1 klik untuk start session, tanpa ribet atur ulang setting.

---

## 👥 User Persona
- **Casual Player** → datang cuma buat fun, pengen dapet poin partisipasi.
- **Competitive Player** → pengen ada rasa progres (naik leaderboard, badge).
- **Community Organizer** → pengen sistem gampang diatur, hasil auto-track, pairing nggak berat sebelah.

---

## 🧩 Core Features

### 1. Liga Mode (Main League)
- Sistem: Americano, semua partner & lawan diacak dengan **pairing balance**.
- Opsi pairing (dipilih sekali di awal liga, konsisten sepanjang liga):
  - **Random Balanced** → pairing semi-random dengan constraint (Tier A nggak boleh sering bareng Tier A).
  - **Snake Draft** → pairing berdasarkan klasemen sementara (Rank tinggi digabung dengan Rank rendah).
- Sistem poin:
  - Menang set: +3
  - Kalah set: +1
  - Hadir: +2
  - Bonus fun (opsional): +1–2
- Leaderboard otomatis update per minggu.
- Season bisa panjang (4–8 minggu) → reset manual atau auto.

### 2. Kalibrasi Mode (Mini League)
- Durasi singkat, max skor kecil (misalnya race to 5 poin).
- Tujuan:
  - **Testing player baru** → dapet gambaran strength.
  - **Quick fun match** → nggak perlu nunggu lama.
- Pairing lebih bebas, bisa random full tanpa constraint.
- Poin dari kalibrasi **tidak masuk liga utama**, tapi bisa dipakai untuk:
  - Placement Tier (A/B/C).
  - Casual XP tambahan.

### 3. Leaderboard & Tracking
- **Leaderboard Global (Liga)**
  - Nama, Total Poin, Jumlah Hadir, Bonus Fun.
  - Badge / Tier: Bronze–Silver–Gold–Diamond.
- **Session Recap**
  - Tiap sesi tersimpan (history match, siapa partner/lawan).
- **Optional Public Board** → bisa dishare via link.

### 4. One-Click Start
- Organizer tinggal klik “Start Session”.
- Sistem otomatis:
  - Ambil daftar hadir.
  - Generate pairing sesuai mode yang dipilih di awal liga.
  - Siap dimainkan → nggak perlu set ulang manual tiap minggu.

---

## 🔧 Admin Settings
- Atur panjang liga (minggu atau total sesi).
- Pilih pairing mode (Balanced / Snake Draft).
- Atur poin scheme (boleh custom).
- Aktifkan/disable bonus fun.
- Tentukan apakah Kalibrasi Mode aktif atau tidak.

---

## 📊 Example Flow
1. Organizer bikin Liga: “Liga Badminton Komunitas Jakarta – Season 1” → pilih pairing Balanced.
2. Minggu 1: klik **Start Session** → sistem generate pairing otomatis, hasil dicatat.
3. Minggu 2: klik **Start Session** lagi → pairing tetap sesuai rule (Balanced).
4. Pemain baru join → bisa ikut **Kalibrasi Mode** dulu → hasilnya dipakai untuk nentuin Tier saat masuk Liga.

---

## ✅ Deliverables MVP
- [ ] Generate pairing otomatis untuk peserta (genap/ganjil).
- [ ] Tracking poin per individu (match, hadir, bonus).
- [ ] Leaderboard sederhana.
- [ ] Opsi Liga vs Kalibrasi.
- [ ] One-click start session.


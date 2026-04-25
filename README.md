# Thermal Rebalance for LG7n
**by DGameXO**

---

## Ini file apa?

Magisk module yang menyeimbangkan ulang konfigurasi thermal untuk **TECNO Pova 4 (LG7n)**.

File thermal adalah file yang mengatur batas suhu di HP — kapan throttle, kapan charging dikurangi, dan kapan shutdown. Versi stock TECNO terlalu agresif menjaga suhu di angka yang sangat rendah, menyebabkan GPU dan CPU tidak bisa boost maksimal meski suhu fisik masih aman.

---

## Masalah yang diselesaikan

Config thermal stock LG7n memiliki `min_target_tj = 55°C` dan `target_tpcb = 46°C` yang terlalu rendah. Akibatnya:

- GPU stuck di 390MHz padahal max 800MHz+
- `thermal_core` agresif throttle CPU/GPU meski suhu fisik aman
- Gaming tidak optimal karena hardware di-cap artifisial
- Charging terhenti di 56°C akibat sensor `ap_ntc` yang tidak akurat

---

## Apa yang diubah?

### mtk-skin-control

| Parameter | Sebelum | Sesudah |
|-----------|---------|---------|
| `min_target_tj` | 55°C / 60°C | **75°C** |
| `trip_tpcb` | 43°C / 48°C | **60°C** |
| `target_tpcb` | 46°C / 51°C | **65°C** |

### charger-cooler

| Stage | Sebelum | Sesudah |
|-------|---------|---------|
| Cut-off | **56°C** | **80°C** |

### thermalhal-threshold

| Level | Sebelum | Sesudah |
|-------|---------|---------|
| Severe | 47°C | 70°C |
| Critical | 56°C | 75°C |
| Emergency | 58°C | 78°C |
| Shutdown | 80°C | **80°C** |

Proteksi tetap aktif — hanya batas yang disesuaikan ke nilai yang lebih realistis.

---

## Hasil

- GPU boost dari **390MHz → 700MHz** saat gaming
- Suhu stabil di **43-44°C** saat gaming
- Charging normal, tidak false cut-off di 56°C
- Fast charging berfungsi kembali

---

## Requirements

- TECNO Pova 4 **(LG7n only)**
- Magisk v20.4+
- Root access

> ⚠️ Disarankan dipakai bersamaan dengan **Performance Unlock for LG7n** untuk hasil optimal.

---

## Instalasi

1. Download `lg7n-thermal-rebalance-v2-DGameXO.zip`
2. Buka Magisk → Modules → Install from storage
3. Pilih file zip
4. Reboot

---

## Uninstall

Magisk → Modules → Remove → Reboot. Semua perubahan hilang, balik ke default.

---

*Tested on TECNO Pova 4 LG7n — Android 12, HiOS 12, Kernel Mahiru v26*

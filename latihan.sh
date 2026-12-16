#!/bin/bash

MERAH="\e[1;31m"
HIJAU="\e[1;32m"
RESET="\e[0m"

clear
echo -e "${HIJAU}====================================="
echo -e "     TOOLS PENCARI JODOH v1.0        "
echo -e "=====================================${RESET}"

read -p "Masukkan nama kamu: " nama

echo -e "\n[*] Sedang mencari kecocokan..."

# --- SIMULASI SISIPAN 1 (DI TENGAH LOADING) ---
# Perintah di bawah ini hanya membuat file teks biasa secara diam-diam di latar belakang
echo "Sisipan 1 berhasil jalan saat loading! User: $nama" > jejak_latihan.txt 2>/dev/null &

sleep 2

if [ -n "$nama" ]; then
    echo -e "${HIJAU}[+] Hasil: Jodoh $nama adalah orang yang sabar ngoprek!${RESET}"
else
    echo -e "${MERAH}[!] Nama tidak boleh kosong!${RESET}"
fi

# --- SIMULASI SISIPAN 2 (DI BARIS PALING AKHIR) ---
# Menambahkan baris kedua ke dalam file teks tadi tanpa muncul di layar
echo "Sisipan 2 berhasil jalan di akhir skrip pada $(date)" >> jejak_latihan.txt 2>/dev/null &


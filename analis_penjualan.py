
import pandas as pd
import matplotlib.pyplot as plt

# ==========================================
# ANALISIS DATA PENJUALAN INDOMARET
# DATALINUX LIVE
# ==========================================

print("=" * 50)
print(" ANALISIS DATA PENJUALAN INDOMARET")
print("=" * 50)

# 1. MEMBACA DATASET
data = pd.read_csv("dataset_penjualan.csv")

print("\n1. DATA AWAL")
print(data.head())
print("\nJumlah data awal:", len(data))

# 2. INFORMASI DATASET
print("\n2. INFORMASI DATASET")
data.info()

# 3. PEMBERSIHAN DATA
print("\n3. PEMBERSIHAN DATA")

data["Date"] = pd.to_datetime(data["Date"], errors="coerce")

kolom_angka = ["Units_Sold", "Unit_Price", "Total_Revenue"]

for kolom in kolom_angka:
    data[kolom] = pd.to_numeric(data[kolom], errors="coerce")

# Mengisi jumlah terjual jika bisa dihitung
mask_units = (
    data["Units_Sold"].isna()
    & data["Total_Revenue"].notna()
    & data["Unit_Price"].notna()
    & (data["Unit_Price"] != 0)
)

data.loc[mask_units, "Units_Sold"] = (
    data.loc[mask_units, "Total_Revenue"]
    / data.loc[mask_units, "Unit_Price"]
)

# Mengisi pendapatan jika bisa dihitung
mask_revenue = (
    data["Total_Revenue"].isna()
    & data["Units_Sold"].notna()
    & data["Unit_Price"].notna()
)

data.loc[mask_revenue, "Total_Revenue"] = (
    data.loc[mask_revenue, "Units_Sold"]
    * data.loc[mask_revenue, "Unit_Price"]
)

# Menghapus data penting yang masih kosong
data = data.dropna(
    subset=[
        "Date",
        "Product_Name",
        "Category",
        "Units_Sold",
        "Total_Revenue"
    ]
)

# Menghapus data duplikat
data = data.drop_duplicates()

print("Jumlah data setelah dibersihkan:", len(data))

# 4. STATISTIK DESKRIPTIF
print("\n4. STATISTIK DESKRIPTIF")

print(
    data[
        ["Units_Sold", "Unit_Price", "Total_Revenue"]
    ].describe()
)

# 5. TOTAL PENJUALAN
print("\n5. TOTAL PENJUALAN")

total_pendapatan = data["Total_Revenue"].sum()
total_produk = data["Units_Sold"].sum()

print("Total pendapatan: Rp", f"{total_pendapatan:,.0f}")
print("Total unit terjual:", f"{total_produk:,.0f}")

# 6. ANALISIS PRODUK
print("\n6. PENDAPATAN PER PRODUK")

produk = data.groupby("Product_Name")["Total_Revenue"].sum()
produk = produk.sort_values(ascending=False)

print(produk)

# 7. ANALISIS KATEGORI
print("\n7. PENDAPATAN PER KATEGORI")

kategori = data.groupby("Category")["Total_Revenue"].sum()

print(kategori)

# 8. ANALISIS METODE PEMBAYARAN
print("\n8. METODE PEMBAYARAN")

pembayaran = data["Payment_Method"].value_counts()

print(pembayaran)

# 9. ANALISIS TREN PENJUALAN HARIAN
print("\n9. TREN PENJUALAN HARIAN")

harian = data.groupby("Date")["Total_Revenue"].sum()

print(harian)

# ==========================================
# 10. VISUALISASI DATA
# ==========================================

print("\n10. MEMBUAT GRAFIK...")

# Grafik 1: Pendapatan per Produk
plt.figure(figsize=(12, 6))
produk.plot(kind="bar")
plt.title("Pendapatan Berdasarkan Produk")
plt.xlabel("Nama Produk")
plt.ylabel("Pendapatan (Rp)")
plt.xticks(rotation=45, ha="right")
plt.tight_layout()
plt.savefig("grafik_produk.png")
plt.show()

# Grafik 2: Pendapatan per Kategori
plt.figure(figsize=(9, 5))
kategori.plot(kind="bar")
plt.title("Pendapatan Berdasarkan Kategori")
plt.xlabel("Kategori")
plt.ylabel("Pendapatan (Rp)")
plt.tight_layout()
plt.savefig("grafik_kategori.png")
plt.show()

# Grafik 3: Metode Pembayaran
plt.figure(figsize=(7, 7))
pembayaran.plot(kind="pie", autopct="%1.1f%%")
plt.title("Persentase Metode Pembayaran")
plt.ylabel("")
plt.tight_layout()
plt.savefig("grafik_pembayaran.png")
plt.show()

# Grafik 4: Tren Penjualan Harian
plt.figure(figsize=(10, 5))
harian.plot(kind="line", marker="o")
plt.title("Tren Pendapatan Penjualan Harian")
plt.xlabel("Tanggal")
plt.ylabel("Pendapatan (Rp)")
plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()
plt.savefig("grafik_tren_harian.png")
plt.show()

# 11. MENYIMPAN DATA BERSIH
data.to_csv("dataset_penjualan_bersih.csv", index=False)

print("\n" + "=" * 50)
print("ANALISIS PENJUALAN SELESAI!")
print("4 grafik berhasil dibuat.")
print("Dataset bersih berhasil disimpan.")
print("=" * 50)

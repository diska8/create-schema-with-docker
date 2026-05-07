# Distributed Systems & Databases

## PostgreSQL Docker Compose Project

Project ini dibuat untuk memenuhi tugas mata kuliah **Distributed Systems & Databases**.

## Deskripsi Project

Project ini menggunakan:

- Docker
- Docker Compose
- PostgreSQL
- PGAdmin

Tujuan project:

- Membuat schema database berdasarkan ER Diagram
- Mengimplementasikan database pada PostgreSQL
- Membuat fragmentation pada distributed database

---

# Struktur Project

```bash
project-folder/
│
├── docker-compose.yml
├── README.md
└── query.sql
```

---

# Menjalankan Project

## 1. Clone / Download Project

Pindahkan file project ke folder yang diinginkan.

---

## 2. Jalankan Docker

Pastikan Docker Desktop sudah aktif.

Jalankan command berikut:

```bash
docker compose up -d
```

atau

```bash
docker-compose up -d
```

---

# Akses PGAdmin

Buka browser:

```text
127.0.0.1:5050
```

Login:

| Field    | Value           |
| -------- | --------------- |
| Email    | admin@gmail.com |
| Password | admin           |

---

# Konfigurasi PostgreSQL Server

## General

| Field | Value          |
| ----- | -------------- |
| Name  | PostgreSQL-DVD |

## Connection

| Field    | Value       |
| -------- | ----------- |
| Hostname | postgres_db |
| Port     | 5432        |
| Username | postgres    |
| Password | postgres    |

Klik tombol **Save**.

---

# Database Schema

Database schema dibuat berdasarkan ER Diagram DVD Rental.

## Tabel yang dibuat

- country
- city
- address
- store
- customer
- language
- film
- category
- film_category
- actor
- film_actor
- inventory
- staff
- rental
- payment

---

# Fragmentation Design

Project ini menggunakan:

## Horizontal Fragmentation

### Customer Fragmentation

- customer_store1
- customer_store2

### Inventory Fragmentation

- inventory_store1
- inventory_store2

### Rental Fragmentation

- rental_active
- rental_finished

---

# Menjalankan Query

Buka:

```text
Tools → Query Tool
```

Lalu jalankan seluruh isi file:

```text
query.sql
```

---

# Testing Query

## Menampilkan data customer

```sql
SELECT * FROM customer;
```

## Menampilkan fragment customer

```sql
SELECT * FROM customer_store1;
```

## Menampilkan fragment inventory

```sql
SELECT * FROM inventory_store1;
```

## Menampilkan rental aktif

```sql
SELECT * FROM rental_active;
```

---

# Kesimpulan

Project berhasil:

- Menjalankan PostgreSQL menggunakan Docker Compose
- Membuat schema database sesuai ER Diagram
- Mengimplementasikan fragmentation pada database
- Menggunakan PostgreSQL untuk distributed database system

---

# Author

Nama: Diska Afiansyah Iqbal
NIM : 20230801372
Mata Kuliah: Distributed Systems & Databases

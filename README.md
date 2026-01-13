# DiagOS

DiagOS - bu tizimni diagnostika qilish uchun mo'ljallangan CLI (buyruqlar satri) vositasi. U sizning kompyuteringiz holati (CPU, xotira, disk va boshqalar) haqida ma'lumot beradi.

## Talablar

Ushbu loyihani ishga tushirish uchun sizda quyidagilar o'rnatilgan bo'lishi kerak:
- [Go (Golang)](https://go.dev/dl/) (versiya 1.25.5 yoki yangiroq)
- Make (ixtiyoriy, `Makefile` dan foydalanish uchun)

## O'rnatish va Sozlash

Loyihani kompyuteringizga yuklab olgandan so'ng, kerakli kutubxonalarni o'rnatish uchun quyidagi buyruqni terminalda ishga tushiring:

```bash
make tidy
```
yoki
```bash
go mod tidy
```

## Ishga tushirish

Dasturni ishga tushirishning bir necha usuli mavjud.

### 1. `Make` orqali ishga tushirish
Dasturni tezda ishga tushirish va yordam menyusini ko'rish uchun:
```bash
make run
```

### 2. To'g'ridan-to'g'ri `go` orqali ishga tushirish
Buyruqlarni argumentlar bilan birga ishlatish uchun `go run` dan foydalaning. Misol uchun:
```bash
go run cmd/main.go status --all
```

### 3. Dasturni qurish (Build) va ishlatish
Dasturni alohida ishlovchi fayl (binary) sifatida yig'ish uchun:

```bash
make build
```

Ushbu buyruq `diagos` nomli fayl yaratadi. Endi dasturni to'g'ridan-to'g'ri chaqirishingiz mumkin:

```bash
./diagos help
```

## Foydalanish bo'yicha qo'llanma

### `status` - Tizim holatini tekshirish
Tizim haqida umumiy ma'lumot olish uchun `status` buyrug'idan foydalaning.

Barcha ma'lumotlarni chiqarish:
```bash
./diagos status --all
```

Alohida qismlarni tekshirish uchun quyidagi flaglardan foydalaning:
- `--cpu`: Protsessor (CPU) ma'lumotlari
- `--memory`: Tezkor xotira (RAM) ma'lumotlari
- `--storage`: Disk (Storage) ma'lumotlari
- `--gpu`: Videokarta (GPU) ma'lumotlari
- `--platform`: Operatsion tizim va platforma ma'lumotlari

Misol:
```bash
./diagos status --cpu --memory
```

### `clean` - Tozalash
Tizimni tozalash (masalan, kesh yoki vaqtinchalik fayllar) imkoniyatlari:
```bash
./diagos clean
```

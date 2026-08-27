import 'dart:io';

double tambah(double a, double b) {
  return a + b;
}

double kurang(double a, double b) {
  return a - b;
}

double kali(double a, double b) {
  return a * b;
}

double bagi(double a, double b) {
  return a / b;
}

void main() {
  print("=== KALKULATOR SEDERHANA ===");

  stdout.write("Masukkan angka pertama: ");
  double angka1 = double.parse(stdin.readLineSync()!);

  stdout.write("Masukkan angka kedua: ");
  double angka2 = double.parse(stdin.readLineSync()!);

  print("\nPilih Operasi:");
  print("1. Penjumlahan");
  print("2. Pengurangan");
  print("3. Perkalian");
  print("4. Pembagian");

  stdout.write("Pilihan: ");
  int pilihan = int.parse(stdin.readLineSync()!);

  double hasil;

  switch (pilihan) {
    case 1:
      hasil = tambah(angka1, angka2);
      print("Hasil: $angka1 + $angka2 = $hasil");
      break;

    case 2:
      hasil = kurang(angka1, angka2);
      print("Hasil: $angka1 - $angka2 = $hasil");
      break;

    case 3:
      hasil = kali(angka1, angka2);
      print("Hasil: $angka1 x $angka2 = $hasil");
      break;

    case 4:
      if (angka2 != 0) {
        hasil = bagi(angka1, angka2);
        print("Hasil: $angka1 / $angka2 = $hasil");
      } else {
        print("Angka tidak dapat dibagi dengan 0.");
      }
      break;

    default:
      print("Pilihan tidak tersedia.");
  }
}
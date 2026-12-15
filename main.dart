import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main(){
  bool jalan = true;
  List<Produk> katalog = [];
  int nomor = 1;

void tampilmenu(){
  stdout.writeln('=====================');
  stdout.writeln('-Super Market Apa Adanya');
  stdout.writeln('=====================');
  stdout.writeln('1. Tambah Produk');
  stdout.writeln('2. Lihat Produk');
  stdout.writeln('3. Hapus Produk');
  stdout.writeln('=====================');
  stdout.writeln('Pilih menu (1/2/3): ');
}

void tambahproduk(){
  stdout.writeln('- Tambah Produk -');
  stdout.writeln('=====================');
  stdout.writeln('1. Produk Susu Steril');
  stdout.writeln('2. Produk Susu UHT');
  stdout.writeln('Pilih produk (1/2): ');
  var input = int.parse(stdin.readLineSync()!);
  switch (input){
    case 1:
    stdout.writeln('Nama produk susu steril');
    var inputnama = stdin.readLineSync()!;
    stdout.writeln('Harga produk susu steril');
    var inputharga = double.parse(stdin.readLineSync()!);
    stdout.writeln('kemasan produk susu steril (1. Kaca / 2. Kaleng)');
    var inputkemasan = int.parse(stdin.readLineSync()!);
    stdout.writeln('Ada diskon? (ya/tidak)');
    var verifdiskon = stdin.readLineSync()!;

var inputdiskon = 0;
    if (verifdiskon == 'ya'){
      stdout.writeln('Input diskon (tanpa persen)');
      inputdiskon = int.parse(stdin.readLineSync()!);
    }

var kemasan;
  if (inputkemasan == 1){
    kemasan = 'Kaca';
  } else if (inputkemasan == 2){
    kemasan = 'Kaleng';
  } else {
    kemasan = ' ';
  }

  var produkbaru = Produksususteril(
    id: nomor,
    nama: inputnama,
    harga: inputharga,
    kemasan: kemasan,
  );

  if (inputdiskon > 0){
    produkbaru.sethargadiskon = produkbaru.hargaDiskon(inputdiskon, produkbaru.getharga);
  }

  katalog.add(produkbaru);
break;

    case 2:
    stdout.writeln('Nama produk susu uht');
    var inputnama = stdin.readLineSync()!;
    stdout.writeln('Harga produk susu uht');
    var inputharga = double.parse(stdin.readLineSync()!);
    stdout.writeln('Rasa produk susu uht');
    var inputrasa = stdin.readLineSync()!;

    var produkbaru = Produksusuuht(
      id: nomor,
      nama: inputnama,
      harga: inputharga,
      rasa: inputrasa,
    );

    katalog.add(produkbaru);
    break;
    default:
  }
  (nomor++);
  print('Produk berhasil ditambahkan');
}
void lihatproduk(){
  stdout.writeln('- Lihat Produk -');
  stdout.writeln('============================');
  var nomor = 1;
  if (katalog.length == 0){
  print('Katalog masih kosong');
  } else {
    for (var element in katalog){
      if (element is Produksususteril){
        print('${nomor}. id: ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon > 0 ? element.gethargadiskon : 'Tidak ada diskon'}');
      } else if (element is Produksusuuht){
        print('${nomor}. id : ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getrasa}');
      }
      nomor++;
    }
  }
}

hapusproduk() {
    lihatproduk();
    if (katalog.length > 0) {
      stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
      var input = int.parse(stdin.readLineSync()!);
      var posisi = -1;
      var produkterpilih;
      for (var i = 0; i < katalog.length; i++) {
        if (katalog[i].getid == input) {
          produkterpilih = katalog[i];
          posisi = i;
          break;
        }
      }

      if (posisi == -1) {
        print('Produk tidak ada dalam list');
      } else {
        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ',
        );
        var verifinput = stdin.readLineSync()!;
        if (verifinput == 'ya') {
          katalog.removeAt(posisi);
          print('Produk berhasil dihapus');
        } else {
          print('Produk tidak jadi dihapus');
        }
      }
    }
  }

while (jalan == true) {
    tampilmenu();
    var input = int.parse(stdin.readLineSync()!);
    switch (input) {
      case 1:
        tambahproduk();
        break;
      case 2:
        lihatproduk();
        break;
      case 3:
        hapusproduk();
        break;
      default:
    }
  }

}
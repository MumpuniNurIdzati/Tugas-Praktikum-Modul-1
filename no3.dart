import 'dart:io';

int panas(int x) {
  if (x == 0) return 0;
  return (x % 10) + panas(x ~/ 10);
}

int dingin(int x, int y) {
  int air = 0;
  while (panas(air) != x) { // manggil fungsi panas
    air += y;
  }
  return air;
}

void main() {
  int hasilA = dingin(10, 7);
  print("a. Hasil dingin(10, 7) = $hasilA"); 

  int hasilB = dingin(2, 35);
  print("b. Hasil dingin(2, 35) = $hasilB"); 
}


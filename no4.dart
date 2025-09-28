import 'dart:io';

const MOD = 1000000007;

int countWays(String Y, int B) {
  int n = Y.length;
  int maxLen = (B - 1).toString().length; // panjang maksimum potongan
  List<int> dp = List.filled(n + 1, 0);
  dp[n] = 1; // basis: dari akhir ada 1 cara

  for (int i = n - 1; i >= 0; i--) {
    for (int len = 1; len <= maxLen && i + len <= n; len++) {
      String part = Y.substring(i, i + len);

      // tidak boleh leading zero kecuali "0"
      if (part.length > 1 && part[0] == '0') continue;

      int val = int.parse(part);
      if (val < B) {
        // kalau posisi paling depan "0" tapi Y != "0" → skip
        if (i == 0 && val == 0 && n > 1) continue;

        dp[i] = (dp[i] + dp[i + len]) % MOD;
      }
    }
  }
  return dp[0];
}

void main() {
  // Contoh sesuai soal
  print(countWays("114240", 16)); // -> 3
  print(countWays("114240", 4));  // -> 0
  print(countWays("10", 0));  // -> 1
  print(countWays("1001", 10));   // -> 1
  print(countWays("123456789123456789123456789123456789", 1000000));  // -> 0
}
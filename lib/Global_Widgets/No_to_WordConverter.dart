String convertToWords(int number) {
    if (number == 0) return "Zero";
 
    // Set limit (e.g., max 99,99,99,999)
    if (number > 999999999) return "Number is too big";
 
    // Define arrays for ones and tens
    List<String> ones = [
      "",
      "One",
      "Two",
      "Three",
      "Four",
      "Five",
      "Six",
      "Seven",
      "Eight",
      "Nine",
      "Ten",
      "Eleven",
      "Twelve",
      "Thirteen",
      "Fourteen",
      "Fifteen",
      "Sixteen",
      "Seventeen",
      "Eighteen",
      "Nineteen"
    ];
 
    List<String> tens = [
      "",
      "",
      "Twenty",
      "Thirty",
      "Forty",
      "Fifty",
      "Sixty",
      "Seventy",
      "Eighty",
      "Ninety"
    ];
    String convert2Digits(int num) {
      if (num < 20) return ones[num];
      return tens[num ~/ 10] + (num % 10 != 0 ? " ${ones[num % 10]}" : "");
    }
 
    String convert3Digits(int num) {
      if (num == 0) return "";
      if (num < 100) return convert2Digits(num);
      return "${ones[num ~/ 100]} Hundred${num % 100 != 0 ? " ${convert2Digits(num % 100)}" : ""}";
    }
 
    String result = "";
 
    int crore = number ~/ 10000000;
    number %= 10000000;
 
    int lakh = number ~/ 100000;
    number %= 100000;
 
    int thousand = number ~/ 1000;
    number %= 1000;
 
    int hundredAndBelow = number;
 
    if (crore > 0) result += "${convert2Digits(crore)} Crore";
    if (lakh > 0) {
      result += "${result.isNotEmpty ? " " : ""}${convert2Digits(lakh)} Lakh";
    }
    if (thousand > 0) {
      result +=
          "${result.isNotEmpty ? " " : ""}${convert2Digits(thousand)} Thousand";
    }
    if (hundredAndBelow > 0) {
      result +=
          (result.isNotEmpty ? " " : "") + convert3Digits(hundredAndBelow);
    }
 
    return result.trim();
  }
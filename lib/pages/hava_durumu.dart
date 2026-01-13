import 'package:flutter/material.dart';

class HavaDurumuSayfa extends StatelessWidget {
  final String sehir = "İstanbul";
  final String havaDurumu = "Parçalı Bulutlu";
  final String havaIconu = "☁️";
  final double sicaklik = 22;
  final double hissedilen = 20;
  final int nem = 60;
  final double ruzgar = 12;

  final List<Map<String, dynamic>> saatlik = [
    {"saat": "09:00", "sicaklik": 20, "ikon": "🌥️"},
    {"saat": "12:00", "sicaklik": 22, "ikon": "🌤️"},
    {"saat": "15:00", "sicaklik": 23, "ikon": "🌤️"},
    {"saat": "18:00", "sicaklik": 19, "ikon": "🌦️"},
    {"saat": "21:00", "sicaklik": 17, "ikon": "🌙"},
  ];

  final List<Map<String, dynamic>> gunluk = [
    {"gun": "Pazartesi", "min": 15, "max": 24, "ikon": "⛅"},
    {"gun": "Salı", "min": 14, "max": 22, "ikon": "🌧️"},
    {"gun": "Çarşamba", "min": 16, "max": 25, "ikon": "🌤️"},
    {"gun": "Perşembe", "min": 17, "max": 26, "ikon": "☀️"},
    {"gun": "Cuma", "min": 18, "max": 27, "ikon": "⛅"},
  ];

  @override
  Widget build(BuildContext context) {
    final bugun = "${DateTime.now().day} ${_getMonthName(DateTime.now().month)} ${DateTime.now().year}";

    return Scaffold(
      backgroundColor: Colors.lightBlue.shade100,
      appBar: AppBar(
        title: Text('Hava Durumu'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Şehir ve tarih
            Text(sehir, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            Text(bugun, style: TextStyle(fontSize: 16, color: Colors.grey[700])),
            SizedBox(height: 20),

            // Hava durumu kutusu
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Text(havaIconu, style: TextStyle(fontSize: 48)),
                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("$sicaklik°C", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                      Text(havaDurumu, style: TextStyle(fontSize: 18)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),



            // Günlük tahmin
            Text("5 Günlük Tahmin", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: gunluk.length,
                itemBuilder: (context, index) {
                  final gun = gunluk[index];
                  return ListTile(
                    contentPadding: EdgeInsets.symmetric(vertical: 4),
                    leading: Text(gun["ikon"], style: TextStyle(fontSize: 32)),
                    title: Text(gun["gun"]),
                    trailing: Text("${gun["min"]}° / ${gun["max"]}°"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bilgiKarti(String baslik, String deger, IconData ikon) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(ikon, size: 28, color: Colors.blueAccent),
          SizedBox(height: 4),
          Text(deger, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(baslik, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // Ay ismini döndüren fonksiyon
  String _getMonthName(int month) {
    switch (month) {
      case 1:
        return "Ocak";
      case 2:
        return "Şubat";
      case 3:
        return "Mart";
      case 4:
        return "Nisan";
      case 5:
        return "Mayıs";
      case 6:
        return "Haziran";
      case 7:
        return "Temmuz";
      case 8:
        return "Ağustos";
      case 9:
        return "Eylül";
      case 10:
        return "Ekim";
      case 11:
        return "Kasım";
      case 12:
        return "Aralık";
      default:
        return "";
    }
  }
}

import 'package:flutter/material.dart';

class EkonomiSayfa extends StatelessWidget {
  final List<Map<String, String>> ekonomiHaberleri = [
    {
      "baslik": "Dolar Rekor Kırdı",
      "altBaslik": "USD/TRY 40.50 seviyesini geçti.",
      "resimUrl": "https://d2wqffb2bc8st5.cloudfront.net/resources/files/Turkey/Tr-2018/haftabasi_dolar.jpg"
    },
    {
      "baslik": "Borsa Haftayı Yükselişle Kapattı",
      "altBaslik": "BIST 100 endeksi %1.2 yükseldi.",
      "resimUrl": "https://borsaegitimi.com.tr/wp-content/uploads/2023/04/ucretsiz-borsa-egitimi.jpg"
    },
    {
      "baslik": "Altın Fiyatları Dalgalanıyor",
      "altBaslik": "Gram altın 5000 TL sınırında.",
      "resimUrl": "https://image.hurimg.com/i/hurriyet/75/0x0/66fcd032f11d93be69a54085.jpg"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ekonomi"),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: EdgeInsets.all(12),
        children: [
          // Döviz Bilgileri
          Text("Döviz Kurları", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildKurMiniCard("USD", "30.50", Icons.attach_money),
              _buildKurMiniCard("EUR", "40.20", Icons.euro_symbol),
            ],
          ),
          SizedBox(height: 20),

          // Altın ve Borsa
          Text("Piyasalar", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildKurMiniCard("Altın", "4990 ₺", Icons.workspace_premium),
              _buildKurMiniCard("BIST", "8900 ↑", Icons.show_chart),
            ],
          ),
          SizedBox(height: 20),

          // Ekonomi Haber Listesi
          Text("Güncel Haberler", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          ...ekonomiHaberleri.map((haber) {
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      haber["resimUrl"]!,
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  ListTile(
                    title: Text(haber["baslik"]!, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(haber["altBaslik"]!),
                  ),
                ],
              ),
            );
          }).toList(),

          SizedBox(height: 20),
          Center(
            child: Text(
              '© 2025 NewsBeat Ekonomi',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }

  // Daha estetik ve minik kart görünümü
  Widget _buildKurMiniCard(String isim, String deger, IconData ikon) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.teal.shade200),
      ),
      child: Column(
        children: [
          Icon(ikon, size: 28, color: Colors.teal.shade800),
          SizedBox(height: 6),
          Text(isim, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text(deger, style: TextStyle(fontSize: 14, color: Colors.teal.shade700)),
        ],
      ),
    );
  }
}

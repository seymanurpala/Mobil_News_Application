import 'package:flutter/material.dart';

class SporSayfa extends StatelessWidget {
  final List<Map<String, String>> haberler = [
    {
      "baslik": "Galatasaray Maçı Başladı",
      "altBaslik": "Galatasaray, şampiyonluk için sahada.",
      "resimUrl": "https://sozcu01.sozcucdn.com/sozcu/production/uploads/images/2024/5/galatasarayjpg-FSOwp0YUGE_i6GylyDYI6w.jpg?w=776&h=436&mode=crop&scale=both",
    },
    {
      "baslik": "Basketbolda Derbi Heyecanı",
      "altBaslik": "Fenerbahçe ve Efes karşı karşıya geliyor.",
      "resimUrl": "https://i.ytimg.com/vi/PTbzu4i6i6I/maxresdefault.jpg",
    },
    {
      "baslik": "Teniste Büyük Zafer",
      "altBaslik": "Milli tenisçi tarihi bir başarıya imza attı.",
      "resimUrl": "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHK_LTWram7QHa_RitZjsBPqr5bR_Y9_doNA&s",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Spor Haberleri"),
        backgroundColor: Colors.greenAccent,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: haberler.length,
        itemBuilder: (context, index) {
          final haber = haberler[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    haber["resimUrl"]!,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        color: Colors.grey,
                        alignment: Alignment.center,
                        child: Icon(Icons.image, size: 50, color: Colors.white),
                      );
                    },
                  ),
                ),
                ListTile(
                  title: Text(
                    haber["baslik"]!,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(haber["altBaslik"]!),
                  contentPadding: EdgeInsets.all(12),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

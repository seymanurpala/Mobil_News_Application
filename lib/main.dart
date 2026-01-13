import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NewsBeat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // Bütün ekran beyaz
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey[600], // AppBar koyu gri
          elevation: 4, // Gölge veriyoruz ayrım olsun
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    AnaSayfa(),
    SporSayfa(),
    EkonomiSayfa(),
    HavaDurumuSayfa(),
    IletisimSayfasi(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<bool> _onWillPop() async {
    if (_selectedIndex != 0) {
      setState(() {
        _selectedIndex = 0;
      });
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text('NewsBeat'),
          leading: _selectedIndex != 0
              ? IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              setState(() {
                _selectedIndex = 0;
              });
            },
          )
              : null,
          automaticallyImplyLeading: false,
        ),
        body: SafeArea(
          child: _pages[_selectedIndex],
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Ana Sayfa',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.sports_soccer),
              label: 'Spor',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.attach_money),
              label: 'Ekonomi',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.cloud),
              label: 'Hava',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.contact_mail),
              label: 'İletişim',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}



class AnaSayfa extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Başlık
            Text(
              'Güncel Haberler',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 20),

            // Manşet Haber (değişmedi)
            Container(
              margin: EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'TEKNOFEST 2025 Başlıyor!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Türkiye’nin en büyük teknoloji ve havacılık festivali olan TEKNOFEST, bu yıl da heyecan verici etkinliklerle geri dönüyor.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 200,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(
                          'https://cdn.teknofest.org/media/upload/userFormUpload/Teknofest_2019_Genel_Alan__1_Ck6Ku.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ],
              ),
            ),

            // Diğer haberler (normal ve güncel)
            Expanded(
              child: ListView(
                children: [
                  haberWidget(
                    'Elektrikli Araç Satışları 2025\'te Rekor Kırdı',
                    'Türkiye\'de elektrikli araç satışları geçen yıla göre %35 artış gösterdi. Uzmanlar çevreci teknolojilerin önemine vurgu yaptı.',
                    'https://skywell.com.tr/wp-content/uploads/2024/10/Elektrikli-Araba-Sahibi-Olmanin-Cevresel-Avantajlari-1024x576.webp',
                  ),
                  haberWidget(
                    'Yeni Eğitim Reformu Meclis\'te Görüşülüyor',
                    'Milli Eğitim Bakanlığı tarafından hazırlanan yeni reform taslağı, eğitimde fırsat eşitliğini artırmayı hedefliyor.',
                    'https://aslindacom.teimg.com/crop/1280x720/aslinda-com/uploads/2024/09/20242025-egitim-reformu-mufredat-ve-ders-programinda-neler-degisiyor.jpg',
                  ),
                  haberWidget(
                    'Türkiye’de İnternet Kullanıcı Sayısı 80 Milyona Ulaştı',
                    '2025 verilerine göre internet kullanıcı sayısı hızla artmaya devam ediyor. Dijitalleşme tüm sektörleri etkiliyor.',
                    'https://cdn.haberay.com.tr/news/125510.jpg',
                  ),
                  haberWidget(
                    'Küresel İklim Zirvesi İstanbul’da Başladı',
                    'Dünyanın dört bir yanından gelen liderler, iklim değişikliğiyle mücadele için önemli kararlar almak üzere bir araya geldi.',
                    'https://cdn.pixabay.com/photo/2015/12/01/20/28/road-1072823_960_720.jpg',
                  ),
                ],
              ),
            ),

            // Alt Bilgi
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  '© 2025 NewsBeat. Tüm Hakları Saklıdır.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget haberWidget(String baslik, String aciklama, String resimUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(resimUrl),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  offset: Offset(0, 2),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  baslik,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  aciklama,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                    fontStyle: FontStyle.italic,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 20,
            color: Colors.blueAccent,
          ),
        ],
      ),
    );
  }
}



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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}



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



class IletisimSayfasi extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _isimController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mesajController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("İletişim"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Bize Ulaşın",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo[200],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _isimController,
                    decoration: InputDecoration(
                      labelText: "İsim",
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Lütfen isminizi girin';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: "E-posta",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Lütfen e-posta adresinizi girin';
                      }
                      if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                        return 'Geçerli bir e-posta girin';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _mesajController,
                    decoration: InputDecoration(
                      labelText: "Mesajınız",
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Lütfen bir mesaj girin';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    icon: Icon(Icons.send),
                    label: Text("Gönder"),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Burada mesaj gönderme işlemleri yapılabilir
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Mesaj gönderildi!')),
                        );
                        _isimController.clear();
                        _emailController.clear();
                        _mesajController.clear();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Divider(),
            SizedBox(height: 10),
            Text(
              "Sosyal Medyada Bizi Takip Edin",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.facebook, color: Colors.blue),
                SizedBox(width: 8),
                Text("facebook.com/newsbeat"),
              ],
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, color: Colors.purple),
                SizedBox(width: 8),
                Text("instagram.com/newsbeat"),
              ],
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.alternate_email, color: Colors.lightBlue),
                SizedBox(width: 8),
                Text("twitter.com/newsbeat"),
              ],
            ),
            SizedBox(height: 30),
            Center(
              child: Text(
                '© 2025 NewsBeat İletişim',
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';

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

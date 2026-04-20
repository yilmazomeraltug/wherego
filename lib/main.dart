import 'package:flutter/material.dart';

void main() => runApp(WhereGoApp());

class WhereGoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Color(0xFF39FF14),
      ),
      home: AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  Map<String, IconData> ikonlar = {
    "Market": Icons.shopping_bag_outlined,
    "Ulaşım": Icons.directions_car_filled_outlined,
    "Yemek": Icons.fastfood_outlined,
    "Maaş": Icons.payments_outlined,
    "Eğlence": Icons.auto_awesome_outlined,
    "Diğer": Icons.more_horiz,
  };

  List<Map<String, dynamic>> islemler = [
    {"ad": "Aylık Gelir", "tutar": 50000.0, "gelir": true, "kat": "Maaş"},
    {"ad": "Market Alışverişi", "tutar": 1200.0, "gelir": false, "kat": "Market"},
    {"ad": "Benzin", "tutar": 1500.0, "gelir": false, "kat": "Ulaşım"},
  ];

  double get toplamGelir => islemler.where((e) => e['gelir']).fold(0, (sum, item) => sum + item['tutar']);
  double get toplamGider => islemler.where((e) => !e['gelir']).fold(0, (sum, item) => sum + item['tutar']);
  double get bakiye => toplamGelir - toplamGider;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("\$WhereGo", style: TextStyle(color: Color(0xFF39FF14), fontWeight: FontWeight.w900, letterSpacing: 3)),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF111111),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Color(0xFF39FF14).withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Text("GÜNCEL DURUM", style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 2)),
                  SizedBox(height: 15),
                  Text("₺ ${bakiye.toStringAsFixed(2)}", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ozetSutun("GELİR", "₺$toplamGelir", Colors.greenAccent),
                      Container(width: 1, height: 30, color: Colors.white10),
                      ozetSutun("GİDER", "₺$toplamGider", Colors.redAccent),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("SON İŞLEMLER", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white70)),
                  Icon(Icons.filter_list, color: Color(0xFF39FF14), size: 20),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: islemler.length,
              itemBuilder: (context, index) {
                final item = islemler[index];
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(color: Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(18)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.black,
                      child: Icon(ikonlar[item['kat']], color: item['gelir'] ? Color(0xFF39FF14) : Colors.white54, size: 20),
                    ),
                    title: Text(item['ad'], style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    subtitle: Text(item['kat'], style: TextStyle(fontSize: 11, color: Colors.grey)),
                    trailing: Text("${item['gelir'] ? '+' : '-'}${item['tutar']} ₺", 
                      style: TextStyle(color: item['gelir'] ? Color(0xFF39FF14) : Colors.white, fontWeight: FontWeight.bold)),
                  ),
                );
              },
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Color(0xFF39FF14),
        label: Text("İŞLEM EKLE", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        icon: Icon(Icons.add, color: Colors.black),
        onPressed: () => _eklemePenceresi(context),
      ),
    );
  }

  Widget ozetSutun(String baslik, String miktar, Color renk) {
    return Column(
      children: [
        Text(baslik, style: TextStyle(color: Colors.grey, fontSize: 9)),
        SizedBox(height: 5),
        Text(miktar, style: TextStyle(color: renk, fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }

  void _eklemePenceresi(BuildContext context) {
    String isim = ""; double miktar = 0; String secilenKat = "Diğer";
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Color(0xFF121212),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 30, right: 30, top: 30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: InputDecoration(hintText: "Ne için?", border: InputBorder.none), onChanged: (v) => isim = v),
              TextField(decoration: InputDecoration(hintText: "Miktar", border: InputBorder.none), keyboardType: TextInputType.number, onChanged: (v) => miktar = double.parse(v)),
              Divider(color: Colors.white10),
              DropdownButton<String>(
                value: secilenKat, isExpanded: true, underline: SizedBox(),
                items: ikonlar.keys.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: (v) => setModalState(() => secilenKat = v!),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade900), onPressed: () { setState(() => islemler.insert(0, {"ad": isim, "tutar": miktar, "gelir": true, "kat": secilenKat})); Navigator.pop(context); }, child: Text("GELİR"))),
                  SizedBox(width: 10),
                  Expanded(child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade900), onPressed: () { setState(() => islemler.insert(0, {"ad": isim, "tutar": miktar, "gelir": false, "kat": secilenKat})); Navigator.pop(context); }, child: Text("GİDER"))),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

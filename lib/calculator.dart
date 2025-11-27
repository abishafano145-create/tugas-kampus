import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  double hasil = 0;
  final TextEditingController angkapertama = TextEditingController();
  final TextEditingController angkakedua = TextEditingController();

  void hitung(String oprasi) {
    double angkasatu = double.tryParse(angkapertama.text) ?? 0;
    double angkadua = double.tryParse(angkakedua.text) ?? 0;
    setState(() {
      if (oprasi == '+') {
        hasil = angkasatu + angkadua;
      } else if (oprasi == '-') {
        hasil = angkasatu - angkadua;
      } else if (oprasi == '*') {
        hasil = angkasatu * angkadua;
      } else if (oprasi == '/') {
        hasil = angkasatu / angkadua;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('calculator')),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: angkapertama,
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: angkakedua,
              keyboardType: TextInputType.number,
            ),
            Row(
              children: [
                ElevatedButton(onPressed: () => hitung('+'), child: Text('+')),
                ElevatedButton(onPressed: () => hitung('-'), child: Text('-')),
                ElevatedButton(onPressed: () => hitung('*'), child: Text('*')),
                ElevatedButton(onPressed: () => hitung('/'), child: Text('/')),
              ],
            ),
            Text(hasil.toString()),
          ],
        ),
      ),
    );
  }
}

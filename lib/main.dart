import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Color(0xFFF8F9FA),
      ),
      home: KalkulatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class KalkulatorPage extends StatefulWidget {
  @override
  _KalkulatorPageState createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  TextEditingController angka1Controller = TextEditingController();
  TextEditingController angka2Controller = TextEditingController();
  double hasil = 0;
  String operasi = '';
  bool isAngka1Active = true;

  void inputAngka(String angka) {
    setState(() {
      if (isAngka1Active) {
        angka1Controller.text += angka;
      } else {
        angka2Controller.text += angka;
      }
    });
  }

  void hapus() {
    setState(() {
      if (isAngka1Active && angka1Controller.text.isNotEmpty) {
        angka1Controller.text = angka1Controller.text.substring(0, angka1Controller.text.length - 1);
      } else if (!isAngka1Active && angka2Controller.text.isNotEmpty) {
        angka2Controller.text = angka2Controller.text.substring(0, angka2Controller.text.length - 1);
      }
    });
  }

  void clear() {
    setState(() {
      angka1Controller.clear();
      angka2Controller.clear();
      hasil = 0;
      operasi = '';
      isAngka1Active = true;
    });
  }

  void hitung(String op) {
    double num1 = double.tryParse(angka1Controller.text) ?? 0;
    double num2 = double.tryParse(angka2Controller.text) ?? 0;

    setState(() {
      operasi = op;
      switch (op) {
        case 'Tambah':
          hasil = num1 + num2;
          break;
        case 'Kurang':
          hasil = num1 - num2;
          break;
        case 'Kali':
          hasil = num1 * num2;
          break;
        case 'Bagi':
          if (num2 != 0) {
            hasil = num1 / num2;
          } else {
            hasil = 0;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Tidak bisa membagi dengan nol!'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
          break;
      }
    });
  }

  Widget buildInputField(
    TextEditingController controller,
    String label,
    bool isActive,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isActive ? Colors.blue.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? Colors.blue : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                controller.text.isEmpty ? '0' : controller.text,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isActive ? Colors.blue : Colors.black87,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildKeypadButton(String label, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () {
            if (label == 'C') {
              clear();
            } else if (label == '⌫') {
              hapus();
            } else {
              inputAngka(label);
            }
          },
          child: Text(
            label,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.white,
            foregroundColor: color != null ? Colors.white : Colors.black87,
            elevation: 0,
            padding: EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildOperatorButton(String symbol, String op, Color color) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () => hitung(op),
          child: Text(
            symbol,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kalkulator'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 10),
              buildInputField(
                angka1Controller,
                'Angka 1',
                isAngka1Active,
                () {
                  setState(() {
                    isAngka1Active = true;
                  });
                },
              ),
              SizedBox(height: 16),
              buildInputField(
                angka2Controller,
                'Angka 2',
                !isAngka1Active,
                () {
                  setState(() {
                    isAngka1Active = false;
                  });
                },
              ),
              SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      operasi.isEmpty ? 'Hasil' : 'Hasil $operasi',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      hasil.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  buildOperatorButton('+', 'Tambah', Colors.green),
                  buildOperatorButton('−', 'Kurang', Colors.orange),
                  buildOperatorButton('×', 'Kali', Colors.purple),
                  buildOperatorButton('÷', 'Bagi', Colors.red),
                ],
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildKeypadButton('7'),
                        buildKeypadButton('8'),
                        buildKeypadButton('9'),
                      ],
                    ),
                    Row(
                      children: [
                        buildKeypadButton('4'),
                        buildKeypadButton('5'),
                        buildKeypadButton('6'),
                      ],
                    ),
                    Row(
                      children: [
                        buildKeypadButton('1'),
                        buildKeypadButton('2'),
                        buildKeypadButton('3'),
                      ],
                    ),
                    Row(
                      children: [
                        buildKeypadButton('0'),
                        buildKeypadButton('.'),
                        buildKeypadButton('⌫', color: Colors.orange),
                      ],
                    ),
                    Row(
                      children: [
                        buildKeypadButton('C', color: Colors.red),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.dispose();
  }
}
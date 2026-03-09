import 'package:flutter/material.dart';
import 'solar_profit_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Калькулятор СЕС',
      theme: ThemeData(
        primarySwatch: Colors.amber,
        useMaterial3: true,
      ),
      home: const SolarProfitScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SolarProfitScreen extends StatefulWidget {
  const SolarProfitScreen({super.key});

  @override
  State<SolarProfitScreen> createState() => _SolarProfitScreenState();
}

class _SolarProfitScreenState extends State<SolarProfitScreen> {
  final TextEditingController _pcController = TextEditingController();
  final TextEditingController _sigma1Controller = TextEditingController();
  final TextEditingController _sigma2Controller = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  String _results = '';

  void calculateAndDisplay() {
    double pc = double.tryParse(_pcController.text) ?? 0;
    double sigma1 = double.tryParse(_sigma1Controller.text) ?? 0;
    double sigma2 = double.tryParse(_sigma2Controller.text) ?? 0;
    double price = double.tryParse(_priceController.text) ?? 0;

    SolarProfitResults results = SolarProfitCalculator.calculate(
        pc, sigma1, sigma2, price
    );

    setState(() {
      _results = '''
ДО ВДОСКОНАЛЕННЯ СИСТЕМИ:
----------------------------------------
Нормальний закон потужності: ${results.pd} МВт

Частка енергії без небалансів: ${results.deltaW1Per}%
За ${results.deltaW1Per}% електроенергії W1: ${results.w1} МВт·год
За ${results.d1}% електроенергії W2: ${results.w2} МВт·год

Сонячна станція отримує прибуток П1: ${results.p1} тис. грн
Сонячна станція виплачує штраф Ш1: ${results.sh1} тис. грн
ЗБИТОК: ${results.loss} тис. грн

ПІСЛЯ ВДОСКОНАЛЕННЯ СИСТЕМИ:
----------------------------------------
Частка енергії без небалансів: ${results.deltaW2Per}%
За ${results.deltaW2Per}% електроенергії W3: ${results.w3} МВт·год
За ${results.d2}% електроенергії W4: ${results.w4} МВт·год

Сонячна станція отримує прибуток П2: ${results.p2} тис. грн
Сонячна станція виплачує штраф Ш2: ${results.sh2} тис. грн
ПРИБУТОК: ${results.p} тис. грн
''';
    });
  }

  void clearFields() {
    setState(() {
      _pcController.clear();
      _sigma1Controller.clear();
      _sigma2Controller.clear();
      _priceController.clear();
      _results = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Калькулятор прибутку СЕС',
          style: TextStyle(fontSize: 18),
        ),
        backgroundColor: Colors.amber.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.amber.shade50, Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Заголовок
              Center(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 25),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.amber.shade600, width: 2),
                  ),
                  child: const Text(
                    'Розрахунок прибутку від сонячних електростанцій',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ),
              ),

              // Поле для середньодобової потужності
              _buildInputField(
                label: 'Середньодобова потужність Pc (МВт):',
                controller: _pcController,
                icon: Icons.power,
              ),

              const SizedBox(height: 15),

              // Поле для відхилення 1
              _buildInputField(
                label: 'Середньоквадратичне відхилення σ₁ (МВт):',
                controller: _sigma1Controller,
                icon: Icons.show_chart,
              ),

              const SizedBox(height: 15),

              // Поле для відхилення 2
              _buildInputField(
                label: 'Зменшена похибка σ₂ (МВт):',
                controller: _sigma2Controller,
                icon: Icons.trending_down,
              ),

              const SizedBox(height: 15),

              // Поле для вартості електроенергії
              _buildInputField(
                label: 'Вартість електроенергії (грн/кВт·год):',
                controller: _priceController,
                icon: Icons.attach_money,
              ),

              const SizedBox(height: 30),

              // Кнопки
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: calculateAndDisplay,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Розрахувати'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: clearFields,
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Очистити'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Результати
              if (_results.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.amber.shade300, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Результати розрахунку:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber,
                        ),
                      ),
                      const Divider(color: Colors.amber, thickness: 2),
                      const SizedBox(height: 10),
                      Text(
                        _results,
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          fontFamily: 'monospace',
                        ),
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

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber.shade700),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: label,
                labelStyle: const TextStyle(fontSize: 14),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pcController.dispose();
    _sigma1Controller.dispose();
    _sigma2Controller.dispose();
    _priceController.dispose();
    super.dispose();
  }
}
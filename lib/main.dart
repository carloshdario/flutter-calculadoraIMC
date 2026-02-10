import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomePage(),
  ));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  String _infoText = "Informe seus dados!";

  void _resetFields() {
    weightController.clear();
    heightController.clear();
    setState(() {
      _infoText = "Informe seus dados!";
    });
  }

  void _calculateIMC() {
    if (_formKey.currentState!.validate()) {
      double? weight = double.tryParse(weightController.text.replaceAll(',', '.'));
      double? height = double.tryParse(heightController.text.replaceAll(',', '.'));

      if (weight == null || height == null) {
        setState(() {
          _infoText = "Digite números válidos!";
        });
        return;
      }

      height = height / 100;
      double imc = weight / (height * height);

      setState(() {
        if (imc < 18.6) {
          _infoText = "Abaixo do Peso (${imc.toStringAsPrecision(3)})";
        } else if (imc < 24.9) {
          _infoText = "Peso Ideal (${imc.toStringAsPrecision(3)})";
        } else if (imc < 29.9) {
          _infoText = "Levemente Acima do Peso (${imc.toStringAsPrecision(3)})";
        } else if (imc < 34.9) {
          _infoText = "Obesidade Grau I (${imc.toStringAsPrecision(3)})";
        } else if (imc < 39.9) {
          _infoText = "Obesidade Grau II (${imc.toStringAsPrecision(3)})";
        } else {
          _infoText = "Obesidade Grau III (${imc.toStringAsPrecision(3)})";
        }
      });
    }
  }

  Color _getIMCColor() {
    if (_infoText.startsWith("Abaixo")) return Colors.blue[400]!;
    if (_infoText.startsWith("Peso Ideal")) return Colors.green[600]!;
    if (_infoText.startsWith("Levemente")) return Colors.orange[400]!;
    if (_infoText.startsWith("Obesidade Grau I")) return Colors.deepOrange[400]!;
    if (_infoText.startsWith("Obesidade Grau II")) return Colors.redAccent;
    if (_infoText.startsWith("Obesidade Grau III")) return Colors.red[900]!;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Calculadora de IMC",),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue[800],
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetFields,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.blue[200],
                      child: Icon(Icons.person, size: 80, color: Colors.blue[800]),
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: weightController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: "Peso em KG",
                        labelStyle: const TextStyle(color: Colors.black54),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return "Insira seu peso";
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: heightController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, color: Colors.black87),
                      decoration: InputDecoration(
                        labelText: "Altura em cm",
                        labelStyle: const TextStyle(color: Colors.black54),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      validator: (value) {
                        if (value?.isEmpty ?? true) return "Insira sua altura";
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _calculateIMC,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[800],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 5,
                      ),
                      child: const Text(
                        "Calcular",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      _infoText,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: _getIMCColor(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

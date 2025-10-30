import 'package:flutter/material.dart';
import '../widgets/gender_avatar.dart';
import '../widgets/labeled_number_field.dart';
import '../widgets/category_row.dart';

enum Gender { male, female }

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final _pesoCtrl = TextEditingController();
  final _alturaCtrl = TextEditingController();

  Gender _gender = Gender.male;

  double? _bmi;
  String? _categoria;

  @override
  void dispose() {
    _pesoCtrl.dispose();
    _alturaCtrl.dispose();
    super.dispose();
  }

  void _mostrarCategorias() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        const categories = [
          {'range': 'Less than 18.5', 'meaning': "you're underweight."},
          {'range': '18.5 to 24.9', 'meaning': "you're normal."},
          {'range': '25 to 29.9', 'meaning': "you're overweight."},
          {'range': '30 or more', 'meaning': 'obesity.'},
        ];

        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'BMI categories',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return CategoryRow(
                      category['range']!,
                      category['meaning']!,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _classificar(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obesity';
  }

  void _calcular() {
    final pesoStr = _pesoCtrl.text.trim().replaceAll(',', '.');
    final alturaStr = _alturaCtrl.text.trim().replaceAll(',', '.');

    if (pesoStr.isEmpty || alturaStr.isEmpty) {
      _erro('Informe peso e altura.');
      return;
    }

    final peso = double.tryParse(pesoStr);
    final alturaCm = double.tryParse(alturaStr);

    if (peso == null || alturaCm == null) {
      _erro('Use apenas números (ex.: 80 ou 80.5).');
      return;
    }
    if (peso <= 0 || alturaCm <= 0) {
      _erro('Valores devem ser maiores que zero.');
      return;
    }

    final alturaM = alturaCm / 100.0;
    final bmi = peso / (alturaM * alturaM);

    setState(() {
      _bmi = bmi;
      _categoria = _classificar(bmi);
    });
  }

  void _reset() {
    setState(() {
      _bmi = null;
      _categoria = null;
    });
  }

  void _erro(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Your body',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'BMI Calculator',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _mostrarCategorias,
                    icon: const Icon(Icons.info_outline),
                    tooltip: 'Categorias de IMC',
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Gender avatars
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GenderAvatar(
                    label: 'Male',
                    selected: _gender == Gender.male,
                    icon: Icons.male,
                    onTap: () => setState(() => _gender = Gender.male),
                  ),
                  GenderAvatar(
                    label: 'Female',
                    selected: _gender == Gender.female,
                    icon: Icons.female,
                    onTap: () => setState(() => _gender = Gender.female),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Campos de entrada
              Row(
                children: [
                  Expanded(
                    child: LabeledNumberField(
                      label: 'Your weight (kg)',
                      controller: _pesoCtrl,
                      hint: '80',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: LabeledNumberField(
                      label: 'Your height (cm)',
                      controller: _alturaCtrl,
                      hint: '175',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Botão Calcular
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cs.primary,
                    foregroundColor: cs.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _calcular,
                  child: const Text(
                    'Calculate your BMI',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Resultado
              if (_bmi != null) ...[
                const Center(
                  child: Text(
                    'Your BMI',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(
                    _bmi!.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    _categoria ?? '',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _categoria == 'Normal'
                          ? Colors.green
                          : (_categoria == 'Underweight'
                                ? Colors.orange
                                : Colors.red),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    onPressed: _reset,
                    child: const Text(
                      'Calculate BMI again',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
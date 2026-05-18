import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class TripEstimatorScreen extends StatefulWidget {
  const TripEstimatorScreen({super.key});

  @override
  State<TripEstimatorScreen> createState() => _TripEstimatorScreenState();
}

class _TripEstimatorScreenState extends State<TripEstimatorScreen> {
  final _distance = TextEditingController();
  final _mileage = TextEditingController();
  final _price   = TextEditingController();

  double? _cost;
  double? _litres;

  void _calculate() {
    final d = double.tryParse(_distance.text);
    final m = double.tryParse(_mileage.text);
    final p = double.tryParse(_price.text);
    if (d == null || m == null || p == null || m == 0) {
      setState(() { _cost = null; _litres = null; });
      return;
    }
    final litres = d / m;
    setState(() {
      _litres = litres;
      _cost = litres * p;
    });
  }

  @override
  void dispose() {
    _distance.dispose();
    _mileage.dispose();
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Trip Cost Estimator',
            style: TextStyle(
              fontSize: 24, fontWeight: FontWeight.w700, color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Plan your fuel budget before you hit the road',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 24),
          _input(_distance, 'Distance (km)', Icons.route),
          const SizedBox(height: 14),
          _input(_mileage, 'Mileage (km/litre)', Icons.speed),
          const SizedBox(height: 14),
          _input(_price, 'Fuel price (₹/litre)', Icons.local_gas_station),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate_outlined),
              label: const Text('CALCULATE'),
            ),
          ),
          const SizedBox(height: 24),
          if (_cost != null)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryDeep, AppTheme.primary],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Estimated trip cost',
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text(
                    '₹${_cost!.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36, fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Fuel needed: ${_litres!.toStringAsFixed(2)} litres',
                    style: const TextStyle(color: AppTheme.accentSoft),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _input(TextEditingController c, String label, IconData icon) {
    return TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: const TextStyle(color: AppTheme.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.accent),
      ),
    );
  }
}

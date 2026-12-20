import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_assets.dart';
import '../models/motorcycle.dart';
import '../providers/motorcycle_provider.dart';
import '../services/user_motorcycle_service.dart';

class AddMotorcycleScreen extends ConsumerStatefulWidget {
  const AddMotorcycleScreen({super.key});

  @override
  ConsumerState<AddMotorcycleScreen> createState() {
    return _AddMotorcycleScreenState();
  }
}

class _AddMotorcycleScreenState
    extends ConsumerState<AddMotorcycleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _service = UserMotorcycleService();

  final _brandController = TextEditingController();
  final _modelController = TextEditingController();
  final _engineCcController = TextEditingController();
  final _cylindersController = TextEditingController();
  final _horsepowerController = TextEditingController();
  final _topSpeedController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _engineCcController.dispose();
    _cylindersController.dispose();
    _horsepowerController.dispose();
    _topSpeedController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    return null;
  }

  String? _numberValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    if (double.tryParse(value) == null) {
      return 'Enter a valid number';
    }

    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    final motorcycle = Motorcycle(
      id: DateTime.now().millisecondsSinceEpoch,
      name: _modelController.text.trim(),
      brand: _brandController.text.trim(),
      engineCc: int.parse(_engineCcController.text.trim()),
      cylinders: int.parse(
        _cylindersController.text.trim(),
      ),
      horsepower: double.parse(
        _horsepowerController.text.trim(),
      ),
      topSpeed: double.parse(
        _topSpeedController.text.trim(),
      ),
      price: 0,
      imageUrl: AppAssets.defaultBike,
    );

    await _service.addMotorcycle(motorcycle);

    if (!mounted) {
      return;
    }

    ref.invalidate(motorcyclesProvider);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Motorcycle')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _brandController,
              decoration: const InputDecoration(
                labelText: 'Brand',
                border: OutlineInputBorder(),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _modelController,
              decoration: const InputDecoration(
                labelText: 'Model',
                border: OutlineInputBorder(),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _engineCcController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Engine CC',
                border: OutlineInputBorder(),
              ),
              validator: _numberValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cylindersController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cylinders',
                border: OutlineInputBorder(),
              ),
              validator: _numberValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _horsepowerController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
              decoration: const InputDecoration(
                labelText: 'Horsepower',
                border: OutlineInputBorder(),
              ),
              validator: _numberValidator,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _topSpeedController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
              decoration: const InputDecoration(
                labelText: 'Top Speed',
                border: OutlineInputBorder(),
              ),
              validator: _numberValidator,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _isSaving ? null : _submit,
                child: _isSaving
                    ? const CircularProgressIndicator()
                    : const Text('Add Motorcycle'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

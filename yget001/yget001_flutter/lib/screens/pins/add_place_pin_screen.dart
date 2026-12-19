import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/error_formatter.dart';
import '../../core/theme/app_tokens.dart';
import '../../providers/app_providers.dart';
import '../../widgets/glass/glass_surface.dart';

/// Screen 19: Add Place Pin — Submit an unmarked / lesser-known heritage site.
/// All submissions start as `pending` until moderated.
class AddPlacePinScreen extends ConsumerStatefulWidget {
  const AddPlacePinScreen({super.key});

  @override
  ConsumerState<AddPlacePinScreen> createState() => _AddPlacePinScreenState();
}

class _AddPlacePinScreenState extends ConsumerState<AddPlacePinScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _eraCtrl = TextEditingController();
  final _accessCtrl = TextEditingController();
  String _category = 'Stepwell / Baoli';
  bool _submitting = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _eraCtrl.dispose();
    _accessCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    try {
      final loc = await ref.read(currentLocationProvider.future);
      await ref.read(contentRepoProvider).submitPlacePin(
            name: _nameCtrl.text,
            category: _category,
            description: _descCtrl.text,
            approximateEra: _eraCtrl.text,
            accessNotes: _accessCtrl.text,
            latitude: loc.latitude,
            longitude: loc.longitude,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pin submitted for moderation. It becomes public once approved.'),
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(formatApiError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = ref.watch(currentLocationProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('Mark Unknown Place')),
      body: AmbientBackdrop(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GlassSurface(
                borderColor: AppColors.softCyan.withValues(alpha: 0.45),
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Submissions enter moderation (Pending → Approved). Only approved pins appear publicly on the map. Coordinates used: ${(loc?.latitude ?? AppConfig.defaultLat).toStringAsFixed(4)}, ${(loc?.longitude ?? AppConfig.defaultLng).toStringAsFixed(4)}.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Place name'),
                validator: (v) =>
                    (v == null || v.trim().length < 3) ? 'Enter at least 3 characters' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _category,
                dropdownColor: AppColors.obsidian,
                decoration: const InputDecoration(labelText: 'Category'),
                items: const [
                  'Stepwell / Baoli',
                  'Gateway / Arch',
                  'Tomb / Shrine',
                  'Historic Residence',
                  'Bridge / Tank',
                  'Other Heritage',
                ]
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v ?? _category),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _eraCtrl,
                decoration: const InputDecoration(
                    labelText: 'Approximate era (optional)',
                    hintText: 'e.g. 18th century / Unknown'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Description & why it matters',
                ),
                validator: (v) =>
                    (v == null || v.trim().length < 10) ? 'Add at least 10 characters' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _accessCtrl,
                decoration: const InputDecoration(
                  labelText: 'Access notes / hazards (optional)',
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _submitting ? null : _submit,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: Text(_submitting ? 'Submitting…' : 'Submit Pin for Review'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

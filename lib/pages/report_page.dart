import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../l10n/app_localizations.dart';
import '../models/lost_item.dart';
import '../services/item_service.dart';
import '../widgets/app_bar.dart';
import '../widgets/app_drawer.dart';
import 'item_list_page.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final service = ItemService();

  // koordinat default (Monas) kalau lokasi gagal diambil
  static const double defaultLat = -6.1754;
  static const double defaultLng = 106.8272;

  double latitude = defaultLat;
  double longitude = defaultLng;
  bool isGettingLocation = false;
  bool isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    final t = AppLocalizations.of(context)!;
    setState(() => isGettingLocation = true);

    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Izin lokasi ditolak');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      latitude = position.latitude;
      longitude = position.longitude;
      _showSnackBar(t.locationSuccess);
    } catch (e) {
      // izin ditolak / GPS mati / timeout -> pakai koordinat default
      latitude = defaultLat;
      longitude = defaultLng;
      _showSnackBar(t.locationDefault);
    }

    if (!mounted) return;
    setState(() => isGettingLocation = false);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final t = AppLocalizations.of(context)!;
    setState(() => isSaving = true);

    try {
      final newItem = LostItem(
        id: 0,
        itemName: _nameController.text.trim(),
        description: _descController.text.trim(),
        latitude: latitude,
        longitude: longitude,
      );
      final saved = await service.addItem(newItem);
      await service.addLocal(saved);

      if (!mounted) return;
      _showSnackBar(t.saveSuccess);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ItemListPage()),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => isSaving = false);
      _showSnackBar(t.saveFailed);
    }
  }

  void _showSnackBar(String pesan) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: buildAppBar(t.reportItem),
      drawer: const AppDrawer(),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: t.itemName,
                hintText: t.enterItemName,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.enterItemName;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: t.description,
                hintText: t.enterDescription,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return t.enterDescription;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Text('${t.location}: $latitude, $longitude'),
            const SizedBox(height: 16),
            isGettingLocation
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: _getLocation,
                    child: Text(t.getLocation),
                  ),
            const SizedBox(height: 16),
            isSaving
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: _save,
                    child: Text(t.save),
                  ),
          ],
        ),
      ),
    );
  }
}

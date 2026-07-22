import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _bedsController = TextEditingController(text: '2');
  final _bathsController = TextEditingController(text: '2');
  
  String _selectedType = 'Apartment';
  final List<String> _selectedAmenities = [];
  final List<XFile> _pickedImages = [];
  final ImagePicker _picker = ImagePicker();

  final List<String> _availableAmenities = [
    'Wifi', 'Parking', 'Gym', 'Security', 'AC', 'Lift', 'Pool', 'Garden'
  ];

  Future<void> _pickImage() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 70,
      );
      if (images.isNotEmpty) {
        setState(() {
          _pickedImages.addAll(images);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error picking images: $e")),
        );
      }
    }
  }

  void _toggleAmenity(String amenity) {
    setState(() {
      if (_selectedAmenities.contains(amenity)) {
        _selectedAmenities.remove(amenity);
      } else {
        _selectedAmenities.add(amenity);
      }
    });
  }

  Future<void> _submitProperty(AppProvider provider, AppLocalizations l10n) async {
    if (!_formKey.currentState!.validate()) return;

    // Verify KYC before listing
    if (provider.verificationStatus != 'verified') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Listing Restrained"),
          content: const Text("You need to complete KYC verification before listing your property on RentEasy. Please upload documents in your profile."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
      return;
    }

    final List<String> imageUrls = [];
    if (_pickedImages.isNotEmpty) {
      // Simulate file upload: mapping XFile paths to mock web assets for display purposes
      // (This avoids local file path loading errors on web platform)
      imageUrls.addAll([
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
        'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=800'
      ]);
    } else {
      // Set a generic premium real estate placeholder
      imageUrls.add('https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800');
    }

    await provider.createProperty(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      price: double.parse(_priceController.text),
      location: _locationController.text.trim(),
      type: _selectedType,
      beds: int.parse(_bedsController.text),
      baths: int.parse(_bathsController.text),
      amenities: _selectedAmenities,
      images: imageUrls,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.propertyAddedSuccess),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<AppProvider>(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.addPropertyTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.propertyTitleLabel,
                    hintText: l10n.propertyTitleHint,
                    prefixIcon: const Icon(Icons.title_rounded),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Title is required";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Price & Type Row
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.rentPriceLabel,
                          hintText: l10n.rentPriceHint,
                          prefixIcon: const Icon(Icons.currency_rupee),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Price is required";
                          if (double.tryParse(value) == null) return "Enter valid number";
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedType,
                        decoration: InputDecoration(
                          labelText: "Type",
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                          ),
                        ),
                        items: ['Apartment', 'House', 'Villa', 'Studio'].map((type) {
                          return DropdownMenuItem(value: type, child: Text(type));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() {
                              _selectedType = val;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Location/Address
                TextFormField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    labelText: l10n.locationLabel,
                    hintText: l10n.locationHint,
                    prefixIcon: const Icon(Icons.location_on_rounded),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Location is required";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Description
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    labelText: l10n.descriptionLabel,
                    hintText: l10n.descriptionHint,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Description is required";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Beds & Baths Specs Row
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _bedsController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.bedsLabel,
                          prefixIcon: const Icon(Icons.bed),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Required";
                          if (int.tryParse(value) == null) return "Number only";
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _bathsController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: l10n.bathsLabel,
                          prefixIcon: const Icon(Icons.bathtub),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: theme.colorScheme.tertiary, width: 2),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Required";
                          if (int.tryParse(value) == null) return "Number only";
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Image Picker Box
                Text("Select Property Images", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                InkWell(
                  onTap: _pickImage,
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_photo_alternate_rounded, size: 36, color: theme.colorScheme.tertiary),
                          const SizedBox(height: 8),
                          Text(
                            _pickedImages.isEmpty ? "Tap to add photos" : "${_pickedImages.length} images added",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Amenities checklist
                Text(l10n.amenities, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _availableAmenities.map((amenity) {
                    final isSelected = _selectedAmenities.contains(amenity);
                    return FilterChip(
                      label: Text(amenity),
                      selected: isSelected,
                      onSelected: (selected) => _toggleAmenity(amenity),
                      selectedColor: theme.colorScheme.tertiary.withValues(alpha: 0.12),
                      checkmarkColor: theme.colorScheme.tertiary,
                      labelStyle: TextStyle(
                        color: isSelected ? theme.colorScheme.tertiary : Colors.grey.shade600,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 40),

                // Submit button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.tertiary,
                  ),
                  onPressed: provider.isLoading ? null : () => _submitProperty(provider, l10n),
                  child: provider.isLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                        )
                      : Text(l10n.submitProperty),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

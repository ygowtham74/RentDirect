import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';

class DocumentVerificationScreen extends StatefulWidget {
  const DocumentVerificationScreen({super.key});

  @override
  State<DocumentVerificationScreen> createState() => _DocumentVerificationScreenState();
}

class _DocumentVerificationScreenState extends State<DocumentVerificationScreen> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedFile;
  bool _isUploading = false;

  Future<void> _pickDocument(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 70,
      );
      if (file != null) {
        setState(() {
          _selectedFile = file;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error picking file: $e")),
        );
      }
    }
  }

  Future<void> _submitDocument(AppProvider provider, AppLocalizations l10n) async {
    if (_selectedFile == null) return;

    setState(() {
      _isUploading = true;
    });

    // Simulate small network delay for upload
    await Future.delayed(const Duration(seconds: 1));
    await provider.uploadKycDocument();

    setState(() {
      _isUploading = false;
      _selectedFile = null;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.documentUploadedSuccess),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<AppProvider>(context);
    final status = provider.verificationStatus;

    Color getStatusColor() {
      switch (status) {
        case 'verified':
          return Colors.green;
        case 'pending':
          return Colors.orange;
        default:
          return theme.colorScheme.error;
      }
    }

    String getStatusText() {
      switch (status) {
        case 'verified':
          return l10n.verifiedStatus;
        case 'pending':
          return l10n.pendingStatus;
        default:
          return l10n.unverifiedStatus;
      }
    }

    IconData getStatusIcon() {
      switch (status) {
        case 'verified':
          return Icons.verified_rounded;
        case 'pending':
          return Icons.hourglass_empty_rounded;
        default:
          return Icons.gpp_bad_rounded;
      }
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Text(l10n.documentVerificationTitle),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Current Verification Status Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Icon(
                        getStatusIcon(),
                        size: 64,
                        color: getStatusColor(),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.verificationStatus,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: getStatusColor().withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          getStatusText(),
                          style: TextStyle(
                            color: getStatusColor(),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              if (status == 'unverified') ...[
                Text(
                  "Upload Documents",
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "To access features like lease signing and booking property visits, please verify your identity by uploading an ID proof (Aadhaar Card, Passport, or PAN Card).",
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),

                // Selected File Preview
                if (_selectedFile != null) ...[
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.description_rounded, size: 64, color: Colors.indigo),
                          const SizedBox(height: 12),
                          Text(
                            _selectedFile!.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            "Ready to upload",
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ] else ...[
                  // Document Upload Buttons
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => _pickDocument(ImageSource.gallery),
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.photo_library_rounded, size: 36, color: Colors.indigo),
                                SizedBox(height: 8),
                                Text("Gallery"),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: InkWell(
                          onTap: () => _pickDocument(ImageSource.camera),
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.camera_alt_rounded, size: 36, color: Colors.indigo),
                                SizedBox(height: 8),
                                Text("Camera"),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],

                ElevatedButton(
                  onPressed: _selectedFile == null || _isUploading
                      ? null
                      : () => _submitDocument(provider, l10n),
                  child: _isUploading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                        )
                      : Text(l10n.uploadDocumentCTA),
                ),
              ] else if (status == 'pending') ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.amber.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_rounded, color: Colors.amber.shade800),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Our team is currently reviewing your documents. This process usually takes 2-4 hours. You will receive a notification once approved.",
                          style: TextStyle(color: Colors.amber.shade900, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else if (status == 'verified') ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: Colors.green.shade800),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          "Your account is fully verified. You can now seamlessly view properties, book visits, and sign legally binding lease agreements.",
                          style: TextStyle(color: Colors.green.shade900, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

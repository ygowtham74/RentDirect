import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';
import 'package:rent_easy/models/property_model.dart';
import 'package:rent_easy/models/agreement_model.dart';
import 'package:intl/intl.dart';

class OwnerAgreementsScreen extends StatelessWidget {
  const OwnerAgreementsScreen({super.key});

  void _showSignatureDialog(BuildContext context, AppProvider provider, AgreementModel agreement) {
    final formKey = GlobalKey<FormState>();
    final signatureController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Sign Lease Agreement"),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "By typing your legal name below, you certify that you agree to all terms and conditions of this lease agreement.",
                  style: TextStyle(fontSize: 13, height: 1.4, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: signatureController,
                  decoration: const InputDecoration(
                    labelText: "Type Full Name to Sign",
                    hintText: "Your Legal Name",
                    prefixIcon: Icon(Icons.draw_rounded),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return "Signature is required";
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.tertiary,
              ),
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                Navigator.pop(context);

                await provider.signAgreement(
                  agreement.id,
                  signatureController.text.trim(),
                );

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Agreement signed successfully!"),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              child: const Text("Sign"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<AppProvider>(context);

    final ownerAgreements = provider.agreements
        .where((a) => a.ownerId == provider.currentUser?.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.agreementsTitle),
      ),
      body: ownerAgreements.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.gavel_rounded,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "No lease agreements found.",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: ownerAgreements.length,
              itemBuilder: (context, index) {
                final agree = ownerAgreements[index];

                // Fetch property details
                PropertyModel? prop;
                try {
                  prop = provider.properties.firstWhere((p) => p.id == agree.propertyId);
                } catch (_) {}

                if (prop == null) return const SizedBox();

                final isPendingOwnerSign = agree.ownerSignature == null || agree.ownerSignature!.isEmpty;

                Color getStatusColor() {
                  if (agree.status == 'active') return Colors.green;
                  return Colors.orange;
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            prop.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: getStatusColor().withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            agree.status.toUpperCase(),
                            style: TextStyle(
                              color: getStatusColor(),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(
                      "Rent: ₹${agree.rentAmount.toStringAsFixed(0)}/mo | Deposit: ₹${agree.securityDeposit.toStringAsFixed(0)}",
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Divider(),
                            const SizedBox(height: 8),

                            // Lease Specs
                            _buildDetailRow("Lease Term", "${agree.durationMonths} Months"),
                            _buildDetailRow("Start Date", DateFormat('dd MMM yyyy').format(agree.startDate)),

                            const SizedBox(height: 12),
                            const Text(
                              "Lease Terms & Conditions",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade100),
                              ),
                              child: Text(
                                agree.terms,
                                style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Signatures Status
                            Row(
                              children: [
                                Expanded(
                                  child: _buildSignatureBadge(
                                    "Tenant Signature",
                                    agree.tenantSignature ?? "NOT SIGNED",
                                    agree.tenantSignature != null,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildSignatureBadge(
                                    "Owner Signature",
                                    agree.ownerSignature ?? "NOT SIGNED",
                                    agree.ownerSignature != null,
                                  ),
                                ),
                              ],
                            ),

                            // Signing CTA
                            if (isPendingOwnerSign) ...[
                              const SizedBox(height: 20),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.colorScheme.tertiary,
                                ),
                                icon: const Icon(Icons.draw_rounded, size: 20),
                                label: const Text("Sign Lease Agreement"),
                                onPressed: () => _showSignatureDialog(context, provider, agree),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildSignatureBadge(String roleLabel, String signature, bool isSigned) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isSigned ? Colors.green.shade50 : Colors.orange.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isSigned ? Colors.green.shade200 : Colors.orange.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(roleLabel, style: TextStyle(color: Colors.grey.shade600, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(
            signature,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              fontStyle: isSigned ? FontStyle.italic : FontStyle.normal,
              color: isSigned ? Colors.green.shade900 : Colors.orange.shade900,
            ),
          ),
        ],
      ),
    );
  }
}

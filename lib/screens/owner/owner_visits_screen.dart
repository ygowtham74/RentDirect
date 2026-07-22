import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';
import 'package:rent_easy/models/property_model.dart';
import 'package:intl/intl.dart';

class OwnerVisitsScreen extends StatelessWidget {
  const OwnerVisitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<AppProvider>(context);
    final l10n = AppLocalizations.of(context)!;

    // Filter visits scheduled for this owner's properties
    final ownerVisits = provider.visits.where((v) {
      try {
        final prop = provider.properties.firstWhere((p) => p.id == v.propertyId);
        return prop.ownerId == provider.currentUser?.id;
      } catch (_) {
        return false;
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.visitsTitle),
      ),
      body: ownerVisits.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "No scheduled visits found.",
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
              itemCount: ownerVisits.length,
              itemBuilder: (context, index) {
                final visit = ownerVisits[index];

                // Fetch property details
                PropertyModel? prop;
                try {
                  prop = provider.properties.firstWhere((p) => p.id == visit.propertyId);
                } catch (_) {}

                if (prop == null) return const SizedBox();

                final isPending = visit.status == 'pending';

                Color getStatusColor() {
                  switch (visit.status) {
                    case 'approved':
                      return Colors.green;
                    case 'rejected':
                      return Colors.red;
                    default:
                      return Colors.orange;
                  }
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                prop.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: getStatusColor().withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                visit.status.toUpperCase(),
                                style: TextStyle(color: getStatusColor(), fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on_rounded, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(prop.location, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.event_rounded, size: 16, color: Colors.indigo),
                            const SizedBox(width: 4),
                            Text(
                              DateFormat('dd MMM yyyy, hh:mm a').format(visit.dateTime),
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        
                        // Tenant Details/Notes
                        if (visit.tenantNotes.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(8),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey.shade100),
                            ),
                            child: Text(
                              "Tenant Notes: ${visit.tenantNotes}",
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 12, fontStyle: FontStyle.italic),
                            ),
                          ),
                        ],

                        // Actions for Pending Visits
                        if (isPending) ...[
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red,
                                  side: const BorderSide(color: Colors.red),
                                  minimumSize: const Size(100, 36),
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                ),
                                onPressed: () async {
                                  await provider.updateVisitStatus(visit.id, 'rejected');
                                },
                                child: const Text("Decline"),
                              ),
                              const SizedBox(width: 12),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.colorScheme.tertiary,
                                  minimumSize: const Size(100, 36),
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                ),
                                onPressed: () async {
                                  await provider.updateVisitStatus(visit.id, 'approved');
                                },
                                child: const Text("Approve"),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

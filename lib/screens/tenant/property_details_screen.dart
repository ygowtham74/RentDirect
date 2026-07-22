import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rent_easy/l10n/app_localizations.dart';
import 'package:rent_easy/providers/app_provider.dart';
import 'package:rent_easy/models/property_model.dart';
import 'package:rent_easy/screens/tenant/book_visit_screen.dart';
import 'package:rent_easy/screens/tenant/virtual_tour_screen.dart';
import 'package:intl/intl.dart';

class PropertyDetailsScreen extends StatefulWidget {
  final PropertyModel property;

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  State<PropertyDetailsScreen> createState() => _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState extends State<PropertyDetailsScreen> {
  final PageController _pageController = PageController();
  int _activeImageIndex = 0;

  int _calcMonths = 11;
  int _calcDepositMonths = 3;
  bool _calcWifi = false;
  bool _calcParking = false;
  bool _calcClubhouse = false;

  IconData _getAmenityIcon(String amenity) {
    switch (amenity.toLowerCase()) {
      case 'wifi':
        return Icons.wifi;
      case 'parking':
        return Icons.local_parking;
      case 'gym':
        return Icons.fitness_center;
      case 'security':
        return Icons.security;
      case 'ac':
        return Icons.ac_unit;
      case 'lift':
        return Icons.elevator;
      case 'pool':
        return Icons.pool;
      case 'garden':
        return Icons.deck;
      default:
        return Icons.check_circle_outline;
    }
  }

  // Opens the lease application bottom sheet
  void _openLeaseApplication(BuildContext context, AppLocalizations l10n, AppProvider provider) {
    if (provider.verificationStatus != 'verified') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Verification Required"),
          content: const Text("You need to complete document verification (KYC) before applying for a lease. Please upload your documents in the profile settings."),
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

    final formKey = GlobalKey<FormState>();
    final signatureController = TextEditingController();
    final depositController = TextEditingController(text: (widget.property.price * 3).toStringAsFixed(0));
    DateTime selectedDate = DateTime.now().add(const Duration(days: 5));
    int durationMonths = 11;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 24,
                right: 24,
                top: 24,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        "Apply for Lease",
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Rent Display
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text("Monthly Rent Amount", style: TextStyle(fontSize: 13, color: Colors.grey)),
                        subtitle: Text("₹${widget.property.price.toStringAsFixed(0)}", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      ),

                      // Security Deposit Input
                      TextFormField(
                        controller: depositController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Security Deposit (INR)",
                          prefixIcon: Icon(Icons.currency_rupee),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return "Deposit is required";
                          if (double.tryParse(value) == null) return "Enter a valid number";
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Start Date Picker
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Lease Start Date", style: TextStyle(color: Colors.grey, fontSize: 13)),
                              const SizedBox(height: 4),
                              Text(
                                DateFormat('dd MMM yyyy').format(selectedDate),
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                            ],
                          ),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size(100, 36),
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                            onPressed: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(const Duration(days: 90)),
                              );
                              if (picked != null) {
                                setModalState(() {
                                  selectedDate = picked;
                                });
                              }
                            },
                            child: const Text("Select Date"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Duration Selector
                      DropdownButtonFormField<int>(
                        initialValue: durationMonths,
                        decoration: const InputDecoration(
                          labelText: "Lease Duration (Months)",
                          prefixIcon: Icon(Icons.av_timer_rounded),
                        ),
                        items: [6, 11, 12, 24].map((m) {
                          return DropdownMenuItem(value: m, child: Text("$m Months"));
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setModalState(() {
                              durationMonths = val;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Terms Card
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: const Text(
                          "Terms Summary:\n1. The tenant agrees to pay rent on time.\n2. Security deposit is refundable post check-out deductions.\n3. Digital signature is legally binding.",
                          style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Signature Input
                      TextFormField(
                        controller: signatureController,
                        decoration: const InputDecoration(
                          labelText: "Type Full Name to Sign",
                          hintText: "Your Legal Name",
                          prefixIcon: Icon(Icons.edit_note_rounded),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return "Signature name is required";
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Submit CTA
                      ElevatedButton(
                        onPressed: () async {
                          if (!formKey.currentState!.validate()) return;
                          Navigator.pop(context); // close bottom sheet

                          final terms = "1. Monthly Rent of ₹${widget.property.price.toStringAsFixed(0)} payable by the 5th.\n2. Refundable security deposit of ₹${depositController.text}.\n3. Duration of $durationMonths months starting ${DateFormat('dd-MM-yyyy').format(selectedDate)}.";
                          
                          await provider.applyForLease(
                            propertyId: widget.property.id,
                            ownerId: widget.property.ownerId,
                            rentAmount: widget.property.price,
                            securityDeposit: double.parse(depositController.text),
                            startDate: selectedDate,
                            durationMonths: durationMonths,
                            tenantSignature: signatureController.text.trim(),
                            terms: terms,
                          );

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Lease application submitted!"),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: const Text("Submit Lease Application"),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final provider = Provider.of<AppProvider>(context);
    final isFav = provider.isFavorite(widget.property.id);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: Stack(
        children: [
          // Scrollable Info
          Positioned.fill(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image PageView Header
                  Stack(
                    children: [
                      SizedBox(
                        height: 320,
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (index) {
                            setState(() {
                              _activeImageIndex = index;
                            });
                          },
                          itemCount: widget.property.images.length,
                          itemBuilder: (context, index) {
                            return Image.network(
                              widget.property.images[index],
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) => Container(
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image_not_supported_rounded, size: 64),
                              ),
                            );
                          },
                        ),
                      ),
                      // Dot image indicators
                      Positioned(
                        bottom: 16,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            widget.property.images.length,
                            (index) => Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _activeImageIndex == index
                                    ? theme.colorScheme.primary
                                    : Colors.white.withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Virtual Tour floating badge
                      Positioned(
                        bottom: 12,
                        right: 16,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => VirtualTourScreen(property: widget.property),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.75),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white30, width: 1),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 8,
                                )
                              ],
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.threed_rotation, color: Colors.white, size: 16),
                                SizedBox(width: 6),
                                Text(
                                  "360° TOUR",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Property Details Body
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title & Type Label
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                widget.property.type.toUpperCase(),
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Text(
                              l10n.rentPerMonth(widget.property.price.toStringAsFixed(0)),
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.property.title,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 22,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Location
                        Row(
                          children: [
                            Icon(Icons.location_on_rounded, size: 18, color: Colors.grey.shade500),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                widget.property.location,
                                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Beds & Baths Specs Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildSpecCard(theme, Icons.bed_rounded, l10n.beds(widget.property.beds)),
                            _buildSpecCard(theme, Icons.bathtub_rounded, l10n.baths(widget.property.baths)),
                            _buildSpecCard(theme, Icons.home_rounded, widget.property.type),
                          ],
                        ),
                        const SizedBox(height: 24),

                        // Description
                        Text(
                          l10n.description,
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.property.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Amenities Grid
                        Text(
                          l10n.amenities,
                          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 4,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: widget.property.amenities.length,
                          itemBuilder: (context, index) {
                            final amenity = widget.property.amenities[index];
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade100),
                              ),
                              child: Row(
                                children: [
                                  Icon(_getAmenityIcon(amenity), size: 18, color: theme.colorScheme.primary),
                                  const SizedBox(width: 8),
                                  Text(amenity, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                                ],
                              ),
                            );
                          },
                        ),
                        _buildCalculatorSection(theme),
                        const SizedBox(height: 140), // Bottom padding for CTA action buttons
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Floating Back and Favorites Buttons
          Positioned(
            top: 48,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white.withValues(alpha: 0.9),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          Positioned(
            top: 48,
            right: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white.withValues(alpha: 0.9),
              child: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: Colors.pink,
                ),
                onPressed: () {
                  provider.toggleFavorite(widget.property.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(isFav ? l10n.favoriteRemoved : l10n.favoriteAdded)),
                  );
                },
              ),
            ),
          ),

          // Bottom CTA Actions Overlay
          Positioned(
            bottom: 24,
            left: 24,
            right: 24,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => BookVisitScreen(propertyId: widget.property.id),
                        ),
                      );
                    },
                    child: Text(l10n.bookVisitCTA),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _openLeaseApplication(context, l10n, provider),
                    child: Text(l10n.applyLeaseCTA),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecCard(ThemeData theme, IconData icon, String text) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icon, color: theme.colorScheme.primary, size: 24),
          const SizedBox(height: 6),
          Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildCalculatorSection(ThemeData theme) {
    final baseRent = widget.property.price;
    final addOnCost = (_calcWifi ? 1000 : 0) + (_calcParking ? 2500 : 0) + (_calcClubhouse ? 1500 : 0);
    final totalMonthly = baseRent + addOnCost;
    final securityDeposit = baseRent * _calcDepositMonths;
    final totalContractValue = (totalMonthly * _calcMonths) + securityDeposit;

    // Calculate proportions
    final totalRentSum = baseRent * _calcMonths;
    final totalAddOnSum = addOnCost * _calcMonths;
    final sum = totalRentSum + securityDeposit + totalAddOnSum;

    final rentFlex = sum > 0 ? (totalRentSum / sum * 100).round() : 0;
    final depositFlex = sum > 0 ? (securityDeposit / sum * 100).round() : 0;
    final addOnFlex = sum > 0 ? (totalAddOnSum / sum * 100).round() : 0;

    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calculate_rounded, color: theme.colorScheme.primary, size: 24),
              const SizedBox(width: 8),
              Text(
                "Lease Cost Calculator",
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Duration Slider
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Lease Duration", style: TextStyle(fontWeight: FontWeight.w600)),
              Text("$_calcMonths Months", style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
            ],
          ),
          Slider(
            value: _calcMonths.toDouble(),
            min: 6,
            max: 24,
            divisions: 18,
            label: "$_calcMonths Months",
            onChanged: (val) {
              setState(() {
                _calcMonths = val.round();
              });
            },
          ),

          // Deposit Multiplier
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Security Deposit", style: TextStyle(fontWeight: FontWeight.w600)),
              Text("$_calcDepositMonths Months (₹${(baseRent * _calcDepositMonths).toStringAsFixed(0)})", 
                style: TextStyle(color: theme.colorScheme.secondary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [2, 3, 5].map((m) {
              final isSelected = _calcDepositMonths == m;
              return ChoiceChip(
                label: Text("$m Months"),
                selected: isSelected,
                selectedColor: theme.colorScheme.secondary.withValues(alpha: 0.1),
                checkmarkColor: theme.colorScheme.secondary,
                labelStyle: TextStyle(
                  color: isSelected ? theme.colorScheme.secondary : Colors.grey.shade600,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  if (selected) {
                    setState(() {
                      _calcDepositMonths = m;
                    });
                  }
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Optional Utilities
          const Text("Optional Add-ons", style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          CheckboxListTile(
            title: const Text("High-Speed Wifi", style: TextStyle(fontSize: 14)),
            subtitle: const Text("+₹1,000 / month", style: TextStyle(fontSize: 12)),
            secondary: const Icon(Icons.wifi_rounded),
            value: _calcWifi,
            dense: true,
            contentPadding: EdgeInsets.zero,
            onChanged: (val) {
              setState(() {
                _calcWifi = val ?? false;
              });
            },
          ),
          CheckboxListTile(
            title: const Text("Underground Parking", style: TextStyle(fontSize: 14)),
            subtitle: const Text("+₹2,500 / month", style: TextStyle(fontSize: 12)),
            secondary: const Icon(Icons.directions_car_rounded),
            value: _calcParking,
            dense: true,
            contentPadding: EdgeInsets.zero,
            onChanged: (val) {
              setState(() {
                _calcParking = val ?? false;
              });
            },
          ),
          CheckboxListTile(
            title: const Text("Clubhouse Access", style: TextStyle(fontSize: 14)),
            subtitle: const Text("+₹1,500 / month", style: TextStyle(fontSize: 12)),
            secondary: const Icon(Icons.sports_soccer_rounded),
            value: _calcClubhouse,
            dense: true,
            contentPadding: EdgeInsets.zero,
            onChanged: (val) {
              setState(() {
                _calcClubhouse = val ?? false;
              });
            },
          ),
          const SizedBox(height: 16),

          // Visual Proportion Bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Cost Distribution", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              Text(
                "Rent $rentFlex% | Deposit $depositFlex%${addOnFlex > 0 ? ' | Add-ons $addOnFlex%' : ''}",
                style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 10,
              child: Row(
                children: [
                  if (rentFlex > 0)
                    Expanded(
                      flex: rentFlex,
                      child: Container(color: theme.colorScheme.primary),
                    ),
                  if (depositFlex > 0)
                    Expanded(
                      flex: depositFlex,
                      child: Container(color: theme.colorScheme.secondary),
                    ),
                  if (addOnFlex > 0)
                    Expanded(
                      flex: addOnFlex,
                      child: Container(color: theme.colorScheme.tertiary),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Summary Details
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _buildCalcSummaryRow("Base Monthly Rent", "₹${baseRent.toStringAsFixed(0)}"),
                if (addOnCost > 0)
                  _buildCalcSummaryRow("Monthly Add-ons", "+₹${addOnCost.toStringAsFixed(0)}"),
                const Divider(),
                _buildCalcSummaryRow("Total Monthly Payment", "₹${totalMonthly.toStringAsFixed(0)}", isHighlight: true),
                _buildCalcSummaryRow("One-time Refundable Deposit", "₹${securityDeposit.toStringAsFixed(0)}"),
                _buildCalcSummaryRow("Total Lease Value", "₹${totalContractValue.toStringAsFixed(0)}", isTotal: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalcSummaryRow(String label, String value, {bool isHighlight = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 14 : 13,
              fontWeight: (isHighlight || isTotal) ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black87 : Colors.black54,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: (isHighlight || isTotal) ? FontWeight.bold : FontWeight.w600,
              color: isTotal
                  ? Theme.of(context).colorScheme.primary
                  : ((isHighlight) ? Colors.black87 : Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}

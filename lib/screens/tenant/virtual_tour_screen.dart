import 'package:flutter/material.dart';
import 'package:rent_easy/models/property_model.dart';

class VirtualTourScreen extends StatefulWidget {
  final PropertyModel property;

  const VirtualTourScreen({super.key, required this.property});

  @override
  State<VirtualTourScreen> createState() => _VirtualTourScreenState();
}

class _VirtualTourScreenState extends State<VirtualTourScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  
  int _activeRoomIndex = 0;
  Map<String, dynamic>? _selectedHotspot;

  final List<String> _rooms = ["Living Room", "Kitchen", "Bedroom", "Balcony"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _rooms.length, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;
      setState(() {
        _activeRoomIndex = _tabController.index;
        _selectedHotspot = null;
        // Center the scroll controller on transition
        _scrollController.jumpTo(300);
      });
    });

    // Start with scroll slightly offset to show it is scrollable
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          300,
          duration: const Duration(seconds: 1),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Get Room Image URL with fallback to ensure high quality
  String _getRoomImage(int index) {
    if (widget.property.images.length > index) {
      return widget.property.images[index];
    }
    // Fallbacks if property does not have enough images
    final fallbackImages = [
      "https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=1200", // Living Room
      "https://images.unsplash.com/photo-1556911220-e15b29be8c8f?w=1200", // Kitchen
      "https://images.unsplash.com/photo-1505691938895-1758d7feb511?w=1200", // Bedroom
      "https://images.unsplash.com/photo-1538688525198-9b88f6f53126?w=1200", // Balcony
    ];
    return fallbackImages[index % fallbackImages.length];
  }

  List<Map<String, dynamic>> _getHotspots(int roomIndex) {
    switch (roomIndex) {
      case 0: // Living Room
        return [
          {
            "id": "lr_floor",
            "x": 200.0,
            "y": 550.0,
            "title": "Italian Marble Flooring",
            "desc": "Premium hand-polished Botticino marble with natural veins.",
          },
          {
            "id": "lr_lighting",
            "x": 650.0,
            "y": 180.0,
            "title": "Smart Ambient Lighting",
            "desc": "Google Home & Alexa integrated color-changing cove lights.",
          },
          {
            "id": "lr_window",
            "x": 1020.0,
            "y": 320.0,
            "title": "Soundproof French Windows",
            "desc": "Double glazed glasses block street noise up to 40dB.",
          },
        ];
      case 1: // Kitchen
        return [
          {
            "id": "k_hob",
            "x": 350.0,
            "y": 380.0,
            "title": "Integrated Glass Hob",
            "desc": "4-burner toughened glass cooktop with auto-ignition.",
          },
          {
            "id": "k_cabinets",
            "x": 800.0,
            "y": 200.0,
            "title": "Soft-Close Cabinets",
            "desc": "Premium acrylic modular drawers with BLUM hydraulic hinges.",
          },
        ];
      case 2: // Bedroom
        {
          return [
            {
              "id": "br_wardrobe",
              "x": 250.0,
              "y": 300.0,
              "title": "Full-Height Wardrobe",
              "desc": "8-foot custom wardrobe with mirror finish slide doors.",
            },
            {
              "id": "br_ac",
              "x": 900.0,
              "y": 150.0,
              "title": "Inverter AC Unit",
              "desc": "5-star silent inverter split air conditioner pre-installed.",
            },
          ];
        }
      case 3: // Balcony
        return [
          {
            "id": "b_deck",
            "x": 600.0,
            "y": 420.0,
            "title": "WPC Wooden Decking",
            "desc": "Weatherproof wood-plastic composite flooring, easy maintenance.",
          },
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Immersive Panning Viewer
          Positioned.fill(
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              child: Stack(
                children: [
                  // Panoramic Image (Simulated wide image)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    child: Image.network(
                      _getRoomImage(_activeRoomIndex),
                      key: ValueKey<int>(_activeRoomIndex),
                      height: MediaQuery.of(context).size.height,
                      width: 1500, // Fixed large width to enable horizontal scroll
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: MediaQuery.of(context).size.height,
                        width: 1500,
                        color: isDark ? Colors.grey.shade900 : Colors.grey.shade300,
                        child: const Icon(Icons.broken_image_rounded, size: 64, color: Colors.grey),
                      ),
                    ),
                  ),

                  // Hotspots overlay
                  ..._getHotspots(_activeRoomIndex).map((hotspot) {
                    final isSelected = _selectedHotspot?['id'] == hotspot['id'];
                    return Positioned(
                      left: hotspot['x'],
                      top: hotspot['y'],
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              _selectedHotspot = null;
                            } else {
                              _selectedHotspot = hotspot;
                            }
                          });
                        },
                        child: _PulsingHotspot(isSelected: isSelected),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          // Gradient Overlay at the Top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 140,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // 2. Top Header Controls
          Positioned(
            top: 48,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  foregroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.threed_rotation, color: Colors.white, size: 18),
                      SizedBox(width: 6),
                      Text(
                        "360° Virtual Tour",
                        style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 40), // Spacer balancing the back button
              ],
            ),
          ),

          // 3. Room Tab Bar Selector
          Positioned(
            top: 110,
            left: 20,
            right: 20,
            child: Container(
              height: 46,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white12),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  color: theme.colorScheme.primary,
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                tabs: _rooms.map((room) => Tab(text: room)).toList(),
              ),
            ),
          ),

          // 4. Instructions Overlay
          if (_selectedHotspot == null)
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.swipe_rounded, color: Colors.white, size: 16),
                      SizedBox(width: 8),
                      Text(
                        "Drag image to pan | Tap + to inspect",
                        style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // 5. Active Hotspot Bottom Detail Panel
          if (_selectedHotspot != null)
            Positioned(
              bottom: 24,
              left: 20,
              right: 20,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 50 * (1 - value)),
                    child: Opacity(opacity: value, child: child),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xE61E293B) : const Color(0xE6FFFFFF), // Glassmorphism backdrop
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.info_rounded, color: theme.colorScheme.primary, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  "FEATURE DETAIL",
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.close_rounded, size: 20, color: Colors.grey),
                            onPressed: () {
                              setState(() {
                                _selectedHotspot = null;
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _selectedHotspot!["title"],
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _selectedHotspot!["desc"],
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isDark ? Colors.white70 : Colors.black54,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PulsingHotspot extends StatefulWidget {
  final bool isSelected;

  const _PulsingHotspot({required this.isSelected});

  @override
  State<_PulsingHotspot> createState() => _PulsingHotspotState();
}

class _PulsingHotspotState extends State<_PulsingHotspot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1500),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ScaleTransition(
      scale: _animation,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: widget.isSelected ? Colors.red.withValues(alpha: 0.4) : theme.colorScheme.primary.withValues(alpha: 0.4),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: widget.isSelected ? Colors.red : theme.colorScheme.primary,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 4,
                )
              ],
            ),
            child: Icon(
              widget.isSelected ? Icons.close_rounded : Icons.add_rounded,
              size: 14,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

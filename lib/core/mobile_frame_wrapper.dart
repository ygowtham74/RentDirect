import 'package:flutter/material.dart';

class MobileFrameWrapper extends StatelessWidget {
  final Widget child;

  const MobileFrameWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // If the screen is small (mobile-sized), render the app full screen
        if (constraints.maxWidth < 600) {
          return child;
        }

        // On larger screens (Web/Tablet/Desktop), wrap the app in a beautiful mobile frame
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0F172A), // Slate 900
                  Color(0xFF1E1B4B), // Indigo 950
                  Color(0xFF180828), // Dark purple
                ],
              ),
            ),
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 24),
                width: 412,
                height: 892, // Standard modern ratio (approx. 20:9)
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(48),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                    BoxShadow(
                      color: Colors.indigo.withValues(alpha: 0.2),
                      blurRadius: 60,
                      offset: const Offset(0, 0),
                    ),
                  ],
                  border: Border.all(
                    color: const Color(0xFF27272A), // Zinc 800 (frame bezel)
                    width: 12,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(36),
                  child: Stack(
                    children: [
                      // The actual application
                      Positioned.fill(
                        child: child,
                      ),

                      // Status Bar Mockup
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: 40,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          color: Colors.transparent,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Time
                              const Text(
                                "9:41",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              // Notch spacer
                              const SizedBox(width: 80),
                              // Icons (Cellular, Wifi, Battery)
                              Row(
                                children: [
                                  const Icon(Icons.signal_cellular_4_bar, size: 14, color: Colors.black87),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.wifi, size: 14, color: Colors.black87),
                                  const SizedBox(width: 4),
                                  Transform.rotate(
                                    angle: 1.5708 * 3, // 270 degrees
                                    child: const Icon(Icons.battery_5_bar, size: 16, color: Colors.black87),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Camera Notch overlay
                      Positioned(
                        top: 0,
                        left: 106,
                        right: 106,
                        height: 28,
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(18),
                              bottomRight: Radius.circular(18),
                            ),
                          ),
                          child: Center(
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Color(0xFF1E293B),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Home indicator overlay at the bottom
                      Positioned(
                        bottom: 8,
                        left: 120,
                        right: 120,
                        height: 5,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

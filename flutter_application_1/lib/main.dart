import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Payment App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEEEE),
      body: Center(
        child: Container(
          width: 320,
          height: 620,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            children: [
              // ── Blue Header ──────────────────────────────────
              Container(
                color: const Color(0xFF1C2E5E),
                child: Column(
                  children: [
                    // Status bar
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            '19.51',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.signal_cellular_alt,
                                  color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Icon(Icons.wifi, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Icon(Icons.battery_full,
                                  color: Colors.white, size: 14),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Nav row
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Row(
                        children: [
                          const Icon(Icons.menu, color: Colors.white, size: 22),
                          const SizedBox(width: 6),
                          const Icon(Icons.chevron_left,
                              color: Colors.white, size: 22),
                          const Expanded(
                            child: Center(
                              child: Text(
                                'PAYMENT',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                          ),
                          const Icon(Icons.settings,
                              color: Colors.white, size: 22),
                        ],
                      ),
                    ),

                    // Balance row
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: Colors.grey.shade300,
                            child: const Icon(Icons.person,
                                size: 36, color: Colors.grey),
                          ),
                          const SizedBox(width: 16),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'BALANCE',
                                style: TextStyle(
                                  color: Color(0xFF90CAF9),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '\$4,180.20',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ── White Grid Section ───────────────────────────
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                  ),
                  // Pull up to overlap slightly with blue header
                  transform: Matrix4.translationValues(0, -18, 0),
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: Column(
                    children: [
                      // Row 1
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          _MenuButton(
                            color: Color(0xFF29B6F6),
                            icon: Icons.water_drop,
                            label: 'Water',
                          ),
                          _MenuButton(
                            color: Color(0xFFFFA726),
                            icon: Icons.lightbulb,
                            label: 'Electricity',
                          ),
                          _MenuButton(
                            color: Color(0xFFEF5350),
                            icon: Icons.local_fire_department,
                            label: 'Gas',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Row 2
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          _MenuButton(
                            color: Color(0xFFEC407A),
                            icon: Icons.shopping_bag,
                            label: 'Shopping',
                          ),
                          _MenuButton(
                            color: Color(0xFF1A6E79),
                            icon: Icons.smartphone,
                            label: 'Phone',
                          ),
                          _MenuButton(
                            color: Color(0xFF388E3C),
                            icon: Icons.credit_card,
                            label: 'Credit Card',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Row 3
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: const [
                          _MenuButton(
                            color: Color(0xFF1A5C60),
                            icon: Icons.shield,
                            label: 'Insurance',
                          ),
                          _MenuButton(
                            color: Color(0xFF7E57C2),
                            icon: Icons.home,
                            label: 'Mortgage',
                          ),
                          _MenuButton(
                            color: Color(0xFF5D4037),
                            icon: Icons.receipt_long,
                            label: 'Other Bills',
                          ),
                        ],
                      ),
                      const Spacer(),
                      // "more >>" link
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8, bottom: 8),
                          child: Text(
                            'more >>',
                            style: TextStyle(
                              color: const Color(0xFF1C2E5E).withOpacity(0.75),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable grid menu button widget
class _MenuButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;

  const _MenuButton({
    required this.color,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF555555),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
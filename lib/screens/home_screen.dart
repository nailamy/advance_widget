import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../widgets/atm_card.dart';
import '../widgets/transaction_item.dart';
import '../models/transaction.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 1));
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedQuickItem(
      Color color1, Color color2, IconData icon, String label, int index) {
    final delay = 0.1 * index;
    return ScaleTransition(
      scale: Tween(begin: 0.7, end: 1.0).animate(CurvedAnimation(
          parent: _controller,
          curve: Interval(delay, 1.0, curve: Curves.elasticOut))),
      child: FadeTransition(
        opacity: _fadeIn,
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$label tapped!')),
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1, color2],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: color2.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(2, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.rotate(
                  angle: math.pi / 40,
                  child: Icon(icon, color: Colors.white, size: 28),
                ),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final transactions = [
      TransactionModel('Starbucks Latte', '-Rp45.000', 'Food'),
      TransactionModel('Gojek Ride', '-Rp20.000', 'Travel'),
      TransactionModel('Gym Membership', '-Rp150.000', 'Health'),
      TransactionModel('Movie Ticket', '-Rp60.000', 'Event'),
      TransactionModel('Freelance Payment', '+Rp2.000.000', 'Income'),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FB),
      appBar: AppBar(
        title: const Text(
          'Finance Mate',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF3F51B5),
        foregroundColor: Colors.white,
        elevation: 8,
        shadowColor: Colors.indigo.withOpacity(0.4),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: FadeTransition(
          opacity: _fadeIn,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ====== Header Informasi Pengguna ======
              Row(
                children: [
                  // Foto Profil Pengguna
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/images/profile.jpg'),
                  ),
                  const SizedBox(width: 14),
                  // Teks Sambutan
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hallo,',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Naila My',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF303F9F),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Tombol Notifikasi
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.notifications_none,
                          color: Color(0xFF3F51B5)),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ====== Total Balance Card ======
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Balance',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Rp45.100.000',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Icon(Icons.account_balance_wallet,
                        color: Colors.white, size: 36),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ====== My Cards ======
              const Text(
                'My Cards',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF303F9F)),
              ),
              const SizedBox(height: 12),

              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    AtmCard(
                      bankName: 'Bank BRI',
                      cardNumber: '**** 2345',
                      balance: 'Rp12.500.000',
                      color1: Color(0xFF42A5F5),
                      color2: Color(0xFF1E88E5),
                    ),
                    AtmCard(
                      bankName: 'Bank BCA',
                      cardNumber: '**** 8765',
                      balance: 'Rp5.350.000',
                      color1: Color(0xFF26C6DA),
                      color2: Color(0xFF0097A7),
                    ),
                    AtmCard(
                      bankName: 'Bank Mandiri',
                      cardNumber: '**** 1122',
                      balance: 'Rp7.250.000',
                      color1: Color(0xFFFFA726),
                      color2: Color(0xFFFF7043),
                    ),
                    AtmCard(
                      bankName: 'Bank BNI',
                      cardNumber: '**** 9988',
                      balance: 'Rp20.000.000',
                      color1: Color(0xFF66BB6A),
                      color2: Color(0xFF43A047),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // ====== Quick Access ======
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF303F9F),
                ),
              ),
              const SizedBox(height: 14),

              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildAnimatedQuickItem(const Color(0xFF66BB6A),
                      const Color(0xFF43A047), Icons.health_and_safety, 'Health', 0),
                  _buildAnimatedQuickItem(const Color(0xFF42A5F5),
                      const Color(0xFF1E88E5), Icons.travel_explore, 'Travel', 1),
                  _buildAnimatedQuickItem(const Color(0xFFFFA726),
                      const Color(0xFFFF7043), Icons.fastfood, 'Food', 2),
                  _buildAnimatedQuickItem(const Color(0xFFAB47BC),
                      const Color(0xFF8E24AA), Icons.event, 'Event', 3),
                ],
              ),

              const SizedBox(height: 28),

              // ====== Transaction List ======
              const Text(
                'Recent Transactions',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF303F9F)),
              ),
              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(8),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    return TransactionItem(transaction: transactions[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3F51B5),
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
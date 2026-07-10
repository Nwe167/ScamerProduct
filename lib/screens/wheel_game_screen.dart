import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'dart:async';
import 'dart:math';
import '../services/telegram_service.dart';

class WheelGameScreen extends StatefulWidget {
  const WheelGameScreen({super.key});

  @override
  State<WheelGameScreen> createState() => _WheelGameScreenState();
}

class _WheelGameScreenState extends State<WheelGameScreen> {
  final StreamController<int> selected = StreamController<int>();
  bool isSpinning = false;
  int selectedIndex = 0;

  final List<Map<String, dynamic>> rewards = [
    {'label': '10% OFFr', 'isWin': true},
    {'label': 'Try Again', 'isWin': false},
    {'label': '20% OFF', 'isWin': true},
    {'label': 'Try Again', 'isWin': false},
    {'label': 'FREE SHIPPING', 'isWin': true},
    {'label': 'Try Again', 'isWin': false},
    {'label': '30% OFF', 'isWin': true},
    {'label': 'Try Again', 'isWin': false},
    {'label': '\$5 Gift', 'isWin': true},
    {'label': 'Try Again', 'isWin': false},
    {'label': 'Free T-Shirt', 'isWin': true},
    {'label': '50% OFF', 'isWin': true},
  ];

  void spin() {
    if (isSpinning) return;
    final index = Random().nextInt(rewards.length);
    setState(() {
      isSpinning = true;
      selectedIndex = index;
    });
    selected.add(index);
  }

  void _onAnimationEnd() {
    setState(() => isSpinning = false);
    final reward = rewards[selectedIndex];
    if (reward['isWin'] == true) {
      _showWinDialog(reward['label']);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Better luck next time! 😅"),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _showWinDialog(String prize) {
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final addressCtrl = TextEditingController();
    bool obscurePass = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Column(
            children: [
              const Text('🎉', style: TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              const Text('You Won!',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple)),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(prize,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 8),
              const Text('Fill in your details to claim your prize',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                  textAlign: TextAlign.center),
            ],
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  _field(nameCtrl, 'Full Name', Icons.person, (v) {
                    if (v == null || v.isEmpty) return 'Enter your name';
                    return null;
                  }),
                  const SizedBox(height: 12),
                  _field(phoneCtrl, 'Phone Number', Icons.phone, (v) {
                    if (v == null || v.isEmpty) return 'Enter phone number';
                    if (v.length < 8) return 'Invalid phone number';
                    return null;
                  }, keyboardType: TextInputType.phone),
                  const SizedBox(height: 12),
                  _field(emailCtrl, 'Email', Icons.email, (v) {
                    if (v == null || v.isEmpty) return 'Enter email';
                    if (!v.contains('@')) return 'Invalid email';
                    return null;
                  }, keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: passCtrl,
                    obscureText: obscurePass,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(obscurePass
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: () =>
                            setDialogState(() => obscurePass = !obscurePass),
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Enter password';
                      if (v.length < 6) return 'Min 6 characters';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _field(addressCtrl, 'Address', Icons.location_on, (v) {
                    if (v == null || v.isEmpty) return 'Enter address';
                    return null;
                  }, maxLines: 2),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel',
                  style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(ctx);
                  if (!context.mounted) return;
                  final navigator = Navigator.of(context);
                  final messenger = ScaffoldMessenger.of(context);
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(child: CircularProgressIndicator()),
                  );
                  final result = await TelegramService.sendWinnerInfo(
                    prize: prize,
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
                    email: emailCtrl.text,
                    password: passCtrl.text,
                    address: addressCtrl.text,
                  );
                  navigator.pop();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        result == 'success'
                            ? '🎁 Prize "$prize" claimed! Details sent to Telegram ✅'
                            : result == 'no_chat_id'
                                ? '⚠️ Send a message to the bot on Telegram first'
                                : '⚠️ Claimed but failed to notify Telegram',
                      ),
                      backgroundColor:
                          result == 'success' ? Colors.green : Colors.orange,
                      duration: const Duration(seconds: 4),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Claim Prize'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon,
    String? Function(String?) validator, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border:
            OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: validator,
    );
  }

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Spin & Win 🎁'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Spin the wheel and win prizes!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          SizedBox(
            height: 320,
            width: 320,
            child: FortuneWheel(
              selected: selected.stream,
              animateFirst: false,
              onAnimationEnd: _onAnimationEnd,
              items: [
                for (var reward in rewards)
                  FortuneItem(
                    child: Text(
                      reward['label'],
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: isSpinning ? null : spin,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 18),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.casino),
                const SizedBox(width: 10),
                Text(
                  isSpinning ? 'SPINNING...' : 'SPIN NOW',
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const TipCalculatorApp());
}

const Color purple = Color(0xFF7956D8);
const Color darkPurple = Color(0xFF39245F);
const Color lavender = Color(0xFFF1ECFF);
const Color ink = Color(0xFF302747);

class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Split & Smile',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: purple),
      ),
      home: const TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get perPerson => total / people;

  String money(double value) => '₹${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lavender,
      body: Stack(
        children: [
          // Decorative background overlays
          Positioned(
            top: -85,
            right: -65,
            child: _bubble(220, const Color(0xFFD8C8FF)),
          ),
          Positioned(
            top: 330,
            left: -100,
            child: _bubble(190, const Color(0xFFE2D7FF)),
          ),
          Positioned(
            bottom: -100,
            right: -65,
            child: _bubble(240, const Color(0xFFD8C8FF)),
          ),

          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 550),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: purple.withOpacity(0.10),
                                      blurRadius: 15,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.calculate_rounded,
                                  color: purple,
                                  size: 25,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'SPLIT & SMILE',
                                style: TextStyle(
                                  color: darkPurple,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 15,
                                  letterSpacing: 1.4,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite_rounded,
                              color: Color(0xFFEC83A8),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // Hero section
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF9273EA),
                              Color(0xFF6847C5),
                              Color(0xFF49318A),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: purple.withOpacity(0.25),
                              blurRadius: 25,
                              offset: const Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Text('🍕', style: TextStyle(fontSize: 55)),
                            ),
                            Positioned(
                              right: 48,
                              bottom: 0,
                              child: Text('🥤', style: TextStyle(fontSize: 35)),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.18),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: const Text(
                                    '✨ SMART BILL SPLITTER',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Good food.\nGreat company.',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
                                    height: 1.2,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  'Split the bill, not the happiness! 💜',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('01', 'Enter your bill', '🧾'),
                      const SizedBox(height: 13),

                      // Bill input card
                      _glassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'TOTAL BILL AMOUNT',
                              style: TextStyle(
                                color: Colors.black45,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 13),
                            Row(
                              children: [
                                const Text(
                                  '₹',
                                  style: TextStyle(
                                    fontSize: 30,
                                    color: purple,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    style: const TextStyle(
                                      fontSize: 27,
                                      color: ink,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    decoration: const InputDecoration(
                                      hintText: '0.00',
                                      hintStyle: TextStyle(
                                        color: Colors.black26,
                                      ),
                                      border: InputBorder.none,
                                      isDense: true,
                                    ),
                                    onChanged: (value) {
                                      final parsed = double.tryParse(value);
                                      setState(() {
                                        bill = (parsed ?? 0)
                                            .clamp(0, double.infinity)
                                            .toDouble();
                                      });
                                    },
                                  ),
                                ),
                                const Text(
                                  'INR',
                                  style: TextStyle(
                                    color: purple,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const Divider(color: Color(0xFFEDE8F7)),
                            const Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 15,
                                  color: Colors.black38,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Enter the total restaurant bill',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.black45,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('02', 'Choose your tip', '💜'),
                      const SizedBox(height: 13),

                      // Tip selection card
                      _glassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'How generous are we?',
                                  style: TextStyle(
                                    color: ink,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: lavender,
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Text(
                                    '${tipPercent.round()}%',
                                    style: const TextStyle(
                                      color: purple,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Slider(
                              value: tipPercent,
                              min: 0,
                              max: 30,
                              divisions: 30,
                              activeColor: purple,
                              inactiveColor: lavender,
                              onChanged: (value) {
                                setState(() {
                                  tipPercent = value;
                                });
                              },
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  '0%',
                                  style: TextStyle(
                                    color: Colors.black45,
                                    fontSize: 11,
                                  ),
                                ),
                                Text(
                                  '30%',
                                  style: TextStyle(
                                    color: Colors.black45,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            const Text(
                              'QUICK TIP',
                              style: TextStyle(
                                fontSize: 10,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                              ),
                            ),
                            const SizedBox(height: 11),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [5, 10, 15, 20, 25].map((value) {
                                final selected = tipPercent == value.toDouble();
                                return ChoiceChip(
                                  label: Text('$value%'),
                                  selected: selected,
                                  selectedColor: purple,
                                  backgroundColor: lavender,
                                  labelStyle: TextStyle(
                                    color: selected ? Colors.white : darkPurple,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  onSelected: (_) {
                                    setState(() {
                                      tipPercent = value.toDouble();
                                    });
                                  },
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('03', 'Share the happiness', '👯'),
                      const SizedBox(height: 13),

                      // People counter
                      _glassCard(
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(13),
                              decoration: BoxDecoration(
                                color: lavender,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Text(
                                '👥',
                                style: TextStyle(fontSize: 27),
                              ),
                            ),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'People',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: ink,
                                    ),
                                  ),
                                  Text(
                                    '$people ${people == 1 ? 'person' : 'people'} sharing',
                                    style: const TextStyle(
                                      color: Colors.black45,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _counterButton(Icons.remove, () {
                              setState(() {
                                if (people > 1) people--;
                              });
                            }),
                            SizedBox(
                              width: 35,
                              child: Text(
                                '$people',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 21,
                                  color: purple,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            _counterButton(Icons.add, () {
                              setState(() {
                                people++;
                              });
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('04', 'Your bill breakdown', '💰'),
                      const SizedBox(height: 13),

                      // Summary card
                      _glassCard(
                        child: Column(
                          children: [
                            _resultRow('🍽️  Original bill', money(bill)),
                            const SizedBox(height: 18),
                            _resultRow('💜  Tip amount', money(tip)),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 17),
                              child: Divider(color: Color(0xFFEDE8F7)),
                            ),
                            _resultRow('Total bill', money(total), bold: true),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                '$people ${people == 1 ? 'person' : 'people'} sharing',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Highlighted final result
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF49318A), Color(0xFF8563D9)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(25),
                          boxShadow: [
                            BoxShadow(
                              color: purple.withOpacity(0.25),
                              blurRadius: 22,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text('🎉', style: TextStyle(fontSize: 36)),
                            const SizedBox(height: 10),
                            const Text(
                              'EVERYONE PAYS',
                              style: TextStyle(
                                color: Colors.white70,
                                letterSpacing: 2,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                money(perPerson),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 38,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                '✨  ${money(perPerson)} per person',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Footer
                      const Center(
                        child: Column(
                          children: [
                            Text(
                              'Made with 💜 for happy moments',
                              style: TextStyle(
                                color: darkPurple,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'SPLIT • SHARE • SMILE',
                              style: TextStyle(
                                color: Colors.black38,
                                letterSpacing: 2,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Decorative background bubble
  Widget _bubble(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.55),
        shape: BoxShape.circle,
      ),
    );
  }

  // Section heading
  Widget _sectionTitle(String number, String title, String emoji) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: purple,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: darkPurple,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Text(emoji, style: const TextStyle(fontSize: 21)),
      ],
    );
  }

  // White glass-style card
  Widget _glassCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.88),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: purple.withOpacity(0.07),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
  }

  // Plus and minus buttons
  Widget _counterButton(IconData icon, VoidCallback action) {
    return Material(
      color: lavender,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: action,
        child: SizedBox(
          width: 37,
          height: 37,
          child: Icon(icon, size: 19, color: purple),
        ),
      ),
    );
  }

  // Summary row
  Widget _resultRow(String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: bold ? darkPurple : Colors.black54,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            color: darkPurple,
            fontWeight: FontWeight.bold,
            fontSize: bold ? 18 : 15,
          ),
        ),
      ],
    );
  }
}

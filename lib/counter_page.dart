
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    HapticFeedback.lightImpact();
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    if (_counter > 0) {
      HapticFeedback.lightImpact();
      setState(() {
        _counter--;
      });
    }
  }

  void _resetCounter() {
    HapticFeedback.mediumImpact();
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080D19),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'TN COUNTER',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Icon(
              Icons.circle,
              color: const Color(0xFF22D3EE),
              size: 10,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = constraints.maxHeight;

            final circleSize = (width * 0.68)
                .clamp(180.0, 290.0)
                .toDouble();

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: height,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width < 350 ? 18 : 26,
                    vertical: 20,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),

                        // Header
                        Column(
                          children: [
                            Text(
                              'YOUR PERSONAL COUNTER',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.45),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2.2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'Keep counting.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 27,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.8,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Every tap takes you one step further.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.5),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 35),

                        // Counter Circle
                        GestureDetector(
                          onTap: _incrementCounter,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOut,
                            width: circleSize,
                            height: circleSize,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const RadialGradient(
                                colors: [
                                  Color(0xFF1C3150),
                                  Color(0xFF101D32),
                                  Color(0xFF0B1425),
                                ],
                              ),
                              border: Border.all(
                                color: const Color(0xFF22D3EE)
                                    .withValues(alpha: 0.65),
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF06B6D4)
                                      .withValues(alpha: 0.16),
                                  blurRadius: 45,
                                  spreadRadius: 8,
                                ),
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 25,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'TOTAL COUNT',
                                  style: TextStyle(
                                    color: const Color(0xFF67E8F9)
                                        .withValues(alpha: 0.8),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2.5,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 250,
                                      ),
                                      transitionBuilder: (child, animation) {
                                        return ScaleTransition(
                                          scale: animation,
                                          child: FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          ),
                                        );
                                      },
                                      child: Text(
                                        '$_counter',
                                        key: ValueKey<int>(_counter),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 85,
                                          fontWeight: FontWeight.w900,
                                          height: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.touch_app_rounded,
                                      color: Color(0xFF22D3EE),
                                      size: 15,
                                    ),
                                    const SizedBox(width: 7),
                                    Text(
                                      'TAP TO INCREASE',
                                      style: TextStyle(
                                        color: Colors.white.withValues(
                                          alpha: 0.65,
                                        ),
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.8,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 35),

                        // Counter Information
                        // Container(
                        //   width: double.infinity,
                        //   padding: const EdgeInsets.symmetric(
                        //     horizontal: 20,
                        //     vertical: 17,
                        //   ),
                        //   decoration: BoxDecoration(
                        //     color: const Color(0xFF141F32),
                        //     borderRadius: BorderRadius.circular(18),
                        //     border: Border.all(
                        //       color: Colors.white.withValues(alpha: 0.07),
                        //     ),
                        //   ),
                        //   child: Row(
                        //     children: [
                        //       Container(
                        //         width: 42,
                        //         height: 42,
                        //         decoration: BoxDecoration(
                        //           color: const Color(0xFF22D3EE)
                        //               .withValues(alpha: 0.12),
                        //           borderRadius: BorderRadius.circular(12),
                        //         ),
                        //         child: const Icon(
                        //           Icons.analytics_rounded,
                        //           color: Color(0xFF22D3EE),
                        //           size: 22,
                        //         ),
                        //       ),
                        //       const SizedBox(width: 14),
                        //       Expanded(
                        //         child: Column(
                        //           crossAxisAlignment: CrossAxisAlignment.start,
                        //           children: [
                        //             Text(
                        //               'Current progress',
                        //               style: TextStyle(
                        //                 color: Colors.white.withValues(
                        //                   alpha: 0.5,
                        //                 ),
                        //                 fontSize: 11,
                        //               ),
                        //             ),
                        //             const SizedBox(height: 5),
                        //             Text(
                        //               '$_counter ${_counter == 1 ? 'Count' : 'Counts'}',
                        //               style: const TextStyle(
                        //                 color: Colors.white,
                        //                 fontWeight: FontWeight.w800,
                        //                 fontSize: 16,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       const Icon(
                        //         Icons.trending_up_rounded,
                        //         color: Color(0xFF22D3EE),
                        //         size: 24,
                        //       ),
                        //     ],
                        //   ),
                        // ),

                        const SizedBox(height: 30),

                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: _buildActionButton(
                                label: 'Decrease',
                                icon: Icons.remove_rounded,
                                backgroundColor: const Color(0xFF1C2A40),
                                foregroundColor: Colors.white,
                                onTap: _decrementCounter,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _buildActionButton(
                                label: 'Reset',
                                icon: Icons.refresh_rounded,
                                backgroundColor: const Color(0xFF3A202C),
                                foregroundColor: const Color(0xFFFF7185),
                                onTap: _resetCounter,
                              ),
                            ),
                          ],
                        ),


                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color backgroundColor,
    required Color foregroundColor,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: foregroundColor,
        size: 19,
      ),
      label: Text(
        label,
        style: TextStyle(
          color: foregroundColor,
          fontWeight: FontWeight.w700,
          fontSize: 13,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 17,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side: BorderSide(
            color: foregroundColor.withValues(alpha: 0.12),
          ),
        ),
      ),
    );
  }
}

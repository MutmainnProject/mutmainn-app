import 'package:flutter/material.dart';
import '../common/colorStyle.dart';

class DriverRoutesPage extends StatefulWidget {
  const DriverRoutesPage({super.key});

  @override
  State<DriverRoutesPage> createState() => _DriverRoutesPageState();
}

class _DriverRoutesPageState extends State<DriverRoutesPage> {
  int _activeIndex = 0;

  final List<RouteStop> _stops = [
    RouteStop("Student 1 - ABDULAZIZ"),
    RouteStop("Student 2 - SARA"),
    RouteStop("Student 3 - AHMED"),
    RouteStop("Student 4 - LAMA"),
    RouteStop("Student 5 - NOUR"),
  ];

  void _markArrived(int index) {
    if (_stops[index].delivered) return;

    setState(() {
      _stops[index].delivered = true;

      // next active
      final next = _stops.indexWhere((s) => !s.delivered);
      if (next != -1) _activeIndex = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool allDone = _stops.every((s) => s.delivered);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: AppColors.mainGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// ✅ Logo
                Row(
                  children: [
                    const Spacer(),
                    Image.asset(
                      'assets/images/logo.png',
                      width: 70,
                      height: 70,
                      errorBuilder: (c, e, s) =>
                          const Icon(Icons.bus_alert, size: 70),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// ✅ Title
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Today's Route",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color(0xFF5B6CFF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// ✅ Main Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFBDE7FF).withOpacity(0.7),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      if (allDone)
                        const Text(
                          "All students delivered ✅",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        )
                      else
                        Text(
                          "Next: ${_stops[_activeIndex].name}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                      const SizedBox(height: 15),

                      /// ✅ Stops list
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _stops.length,
                        itemBuilder: (context, i) {
                          final stop = _stops[i];
                          final isActive =
                              !stop.delivered && i == _activeIndex;

                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(
                                  isActive ? 0.85 : 0.6),
                              borderRadius: BorderRadius.circular(18),
                              border: isActive
                                  ? Border.all(
                                      color: const Color(0xFF5B6CFF),
                                      width: 2,
                                    )
                                  : null,
                            ),
                            child: Row(
                              children: [
                                /// Stop number
                                SizedBox(
                                  width: 60,
                                  child: Text(
                                    "Stop ${i + 1}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),

                                /// Name
                                Expanded(
                                  child: Text(
                                    stop.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      decoration: stop.delivered
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                ),

                                /// Right side
                                Column(
                                  children: [
                                    const Text(
                                      "Destination",
                                      style: TextStyle(
                                        decoration:
                                            TextDecoration.underline,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    GestureDetector(
                                      onTap: isActive
                                          ? () => _markArrived(i)
                                          : null,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: isActive
                                              ? const Color(0xFF5B6CFF)
                                                  .withOpacity(0.2)
                                              : Colors.grey.shade300,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          stop.delivered
                                              ? "Done"
                                              : isActive
                                                  ? "Arrived"
                                                  : "Locked",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RouteStop {
  final String name;
  bool delivered;

  RouteStop(this.name, {this.delivered = false});
}
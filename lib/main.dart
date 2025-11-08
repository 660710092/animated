import 'package:flutter/material.dart';

void main() => runApp(const TrafficLightApp());

class TrafficLightApp extends StatelessWidget {
  const TrafficLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TrafficLightScreen(),
    );
  }
}

enum Light { red, yellow, green }

class TrafficLightScreen extends StatefulWidget {
  const TrafficLightScreen({super.key});

  @override
  State<TrafficLightScreen> createState() => _TrafficLightScreenState();
}

class _TrafficLightScreenState extends State<TrafficLightScreen> {
  Light _current = Light.red;

  double _opacityFor(Light lamp) => (_current == lamp) ? 1.0 : 0.3;

  void _next() {
    setState(() {
      switch (_current) {
        case Light.red:
          _current = Light.yellow;
          break;
        case Light.yellow:
          _current = Light.green;
          break;
        case Light.green:
          _current = Light.red;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const d = Duration(milliseconds: 400);

    Widget bulb(Color color, double opacity) => AnimatedOpacity(
      duration: d,
      opacity: opacity,
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Traffic Light Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: Column(
                children: [
                  bulb(Colors.red, _opacityFor(Light.red)),
                  const SizedBox(height: 18),
                  bulb(Colors.yellow, _opacityFor(Light.yellow)),
                  const SizedBox(height: 18),
                  bulb(Colors.green, _opacityFor(Light.green)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _next, child: const Text('เปลี่ยนไฟ')),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.shafi;
    final t = PrayerTimes.today(Coordinates(32.8872, 13.1913), params);
    final list = {
      'الفجر': t.fajr,
      'الشروق': t.sunrise,
      'الظهر': t.dhuhr,
      'العصر': t.asr,
      'المغرب': t.maghrib,
      'العشاء': t.isha,
    };
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(title: const Text('مواقيت طرابلس')),
          body: ListView(
            children: [
              for (final e in list.entries)
                ListTile(
                  title: Text(e.key),
                  trailing: Text(
                    '${e.value.hour.toString().padLeft(2, '0')}:${e.value.minute.toString().padLeft(2, '0')}',
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

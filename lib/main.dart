import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BorderRadiusProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'lab 11'),
    );
  }
}
class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BorderRadiusProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Color.fromRGBO(provider.red.toInt(), provider.green.toInt(), provider.blue.toInt(), 1),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(provider.rightTop),
                ),
              ),
            ),


            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildSlider(
                  label: provider.red,
                  value: provider.red,
                  onChanged: provider.sred,
                ),
                buildSlider(
                    label: provider.green,
                    value: provider.green,
                    onChanged: provider.sgreen
                ),
                buildSlider(
                  label: provider.blue,
                  value: provider.blue,
                  onChanged: provider.sblue,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget buildSlider({
    required double label,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      children: [
        Text(label.round().toString()),
        Slider(
          value: value,
          min: 0,
          max: 255,
          divisions: 255,
          label: label.round().toString(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

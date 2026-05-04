import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const BMI());
  }
}

class BMI extends StatefulWidget {
  const BMI({super.key});

  @override
  State<BMI> createState() => _BMIState();
}

class _BMIState extends State<BMI> {
  TextEditingController ageController = TextEditingController();
  TextEditingController feetController = TextEditingController();
  TextEditingController inchController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  late double bmi = 16;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('BMI Calculator'),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20,),
              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly,],
                decoration: InputDecoration(hintText: 'Enter your age',
                  labelText: 'Age\n',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),
                  prefixIcon: Icon(Icons.cake, color: Colors.black,),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.blue)
                  ),
                ),
              ),

              SizedBox(height: 25,),
              TextField(
                controller: feetController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(hintText: 'Enter your height in feet',
                  labelText: 'Height(Feet)\n',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),
                  prefixIcon: Icon(Icons.height, color: Colors.black,),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.blue)
                  ),
                ),
              ),

              SizedBox(height: 25,),
              TextField(
                controller: inchController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(hintText: 'Enter your height in inch',
                  labelText: 'Height(Inch)\n',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),
                  prefixIcon: Icon(Icons.height, color: Colors.black,),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.blue)
                  ),
                ),
              ),

              SizedBox(height: 25,),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(hintText: 'Enter your weight', labelText: 'Weight\n',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),
                  prefixIcon: Icon(Icons.monitor_weight, color: Colors.black,),
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.blue)
                  ),),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  bmiCalculation();
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text('Calculate', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),),
              ),
              SizedBox(height: 20),
              Text(bmi.toStringAsFixed(2), style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 20),
              SizedBox(
                height: 280,
                width: 300,
                child: SfRadialGauge(
                  title: GaugeTitle(
                    text: 'BMI Meter\n',
                    textStyle: const TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  axes: <RadialAxis>[
                    RadialAxis(
                      minimum: 16,
                      maximum: 41,
                      ranges: <GaugeRange>[
                        GaugeRange(
                          startValue: 16,
                          endValue: 18,
                          color: Colors.blue,
                        ),
                        GaugeRange(
                          startValue: 18,
                          endValue: 25,
                          color: Colors.green,
                        ),
                        GaugeRange(
                          startValue: 25,
                          endValue: 30,
                          color: Colors.yellow,
                        ),
                        GaugeRange(
                          startValue: 30,
                          endValue: 35,
                          color: Colors.orange,
                        ),
                        GaugeRange(
                          startValue: 35,
                          endValue: 41,
                          color: Colors.red,
                        ),
                      ],
                      pointers: <GaugePointer>[NeedlePointer(value: bmi)],
                      annotations: <GaugeAnnotation>[
                        GaugeAnnotation(
                          widget: Column(
                            children: [
                              SizedBox(height: 100),
                              Container(
                                child: Text(
                                  bmi.toStringAsFixed(2),
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                child: Text(
                                  bmi < 18
                                      ? 'Underweight'
                                      : bmi < 25
                                      ? 'Normal'
                                      : bmi < 30
                                      ? 'Overweight'
                                      : bmi < 35
                                      ? 'Obese'
                                      : 'Extremely Obese',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          angle: 90,
                          positionFactor: 0.5,
                        ),
                        GaugeAnnotation(
                          widget: Text('Underweight', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          angle: 155,
                          positionFactor: 1.4,
                        ),
                        GaugeAnnotation(
                          widget: Text('Normal', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          angle: 195,
                          positionFactor: 1.3,
                        ),
                        GaugeAnnotation(
                          widget: Text('Overweight', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          angle: 265,
                          positionFactor: 1.15,
                        ),
                        GaugeAnnotation(
                          widget: Text('Obese', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          angle: 325,
                          positionFactor: 1.25,
                        ),
                        GaugeAnnotation(
                          widget: Text('Extremely \n Obese', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                          angle: 10,
                          positionFactor: 1.4,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bmiCalculation() {
    double ft = double.tryParse(feetController.text) ?? 0;
    double inch = double.tryParse(inchController.text) ?? 0;
    double weight = double.tryParse(weightController.text) ?? 0;

    double height = ((ft * 12) + inch) * 0.0254; //height in meter
    bmi = weight / (height * height);
    setState(() {});
  }
}

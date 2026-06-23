import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const BarChartPage(),
    );
  }
}

class BarChartPage extends StatelessWidget {
  const BarChartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF23282E),
      appBar: AppBar(title: const Text('高性能柱状图')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ///功率
              Text("电量", style: TextStyle(color: Colors.white)),
              HighPerformanceBarChart(),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class HighPerformanceBarChart extends StatefulWidget {
  const HighPerformanceBarChart({super.key});

  @override
  State<HighPerformanceBarChart> createState() =>
      _HighPerformanceBarChartState();
}

class _HighPerformanceBarChartState extends State<HighPerformanceBarChart> {
  late List<ChartData> _chartData;

  @override
  void initState() {
    super.initState();
    _chartData = _loadChartData();
  }

  List<ChartData> _loadChartData() {
    final rawData = [
      {'dateTime': '2026-03-01', 'summaryValue': 246.61, 'ele': 100,'ele2':100},
      {'dateTime': '2026-03-02', 'summaryValue': 90.66, 'ele': 100,'ele2':100},
      {'dateTime': '2026-03-03', 'summaryValue': 310.4, 'ele': 100,'ele2':100},
      {'dateTime': '2026-03-04', 'summaryValue': -90.66, 'ele': -50,'ele2':100},
      {'dateTime': '2026-03-05', 'summaryValue': -30.4, 'ele': 75,'ele2':100},
    ];

    return rawData.map((item) {
      return ChartData(
        item['dateTime'].toString(),
        double.tryParse(item['summaryValue'].toString()) ?? 0,
        double.tryParse(item['ele'].toString()) ?? 0,
        double.tryParse(item['ele2'].toString()) ?? 0,
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.maxFinite,
      child: SfCartesianChart(
        plotAreaBorderWidth: 0,
        legend: Legend(
            isVisible: true,
            textStyle:TextStyle(color: Colors.white,fontSize: 10),
            position : LegendPosition.bottom,
            itemPadding:10
        ),
        margin: const EdgeInsets.all(5),
        zoomPanBehavior: ZoomPanBehavior(
          enablePinching: true,
          enablePanning: true,
          enableDoubleTapZooming: false,
          zoomMode: ZoomMode.x,
          enableSelectionZooming: true,
        ),
        tooltipBehavior: TooltipBehavior(
          enable: true,
          activationMode: ActivationMode.singleTap,
          textStyle: TextStyle(fontSize: 8),
          //format: 'point.x\npoint.y',
          builder:
              (
                dynamic data,
                dynamic point,
                dynamic series,
                int pointIndex,
                int seriesIndex,
              ) {
                String x = _chartData[pointIndex].x;
                double y = _chartData[pointIndex].y;
                double ele = _chartData[pointIndex].ele;
                double ele2 = _chartData[pointIndex].ele2;
                /*String value1 = NumberFormat(
                  '0.00',
                ).format((y * 100).truncateToDouble() / 100);
                String value2 = NumberFormat(
                  '0.00',
                ).format((ele * 100).truncateToDouble() / 100);
                String value3 = NumberFormat(
                  '0.00',
                ).format((ele2 * 100).truncateToDouble() / 100);*/
                return Container(
                  margin: EdgeInsetsDirectional.all(5),
                  child: Text.rich(
                    TextSpan(
                      text: x,
                      style: TextStyle(color: Colors.white, fontSize: 8),
                      children: [
                        TextSpan(text: "\n"),
                        if(seriesIndex == 0)
                        TextSpan(
                          text: "$y KWh",
                          style: TextStyle(
                            color: Color(0xFF39FFEF),
                            fontSize: 10,
                          ),
                        ),
                        if(seriesIndex == 1)
                          TextSpan(
                            text: "$ele KWh",
                            style: TextStyle(
                              color: Color(0xFFFFC08C),
                              fontSize: 10,
                            ),
                          ),
                        if(seriesIndex == 2)
                          TextSpan(
                            text: "$ele2 KWh",
                            style: TextStyle(
                              color: Color(0xFF42A5F5),
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
        ),
        primaryXAxis: DateTimeAxis(
          dateFormat: DateFormat('yyyy-MM-dd'),
          labelRotation: 0,
          labelStyle: const TextStyle(fontSize: 8, color: Color(0xA8FFFFFF)),
          autoScrollingMode: AutoScrollingMode.start,
          intervalType: DateTimeIntervalType.days,
          enableAutoIntervalOnZooming: true,
          majorGridLines: MajorGridLines(width: 0, color: Colors.transparent),
        ),
        primaryYAxis: NumericAxis(
          numberFormat: NumberFormat.compact(),
          majorGridLines: MajorGridLines(
            color: Color(0xA8FFFFFF),
            dashArray: <double>[7, 7],
            width: 0.5,
          ),
          labelStyle: TextStyle(color: Color(0xA8FFFFFF), fontSize: 9),
        ),
        series: <CartesianSeries<ChartData, DateTime>>[
          ColumnSeries<ChartData, DateTime>(
            name:"充电",
            dataSource: _chartData,
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius:  BorderRadius.circular(4),
            color: Color(0xFF39FFEF),

          ),

          ColumnSeries<ChartData, DateTime>(
            name:"放电",
            dataSource: _chartData,
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.ele,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius:  BorderRadius.circular(4),
            color: Color(0xFFFFC08C),
          ),

        ColumnSeries<ChartData, DateTime>(
          name:"发电",
          dataSource: _chartData,
          xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
          yValueMapper: (ChartData data, _) => data.ele2,
          width: 0.4,
          spacing: 0.1,
          dataLabelSettings: const DataLabelSettings(isVisible: false),
          animationDuration: 0,
          enableTooltip: true,
          borderRadius:  BorderRadius.circular(4),
          color: Color(0xFF42A5F5),
        ),

          /*ColumnSeries<ChartData, DateTime>(
            name:"",
            dataSource: _chartData.where((d) => d.y >= 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFEDB65), Color(0xFFFFA600)],
            ),
          ),
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.ele >= 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.ele,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
            ),
          ),
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.y < 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.y,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(4),
            ),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFA600), Color(0xFFFEDB65)],
            ),
          ),
          ColumnSeries<ChartData, DateTime>(
            name: "",
            dataSource: _chartData.where((d) => d.ele < 0).toList(),
            xValueMapper: (ChartData data, _) => DateTime.parse(data.x),
            yValueMapper: (ChartData data, _) => data.ele,
            width: 0.4,
            spacing: 0.1,
            dataLabelSettings: const DataLabelSettings(isVisible: false),
            animationDuration: 0,
            enableTooltip: true,
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(4)),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2E7D32),Color(0xFF4CAF50)],
            ),
          ),*/
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y, this.ele,this.ele2);
  final String x;
  final double y;
  final double ele;
  final double ele2;
}

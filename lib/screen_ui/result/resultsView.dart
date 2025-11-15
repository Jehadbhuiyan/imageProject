import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../widgets/appbar_widget.dart';

class Resultsview extends StatefulWidget {
  const Resultsview({super.key});

  @override
  State<Resultsview> createState() => _ResultsviewState();
}

class _ResultsviewState extends State<Resultsview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: 'results',),
      body: SfPdfViewer.asset('assets/image/result.pdf'),
    );
  }
}

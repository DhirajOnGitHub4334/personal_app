import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../Constant/assets_img_const.dart';

class TermAndConditionScreen extends StatefulWidget {
  const TermAndConditionScreen({super.key});

  @override
  State<TermAndConditionScreen> createState() => _TermAndConditionScreenState();
}

class _TermAndConditionScreenState extends State<TermAndConditionScreen> {
  late PdfControllerPinch _pdfController;
  @override
  void initState() {
    super.initState();
    _pdfController = PdfControllerPinch(
      document: PdfDocument.openAsset(AssetsImageConstant.samplePdf),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PdfViewPinch(
        controller: _pdfController,
      ),
    );
  }
}

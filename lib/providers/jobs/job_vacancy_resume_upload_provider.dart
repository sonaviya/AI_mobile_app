import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';

final pdfProvider = StateNotifierProvider<PdfNotifier, PdfState>((ref) {
  return PdfNotifier();
});

class PdfState {
  final File? selectedPdf;
  final File? selectedPdfMotivational;
  final double? pdfSizeInMB;
  final double? pdfSizeInMBMotivational;

  PdfState(
      {this.selectedPdf,
        this.pdfSizeInMB,
        this.pdfSizeInMBMotivational,
        this.selectedPdfMotivational});
}

class PdfNotifier extends StateNotifier<PdfState> {
  PdfNotifier() : super(PdfState());

  Future<void> pickAndUploadPdf() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      File file = File(result.files.single.path!);
      double fileSizeInMB = file.lengthSync() / (1024 * 1024);
      if (fileSizeInMB > 10) {
        Fluttertoast.showToast(
            msg:
            "File size exceeds the 10MB limit. Please upload a smaller file.");
      } else {
        state = PdfState(
          selectedPdf: file,
          pdfSizeInMB: fileSizeInMB,
          selectedPdfMotivational: state.selectedPdfMotivational,
          // ✅ Keep old Motivation Letter
          pdfSizeInMBMotivational: state.pdfSizeInMBMotivational,
        );
        await uploadPdf(file);
      }
    }
  }

  Future<void> pickAndUploadPdfMotivational() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (result != null) {
      File file = File(result.files.single.path!);
      double fileSizeInMB = file.lengthSync() / (1024 * 1024);
      if (fileSizeInMB > 10) {
        Fluttertoast.showToast(
            msg:
            "File size exceeds the 10MB limit. Please upload a smaller file.");
      } else {
        state = PdfState(
          selectedPdfMotivational: file, // ✅ Update only Motivation Letter
          pdfSizeInMBMotivational: fileSizeInMB,
          selectedPdf: state.selectedPdf, // ✅ Keep old Resume
          pdfSizeInMB: state.pdfSizeInMB,
        );
        await uploadPdf(file);
      }
    }
  }

  Future<void> uploadPdf(File file) async {
    await Future.delayed(const Duration(seconds: 2));
    Fluttertoast.showToast(msg: "PDF uploaded successfully!");
  }

  void removePdf() {
    state = PdfState(selectedPdf: null, pdfSizeInMB: null);
  }
}
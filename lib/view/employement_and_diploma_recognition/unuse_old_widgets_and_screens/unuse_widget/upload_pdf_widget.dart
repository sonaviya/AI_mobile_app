// import 'dart:io';
//
// import 'package:file_picker/file_picker.dart';
// import 'package:fluttertoast/fluttertoast.dart';
//
// class FileUtils {
//   static Future<File?> pickAndUploadPdf(Function(File) onFilePicked) async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['pdf'],
//     );
//
//     if (result != null) {
//       File file = File(result.files.single.path!);
//       double fileSizeInMB = file.lengthSync() / (1024 * 1024);
//
//       if (fileSizeInMB > 10) {
//         Fluttertoast.showToast(
//           msg: "File size exceeds the 10MB limit. Please upload a smaller file.",
//         );
//         return null;
//       } else {
//         onFilePicked(file);
//         return file;
//       }
//     }
//     return null;
//   }
// }

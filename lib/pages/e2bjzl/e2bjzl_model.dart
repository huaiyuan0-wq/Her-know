import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'e2bjzl_widget.dart' show E2bjzlWidget;
import 'package:flutter/material.dart';

class E2bjzlModel extends FlutterFlowModel<E2bjzlWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataB4r = false;
  FFUploadedFile uploadedLocalFile_uploadDataB4r =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataB4r = '';

  bool isDataUploading_uploadDataW4d = false;
  FFUploadedFile uploadedLocalFile_uploadDataW4d =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();
  }
}

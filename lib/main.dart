import 'package:flutter/foundation.dart';
import 'package:load_api/core/app.dart';
import 'package:load_api/core/bootstrap.dart';

void main() {
  BindingBase.debugZoneErrorsAreFatal = true;
  bootstrap(() async {
    return const App();
  });
}

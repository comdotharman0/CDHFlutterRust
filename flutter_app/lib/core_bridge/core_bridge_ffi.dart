import 'dart:ffi';
import 'dart:io';

final DynamicLibrary _library = _openCoreLibrary();

final int Function(int, int) _nativeAdd = _library
    .lookupFunction<Int32 Function(Int32, Int32), int Function(int, int)>(
      'cdh_core_add',
    );

int coreAdd(int left, int right) => _nativeAdd(left, right);

DynamicLibrary _openCoreLibrary() {
  if (Platform.isIOS) {
    return DynamicLibrary.process();
  }
  if (Platform.isAndroid) {
    return DynamicLibrary.open('libcdh_core_ffi.so');
  }
  if (Platform.isLinux) {
    return DynamicLibrary.open(
      '${File(Platform.resolvedExecutable).parent.path}/libcdh_core_ffi.so',
    );
  }
  if (Platform.isMacOS) {
    return DynamicLibrary.open(
      '${File(Platform.resolvedExecutable).parent.path}/libcdh_core_ffi.dylib',
    );
  }
  if (Platform.isWindows) {
    return DynamicLibrary.open(
      '${File(Platform.resolvedExecutable).parent.path}\\cdh_core_ffi.dll',
    );
  }
  throw UnsupportedError('The Rust core is not available on this platform.');
}

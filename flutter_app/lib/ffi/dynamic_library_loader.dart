import 'dart:ffi';
import 'dart:io';
import 'package:path/path.dart' as path;

/// Responsible for detecting the current operating system and loading the
/// compiled native library from the appropriate build directory.
class DynamicLibraryLoader {
  /// Loads the calculator shared dynamic library based on host platform.
  /// 
  /// Throws [UnsupportedError] if the current platform is not supported.
  /// Throws [ArgumentError] if the dynamic library file does not exist.
  static DynamicLibrary load() {
    final String libraryPath = _resolveLibraryPath();
    final File libFile = File(libraryPath);
    
    if (!libFile.existsSync()) {
      throw ArgumentError(
        'Native library not found at: ${libFile.absolute.path}\n'
        'Please build the native library first using: bash native/scripts/build_native.sh',
      );
    }

    return DynamicLibrary.open(libFile.absolute.path);
  }

  static String _resolveLibraryPath() {
    // Search parent directories starting from current working directory for native/build
    Directory searchDir = Directory.current;
    while (true) {
      final nativeBuildDir = Directory(path.join(searchDir.path, 'native', 'build'));
      if (nativeBuildDir.existsSync()) {
        final String osSubdir;
        final String libName;

        if (Platform.isMacOS) {
          osSubdir = 'macos';
          libName = 'libcalculator.dylib';
        } else if (Platform.isLinux) {
          osSubdir = 'linux';
          libName = 'libcalculator.so';
        } else if (Platform.isWindows) {
          osSubdir = 'windows';
          libName = 'calculator.dll';
        } else {
          throw UnsupportedError('Unsupported operating system: ${Platform.operatingSystem}');
        }

        return path.join(nativeBuildDir.path, osSubdir, libName);
      }

      final parentDir = searchDir.parent;
      if (parentDir.path == searchDir.path) {
        break;
      }
      searchDir = parentDir;
    }

    // Fallback to relative path from current directory
    final String baseNativeDir = path.join(Directory.current.path, 'native', 'build');
    if (Platform.isMacOS) {
      return path.join(baseNativeDir, 'macos', 'libcalculator.dylib');
    } else if (Platform.isLinux) {
      return path.join(baseNativeDir, 'linux', 'libcalculator.so');
    } else if (Platform.isWindows) {
      return path.join(baseNativeDir, 'windows', 'calculator.dll');
    } else {
      throw UnsupportedError('Unsupported operating system: ${Platform.operatingSystem}');
    }
  }

}

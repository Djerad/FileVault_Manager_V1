import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Image Downloader',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ImageDownloadScreen(),
    );
  }
}

class FileStorage {
  static Future<String> getExternalDocumentPath() async {
    // Request storage permission
    PermissionStatus status = await Permission.storage.request();
    
    // For Android 13+, also request photo permission
    if (Platform.isAndroid) {
      await Permission.photos.request();
      await Permission.manageExternalStorage.request();
    }

    if (!status.isGranted) {
      print("Storage permission not granted");
    }

    Directory directory = Directory("");
    if (Platform.isAndroid) {
      // Direct path to actual Downloads folder
      directory = Directory("/storage/emulated/0/Download");
    } else {
      directory = await getApplicationDocumentsDirectory();
    }

    final exPath = directory.path;
    print("Saved Path: $exPath");
    await Directory(exPath).create(recursive: true);
    return exPath;
  }

  static Future<String> get _localPath async {
    final String directory = await getExternalDocumentPath();
    return directory;
  }

  static Future<File> saveFile(List<int> bytes, String fileName) async {
    final path = await _localPath;
    File file = File('$path/$fileName');
    print("Saving file to: $path/$fileName");
    return file.writeAsBytes(bytes);
  }

  static Future<File> saveImage(File imageFile, String fileName) async {
    final path = await _localPath;
    File file = File('$path/$fileName');
    print("Copying image to: $path/$fileName");
    return imageFile.copy(file.path);
  }
}

class ImageDownloadScreen extends StatefulWidget {
  const ImageDownloadScreen({Key? key}) : super(key: key);

  @override
  State<ImageDownloadScreen> createState() => _ImageDownloadScreenState();
}

class _ImageDownloadScreenState extends State<ImageDownloadScreen> {
  final ImagePicker _picker = ImagePicker();
  bool isDownloading = false;
  String? downloadStatus;

  Future<void> pickAndDownloadImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        setState(() {
          isDownloading = true;
          downloadStatus = 'Saving image...';
        });

        final fileName = 'image_${DateTime.now().millisecondsSinceEpoch}.jpg';
        await FileStorage.saveImage(File(image.path), fileName);

        setState(() {
          isDownloading = false;
          downloadStatus = 'Saved: $fileName';
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image saved successfully: $fileName')),
        );
      }
    } catch (e) {
      setState(() {
        isDownloading = false;
        downloadStatus = 'Error: $e';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> downloadImageFromUrl(String imageUrl) async {
    setState(() {
      isDownloading = true;
      downloadStatus = 'Downloading...';
    });

    try {
      final response = await http.get(Uri.parse(imageUrl)).timeout(
        const Duration(seconds: 10),
        onTimeout: () => throw Exception('Download timeout'),
      );

      if (response.statusCode == 200) {
        final fileName = 'download_${DateTime.now().millisecondsSinceEpoch}.jpg';
        await FileStorage.saveFile(response.bodyBytes, fileName);

        setState(() {
          isDownloading = false;
          downloadStatus = 'Downloaded: $fileName';
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Image downloaded: $fileName')),
        );
      } else {
        throw Exception('Failed to download: ${response.statusCode}');
      }
    } catch (e) {
      setState(() {
        isDownloading = false;
        downloadStatus = 'Error: $e';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Download failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Downloader'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.image, size: 80, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                'Download Images',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: isDownloading ? null : pickAndDownloadImage,
                icon: const Icon(Icons.photo_library),
                label: const Text('Pick from Gallery'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 15),
                  backgroundColor: Colors.blue,
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: isDownloading
                    ? null
                    : () => downloadImageFromUrl(
                        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300'),
                icon: const Icon(Icons.download),
                label: const Text('Download Sample Image'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30, vertical: 15),
                  backgroundColor: Colors.green,
                  
                ),
              ),
              const SizedBox(height: 30),
              if (isDownloading)
                const CircularProgressIndicator()
              else if (downloadStatus != null)
                Text(
                  downloadStatus!,
                  style: const TextStyle(fontSize: 16, color: Colors.green),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
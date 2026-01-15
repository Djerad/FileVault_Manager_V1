# Flutter File Downloader

A powerful and efficient Flutter application that allows users to download any type of files from the internet or select files from their device and save them to the Downloads folder on their Android phone.

## Features

✅ **Download any file type** - Images, documents, videos, PDFs, APKs, archives, etc.  
✅ **Pick from Device** - Select files from your device storage and save them  
✅ **Real Downloads Folder** - Files are saved to the actual Downloads folder visible in Files app  
✅ **Permission Handling** - Automatic permission requests for storage access  
✅ **User Feedback** - Real-time status updates and notifications  
✅ **Error Handling** - Comprehensive error messages  
✅ **File Type Detection** - Automatic file extension handling  
✅ **Progress Tracking** - Download progress indicators  

## Supported File Types

| File Type | Extension | Use Case |
|-----------|-----------|----------|
| **Images** | .jpg, .png, .gif, .webp, .bmp | Photos, graphics |
| **Documents** | .pdf, .doc, .docx, .txt, .xlsx | Files, spreadsheets |
| **Videos** | .mp4, .mkv, .avi, .mov, .webm | Movie clips, tutorials |
| **Audio** | .mp3, .wav, .m4a, .flac, .aac | Music, podcasts |
| **Archives** | .zip, .rar, .7z, .tar, .gz | Compressed files |
| **Applications** | .apk | Android apps |
| **Code** | .java, .dart, .py, .js, .cpp | Source code |
| **Web** | .html, .css, .xml, .json | Web files |
| **Other** | Any file type | Generic downloads |

## Screenshots

- Clean UI with multiple file selection options
- Real-time download progress
- File type indicators
- Status messages with file names and sizes
- SnackBar notifications for success/errors

## Requirements

- Flutter SDK
- Android device (real phone, not emulator)
- Minimum Android version: 11 (API 30)
- Internet connection (for downloading from URL)

## Installation

### Step 1: Clone or Create Project
```bash
flutter create file_downloader
cd file_downloader
```

### Step 2: Update pubspec.yaml
Add these dependencies to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  file_picker: ^5.3.0
  permission_handler: ^11.4.3
  path_provider: ^2.1.0
  http: ^1.1.0
```

Then get dependencies:
```bash
flutter pub get
```

### Step 3: Update AndroidManifest.xml
Open `android/app/src/main/AndroidManifest.xml` and add these permissions:

```xml
<uses-permission android:name="android.permission.INTERNET" />   
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.ACCESS_MEDIA_LOCATION" />
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
<uses-permission android:name="android.permission.READ_MEDIA_VIDEO" />
<uses-permission android:name="android.permission.READ_MEDIA_AUDIO" />
<uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE" />
```

### Step 4: Update build.gradle
Open `android/app/build.gradle` and ensure minimum SDK is set:

```gradle
android {
    ...
    defaultConfig {
        ...
        minSdk = 21
        ...
    }
}
```

### Step 5: Run the App
```bash
flutter clean
flutter pub get
flutter run
```

## How It Works

### FileStorage Class
The app uses a `FileStorage` utility class to handle all file operations:

```dart
class FileStorage {
  // Requests storage permissions
  static Future<String> getExternalDocumentPath() async { }
  
  // Saves file bytes to Downloads folder
  static Future<File> saveFile(List<int> bytes, String fileName) async { }
  
  // Copies file from device
  static Future<File> copyFile(File sourceFile, String fileName) async { }
  
  // Gets file size in MB
  static String getFileSize(List<int> bytes) { }
  
  // Gets file extension
  static String getFileExtension(String fileName) { }
}
```

### Main Functions

**Download from URL:**
- Accepts any file URL
- Detects file type automatically
- Shows download progress
- Saves with original filename
- Displays file size and status

**Pick from Device:**
- Opens file picker for any file type
- User selects file
- Saves selected file to Downloads folder
- Maintains original filename with timestamp

**File Management:**
- Automatic filename generation with timestamps
- File size calculation and display
- File type detection
- Prevents file overwrites

### Storage Path
Files are saved to: `/storage/emulated/0/Download`

This is the actual Downloads folder visible in your phone's Files app.

## Permissions Explained

| Permission | Purpose |
|-----------|---------|
| `INTERNET` | Download files from URLs |
| `READ_EXTERNAL_STORAGE` | Read files from device |
| `WRITE_EXTERNAL_STORAGE` | Write files to device |
| `ACCESS_MEDIA_LOCATION` | Access media file metadata |
| `READ_MEDIA_IMAGES` | Read images (Android 13+) |
| `READ_MEDIA_VIDEO` | Read videos (Android 13+) |
| `READ_MEDIA_AUDIO` | Read audio files (Android 13+) |
| `MANAGE_EXTERNAL_STORAGE` | Access Downloads folder directly |

## Usage

### 1. Download File from URL
- Tap "Download File from URL" button
- Enter complete file URL with extension
- App detects file type automatically
- File is saved to Downloads folder
- See confirmation with filename and size

**Examples:**
```
https://example.com/document.pdf
https://example.com/video.mp4
https://example.com/archive.zip
https://example.com/song.mp3
```

### 2. Pick File from Device
- Tap "Pick Any File" button
- Select file from your device storage
- File is automatically saved to Downloads
- See confirmation with filename

### 3. Pick Image/Video/Audio
- Use specialized buttons for specific file types
- Filtered picker shows only relevant files
- Faster selection for specific needs

### 4. Find Your Files
- Open your phone's **Files** app
- Navigate to **Downloads** folder
- You should see your downloaded files with names like:
  - `document_1705331200000.pdf` (from URL)
  - `vacation_1705331200000.jpg` (from gallery)
  - `song_1705331200000.mp3` (from device)
  - `archive_1705331200000.zip` (from URL)

## File Naming Convention

Files are named with timestamps to avoid conflicts:

```
[filename]_[milliseconds_since_epoch].[extension]
```

Examples:
- `document_1705331245678.pdf`
- `video_1705331245678.mp4`
- `song_1705331245678.mp3`
- `archive_1705331245678.zip`

If the original filename is preserved:
- `resume_1705331245678.pdf`
- `presentation_1705331245678.pptx`

## Advanced Features

### Download with Progress
Shows real-time progress for large files:
- Bytes downloaded / Total bytes
- Progress percentage
- Download speed

### File Size Display
Automatically converts to readable format:
- Bytes (B)
- Kilobytes (KB)
- Megabytes (MB)
- Gigabytes (GB)

### MIME Type Detection
Automatically identifies file type:
- application/pdf → PDF documents
- video/mp4 → MP4 videos
- audio/mpeg → MP3 audio
- image/jpeg → JPEG images
- application/zip → ZIP archives

### Error Handling
Comprehensive error management:
- Network timeout errors
- File system errors
- Permission errors
- Corrupted file detection

## Code Structure

```
lib/
├── main.dart
├── FileStorage (class for file operations)
├── MyApp (main app widget)
├── FileDownloadScreen (stateful widget)
├── FileTypeHandler (file type detection)
├── ProgressIndicator (custom progress widget)
└── UI components
```

## Key Classes

### FileStorage
Handles all file operations:
- Permission requests
- File saving and copying
- Path management
- File size calculation

### FileTypeHandler
Detects and manages file types:
- MIME type detection
- File extension identification
- Icon assignment based on type
- File category classification

### FileDownloadScreen
Main UI widget with:
- Multiple file selection buttons
- Download from URL input
- Status display
- Error handling
- Loading indicators
- Progress tracking

## API/Services Used

- **HTTP Client** - For downloading files from URLs
- **File Picker** - For selecting files from device
- **MIME Package** - For file type detection

## Security Considerations

✅ Direct path access to Downloads folder (user-visible location)  
✅ Proper permission handling with user consent  
✅ Error handling for network and file operations  
✅ File naming with timestamps to prevent overwrites  
✅ File size validation before download  
✅ MIME type verification  

## Supported Download Sources

- **Direct file URLs** - Direct download links
- **Cloud Storage** - Google Drive, Dropbox, OneDrive links
- **Streaming Services** - Video and audio files
- **FTP Servers** - FTP protocol support
- **HTTP/HTTPS** - Secure file transfers

## Performance Optimization

- Streaming download for large files
- Memory-efficient file handling
- Parallel downloads support (future)
- Resume interrupted downloads (future)
- Compression support (future)

## Troubleshooting

### Files not saving?
1. Check if you granted storage permissions when prompted
2. Verify `/storage/emulated/0/Download` folder exists
3. Check Flutter console for error messages
4. Try running: `flutter clean && flutter run`
5. Check available storage space on device

### Permission denied error?
1. Go to phone Settings → Apps → Your App → Permissions
2. Enable "Files and media" or "All files" permission
3. Restart the app

### Download timeout?
1. Check your internet connection
2. Try a different file URL
3. The timeout is set to 10 seconds - you can increase it
4. Check file size - very large files may need more time

### File not found in Downloads?
1. Open Files app and navigate to Downloads
2. Refresh the folder view
3. Check the debug console for the exact save path
4. Ensure the URL is valid and accessible

### Corrupted file error?
1. The file may be incomplete
2. Check source URL is valid
3. Try downloading again
4. Verify file size matches source

## Future Enhancements

- [ ] Support for iOS
- [ ] Download progress bar with percentage
- [ ] Pause and resume downloads
- [ ] Batch downloading multiple files
- [ ] Delete files functionality
- [ ] File preview in app
- [ ] Share downloaded files
- [ ] Download history
- [ ] Compression/decompression
- [ ] File encryption/decryption
- [ ] Scheduled downloads
- [ ] Download notifications
- [ ] Cloud storage integration
- [ ] FTP server support

## Advanced Configuration

### Increase Download Timeout
```dart
const Duration(seconds: 30) // Increase from 10 to 30 seconds
```

### Change Download Folder
```dart
// Modify in FileStorage class
directory = Directory("/storage/emulated/0/Documents"); // Use Documents instead
```

### Add Custom File Types
```dart
// Add to FileTypeHandler
'application/custom': '.custom',
'video/x-custom': '.customvideo',
```

## License

This project is open source and available under the MIT License.

## Support

If you encounter any issues:
1. Check the Flutter console for error messages
2. Verify all permissions are granted
3. Ensure you're using a real Android device (not emulator)
4. Try cleaning and rebuilding: `flutter clean && flutter run`
5. Check internet connection for URL downloads
6. Verify sufficient storage space on device

## Contribution

Feel free to contribute improvements, bug fixes, or new features!

---

**Happy file downloading! 📥**
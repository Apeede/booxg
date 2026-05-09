import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage;

  StorageService({FirebaseStorage? storage})
    : _storage = storage ?? FirebaseStorage.instance;

  Future<String> uploadListingImage({
    required String ownerId,
    required String listingId,
    required XFile file,
  }) async {
    final bytes = await file.readAsBytes();
    final extension = _resolveExtension(file.name);
    final ref = _storage
        .ref()
        .child('book_listings/$ownerId/$listingId/cover.$extension');

    final snapshot = await ref.putData(
      bytes,
      SettableMetadata(contentType: 'image/$extension'),
    );

    return snapshot.ref.getDownloadURL();
  }

  String _resolveExtension(String fileName) {
    final segments = fileName.split('.');
    if (segments.length < 2) {
      return 'jpeg';
    }

    final extension = segments.last.toLowerCase();
    if (extension == 'jpg') {
      return 'jpeg';
    }

    return extension;
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../config/constants/app_constants.dart';
import '../../models/book/book_listing_model.dart';
import '../../models/book/book_model.dart';

class BookRemoteDataSource {
  final FirebaseFirestore _firestore;

  BookRemoteDataSource(this._firestore);

  Stream<List<BookListingModel>> watchDiscoverableListings({int limit = 40}) {
    return _firestore
        .collection(FirebaseConstants.bookListingsCollection)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => BookListingModel.fromJson({
                  ...doc.data(),
                  'id': doc.id,
                }),
              )
              .where((listing) => listing.isAvailable && !listing.isExpired)
              .toList(),
        );
  }

  Stream<List<BookListingModel>> watchUserListings(String ownerId) {
    return _firestore
        .collection(FirebaseConstants.bookListingsCollection)
        .where('ownerId', isEqualTo: ownerId)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => BookListingModel.fromJson({
                  ...doc.data(),
                  'id': doc.id,
                }),
              )
              .toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
        );
  }

  Stream<BookListingModel?> watchListing(String listingId) {
    return _firestore
        .collection(FirebaseConstants.bookListingsCollection)
        .doc(listingId)
        .snapshots()
        .map((snapshot) {
          if (!snapshot.exists || snapshot.data() == null) {
            return null;
          }

          return BookListingModel.fromJson({
            ...snapshot.data()!,
            'id': snapshot.id,
          });
        });
  }

  Future<void> createBookAndListing({
    required BookModel book,
    required BookListingModel listing,
  }) async {
    final batch = _firestore.batch();
    final bookRef = _firestore
        .collection(FirebaseConstants.booksCollection)
        .doc(book.id);
    final listingRef = _firestore
        .collection(FirebaseConstants.bookListingsCollection)
        .doc(listing.id);

    batch.set(bookRef, book.toJson());
    batch.set(listingRef, listing.toJson());

    await batch.commit();
  }
}

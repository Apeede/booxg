import '../datasources/remote/book_remote_datasource.dart';
import '../models/book/book_listing_model.dart';
import '../models/book/book_model.dart';

class BookRepository {
  final BookRemoteDataSource _remoteDataSource;

  BookRepository(this._remoteDataSource);

  Stream<List<BookListingModel>> watchDiscoverableListings({int limit = 40}) {
    return _remoteDataSource.watchDiscoverableListings(limit: limit);
  }

  Stream<List<BookListingModel>> watchUserListings(String ownerId) {
    return _remoteDataSource.watchUserListings(ownerId);
  }

  Stream<BookListingModel?> watchListing(String listingId) {
    return _remoteDataSource.watchListing(listingId);
  }

  Future<void> createBookAndListing({
    required BookModel book,
    required BookListingModel listing,
  }) {
    return _remoteDataSource.createBookAndListing(book: book, listing: listing);
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tele_store/features/customer/product_details/data/models/review_model.dart';

class ReviewsController {
  ReviewsController({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _reviews =>
      _firestore.collection('reviews');

  Future<void> addReview({
    required String productId,
    required String userId,
    required String userName,
    required String comment,
    required double rating,
  }) async {
    try {
      final productDoc = _reviews.doc(productId);
      final reviewDoc = productDoc.collection('user_reviews').doc();
      final review = ReviewModel(
        id: reviewDoc.id,
        userId: userId,
        userName: userName,
        comment: comment,
        rating: rating,
      );

      final batch = _firestore.batch();
      batch.set(productDoc, {
        'productId': productId,
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      batch.set(reviewDoc, review.toMap());
      await batch.commit();
    } catch (e) {
      throw Exception('فشل في إضافة التقييم: $e');
    }
  }

  Stream<List<ReviewModel>> getProductReviews(String productId) {
    return _reviews
        .doc(productId)
        .collection('user_reviews')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(ReviewModel.fromFirestore).toList(),
        );
  }
}

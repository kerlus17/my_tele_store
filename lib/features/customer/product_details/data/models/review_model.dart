import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  const ReviewModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.comment,
    required this.rating,
    this.createdAt,
  });

  final String id;
  final String userId;
  final String userName;
  final String comment;
  final double rating;
  final DateTime? createdAt;

  factory ReviewModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return ReviewModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      userName: data['userName'] as String? ?? '',
      comment: data['comment'] as String? ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'comment': comment,
      'rating': rating,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  String get initial {
    final name = userName.trim();
    return name.isEmpty ? '?' : name[0].toUpperCase();
  }
}

class ReviewsStats {
  const ReviewsStats({
    required this.average,
    required this.total,
    required this.counts,
  });

  final double average;
  final int total;
  final Map<int, int> counts;

  factory ReviewsStats.fromReviews(List<ReviewModel> reviews) {
    final counts = {1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    var sum = 0.0;
    for (final review in reviews) {
      final star = review.rating.round().clamp(1, 5);
      counts[star] = counts[star]! + 1;
      sum += review.rating;
    }
    return ReviewsStats(
      average: reviews.isEmpty ? 0 : sum / reviews.length,
      total: reviews.length,
      counts: counts,
    );
  }

  double percentOf(int star) {
    if (total == 0) {
      return 0;
    }
    return counts[star]! / total;
  }
}

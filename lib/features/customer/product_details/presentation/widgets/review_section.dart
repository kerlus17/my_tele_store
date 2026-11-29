import 'package:flutter/material.dart';
import 'package:tele_store/features/admin/add_product/data/models/get_all_product_response.dart';
import 'package:tele_store/features/customer/product_details/data/models/review_model.dart';
import 'package:tele_store/features/customer/product_details/presentation/controller/reviews_controller.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/review_write.dart';
import 'package:tele_store/features/customer/product_details/presentation/widgets/reviews_box.dart';

class ReviewsSection extends StatefulWidget {
  const ReviewsSection({
    required this.product,
    required this.productTitle,
    required this.categoryName,
    super.key,
  });

  final ProductGetAllModel product;
  final String productTitle;
  final String categoryName;

  @override
  State<ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends State<ReviewsSection> {
  late final Stream<List<ReviewModel>> _stream = ReviewsController()
      .getProductReviews(widget.product.id ?? '0');

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ReviewModel>>(
      stream: _stream,
      builder: (context, snapshot) {
        return ReviewsBox(
          reviews: snapshot.data ?? [],
          maxVisible: 1000,

          onWriteReview: () {
            WriteReviewSheet.show(
              context,
              productId: widget.product.id ?? '0',
              productTitle: widget.productTitle,
              categoryName: widget.categoryName,
            );
          },
        );
      },
    );
  }
}

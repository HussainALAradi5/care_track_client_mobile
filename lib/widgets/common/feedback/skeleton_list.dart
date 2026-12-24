import 'package:flutter/material.dart';

import '../../../constants/texts/common_texts.dart';
import 'shimmer_box.dart';

const _defaultRows = 4;

/// Shimmering placeholder cards shaped like the list that is loading, so the layout does not jump.
class SkeletonList extends StatelessWidget {
  const SkeletonList({super.key, this.rows = _defaultRows});

  final int rows;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: CommonTexts.loading,
      child: Column(
        children: [
          for (var i = 0; i < rows; i++)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      ShimmerBox(width: 44, height: 44, radius: 12),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FractionallySizedBox(widthFactor: 0.5, child: ShimmerBox(height: 14)),
                            SizedBox(height: 8),
                            FractionallySizedBox(widthFactor: 0.75, child: ShimmerBox(height: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ProductLoadingSkeleton extends StatelessWidget {
  const ProductLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) => SliverPadding(
        padding: const EdgeInsets.all(12),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
              (context, index) => Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Card(
                        child: Column(children: [
                      Expanded(child: Container(color: Colors.white)),
                      Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(children: [
                            Container(height: 12, color: Colors.white),
                            const SizedBox(height: 8),
                            Container(
                                height: 12, width: 80, color: Colors.white),
                          ])),
                    ])),
                  ),
              childCount: 6),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: .68,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10),
        ),
      );
}

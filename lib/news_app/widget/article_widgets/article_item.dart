import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import '../../model/article.dart';

class ArticleItem extends StatefulWidget {
  const ArticleItem({super.key, required this.article});

  final ArticleModel article;

  @override
  State<ArticleItem> createState() => _ArticleItemState();
}

class _ArticleItemState extends State<ArticleItem> {
  bool isExpandedDescription = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child:
                widget.article.urlToImage != null &&
                        widget.article.urlToImage!.isNotEmpty
                    ? CachedNetworkImage(
                      imageUrl: widget.article.urlToImage!,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) => Shimmer(
                            child: Container(
                              width: double.infinity,
                              height: 200,
                              color: Colors.grey.shade300,
                            ),
                          ),
                      errorWidget:
                          (context, url, error) => Container(
                            width: double.infinity,
                            height: 200,
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.error,
                              size: 60,
                              color: Colors.red,
                            ),
                          ),
                    )
                    : Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 60,
                        color: Colors.black,
                      ),
                    ),
          ),
          SizedBox(height: 10),
          Text(
            widget.article.title ?? "No Title",
            style: TextStyle(color: Colors.black),
          ),
          SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              setState(() {
                isExpandedDescription = !isExpandedDescription;
              });
            },
            child: Text(
              maxLines: isExpandedDescription ? null : 2,
              overflow:
                  isExpandedDescription
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
              widget.article.description ?? "No Description",
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}

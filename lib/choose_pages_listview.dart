import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'data_choose_pages.dart';

class ChoosePagesListview extends StatelessWidget {
  const ChoosePagesListview({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        final category = data[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 23),
          child: Container(
            width: double.infinity,
            height: 200,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade800, Colors.blue.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: category.image,
                    width: 130,
                    height: 200,
                    fit: BoxFit.cover,
                    placeholder:
                        (context, url) => const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                    errorWidget:
                        (context, url, error) => const Icon(
                          Icons.error,
                          color: Colors.white,
                          size: 40,
                        ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(right: 12),
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => category.screen,
                        ),
                      );
                    },
                    icon: const Icon(Icons.arrow_forward_ios, size: 26),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        Colors.white,
                      ),
                      foregroundColor: WidgetStateProperty.all<Color>(
                        Colors.blue.shade800,
                      ),
                      padding: WidgetStateProperty.all<EdgeInsets>(
                        const EdgeInsets.all(12),
                      ),
                      shape: WidgetStateProperty.all<CircleBorder>(
                        const CircleBorder(),
                      ),
                      elevation: WidgetStateProperty.all<double>(5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder:
          (context, index) => const Divider(color: Colors.transparent),
      itemCount: data.length,
    );
  }
}

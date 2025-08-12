import 'package:flutter/material.dart';
import 'package:movie_app/utils/text.dart';

class TvWidget extends StatelessWidget {
  final List tv;

  const TvWidget({super.key, required this.tv});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ModifiedText(
            text: "Popular TV Shows❤️",
            size: 26,
            color: Colors.white,
          ),
          Container(
            height: 270,
            child: ListView.builder(
              itemCount: tv.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.all(5.0),
                  width: 250,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: DecorationImage(
                            image: NetworkImage(
                              "https://image.tmdb.org/t/p/w500${tv[index]['backdrop_path'] ?? 'null'}",
                            ),
                            fit: BoxFit.cover,
                            onError: (error, stackTrace) => const Icon(Icons.error), // Added error handling
                          ),
                        ),
                        height: 100,
                      ),
                      // Added spacing
                      ModifiedText(
                        text: tv[index]['original_name'] ?? 'Loading...',
                        size: 15.0,
                        color: Colors.white,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
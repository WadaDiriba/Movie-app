import 'package:flutter/material.dart';
import 'package:movie_app/utils/text.dart';

class Topareted extends StatelessWidget {
  final List topareted;
  const Topareted({super.key, required this.topareted});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ModifiedText(
            text: "Toprated movies❤️",
            size: 16,
            color: Colors.white,
          ),
          Container(
            height: 270,
            child: ListView.builder(
              itemCount: topareted.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.all(5.0),
                  width: 150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          image: DecorationImage(
                            image: NetworkImage(
                              "https://image.tmdb.org/t/p/w500${topareted[index]['poster_path'] ?? ''}",
                            ),
                            fit: BoxFit.cover,
                            onError: (error, stackTrace) => const Icon(Icons.error), // Added error handling
                          ),
                        ),
                        height: 200,
                      ),
                      const SizedBox(height: 10.0), // Added spacing
                      ModifiedText(

                        text: topareted[index]['title'] ?? 'No loading',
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
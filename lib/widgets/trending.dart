import 'package:flutter/material.dart';
import 'package:movie_app/utils/text.dart';
import 'package:movie_app/widgets/description.dart';

class TrendingMovie extends StatelessWidget {
  final List trending;

  const TrendingMovie({super.key, required this.trending});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ModifiedText( // Fixed to Modified_text
            text: "Trending movies ❤️",
            size: 16,
            color: Colors.white,
          ),
          SizedBox(
            height: 270,
            child: ListView.builder(
              itemCount: trending.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Description(
                          name: trending[index]['title'] ?? 'No Title',
                          description:
                              trending[index]['overview'] ?? 'No Description',
                          bannerurl:
                              "https://image.tmdb.org/t/p/w500${trending[index]['backdrop_path'] ?? ''}",
                          posterurl:
                              "https://image.tmdb.org/t/p/w500${trending[index]['poster_path'] ?? ''}",
                          vote: trending[index]['vote_average']?.toString() ??
                              '0',
                          launch_on: trending[index]['release_date'] ??
                              'No Release Date',
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.all(5.0),
                    width: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            image: DecorationImage(
                              image: NetworkImage(
                                "https://image.tmdb.org/t/p/w500${trending[index]['poster_path'] ?? ''}",
                              ),
                              fit: BoxFit.cover,
                              onError: (error, stackTrace) =>
                                  const Icon(Icons.error), // Added error handling
                            ),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        ModifiedText( // Fixed to ModifiedText
                          text: trending[index]['title'] ?? 'No Title', // Fixed syntax error
                          size: 15.0,
                          color: Colors.white,
                        ),
                      ],
                    ),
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
import 'package:flutter/material.dart';
import 'package:movie_app/widgets/topareted.dart';
import 'package:movie_app/widgets/trending.dart';
import 'package:movie_app/widgets/tv.dart';
import 'package:tmdb_api/tmdb_api.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.green,
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List trendingmovie = [];
  List toparatedmovie = [];
  List tv = [];

  final String apiKey = "42c3716412394a8ed6d4bdbba0e2dd24";
  final String readaccessToken =
      "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI0MmMzNzE2NDEyMzk0YThlZDZkNGJkYmJhMGUyZGQyNCIsIm5iZiI6MTc1NDg4Njg4OC44NDYwMDAyLCJzdWIiOiI2ODk5NzJlODM4ZmI5NDcxZGE1ZTM2NjQiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.kFlK-3AJ1AcVLqdYmJ26zq5HbxAGKeTPX9-kPRNywJg";

  @override
  void initState() {
    super.initState();
    loadmovie();
  }

  Future<void> loadmovie() async {
    TMDB tmdb = TMDB(
      ApiKeys(apiKey, readaccessToken),
      logConfig: const ConfigLogger(
        showLogs: true,
        showErrorLogs: true,
      ),
    );
    Map trendingresult = await tmdb.v3.trending.getTrending();
    Map toparatedresult = await tmdb.v3.movies.getTopRated();
    Map tvresults = await tmdb.v3.tv.getPopular();
    setState(() {
      trendingmovie = trendingresult['results'];
      toparatedmovie = toparatedresult['results'];
      tv = tvresults['results'];
    });
    print(tv);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(' Wada Movie App'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

           
            TvWidget(tv: tv),
            Topareted(topareted: toparatedmovie),
            TrendingMovie(trending: trendingmovie),
          ],
        ),
      ),
      backgroundColor: Colors.black,
    );
  }
}
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;
import 'package:netflix/ApiProvider/model.dart';

class TaskProvider extends ChangeNotifier {
  List<Movie> _results = [];
  List<Movie> get results => _results;

  List<Movie> _tvShow = [];
  List<Movie> get tvshows => _tvShow;

  List<Movie> _upComing = [];
  List<Movie> get upComings => _upComing;

  List<Movie> _nowPlaying = [];
  List<Movie> get nowPlaying => _nowPlaying;

  Future<void> getData() async {
    log("not");
    String url = "https://api.themoviedb.org/3/movie/now_playing";
    http.Response res = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":
            'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyYmI1MjI0YzQ4NzdhZjkyYjcyYjY2NzFhODI0NzM3ZiIsIm5iZiI6MTc3MjYwMjEwMC43MTI5OTk4LCJzdWIiOiI2OWE3YzJmNDQwYTE3OTFkZGQwOTc3NzAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.zr9ZWHxXgLoWD5_0cCqpfh3qzJTsEwRYZbhwiNivRIU',
      },
    );
    var details = jsonDecode(res.body);
    for (var i in details["results"]) {
      _results.add(Movie.fromJson(i));
    }
    notifyListeners();
  }

  Future<void> tvShow() async {
    String url = "https://api.themoviedb.org/3/movie/top_rated";
    http.Response res = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyYmI1MjI0YzQ4NzdhZjkyYjcyYjY2NzFhODI0NzM3ZiIsIm5iZiI6MTc3MjYwMjEwMC43MTI5OTk4LCJzdWIiOiI2OWE3YzJmNDQwYTE3OTFkZGQwOTc3NzAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.zr9ZWHxXgLoWD5_0cCqpfh3qzJTsEwRYZbhwiNivRIU",
      },
    );
    var detail = jsonDecode(res.body);
    for (var i in detail["results"]) {
      _tvShow.add(Movie.fromJson(i));
    }
    notifyListeners();
    //log("${res.body}");
  }

  Future<void> upComing() async {
    String url = "https://api.themoviedb.org/3/movie/upcoming";
    http.Response res = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyYmI1MjI0YzQ4NzdhZjkyYjcyYjY2NzFhODI0NzM3ZiIsIm5iZiI6MTc3MjYwMjEwMC43MTI5OTk4LCJzdWIiOiI2OWE3YzJmNDQwYTE3OTFkZGQwOTc3NzAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.zr9ZWHxXgLoWD5_0cCqpfh3qzJTsEwRYZbhwiNivRIU",
      },
    );
    var detail = jsonDecode(res.body);
    for (var i in detail["results"]) {
      _upComing.add(Movie.fromJson(i));
    }
    notifyListeners();
  }

  Future<void> nowPlay() async {
    String url = "https://api.themoviedb.org/3/movie/now_playing";
    http.Response res = await http.get(
      Uri.parse(url),
      headers: {
        "Authorization":"Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyYmI1MjI0YzQ4NzdhZjkyYjcyYjY2NzFhODI0NzM3ZiIsIm5iZiI6MTc3MjYwMjEwMC43MTI5OTk4LCJzdWIiOiI2OWE3YzJmNDQwYTE3OTFkZGQwOTc3NzAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.zr9ZWHxXgLoWD5_0cCqpfh3qzJTsEwRYZbhwiNivRIU",
      },
    );
    var detail = jsonDecode(res.body);
    for (var i in detail["results"]) {
      _nowPlaying.add(Movie.fromJson(i));
    }
    notifyListeners();
  }
}

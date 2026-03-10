import 'package:flutter/material.dart';
import 'package:netflix/ApiProvider/model.dart';
import 'package:netflix/ApiProvider/stateManagement.dart';
import 'package:netflix/Screens/review.dart';
import 'package:provider/provider.dart';

class Dash extends StatefulWidget {
  const Dash({super.key, required this.movie});

  final Movie movie;

  @override
  State<Dash> createState() => _DashState();
}

class _DashState extends State<Dash> {
  @override
  void initState() {
    super.initState();
    Provider.of<TaskProvider>(context, listen: false).nowPlay();
  }

  @override
  Widget build(BuildContext context) {
   
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.of(context).pop();
        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Row(
          children: [
            Image.asset("assets/logos/netflixLogo.png"),

            SizedBox(width: 5,),
            const Text("Netflix", style: TextStyle(color: Colors.red)),
          ],
        ),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              SizedBox(
                height: size.height / 2,
                width: size.width,
                child: Stack(
                  children: [
                    SizedBox(
                      height: size.height / 2,
                      width: double.infinity,
                      child: Image.network(
                        "https://image.tmdb.org/t/p/w500/${widget.movie.backdropPath}",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Align(
                      alignment: Alignment.center,
                      child: SizedBox(
                        height: 300,
                        width: 200,
                        child: Image.network(
                          "https://image.tmdb.org/t/p/w500/${widget.movie.posterPath}",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 45,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.play_arrow, color: Colors.black),
                            SizedBox(width: 5),
                            Text(
                              "Play",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10),

              SizedBox(
                width: size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.movie.title!,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      widget.movie.overview!,
                      style: TextStyle(color: Colors.white70),
                    ),

                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Cast", style: TextStyle(color: Colors.red)),

                        Row(
                          children: [
                            Text(
                              "Rating ",
                              style: TextStyle(color: Colors.red),
                            ),

                            Row(
                              children: List.generate(5, (index) {
                                int rating = (widget.movie.voteAverage! / 2).round();
                                return Icon(
                                  index < rating
                                      ? Icons.star
                                      : Icons.star_border_outlined,
                                  color: Colors.yellow,
                                  size: 18,
                                );
                              }),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Review",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 5),
                    SizedBox(
  height: 200,
  child: ListView.builder(
    itemCount: reviews.length,
    itemBuilder: (context, index) {
      return ListTile(
        leading: Icon(Icons.person, color: Colors.white),
        title: Text(
          reviews[index],
          style: TextStyle(color: Colors.white),
        ),
      );
    },
  ),
)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

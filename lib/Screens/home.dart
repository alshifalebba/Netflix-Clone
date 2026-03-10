import 'package:flutter/material.dart';
import 'package:netflix/ApiProvider/stateManagement.dart';
import 'package:netflix/Screens/dash.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TaskProvider>(context, listen: false).getData();
      Provider.of<TaskProvider>(context, listen: false).tvShow();
      Provider.of<TaskProvider>(context, listen: false).upComing();
      Provider.of<TaskProvider>(context, listen: false).nowPlay();
    });
  }

  @override
  Widget build(BuildContext context) {
    TaskProvider provider = Provider.of<TaskProvider>(context);
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: Image.asset("assets/logos/netflixLogo.png"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
          SizedBox(width: 5),
          Image.asset("assets/logos/smily.png"),
          SizedBox(width: 5),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () {
          return provider.getData();
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text("TV shows", style: TextStyle(color: Colors.white)),
                  Text("Movies", style: TextStyle(color: Colors.white)),
                  Text("Categories", style: TextStyle(color: Colors.white)),
                ],
              ),
              SizedBox(height: 10),
              Column(
                children: [
                  SizedBox(
                    width: size.width,
                    height: 400,
                    child: PageView.builder(
                      controller: PageController(viewportFraction: 1),
                      itemCount: provider.nowPlaying.length,
                      itemBuilder: (context, index) {
                        return Container(
                          child: Column(
                            children: [
                              Expanded(
                                child: Stack(
                                  children: [
                                    SizedBox(
                                      height: 400,
                                      child: Image.network(
                                        "https://image.tmdb.org/t/p/w500/${provider.nowPlaying[index].backdropPath}",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        height: 300,
                                        width: 200,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                        child: Image.network(
                                          "https://image.tmdb.org/t/p/w500/${provider.nowPlaying[index].posterPath}",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Text(
                                        provider.nowPlaying[index].title!,
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.add),
                            color: Colors.white,
                          ),
                          Text(
                            "My List",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),

                      Container(
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.play_arrow),
                              color: Colors.white,
                            ),
                            Text("Play", style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ),

                      Column(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.info_outline_rounded),
                            color: Colors.white,
                          ),
                          Text("Info", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              Column(
                children: [
                  Text("Popular Lists", style: TextStyle(color: Colors.white)),
                  SizedBox(
                    width: size.width,
                    height: 200,
                    child: provider.results.isEmpty
                        ? Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: provider.results.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Dash(movie: provider.results[index]),
                                    ),
                                  ),
                                  child: Container(
                                    height: 10,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: NetworkImage(
                                          "https://image.tmdb.org/t/p/w500/${provider.results[index].posterPath}",
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),

              Column(
                children: [
                  Text("Top Rated", style: TextStyle(color: Colors.white)),
                  SizedBox(
                    width: size.width,
                    height: 200,
                    child: provider.tvshows.isEmpty
                        ? Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: provider.tvshows.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Dash(movie: provider.tvshows[index]),
                                    ),
                                  ),
                                  child: Container(
                                    height: 10,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: NetworkImage(
                                          "https://image.tmdb.org/t/p/w500/${provider.tvshows[index].posterPath}",
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),

              Column(
                children: [
                  Text("Upcoming", style: TextStyle(color: Colors.white)),
                  SizedBox(
                    width: size.width,
                    height: 200,
                    child: provider.upComings.isEmpty
                        ? Center(child: CircularProgressIndicator())
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: provider.upComings.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Dash(movie: provider.upComings[index]),
                                    ),
                                  ),
                                  child: Container(
                                    height: 10,
                                    width: 120,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        fit: BoxFit.fill,
                                        image: NetworkImage(
                                          "https://image.tmdb.org/t/p/w500/${provider.upComings[index].posterPath}",
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.white,
        selectedItemColor: Colors.blueGrey,
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: "New & Hot",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.download_outlined),
            label: "Downloads",
          ),
        ],
      ),
    );
  }
}

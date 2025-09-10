import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Waqas Altaf"),
        automaticallyImplyLeading: false, // removes default 3 lines
        leading: Builder(
          builder: (context) =>
              IconButton(
                icon: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: CircleAvatar(
                    backgroundImage: AssetImage(
                      "assets/images/twitter-logo.png",
                    ), // your image
                  ),
                ),
                onPressed: () {
                  Scaffold.of(context).openDrawer(); // open drawer manually
                },
              ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Colors.grey.shade300),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              child: CircleAvatar(
                radius: 30.0,
                backgroundImage: AssetImage("assets/images/twitter-logo.png"),
                // your image
                backgroundColor: Colors.transparent,
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
              onTap: () {},
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: Container(
          child: ListView.builder(
            itemCount: 15,
            itemBuilder: (context, index){
            return _tweetCard();
          })
      ),
    );
  }

  Widget _tweetIcons(IconData icon, String label, {Color color = Colors.grey}) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        SizedBox(width: 10),
        Text(label, style: TextStyle(color: Colors.grey),)
      ],
    );
  }

  // tweet card
  Widget _tweetCard() {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: CircleAvatar(
              backgroundImage: AssetImage("assets/images/twitter-logo.png"),
            ),
          ),
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // pushes children apart
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Name",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                            TextSpan(
                              text: "@username",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                            TextSpan(
                              text: " · 2m",
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(
                    "From the moment we grow up, we hear you should do this, you shouldn't do this. "
                        "“Should” is how others expect us to live. When we choose “should,” we choose "
                        "to live our life for someone else. Easy to choose “should” but there's no "
                        "fulfillment in it, or success.",
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 15, height: 1.4),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "#Motivation",
                    style: TextStyle(color: Colors.blue, fontSize: 16),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _tweetIcons(Icons.comment, "0"),
                      _tweetIcons(Icons.repeat, "0"),
                      _tweetIcons(Icons.favorite, "2", color: Colors.red),
                      _tweetIcons(Icons.share, ""),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

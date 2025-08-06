import 'package:flutter/material.dart';
import 'package:places/model/placemodel.dart';
import 'package:places/screen/placedetails.dart';

class Placelist extends StatelessWidget {
  Placelist({super.key});
  List<Placemodel> placelists = [
    Placemodel(
      image: "https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      placename: "Germany",
      placetovisit: ["https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.sLjA9RB7rZ6sxJh-eQGJRQHaE8&pid=Api&P=0&h=180",
      "https://tse4.mm.bing.net/th?id=OIP.k3PL3mp8TBApouY9eAkG3AHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.FkMH-Px9i58U0J_98KB6WAHaE8&pid=Api&P=0&h=180",
],
      description:
          "If you're anything like us, you're already planning where to go during the October holidays, but with so many incredible European destinations it can be hard to choose. But Germany is a great and often underlooked October holiday destination. ",
    ),
    Placemodel(
      image: "https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      placename: "India",
      placetovisit:[ "https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.sLjA9RB7rZ6sxJh-eQGJRQHaE8&pid=Api&P=0&h=180",
      "https://tse4.mm.bing.net/th?id=OIP.k3PL3mp8TBApouY9eAkG3AHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.FkMH-Px9i58U0J_98KB6WAHaE8&pid=Api&P=0&h=180",
      

],
      description:
          "The landscape of India provides for an infinite number of holiday destinations in India- from scenic locations to sites soaked in history, from cities bustling with chaos and confusion to laid-back and relaxed stays, India is truly diverse. Amidst this huge list of vacation spots, choosing the perfect location for your next trip can be daunting. ",
    ),
    Placemodel(
      image:"https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180", 
      placename: "France",
      placetovisit:[ "https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.sLjA9RB7rZ6sxJh-eQGJRQHaE8&pid=Api&P=0&h=180",
      "https://tse4.mm.bing.net/th?id=OIP.k3PL3mp8TBApouY9eAkG3AHaE8&pid=Api&P=0&h=180",
        "https://tse1.mm.bing.net/th?id=OIP.FkMH-Px9i58U0J_98KB6WAHaE8&pid=Api&P=0&h=180",] ,
      description:
          "France remains the number one tourist destination in the World. Each year it receives over 89 million visitors - more than America, Spain and Italy. In 2019, Paris retained its title as the most visited city on the globe. Tourism is an important business to France, contributing nearly 10% of its annual income. From a visitor perspective, the key attractions of France are its history, its culture, its gastronomy and its climate.",
    ),
    Placemodel(
      image: "https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      placename: "Italy",
placetovisit:["https://tse4.mm.bing.net/th?id=OIP.21zRablNMc8FAevww2KQNQHaE8&pid=Api&P=0&h=180",
      "https://tse1.mm.bing.net/th?id=OIP.sLjA9RB7rZ6sxJh-eQGJRQHaE8&pid=Api&P=0&h=180",
      "https://tse4.mm.bing.net/th?id=OIP.k3PL3mp8TBApouY9eAkG3AHaE8&pid=Api&P=0&h=180",
        "https://tse1.mm.bing.net/th?id=OIP.FkMH-Px9i58U0J_98KB6WAHaE8&pid=Api&P=0&h=180",] ,
      description:
          "Italy is one of the most beautiful countries in the world and one of our favorite places that we return to again and again. History, architecture, bustling cities, charming villages, beaches, islands, mountains… Not even to mention the food, wine, and friendly people… This country is incredibly diverse and has so much more to offer than you’d ever be able to do in one trip.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.purple),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(alignment: Alignment.topLeft,
              child: Text(
                "Popular",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: placelists.length,
              itemBuilder: (context, index) {
                return GestureDetector(onTap: () {
                  Navigator.pushNamed(context, "details",arguments: placelists[index]);
                },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Stack(
                      children: [
                        Container(
                         
                          child: ClipRRect(borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              placelists[index].image,
                              fit: BoxFit.cover,
                              width:  MediaQuery.of(context).size.width,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          child: Text(
                            placelists[index].placename,
                            style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),
                          ),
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

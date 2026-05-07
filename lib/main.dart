import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/animation.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

void main() => runApp(
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(fontFamily: 'Jost'),
    home: HomePage(),
  )
);

class HomePage extends StatefulWidget {
  @override
 _HomePageState createState() => _HomePageState();

}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color.fromRGBO(244,243, 243,1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black87),
          onPressed: () {},
        ), systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30)
                )
              ),
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Find Your', style: TextStyle(color: Colors.black87, fontSize: 25),),
                  Row(
                      mainAxisSize: MainAxisSize.min,
                      children:<Widget>[
                        const SizedBox(width: 20.0, height:100.0),
                        const Text(
                          'Be',
                          style:TextStyle(fontSize: 40.0),
                        ),
                        const SizedBox(width: 20.0, height: 100.0),
                        DefaultTextStyle(
                          style: const TextStyle(
                              fontSize: 40.0,
                              fontFamily: 'Jost',
                              color: Colors.black
                          ),
                          child: AnimatedTextKit(
                            animatedTexts: [
                              RotateAnimatedText('Inspiration'),
                              RotateAnimatedText('Motivation'),
                              RotateAnimatedText('Desire'),
                            ],
                            onTap:() {
                              print("Tap Event");
                            },
                          ),
                        ),
                      ]
                  ),
                  SizedBox(
                    height: 3,
                  ),
                  /*Text('>Вдохновение',
                    style: TextStyle(color: Colors.black87, fontSize: 40, fontWeight: FontWeight.bold),
                  ),*/
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(244, 243, 243, 1),
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixIcon:Icon(Icons.search, color: Colors.black87),
                          hintText: 'Search you\'re looking for',
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 15)
                        ),
                      ),
                    ),
                  SizedBox(
                    height: 10,
                  )
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Promo Today', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                  SizedBox(height: 25,),
                  Container(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: <Widget>[
                          promoCard('assets/images/image1.jpg'),
                          promoCard('assets/images/image2.jpg'),
                          promoCard('assets/images/image3.jpg'),
                          promoCard('assets/images/image1.jpg'),
                          promoCard('assets/images/image2.jpg'),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                          fit:BoxFit.cover,
                          image: AssetImage('assets/images/image1.jpg')
                      ),
                        gradient: LinearGradient(
                            begin: Alignment.bottomRight,
                            stops: [0.1, 0.9],
                            colors: [
                              Colors.black.withOpacity(.8),
                              Colors.black.withOpacity(.1)
                            ]
                        )
                    ),
                    child: Align(
                      child: Text('Лучший Дизайн', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                    ),
                  )
                ]
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget promoCard(image){
    return AspectRatio(
        aspectRatio: 2.63 / 3,
        child: Container(
          margin: EdgeInsets.only(right: 15.0),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                fit:BoxFit.cover,
                image: AssetImage(image)
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.bottomRight,
                stops: [0.1, 0.9],
                colors: [
                  Colors.black.withOpacity(.8),
                  Colors.black.withOpacity(.1)
                ]
              )
            ),
          ),
        ),
    );
  }
}

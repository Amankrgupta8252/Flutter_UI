import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Top Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleIcon(Icons.games_sharp),
                const Text('Monday 01', style: TextStyle(fontSize: 18,  fontWeight: FontWeight.bold,),),
                _circleIcon(Icons.gradient),
              ],
            ),

            const SizedBox(height: 16),

            /// Notification Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff222222),
              ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.blueGrey,
                          // image: DecorationImage(image: NetworkImage())
                        ),
                        clipBehavior: Clip.antiAlias,
                        child:  Image.network(
                          fit: BoxFit.contain,
                          // width: 20,
                          // height: 20,
                          'https://th.bing.com/th/id/R.b8783db0221409a24462a2dd20906611?rik=%2f8p%2fidKFsmr%2fLA&riu=http%3a%2f%2fpluspng.com%2fimg-png%2fbook-png-book-stack-png-image-25686-1024.png&ehk=CEU5XLKGAI1EGRgmH8PkKmkXygAxsMcBZzs%2frY4y%2fMc%3d&risl=&pid=ImgRaw&r=0',
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return const CircularProgressIndicator();
                          },
                          errorBuilder: (context, error, stack) {
                            return const Icon(Icons.error);
                          },
                          height: 60,
                          scale: 2,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Notification",
                              style: TextStyle(fontSize: 20, color: Colors.white),
                            ),
                            Text(
                              "Now is the time to read the book, you can change it in setting.",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Positioned(right: 0,child: Icon(
                    Icons.info,
                    color: Colors.white,
                  ),)
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Day List
            SizedBox(height: 100,child: DayCard()),

            const SizedBox(height: 10,),

            Habits()
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration:  BoxDecoration(
        shape: BoxShape.circle,
        // color: Colors.grey,
        border: Border.all(color: Colors.grey.withOpacity(0.5)),
      ),
      child: Icon(icon),
    );
  }
}



class DayCard extends StatelessWidget {
  const DayCard({super.key});

  @override
  Widget build(BuildContext context) {

    final dayList = [
      'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'
    ];

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 20,
      itemBuilder: (context, index) {
        final day = dayList[index % 7];
        return Container(
          height: 50,
          width: 70,
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: (index == 0) ? Color(0xfffa5c30) : Color(0xfffcfcfc),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Color(0xffb9b9b9)
            ),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Text(

                '$day',
                style: TextStyle(color: (index == 0) ? Colors.white : Colors.grey, fontSize: 15,  fontWeight: FontWeight.bold,),
              ),
              Text(index.toString().length == 1 ? "0${index + 1}" : '${index + 1}', style: TextStyle(fontSize: 15 , color: (index == 0) ? Colors.white : Colors.grey ,  fontWeight: FontWeight.bold,),),
            ],
          ),
        );


      },
    );
  }
}

class Habits extends StatelessWidget {
  const Habits({super.key});

  @override
  Widget build(BuildContext context) {
    return  Column(

        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // -> This is for fix the element in the row
            children: [
              const Text('Tuesday habit', style: TextStyle(fontSize: 20),),
              // Spacer(), // -> This is for fix the element in the row
              const Text('See All',)
            ],
          ),
          Row(
            children: [

              Expanded(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xffcbf4d3),

                    // image: DecorationImage(image: NetworkImage('https://pngimg.com/uploads/bicycle/bicycle_PNG5370.png'))
                  ),
                  padding: EdgeInsetsGeometry.all(10),
                  margin: EdgeInsetsGeometry.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // const Icon(Icons.bike_scooter, weight: 80,),

                          Image.network(width: 80, height: 80, 'https://static.vecteezy.com/system/resources/previews/018/927/910/original/road-bicycle-sport-png.png'),

                          Container(
                            margin: EdgeInsets.only(bottom: 50),
                              child: Icon(Icons.check),
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xfffbfbfb)

                                // border: Border.all(color: Color(0xfffd6d3f))
                              ),
                          )

                        ],

                      ),
                      Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Bicycle', style: TextStyle(fontSize: 30)),
                          Text('07.00 for 10km'),
                        ],
                      )


                    ],
                  ),


                ),

              ),


              Expanded(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xffe8b89b),

                    // image: DecorationImage(image: NetworkImage('https://pngimg.com/uploads/bicycle/bicycle_PNG5370.png'))
                  ),
                  padding: EdgeInsetsGeometry.all(10),
                  // margin: EdgeInsetsGeometry.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // const Icon(Icons.bike_scooter, weight: 80,),

                          Image.network(width: 80, height: 80, 'https://static.vecteezy.com/system/resources/previews/018/927/910/original/road-bicycle-sport-png.png'),

                          Container(
                            margin: EdgeInsets.only(bottom: 50),
                            child: Icon(Icons.check),
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xfffbfbfb)

                              // border: Border.all(color: Color(0xfffd6d3f))
                            ),
                          )

                        ],

                      ),
                      Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Running', style: TextStyle(fontSize: 30)),
                          Text('12.00 for 5km'),
                        ],
                      )


                    ],
                  ),


                ),

              ),


            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xffe4e8bb),

                    // image: DecorationImage(image: NetworkImage('https://pngimg.com/uploads/bicycle/bicycle_PNG5370.png'))
                  ),
                  padding: EdgeInsetsGeometry.all(10),
                  margin: EdgeInsetsGeometry.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // const Icon(Icons.bike_scooter, weight: 80,),

                          Image.network(width: 80, height: 80, 'https://static.vecteezy.com/system/resources/previews/018/927/910/original/road-bicycle-sport-png.png'),

                          Container(
                            margin: EdgeInsets.only(bottom: 50),
                            child: Icon(Icons.check),
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xfffbfbfb)

                              // border: Border.all(color: Color(0xfffd6d3f))
                            ),
                          )

                        ],

                      ),
                      Column(

                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Bicycle', style: TextStyle(fontSize: 30)),
                          Text('07.00 for 10km'),
                        ],
                      )


                    ],
                  ),


                ),

              ),

              Expanded(
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xfff1cae9),

                    // image: DecorationImage(image: NetworkImage('https://pngimg.com/uploads/bicycle/bicycle_PNG5370.png'))
                  ),
                  padding: EdgeInsetsGeometry.all(10),
                  // margin: EdgeInsetsGeometry.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          // const Icon(Icons.bike_scooter, weight: 80,),

                          Image.network(width: 80, height: 80, 'https://static.vecteezy.com/system/resources/previews/018/927/910/original/road-bicycle-sport-png.png'),

                          Container(
                            margin: EdgeInsets.only(bottom: 50),
                            child: Icon(Icons.check),
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Color(0xfffbfbfb)

                              // border: Border.all(color: Color(0xfffd6d3f))
                            ),
                          )

                        ],

                      ),
                      Column(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('Bicycle', style: TextStyle(fontSize: 30)),
                          Text('07.00 for 10km'),
                        ],
                      )


                    ],
                  ),


                ),

              ),
            ],
          ),
        ],

    );
  }
}


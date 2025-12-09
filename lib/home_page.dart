import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<String> images = [
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brands_28_250x250_crop_center.png?v=1748498823',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brands_17_250x250_crop_center.png?v=1746504911',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brands_14_250x250_crop_center.png?v=1746504144',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brands_15_250x250_crop_center.png?v=1746504392',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brands_16_250x250_crop_center.png?v=1746504619',
  ];
  final List<String> brands = [
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_1.jpg?v=1748845418&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_2.jpg?v=1748845418&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_3.jpg?v=1748845842&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_4.jpg?v=1748846621&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_5.jpg?v=1748846908&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_6.jpg?v=1748847150&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_7.jpg?v=1748854565&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_8.jpg?v=1748854749&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_9.jpg?v=1748855105&width=600',
    'https://agrivruddhi.com/cdn/shop/files/Shop_by_Brand_Agrivruddhi_10.jpg?v=1748855376&width=600',
  ];
  final List<String> titles = [
    'Seeds',
    'Plant Protection',
    'Plant Nutrition',
    'Household Pest Control',
    'Tools/Equipments',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 130,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: NetworkImage(images[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        '${titles[index]}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  );
                },
              ),
            ),
            Container(
              height: 45,
              width: 350,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.green),
              ),
              child: Icon(Icons.search, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            Container(
              height: 200,
              child: CarouselSlider(
                items: () {
                  return images
                      .map(
                        (item) => Container(
                          child: Center(
                            child: Image.network(
                              "https://agrivruddhi.com/cdn/shop/files/AGRIVRUDDHI_CROP_SCIENCE_PRIVATE_LIMITED_2.png?v=1745298530&width=1600",
                              fit: BoxFit.cover,
                              height: 200,
                              width: double.infinity,
                            ),
                          ),
                        ),
                      )
                      .toList();
                }(),
                options: CarouselOptions(
                  height: 200,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16.0),
                  child: const Text('Brands', style: TextStyle(fontSize: 24)),
                ),
                Container(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 70,
                          width: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.green),
                            image: DecorationImage(
                              image: NetworkImage(brands[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text('On Sale', style: TextStyle(fontSize: 24)),
                ),
                Container(
                  height: 250,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: Stack(
                          children: [
                            Container(
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.green),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Positioned(
                                        top: 20,
                                        left: 0,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                              bottomRight: Radius.circular(12),
                                            ),
                                          ),
                                          child: Text(
                                            '20% OFF',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Icon(
                                          Icons.favorite_border,
                                          color: Colors.black,
                                          size: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 4,
                                      top: 4,
                                    ),
                                    child: Image.network(
                                      'https://agrivruddhi.com/cdn/shop/files/Agil-AV.png?v=1760330938&width=1100',
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(left: 4.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Agil Herbicide",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "₹ 1,200",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.green,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Instock",
                                              style: TextStyle(
                                                color: Colors.green,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 4.0,
                                              ),
                                              child: Icon(
                                                Icons
                                                    .add_shopping_cart_outlined,
                                                color: Colors.black,
                                                size: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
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
              ],
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Text('Best Sellers', style: TextStyle(fontSize: 24)),
                ),
                Container(
                  height: 270,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(10),
                        child: Stack(
                          children: [
                            Container(
                              width: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.green),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Positioned(
                                        top: 20,
                                        left: 0,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.red,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                              bottomRight: Radius.circular(12),
                                            ),
                                          ),
                                          child: Text(
                                            '50% OFF',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Icon(
                                          Icons.favorite_border,
                                          color: Colors.black,
                                          size: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 4,
                                      top: 4,
                                    ),
                                    child: Image.network(
                                      'https://agrivruddhi.com/cdn/shop/files/Untitleddesign_7_0e3748e4-68fc-4f8a-bd2d-54f40a7be8c3.png?v=1759729531&width=1100',
                                      height: 140,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.only(left: 4.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "NS 4751 F1 Hybrid Ridge Gourd Seeds",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          "₹ 850",
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.green,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Instock",
                                              style: TextStyle(
                                                color: Colors.green,
                                                fontSize: 14,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                right: 4.0,
                                              ),
                                              child: Icon(
                                                Icons
                                                    .add_shopping_cart_outlined,
                                                color: Colors.black,
                                                size: 16,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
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
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.person),
            label: 'Profile',
          ),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}

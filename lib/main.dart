import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;
  int activeIndex = 0;
  late final CarouselSliderController _controller = CarouselSliderController();

  final items = <Widget>[
    Image.asset('assets/icons/home-icon-silhouette.png', width: 30, color: Colors.white),
    Image.asset('assets/icons/favorite-24px.png', width: 30, color: Colors.white),
    Image.asset('assets/icons/earth-globe.png', width: 30, color: Colors.white),
    Image.asset('assets/icons/notification.png', width: 30, color: Colors.white),
  ];

  final List<String> imageList = [
    'assets/images/two-man-holding-white-paper-1216589.png',
    'assets/images/two-man-holding-white-paper-1216589.png',
    'assets/images/two-man-holding-white-paper-1216589.png',
    'assets/images/two-man-holding-white-paper-1216589.png',
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 0, 9, 35),
        appBar: AppBar(
          leading: Builder(
            builder: (context) => IconButton(
              padding: const EdgeInsets.only(left: 16.0),
              icon: Image.asset('assets/icons/Men.png', width: 30),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/icons/location_on.png', fit: BoxFit.contain, height: 32),
            ],
          ),
          actions: [
            IconButton(
              padding: const EdgeInsets.only(right: 16.0),
              icon: Image.asset('assets/icons/search-24px.png', width: 35),
              onPressed: () {},
            ),
          ],
          backgroundColor: const Color(0xFF001127),
        ),

        // <-- BODY: Carousel remains unchanged, below it we add horizontal lists
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              // 🔹 Existing Carousel (unchanged)
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  CarouselSlider.builder(
                    carouselController: _controller,
                    itemCount: imageList.length,
                    itemBuilder: (context, index, realIndex) {
                      final image = imageList[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(image, fit: BoxFit.cover, width: double.infinity),
                        ),
                      );
                    },
                    options: CarouselOptions(
                      height: 200.0,
                      autoPlay: true,
                      viewportFraction: 1,
                      onPageChanged: (index, reason) {
                        setState(() => activeIndex = index);
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: AnimatedSmoothIndicator(
                      activeIndex: activeIndex,
                      count: imageList.length,
                      effect: const ExpandingDotsEffect(
                        dotHeight: 8,
                        dotWidth: 8,
                        activeDotColor: Colors.white,
                        dotColor: Colors.grey,
                      ),
                      onDotClicked: (index) => _controller.animateToPage(index),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🔹 Feature Section
              buildSectionTitle("Feature"),
              buildHorizontalList(),

              const SizedBox(height: 10),

              // 🔹 Best Section
              buildSectionTitle("Best"),
              buildHorizontalList(),

              const SizedBox(height: 10),

              // 🔹 New Section
              buildSectionTitle("New"),
              buildHorizontalList(),

              const SizedBox(height: 24),
            ],
          ),
        ),

        drawer: Drawer(
  child: Column(
    children: [
      // Header
      DrawerHeader(
        decoration: BoxDecoration(
          color: const Color(0xFF001127),
          border: Border.all(color: const Color(0xFF001127)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/images/pexels-tim-savage-736716 (2).png'),
              ),
            ),
            const SizedBox(height: 0),
            const Text(
              'ناو: هەریاد محمد حسن',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
            const Text(
              'ژمارەی تەلەفۆن : ٠٧٥١١٤٥٦٧٨٩',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'ناونیشان: قەڵادزێ  ',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  const Icon(Icons.location_on, color: Color.fromARGB(255, 255, 255, 255), size: 15),  
                ],
              ),
            ),
          ],
        ),
      ),
      
      // Menu Items - This will expand to take all available space
      Expanded(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            ListTile(
              leading: Image.asset('assets/icons/login-24px.png', width: 30,),
              title: const Text('چوونە ژوورەوە', style: TextStyle(color: Color(0xFF001127)),),
            ),
            Divider(height: 1, color: Colors.grey[700]),
            ListTile(
              leading: Image.asset('assets/icons/supervised_user_circle-24px.png', width: 30,),
              title: const Text('دەربارەی ئێمە', style: TextStyle(color: Color(0xFF001127)),),
            ),
            Divider(height: 1, color: Colors.grey[700]),
            ListTile(
              leading: Image.asset('assets/icons/contact_page-24px.png', width: 30,),
              title: const Text('پەیوەندی کردن بە ئێمە', style: TextStyle(color: Color(0xFF001127),),),
            ),
            Divider(height: 1, color: Colors.grey[700]),
            // Add more menu items as needed...
          ],
        ),
      ),
      
      // Footer - This will always stay at the bottom
      Container(
        width: double.infinity,
         padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20), 
        
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/icons/snapchat.png',width: 40,color: Color(0xFF001127),),
            Image.asset('assets/icons/facebook-24px.png',width: 40,color: Color(0xFF001127),),
            Image.asset('assets/icons/instagram-sketched.png',width: 40,color: Color(0xFF001127),),
            
          ],
        ),
      ),
    ],
  ),
),


        bottomNavigationBar: CurvedNavigationBar(
          index: _selectedIndex,
          height: 60,
          backgroundColor: Colors.transparent,
          color: const Color(0xFF001127),
          buttonBackgroundColor: const Color(0xFF001127),
          animationDuration: const Duration(milliseconds: 300),
          items: items,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
  
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 255, 255, 255),
            ),
          ),
          const Text("More", style: TextStyle(color: Color.fromARGB(255, 127, 127, 127))),
        ],
      ),
    );
  }

  Widget buildHorizontalList() {
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF001127),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    'assets/images/two-man-holding-white-paper-1216589.png',
                    height: 100,
                    width: 140,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "ناو: هەریاد محمد حسن",
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const Text("ژمارەی تەلەفۆن : ٠٧٥١١٤٥٦٧٨٩",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                const Text("پیشە : جامچی",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          );
        },
      ),
    );
  }
}

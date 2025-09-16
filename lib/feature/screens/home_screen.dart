import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:travel_ui/data/location_data.dart';
import 'package:travel_ui/feature/screens/detail_screen.dart';
import 'package:travel_ui/feature/widgets/button_widget.dart';
import 'package:travel_ui/feature/widgets/card_home.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  String isSelected = 'Most Viewd';

  void selectCategory(String category) {
    setState(() {
      isSelected = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                UserProfile(
                  screenWidth: screenWidth,
                  screenHeight: screenHeight,
                ),
                SizedBox(height: screenHeight * 0.03),
                SearchBarSection(controller: TextEditingController()),
                SizedBox(height: screenHeight * 0.03),
                Row(
                  children: [
                    Text(
                      'Popular places',
                      style: GoogleFonts.poppins(
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'View all',
                      style: GoogleFonts.roboto(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.02),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CategotyButton(
                        title: 'Most Viewd',
                        isSelected: isSelected == 'Most Viewd',
                        onTap: () => selectCategory('Most Viewd'),
                      ),
                      CategotyButton(
                        title: 'Nearby',
                        isSelected: isSelected == 'Nearby',
                        onTap: () => selectCategory('Nearby'),
                      ),
                      CategotyButton(
                        title: 'Latest',
                        isSelected: isSelected == 'Latest',
                        onTap: () => selectCategory('Latest'),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(index: 0),
                            ),
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: -30,
                                offset: Offset(-5, 20),
                              ),
                            ],
                          ),
                          child: CardHome(
                            image: locations[0].imagePath,
                            title: locations[0].title,
                            subtitle: locations[0].subtitle,
                            city: locations[0].city,
                            country: locations[0].country,
                            rating: locations[0].rating,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.04),
                      // اضافه کردن سایه به CardHome دوم
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 10,
                              spreadRadius: -30,
                              offset: Offset(-5, 20),
                            ),
                          ],
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailScreen(index: 1),
                              ),
                            );
                          },
                          child: CardHome(
                            image: locations[1].imagePath,
                            title: locations[1].title,
                            subtitle: locations[1].subtitle,
                            city: locations[1].city,
                            country: locations[1].country,
                            rating: locations[1].rating,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFFFFFFFF),
        selectedItemColor: Color(0xFFFFFFFF),
        unselectedItemColor: Color(0xFF848282),
        showSelectedLabels: false,
        showUnselectedLabels: false,
        elevation: 0,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/icons/icon home.png',
                  color: _selectedIndex == 0 ? Colors.black : Color(0xFF848282),
                  fit: BoxFit.cover,
                  width: 20,
                  height: 20,
                ),
                SizedBox(height: 10),
                if (_selectedIndex == 0)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Column(
              children: [
                Image.asset(
                  'assets/icons/icon clock (1).png',
                  fit: BoxFit.cover,
                  color: _selectedIndex == 1 ? Colors.black : Color(0xFF848282),
                  width: 18,
                  height: 18,
                ),
                SizedBox(height: 10),
                if (_selectedIndex == 1)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Column(
              children: [
                Image.asset(
                  'assets/icons/icon heart.png',
                  fit: BoxFit.contain,
                  color: _selectedIndex == 2 ? Colors.black : Color(0xFF848282),
                  width: 18,
                  height: 18,
                ),
                SizedBox(height: 10),
                if (_selectedIndex == 2)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Column(
              children: [
                Image.asset(
                  'assets/icons/icon user.png',
                  fit: BoxFit.contain,
                  color: _selectedIndex == 3 ? Colors.black : Color(0xFF848282),
                  width: 18,
                  height: 18,
                ),
                SizedBox(height: 10),
                if (_selectedIndex == 3)
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}

class SearchBarSection extends StatelessWidget {
  const SearchBarSection({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      width: screenWidth,
      height: screenHeight * 0.07,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: Color(0xFFD2D2D2)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            SizedBox(
              height: screenHeight,
              width: screenWidth * 0.5,
              child: TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search places',
                  hintStyle: TextStyle(fontSize: screenWidth * 0.045),
                  hintMaxLines: 1,
                ),
                controller: controller,
              ),
            ),
            Spacer(),
            Text('|', style: TextStyle(color: Color(0xFFD2D2D2), fontSize: 32)),
            SizedBox(width: 15),
            SizedBox(
              height: 24,
              width: 24,
              child: ClipRRect(
                child: Image.asset(
                  'assets/icons/icon setting.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UserProfile extends StatelessWidget {
  const UserProfile({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Hi, Umut 👋',
              style: GoogleFonts.montserrat(
                fontSize: screenWidth * 0.073,
                fontWeight: FontWeight.w700,
              ),
            ),
            Spacer(),
            Column(
              children: [
                SizedBox(height: 10),
                Container(
                  height: screenHeight * 0.06,
                  width: screenHeight * 0.06,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    color: Color(0xFFE0E0E0),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset(
                      'assets/images/profile.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        Text(
          'Explore the world',
          style: GoogleFonts.inter(
            fontSize: screenWidth * 0.055,
            color: Color(0xFF888888),
          ),
        ),
      ],
    );
  }
}

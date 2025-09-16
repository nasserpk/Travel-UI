import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blurrycontainer/blurrycontainer.dart';

class CardDetail extends StatefulWidget {
  final String image;
  final String title;
  final String subtitle;
  final String city;
  final String country;
  final double rating;
  final int price;

  const CardDetail({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.city,
    required this.country,
    required this.rating,
    required this.price,
  });

  @override
  State<CardDetail> createState() => _CardDetailState();
}

class _CardDetailState extends State<CardDetail> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 0,
      child: Container(
        width: double.infinity,
        height: screenHeight * 0.46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: AssetImage(widget.image),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: 15,
              left: 15,
              child: BlurryContainer(
                blur: 6,
                borderRadius: BorderRadius.circular(50),
                width: 44,
                height: 44,
                color: Colors.black.withOpacity(0.5),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Image(
                      image: AssetImage('assets/icons/icon arrow left.png'),
                      color: Colors.white,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 15,
              right: 15,
              child: BlurryContainer(
                blur: 6,
                borderRadius: BorderRadius.circular(50),
                width: 44,
                height: 44,
                color: Colors.black.withOpacity(0.5),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isFavorite = !isFavorite; // Toggle favorite state
                    });
                  },
                  child: Center(
                    child: Image(
                      image: AssetImage('assets/icons/Archive.png'),
                      color: isFavorite ? Colors.white70 : Colors.white,
                      width: 20,
                      height: 20,
                    ),
                  ),
                ),
              ),
            ),
            BluryBox(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
              widget: widget,
            ),
          ],
        ),
      ),
    );
  }
}

class BluryBox extends StatelessWidget {
  const BluryBox({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.widget,
  });

  final double screenWidth;
  final double screenHeight;
  final CardDetail widget;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 35,
      left: 15,
      right: 15,
      child: BlurryContainer(
        elevation: 4,
        blur: 8,
        width: screenWidth * 0.099,
        height: screenHeight * 0.12,
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(15),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  widget.title,
                  style: GoogleFonts.roboto(
                    color: Colors.white,
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  widget.subtitle,
                  style: GoogleFonts.roboto(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.055,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Text(
                  'Price',
                  style: GoogleFonts.roboto(
                    color: Colors.white70,
                    fontSize: screenWidth * 0.038,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(
                  child: Image.asset(
                    'assets/icons/fi-rr-marker.png',
                    fit: BoxFit.cover,
                    height: screenHeight * 0.018,
                    width: screenWidth * 0.035,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  widget.city,
                  style: GoogleFonts.roboto(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 6),
                Text(
                  widget.country,
                  style: GoogleFonts.roboto(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                SizedBox(width: 4),
                Row(
                  children: [
                    Text(
                      '\$ ',
                      style: GoogleFonts.roboto(
                        color: Colors.grey,
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      widget.price.toString(),
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

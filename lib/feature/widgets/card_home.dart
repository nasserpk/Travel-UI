import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:blurrycontainer/blurrycontainer.dart';

class CardHome extends StatefulWidget {
  final String image;
  final String title;
  final String subtitle;
  final String city;
  final String country;
  final double rating;
  const CardHome({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.city,
    required this.country,
    required this.rating,
  });

  @override
  State<CardHome> createState() => _CardHomeState();
}

class _CardHomeState extends State<CardHome> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.only(right: 15.0, bottom: 15),
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 0,
        child: Container(
          width: screenWidth * 0.60,
          height: screenHeight * 0.4,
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
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  widget.image,
                  fit: BoxFit.cover,
                  width: screenWidth * 0.60,
                  height: screenHeight * 0.43,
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
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_outline,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 35,
                left: 15,
                right: 15,
                child: BlurryContainer(
                  elevation: 4,
                  blur: 8,
                  width: screenWidth * 0.090,
                  height: screenHeight * 0.099,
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
                          Icon(
                            Icons.star,
                            color: Colors.grey,
                            size: screenWidth * 0.04,
                          ),
                          SizedBox(width: 4),
                          Text(
                            widget.rating.toStringAsFixed(1),
                            style: GoogleFonts.roboto(
                              color: Colors.grey,
                              fontSize: screenWidth * 0.04,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 4),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

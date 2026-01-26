import 'package:badges/badges.dart' as badges;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:navigation_example/constants/app_image.dart';
import 'package:navigation_example/data/fashion_product.dart';
import 'package:navigation_example/models/fashion_model.dart';
import 'package:navigation_example/routes/app_routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int sliderIndex = 0;

  var storedItem = <String>[];
  void toggleBookmark(int index) async{
    var pref = await SharedPreferences.getInstance();
    setState(() {
      if(storedItem.contains("bookmark_$index")){
      storedItem.remove("bookmark_$index");
      }else{
        storedItem.add("bookmark_$index");
      }
    });
    pref.setStringList("bookmarkItem", storedItem);
  }
  void loadBookmark() async{
    var pref = await SharedPreferences.getInstance();
    var data = pref.getStringList("bookmarkItem") ?? [];
    setState(() {
      storedItem = data;
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadBookmark();
  }

  
/// Returns HTTP headers only for the domain that blocks unknown clients.
/// Replace 'problem-domain.com' with the real host of the failing image.
Map<String, String>? _headersForUrl(String url) {
  if (url.contains('problem-domain.com')) {
    return const {
      'User-Agent':
          'Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Mobile Safari/537.36',
      // If their CDN requires a Referer, uncomment and set to their site:
      // 'Referer': 'https://problem-domain.com',
    };
  }
  return null;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 20,),
                Text(
                  "GOOD\nMORNING!",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 50,
                    fontWeight: FontWeight.w500,
                    height: 1
                    
                  ),
                ),
                Text(
                  "Discover your unique with KHOR AV store!",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 20,),
                _buildCarousel(),
                SizedBox(height: 20,),
                _buildCategories(),
                SizedBox(height: 20,),
                Row(
                  children: [
                    Text(
                      "All Product",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 17,
                        color: Colors.black,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    Spacer(),
                    Text(
                      "View all",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 15,
                        color: Colors.black
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_right_outlined),
                    
                  ],
                ),
                SizedBox(height: 20,),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 290,
                  ),
                  itemCount: fashionProducts.length,
                  itemBuilder: (context, index) {
                    var productData = ProductModel.fromMap(fashionProducts[index]);
                    return _buildProductItem(context, productData, index);
                  },
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Bookmarks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      )
    );

  }

  // Widget _buildProductItem(BuildContext context, ProductModel productData, int index) {
  //   return Expanded(
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Expanded(
  //           child: Container(
  //             height: 290,
  //             width: double.infinity,
  //             clipBehavior: Clip.antiAliasWithSaveLayer,
  //             decoration: BoxDecoration(
  //               color: Color(0xffebebeb),
  //               borderRadius: BorderRadius.circular(20)
  //             ),
  //             child: Stack(
  //               children: [
  //                 GestureDetector(
  //                   onTap: () {
  //                     Navigator.pushNamed(
  //                       context,
  //                       AppRoutes.detailScreen,
  //                       arguments: productData,
  //                     );
  //                   },
                    
  //                   child: CachedNetworkImage(
  //                     maxWidthDiskCache: 600,
  //                     maxHeightDiskCache: 600,
  //                     memCacheWidth: 300,
  //                     memCacheHeight: 300,
  //                     imageUrl: productData.thumbnail,
  //                     fit: BoxFit.cover,
  //                     placeholder: (context, url) {
  //                       return Shimmer.fromColors(
  //                         baseColor: Color(0xffebebeb), 
  //                         highlightColor: Colors.grey,
  //                         child: Container(
  //                           decoration: BoxDecoration(
  //                             color: Color(0xffebebeb)
  //                           ),
  //                         ), 
                          
  //                       );
  //                     },
  //                   ),
  //                 ),
  //                 Positioned(
  //                   left: 15,
  //                   top: 15,
  //                   child: Container(
  //                     width: 40,
  //                     height: 17,
  //                     decoration: BoxDecoration(
  //                       color: Colors.red,
  //                       borderRadius: BorderRadius.circular(10)
  //                     ),
  //                     child: Center(
  //                       child: Text(
  //                         "${productData.discountPercentage.toString()}%",
  //                         style: GoogleFonts.spaceGrotesk(
  //                           fontSize: 10,
  //                           color: Colors.white,
                            
  //                         ),
  //                       ),
  //                     ),
  //                   ),
                    
  //                 ),
  //                 Positioned(
  //                   top: 10,
  //                   right: 10,
  //                   child: Bounceable(
  //                     scaleFactor: 0.5,
  //                     onTap: () {
  //                       toggleBookmark(index);
  //                       debugPrint("index : $index");
  //                     },
  //                     child: Icon(storedItem.contains("bookmark_$index")? Icons.bookmark: Icons.bookmark_outline)
  //                   )
  //                 )
  //               ],
  //             ),
  //           ),
  //         ),
  //         Text(
  //           productData.brand,
  //           maxLines: 1,
  //           style: GoogleFonts.spaceGrotesk(
  //             fontSize: 14,
  //             fontWeight: FontWeight.w500
  //           ),
  //         ),
  //         Text(
  //           productData.title,
  //           maxLines: 1,
  //           style: GoogleFonts.spaceGrotesk(
  //             fontSize: 17,
  //             fontWeight: FontWeight.w700
  //           ),
  //         ),
  //         Text(
  //           "Price: \$${productData.price}USD",
  //           maxLines: 1,
  //           style: GoogleFonts.spaceGrotesk(
  //             fontSize: 14,
  //             fontWeight: FontWeight.w500
  //           ),
  //         ),
  //         SizedBox(height: 20,),
  //       ],
  //     ),
  //   );
  // }
  
Widget _buildProductItem(BuildContext context, ProductModel productData, int index) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      AspectRatio(
        aspectRatio: 1, // keeps tiles consistent in GridView
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xffebebeb),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoutes.detailScreen,
                    arguments: productData,
                  );
                },
                child: CachedNetworkImage(
                  imageUrl: productData.thumbnail,
                  httpHeaders: _headersForUrl(productData.thumbnail),
                  memCacheWidth: 400,
                  memCacheHeight: 400,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: const Color(0xffebebeb),
                    highlightColor: Colors.grey,
                    child: Container(color: const Color(0xffebebeb)),
                  ),
                  errorWidget: (context, url, error) {
                    debugPrint('Image error for $url -> $error');
                    return const Center(
                      child: Icon(Icons.broken_image, color: Colors.red),
                    );
                  },
                ),
              ),
              Positioned(
                left: 15,
                top: 15,
                child: Container(
                  width: 40,
                  height: 17,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "${productData.discountPercentage}%",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 10,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Bounceable(
                  scaleFactor: 0.5,
                  onTap: () => toggleBookmark(index),
                  child: Icon(
                    storedItem.contains("bookmark_$index")
                        ? Icons.bookmark
                        : Icons.bookmark_outline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(
        productData.brand,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      Text(
        productData.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
      ),
      Text(
        "Price: \$${productData.price} USD",
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(height: 12),
    ],
  );
}

  Widget _buildCategories(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Categories",
          style: GoogleFonts.spaceGrotesk(
            fontSize: 17,
            color: Colors.black,
            fontWeight: FontWeight.bold
          ),
        ),
        SizedBox(height: 10,),
        SizedBox(
          height: 45,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              var productData = ProductModel.fromMap(fashionProducts[index]);
              return Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: BoxBorder.all(
                    color: Colors.black,
                    width: 1
                  ),
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Center(
                  child: Text(
                    productData.category,
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 14,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              );
            }, 
            separatorBuilder: (context, index) {
              return SizedBox(width: 10,);
            }, 
            itemCount: fashionProducts.length
          ),
        )
      ],
    );
  }
  Widget _buildCarousel() {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                sliderIndex = index;
              });
            },
            height: 200.0,
            viewportFraction: 0.9,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 3)
          ),
          items: [AppImage.slider1, AppImage.slider2, AppImage.slider3].map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                      image: AssetImage(i),
                      fit: BoxFit.cover
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                maxLines: 2,
                                "CREATE YOUR\nOWN TREND",
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 25,
                                  color: Colors.lime,
                                  fontWeight: FontWeight.w900,
                                  height: 1,
                                  
                                ),
                              ),
                              Spacer(),
                              Row(
                                children: [
                                  Spacer(),
                                  Container(
                                    width: 35,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle
                                    ),
                                    child: Icon(
                                      Icons.arrow_outward,
                                      fontWeight: FontWeight.bold,
                                      size: 20,
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Expanded(
                                    child: Container(
                                      
                                      height: 35,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(20)
                                      ),
                                      child: Center(
                                        child: Text(
                                          "DISCOVER MORE",
                                          style: GoogleFonts.spaceGrotesk(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                );
              },
            );
          }).toList(),
        ),
        SizedBox(height: 15,),
        AnimatedSmoothIndicator(    
          activeIndex: sliderIndex,
          count: 3,    
          effect: WormEffect(), 
        )    
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 55,
          height: 55,
          padding: EdgeInsets.all(8),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          decoration: BoxDecoration(
            color: const Color.fromARGB(142, 158, 158, 158),
            shape: BoxShape.circle
          ),
          child: Image.asset(
            AppImage.faceIcon,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 7,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Khom Somchhai",
              style: GoogleFonts.spaceGrotesk(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                height: 1.2
              ),
            ),
            Text(
              "Ready to shopping",
              style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                height: 1.2
              ),
            )
          ],
        ),
        Spacer(),
        _shoppingCartBadge(),
        // Icon(Icons.shopping_cart_outlined)
      ],
    );
  }
  Widget _shoppingCartBadge() {
    return badges.Badge(
      position: badges.BadgePosition.topEnd(top: 0, end: 3),
      badgeAnimation: badges.BadgeAnimation.slide(
          // disappearanceFadeAnimationDuration: Duration(milliseconds: 200),
          // curve: Curves.easeInCubic,
          ),
      showBadge: true,
      badgeStyle: badges.BadgeStyle(
        badgeColor: Colors.red,
      ),
      badgeContent: Text(
        "2".toString(),
        style: TextStyle(color: Colors.white),
      ),
      child: IconButton(icon: Icon(Icons.shopping_cart_outlined), onPressed: () {}),
    );
  }

}
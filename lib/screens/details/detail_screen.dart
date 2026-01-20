import 'package:badges/badges.dart' as badges;
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:navigation_example/models/fashion_model.dart';
import 'package:navigation_example/routes/app_routes.dart';

class DetailScreen extends StatefulWidget {
  
  const DetailScreen({super.key});
  

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late ProductModel data;
  bool isAllDesc = false;

  String selectSize = "S";
  // int selectIndex = 0;
  // List<String> size = ["S", "M", "L", "XL"];

  int quantity = 1;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    data = ModalRoute.of(context)!.settings.arguments as ProductModel;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Detail",
          style: GoogleFonts.spaceGrotesk(
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        leading: Bounceable(
          scaleFactor: 0.5,
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios)
        ),
        actions: [
          _shoppingCartBadge(),
          SizedBox(width: 10,),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              data.thumbnail,
            ),
            // SizedBox(height: 10,),
            SizedBox(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      maxLines: 1,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        height: 2
                        
                      ),
                      
                    ),
        
                    Row(
                      children: [
                        Text(
                          "Price: \$${data.price}USD",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          width: 65,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20)
                          ),
                          child: Center(
                            child: Text(
                              "${data.discountPercentage.toString()}%off",
                              style: GoogleFonts.spaceGrotesk(
                                color: Colors.white,
                                fontSize: 12
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10,),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isAllDesc = !isAllDesc;
                        });
                      },
                      child: Text(
                        data.description,
                        maxLines: isAllDesc ? null: 3,
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 15,
                          fontWeight: FontWeight.normal
                        ),
                      ),
                    ),
                    SizedBox(height: 15,),
                    Row(
                      children: [
                        Text(
                          "AVAILABLE:",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        SizedBox(width: 15,),
                        Text(
                          data.availabilityStatus.toString().toUpperCase(),
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color.fromARGB(255, 87, 193, 90)
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "TAG:",
                          
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        SizedBox(width: 15,),
                        Flexible(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              data.tags.join(", "),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "SKU:",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 16,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        SizedBox(width: 15,),
                        Text(
                          data.sku,
                          maxLines: 1,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15,),
                    Text(
                      "Size:   $selectSize",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        _buildSizeCustom(size: "S"),
                        SizedBox(width: 15,),
                        _buildSizeCustom(size: "M"),
                        SizedBox(width: 15,),
                        _buildSizeCustom(size: "L"),
                        SizedBox(width: 15,),
                        _buildSizeCustom(size: "XL"),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Container(
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: const Color.fromARGB(62, 158, 158, 158)
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  if (quantity > 1) {
                                    setState(() => quantity--);
                                  }
                                },
                              ),
                              Text(
                                quantity.toString(),
                                style:GoogleFonts.spaceGrotesk(
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() => quantity++);
                                },
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: 12),

                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              "Add to cart - \$${data.price}USD",
                              style: GoogleFonts.spaceGrotesk(
                                color: Colors.black,
                                fontWeight: FontWeight.w700
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Icon(Icons.bookmark_border_outlined)
                      ],
                    ),
                    SizedBox(height: 20,),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff0B5C5A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(
                            context, 
                            AppRoutes.checkoutScreen,
                            arguments: data,
                          );
                        },
                        child:Text(
                          "BUY NOW",
                          style: GoogleFonts.spaceGrotesk(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30,),
                    _footerRow(
                      Icons.local_shipping_outlined,
                      "Orders ship within 5 to 10 business days.",
                    ),

                    SizedBox(height: 12),

                    _footerRow(
                      Icons.verified_outlined,
                      "2 year warranty",
                    ),

                    SizedBox(height: 24),

                    Text(
                      "Returns Policy",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'You may return most new, unopened items within 30 days of delivery '
                      'for a full refund. We’ll also pay the return shipping costs if the '
                      'return is a result of our error (you received an incorrect or '
                      'defective item, etc.).',
                      style: GoogleFonts.spaceGrotesk(),
                    ),

                    SizedBox(height: 24),
                    Text(
                      'Shipping',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "We can ship to virtually any address in the world. Note that there "
                      "are restrictions on some products, and some products cannot be "
                      "shipped to international destinations.",
                      style: GoogleFonts.spaceGrotesk(),
                    ),

                    SizedBox(height: 24),
                    Row(
                      children: [
                        Icon(Icons.share_outlined),
                        SizedBox(width: 8),
                        Text(
                          "Share",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildSizeCustom({required String size}) {
  //   return Row(
      
  //     children: [
  //       GestureDetector(
  //         onTap: () {
            
  //           setState(() {
              
  //           });
  //         },
          
  //         child: Container(
  //           width: 30,
  //           height: 40,
  //           decoration: BoxDecoration(
  //             color: const Color.fromARGB(112, 158, 158, 158),
  //             borderRadius: BorderRadius.circular(8)
  //           ),
  //           child: Center(
  //             child: Text(
  //               size,
  //               style: GoogleFonts.spaceGrotesk(
  //               fontSize: 16,
  //               fontWeight: FontWeight.bold
  //             ),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }
  Widget _footerRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.spaceGrotesk(color: Colors.black87),
          ),
        ),
      ],
    );
  }
  Widget _buildSizeCustom({required String size}) {
    final bool isSelected = selectSize == size;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectSize = size;
        });
      },
      child: Container(
        width: 35,
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : const Color.fromARGB(62, 158, 158, 158),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            size,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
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
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:navigation_example/constants/app_image.dart';
import 'package:navigation_example/models/fashion_model.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late ProductModel data;
  // late String selectSize;
  bool isFree = true;
  double getTotal(){
    var total = data.price*1 - data.price*1*data.discountPercentage/100;
    return total;
  }
  double getPayment(){
    double payment = isFree? getTotal(): getTotal() + 1;
    return payment;
  }
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    data = ModalRoute.of(context)!.settings.arguments as ProductModel;
    // selectSize = ModalRoute.of(context)!.settings.arguments as String;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Checkout",
          style: GoogleFonts.spaceGrotesk(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Bounceable(
          scaleFactor: 0.5,
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios
          )
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderSummary(),
            SizedBox(height: 10,),
            _buildLine(),
            _buildDeliveryDetails(),
            _buildLine(),
            _buildDeliveryOptions(),
            SizedBox(height: 10,),
            _buildLine(),
            _buildPaymentMethod(),
            _buildLine(),
            _buildTotal(),
          ],
        ),
      ),
    );
  }
  Widget _buildLine(){
    return Container(
      width: double.infinity,
      height: 3,
      color: const Color.fromARGB(76, 158, 158, 158),
    );
  }
  Widget _buildOrderSummary(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Summary",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 22,
              fontWeight: FontWeight.w500
            ),
          ),
          SizedBox(height: 15,),
          SizedBox(
            height: 80,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    data.thumbnail,
                    // scale: 20,
                    
                  ),
                ),
                SizedBox(width: 10,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Text(
                            data.title,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Text(
                        "Fashion Trends",
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Size: XL",
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 12,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Text(
                      "\$${data.price}USD",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Container(
                      width: 80,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(78, 158, 158, 158),
                        borderRadius: BorderRadius.circular(20)
                      ),
                      child: Center(
                        child: Text(
                          "1",
                          style: GoogleFonts.spaceGrotesk(
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ),
                    ),
                    
                  ],
                )
              ],
            ),
          ),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Subtotal",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "\$${data.price}USD",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Delivery fee",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "\$1USD",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildDeliveryDetails(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Delivery Details",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: (){},
                child: Text(
                  "Change",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 2, 113, 102)
                  ),
                ),
              ),
            ],
          ),
          Text(
            "Mr. Khom Somchhai",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 1.5
            ),
          ),
          SizedBox(height: 10,),
          Text(
            "#16B, St.318, S/K Tuol Svaay Prey Muoy, Khan \nChamkaar Mon, Phnom Penh",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              height: 1.3
            ),
          ),
          SizedBox(height: 10,),
          Text(
            "+855 0987654321",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 1.5
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDeliveryOptions() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Delvery Options",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              // height: 1.5
            ),
          ),
          SizedBox(height: 10,),
          OutlinedButton(
            onPressed: (){
              setState(() {
                isFree = false;
              });
            }, 
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              side: isFree
              ? BorderSide(width: 1.3,color: const Color.fromARGB(255, 86, 85, 85))
              : BorderSide(width: 2.5,color: const Color.fromARGB(255, 2, 106, 96))
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 0,top: 10,bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              "Priority",
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                // height: 1.5
                                color: Colors.black
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Center(
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Text(
                              "20 mins",
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 15,
                                fontWeight: FontWeight.normal,
                                // height: 1.5
                                color: Colors.black
                              ),
                            ),
                          ],
                        ),
                        Text(
                              "Delivery directly to you with no stop in between",
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 11,
                                fontWeight: FontWeight.normal,
                                // height: 1.5
                                color: Colors.black
                              
                              ),
                              maxLines: 1,
                            ),
                      ],
                    ),
                  ),
                  Text(
                    "\$1USD",
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    ),
                  ),
                ],
              ),
            )
          ),
          SizedBox(height: 10,),
          OutlinedButton(
            onPressed: (){
              setState(() {
                isFree = true;
              });
            }, 
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              side: isFree
              ? BorderSide(width: 2.5,color: const Color.fromARGB(255, 86, 85, 85),)
              : BorderSide(width: 1.3,color: const Color.fromARGB(255, 2, 106, 96),)
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 0,top: 10,bottom: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          "Standard",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            // height: 1.5
                            color: Colors.black
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Center(
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              shape: BoxShape.circle
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text(
                          "40 mins",
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 15,
                            fontWeight: FontWeight.normal,
                            // height: 1.5
                            color: Colors.black
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "FREE",
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    ),
                  ),
                ],
              ),
            )
          )
        ],
      ),
    );
  }
  Widget _buildPaymentMethod(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Payment Methods",
            style: GoogleFonts.spaceGrotesk(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              // height: 1.5
            ),
          ),
          SizedBox(height: 10,),
          Bounceable(
            onTap: () {
              showModalBottomSheet(
                isScrollControlled: true,
                showDragHandle: true,
                context: context, 
                builder: (context) {
                  return SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.only(right: 20,left: 20, bottom: MediaQuery.of(context).viewInsets.bottom),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Offers",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Have KhorAvGifts to redeem?",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Enter your gift code to your surprisel",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 15,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                          SizedBox(height: 20,),
                          Text(
                            "Gift code",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextField(
                            decoration: InputDecoration(
                              hintText: "e.g.KK12345678",
                              hintStyle: GoogleFonts.spaceGrotesk(
                                color: Colors.grey
                              ),
                              enabledBorder: OutlineInputBorder(
                                
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide(
                                  width: 2,
                                  color: Colors.grey
                                )
                              ),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                  borderSide: BorderSide(
                                  width: 2,
                                  color: Colors.grey
                                )
                              )
                            ),
                            
                          ),
                          SizedBox(height: 60,),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color.fromARGB(255, 1, 105, 95)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Image.asset(
                      AppImage.dollar,
                      fit: BoxFit.cover,
                      
                    ),
                  ),
                ),
                SizedBox(width: 15,),
                Text(
                  "Cash On Delivery",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    // height: 1.5
                    color: Colors.black
                  ),
                ),
                Spacer(),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 20,
                ),
              ],
            ),
          ),
          SizedBox(height: 15,),
          Bounceable(
            onTap: () {
              showModalBottomSheet(
                showDragHandle: true,
                context: context, 
                builder: (context) {
                  return SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Payment Methods",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 25,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          Text(
                            "Linked Methods",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              height: 2
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(255, 1, 109, 99),
                                  shape: BoxShape.circle
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(7),
                                  child: Image.asset(
                                    AppImage.dollar,
                                    fit: BoxFit.cover,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Text(
                                "Cash On Delivery",
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 17
                                ),
                              ),
                              Spacer(),
                              Icon(Icons.check_circle, color: const Color.fromARGB(255, 1, 109, 99),)
                            ],
                          ),
                          SizedBox(height: 30,),
                          Text(
                            "Add Methods",
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 18,
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color.fromARGB(255, 1, 109, 99),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(7),
                                  child: Image.asset(
                                    AppImage.creditCard
                                  ),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Text(
                                "Cards",
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 17
                                ),
                              ),
                              Spacer(),
                              Icon(Icons.arrow_forward_ios,size: 16,)
                            ],
                          ),
                          SizedBox(height: 10,),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(40),
                                child: Image.asset(
                                  AppImage.abaIcon,
                                  width: 40,
                                  height: 40,
                                ),
                              ),
                              SizedBox(width: 10,),
                              Text(
                                "ABA PAY",
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 17
                                ),
                              ),
                              Spacer(),
                              Icon(Icons.arrow_forward_ios,size: 16,)
                            ],
                          ),
                          SizedBox(height: 40,),
                          
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color.fromARGB(255, 1, 105, 95)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: Image.asset(
                      AppImage.voucher,
                      fit: BoxFit.cover,
                      
                    ),
                  ),
                ),
                SizedBox(width: 15,),
                Text(
                  "User Offer",
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    // height: 1.5
                    color: Colors.black
                  ),
                ),
                Spacer(),
                Icon(
                  Icons.arrow_forward_ios_outlined,
                  size: 20,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildTotal(){
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Total",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  // height: 1.5
                  color: Colors.black
                ),
              ),
              SizedBox(width: 5,),
              Text(
                "(INV-#642542)",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.normal,
                  // height: 1.5
                  color: Colors.black
                ),
              ),
              Spacer(),
              Text(
                getPayment().toStringAsFixed(3),
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                "Yay, you've saved \$${(data.price*1 - getPayment()).toStringAsFixed(3)}",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12,
                ),
              ),
              Spacer(),
              Text(
                "\$${(data.price*1).toStringAsFixed(3)}",
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 12,
                  textStyle: TextStyle(
                    decoration: TextDecoration.lineThrough,
                  )
                ),
                
              ),
            ],
          ),
          SizedBox(height: 20,),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: (){}, 
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)
                ),
                backgroundColor: const Color.fromARGB(255, 2, 99, 89),
                foregroundColor: Colors.white
              ),
              child: Text(
                "Place Order",
                style: GoogleFonts.spaceGrotesk(
                  fontWeight: FontWeight.bold,
                  fontSize: 20
                ),
              )
            ),
          ),
          SizedBox(height: 30,),
        ],
      ),
    );
  }
}
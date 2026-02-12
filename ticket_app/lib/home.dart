import 'package:flutter/material.dart';
import 'payment.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          'Ticketing App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
          ),
          backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView.separated(
          itemCount: 5,
          separatorBuilder: (context, index) => SizedBox(height: 15),
          itemBuilder: (context, index) =>  Container(
          padding: EdgeInsets.all(20),
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Tiket untuk Dewasa",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Reguler",
                style: TextStyle(
                  color: Colors.grey, 
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Rp. 450.000",
                    style: TextStyle(
                      color: Colors.blue[700],
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                    ),
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentPage()));
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.shopping_cart_checkout,
                          color: Colors.white,
                        ),
                        SizedBox(width: 5),
                        Text(
                          "Beli",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        )
      //   child: Column(
      //     children: [
      //       Container(
      //         padding: EdgeInsets.all(20),
      //         decoration: BoxDecoration(
      //           color: Colors.white,
      //           borderRadius: BorderRadius.circular(10),
      //         ),
      //         child: Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //           children: [
      //             Text(
      //               "Tiket untuk Dewasa",
      //               style: TextStyle(
      //                 fontWeight: FontWeight.w600,
      //               ),
      //             ),
      //             Text(
      //               "Reguler",
      //               style: TextStyle(
      //                 fontWeight: FontWeight.w400,
      //               ),
      //             ),
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               children: [
      //                 Text (
      //                   "Rp. 300.000",
      //                   style: TextStyle(
      //                     fontSize: 20,
      //                     fontWeight: FontWeight.w700,
      //                     color: Color.fromARGB(255, 34, 105, 213),
      //                   ),
      //                 ),
      //                 ElevatedButton(
      //                   onPressed: () {},
      //                   child: Row(
      //                     children: [
      //                       Icon(
      //                         Icons.shopping_cart,
      //                         color: Color.fromARGB(255, 34, 105, 213),
      //                         ),
      //                       Text("Beli"),
      //                     ],
      //                   ),
      //                 ),
      //               ],
      //             )
      //           ],
      //         ),
      //       )
      //     ],
      //   ),
      ),
      );
  }
}
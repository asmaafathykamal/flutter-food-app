import 'package:flutter/material.dart';

class FoodCard extends StatelessWidget {

  final String name;
  final String image;
  final double price;


  const FoodCard({
    super.key,
    required this.name,
    required this.image,
    required this.price,
  });


  @override
  Widget build(BuildContext context) {

    return Container(
      width: 180,

      margin: const EdgeInsets.only(right: 15),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
            offset: Offset(0,5),
          )

        ],
      ),


      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [


          ClipRRect(

            borderRadius:
                const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),


            child: Image.network(

              image,

              height: 120,

              width: double.infinity,

              fit: BoxFit.cover,

            ),
          ),


          Padding(

            padding:
                const EdgeInsets.all(12),

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [


                Text(
                  name,

                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),


                const SizedBox(height: 8),


                Text(
                  "\$$price",

                  style: TextStyle(
                    color:
                      Theme.of(context)
                      .colorScheme
                      .primary,

                    fontWeight:
                        FontWeight.bold,
                  ),
                )

              ],
            ),
          )

        ],
      ),
    );
  }
}
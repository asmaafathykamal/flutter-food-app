import 'package:flutter/material.dart';

import '../models/category_model.dart';


class CategoryCard extends StatelessWidget {

  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;


  const CategoryCard({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);


    return GestureDetector(

      onTap: onTap,


      child: Container(

        width: 110,

        margin:
            const EdgeInsets.only(right: 12),


        decoration: BoxDecoration(

          color: isSelected
              ? theme.colorScheme.primary
              : Colors.white,


          borderRadius:
              BorderRadius.circular(18),


          boxShadow: const [

            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0,4),
            )

          ],

        ),


        child: Column(

          mainAxisAlignment:
              MainAxisAlignment.center,


          children: [


            ClipOval(

              child: Image.network(

                category.image,

                height: 55,

                width: 55,

                fit: BoxFit.cover,

              ),

            ),



            const SizedBox(height: 10),



            Text(

              category.name,

              maxLines: 1,

              overflow:
                  TextOverflow.ellipsis,


              style: TextStyle(

                fontWeight:
                    FontWeight.bold,


                color: isSelected
                    ? Colors.white
                    : Colors.black,

              ),
            ),

          ],

        ),

      ),

    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneaka_sa/models/cart.dart';
import 'package:sneaka_sa/models/shoe.dart';
import 'package:sneaka_sa/widgets/shoe_tile.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  //Add item to cart
  void addShoeToCart(BuildContext context, Shoe shoe) {
    //add item
    context.read<Cart>().addToCart(shoe);

    //show feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Added to Cart Successfully"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.green[400],
        margin: EdgeInsets.only(top: 10, left: 10, right: 10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Consumer<Cart>(
        builder: (context, value, child) => Column(
          children: [
            //search bar
            Container(
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Search", style: TextStyle(color: Colors.grey)),
                  Icon(Icons.search, color: Colors.grey),
                ],
              ),
            ),

            //message
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: Text(
                "Style that outlasts the trend",
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),

            //hot picks
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Hot Picks 🔥",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.only(right: 25),
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  //create a shoe
                  Shoe shoe = value.getShopItems()[index];
                  return ShoeTile(
                    shoe: shoe,
                    onTap: () => addShoeToCart(context, shoe),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Divider(color: Colors.grey[300]),
            ),
          ],
        ),
      ),
    );
  }
}

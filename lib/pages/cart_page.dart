import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneaka_sa/models/cart.dart';
import 'package:sneaka_sa/models/shoe.dart';
import 'package:sneaka_sa/widgets/individual_cart_item.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Consumer<Cart>(
        builder: (context, value, child) => Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25, top: 25),
              child: Text(
                "My Cart",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 24),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: value.getCart().length,
                itemBuilder: (context, index) {
                  Shoe shoe = value.userCart[index];
                  return IndividualCartItem(shoe: shoe);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneaka_sa/models/cart.dart';
import 'package:sneaka_sa/models/shoe.dart';

class IndividualCartItem extends StatefulWidget {
  final Shoe shoe;
  const IndividualCartItem({super.key, required this.shoe});

  @override
  State<IndividualCartItem> createState() => _IndividualCartItemState();
}

class _IndividualCartItemState extends State<IndividualCartItem> {
  //removeItem
  void removeFromCart(Shoe shoe) {
    context.read<Cart>().removeFromCart(shoe);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: EdgeInsets.all(6),
        margin: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 14),
          leading: Image.asset(widget.shoe.imagePath),
          title: Text(widget.shoe.name),
          subtitle: Text("R${widget.shoe.price}"),
          trailing: IconButton(
            onPressed: () => removeFromCart(widget.shoe),
            icon: Icon(Icons.delete),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:sneaka_sa/models/shoe.dart';

class Cart extends ChangeNotifier {
  //list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Bathu',
      price: '1999.00',
      imagePath: 'lib/images/bathu.png',
      description: 'NDOFAYA 011',
    ),
    Shoe(
      name: 'Chekich',
      price: '2500.00',
      imagePath: 'lib/images/chekich.png',
      description: 'MIRROR - ALL BLACK',
    ),
    Shoe(
      name: 'Koena',
      price: '1099.99',
      imagePath: 'lib/images/koena.png',
      description: 'THE MOGORE SUPERCHARGER',
    ),
    Shoe(
      name: 'Konkhe 14',
      price: '1500.00',
      imagePath: 'lib/images/konkhe.png',
      description: 'UNISEX NET MESH EDITION',
    ),
    Shoe(
      name: 'Spelete',
      price: '1299.00',
      imagePath: 'lib/images/spelete.png',
      description: 'FURURE EDITION',
    ),
  ];

  //list of items in user cart
  List<Shoe> userCart = [];

  //get list of shoes for sale
  List<Shoe> getShopItems() {
    return shoeShop;
  }

  //get cart
  List<Shoe> getCart() {
    return userCart;
  }

  //add items to cart
  void addToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //remove item from cart
  void removeFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}

import 'package:tib/modul/aihan.dart';
import 'package:flutter/material.dart';

class Kard extends ChangeNotifier {
  List<Aihan> aihanShop = [
    Aihan(
      name: 'banana',
      price: '2.00',
      imagePath: 'lib/images/uchiha-restaurant.jpg',
      description: ' order agora',
    ),
    Aihan(
      name: 'durian',
      price: '2.00',
      imagePath: 'lib/images/uchiha-restaurant.jpg',
      description: ' order agora',
    ),
    Aihan(
      name: 'alpokat',
      price: '2.00',
      imagePath: 'lib/images/uchiha-restaurant.jpg',
      description: ' order agora',
    ),
    Aihan(
      name: 'semangka',
      price: '2.00',
      imagePath: 'lib/images/uchiha-restaurant.jpg',
      description: ' order agora',
    ),
    Aihan(
      name: 'nanas',
      price: '2.00',
      imagePath: 'lib/images/uchiha-restaurant.jpg',
      description: ' order agora',
    ),
  ];

  List<Aihan> userCard = [];

  List<Aihan> getAihanList() {
    return aihanShop;
  }

  List<Aihan> getUserCard() {
    return userCard;
  }

  void addItemToCard(Aihan aihan) {
    userCard.add(aihan);
  }

  void removeItemFromCard(Aihan aihan) {
    userCard.remove(aihan);
  }
}
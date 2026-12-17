import 'package:flutter/material.dart';

import '../models/product.dart';

const List<Product> sampleProducts = <Product>[
  Product(
    id: 1,
    title: 'Смартфон',
    description: 'Компактний смартфон з яскравим екраном і швидкою зарядкою.',
    price: 12999,
    icon: Icons.smartphone,
  ),
  Product(
    id: 2,
    title: 'Ноутбук',
    description: 'Легкий ноутбук для навчання, програмування та роботи.',
    price: 31999,
    icon: Icons.laptop,
  ),
  Product(
    id: 3,
    title: 'Навушники',
    description: 'Бездротові навушники з шумозаглушенням.',
    price: 2499,
    icon: Icons.headphones,
  ),
  Product(
    id: 4,
    title: 'Смарт-годинник',
    description: 'Відстежує активність, сон і сповіщення зі смартфона.',
    price: 4999,
    icon: Icons.watch,
  ),
  Product(
    id: 5,
    title: 'Планшет',
    description: 'Планшет для читання, відео та малювання.',
    price: 14999,
    icon: Icons.tablet_mac,
  ),
  Product(
    id: 6,
    title: 'Камера',
    description: 'Камера для фото та відео з оптичною стабілізацією.',
    price: 18999,
    icon: Icons.photo_camera,
  ),
];

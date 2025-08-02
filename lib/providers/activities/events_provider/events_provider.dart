import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ir_mobile_app/models/event/event_model.dart';

final eventsProvider = Provider<List<EventModel>>((ref) {
  return [
    EventModel(
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAsi1XZEuGZv0zd9K20XijWACTzLT9HZqOtA&s',
      name: 'Women of STAC Summer Meeting 2024',
      location: '1000 rue Saint-Denis, Montréal, H2X 0A9 Montréal',
      date: 'Thu, Aug 20',
      time: '11:30 AM EDT',
      isFavorite: false,
      price: 3.50,
      followers: 120,
    ),
    EventModel(
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAsi1XZEuGZv0zd9K20XijWACTzLT9HZqOtA&s',
      name: 'Tech Innovation Summit 2024',
      location: '123 Tech Avenue, San Francisco, CA 94107',
      date: 'Wed, Sep 15',
      time: '9:00 AM PDT',
      isFavorite: false,
      price: 25.00,
      followers: 200,
    ),
    EventModel(
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAsi1XZEuGZv0zd9K20XijWACTzLT9HZqOtA&s',
      name: 'Annual Art Festival 2024',
      location: '456 Arts Street, New York, NY 10001',
      date: 'Sat, Oct 10',
      time: '12:00 PM EDT',
      isFavorite: true,
      price: 15.00,
      followers: 500,
    ),
  ];
});

import './services_model.dart';

class Doctor {
  String name;
  String image;
  List<String> services;
  double distance;

  Doctor({
    required this.distance,
    required this.image,
    required this.name,
    required this.services,
  });
}

var doctors = <Doctor>[
  Doctor(
    distance: 10,
    image: 'assets/image/drstone.png',
    name: 'Dr. Stone',
    services: [Services.vaccine, Services.sugary],
  ),
  Doctor(
    distance: 5,
    image: 'assets/image/drstrange.png',
    name: 'Dr. Strange',
    services: [Services.vaccine, Services.sugary],
  ),
  Doctor(
    distance: 5,
    image: 'assets/image/drstrange.png',
    name: 'Dr. Strange',
    services: [Services.vaccine, Services.sugary],
  ),
  Doctor(
    distance: 5,
    image: 'assets/image/drstrange.png',
    name: 'Dr. Strange',
    services: [Services.vaccine, Services.sugary],
  ),
  Doctor(
    distance: 5,
    image: 'assets/image/drstrange.png',
    name: 'Dr. Strange',
    services: [Services.vaccine, Services.sugary],
  ),
];

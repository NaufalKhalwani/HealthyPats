import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/doctor_model.dart';
import '../models/services_model.dart';

import '../widget/bottom_bar.dart';

var selectService = 0;

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const routName = '/homePage';

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: theme.surface,
      extendBody: true,
      appBar: AppBar(automaticallyImplyLeading: false, toolbarHeight: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _greetings(),
              _cart(),
              SizedBox(height: 22),
              _search(),
              SizedBox(height: 22),
              _services(),
              SizedBox(height: 22),
              _productVaccine(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomBar(),
    );
  }

  ListView _productVaccine() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 22),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) => SizedBox(height: 11),
      itemCount: doctors.length,
      itemBuilder: (context, index) {
        final doctor = doctors[index];
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 5, vertical: 20),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF35385A).withOpacity(0.12),
                blurRadius: 30,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Image.asset(doctor.image, height: 88, width: 103),
              SizedBox(width: 5),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Colors.blueGrey,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Service: ${doctor.services.join(', ')}',
                    style: TextStyle(color: Colors.blueGrey),
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.add_location, color: Colors.grey, size: 14),
                      SizedBox(width: 7),
                      Text(
                        '${doctor.distance}km',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        'Available for: Cat and Dog',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.greenAccent,
                        ),
                      ),
                      SizedBox(width: 20),
                      Row(
                        children: [
                          Icon(Icons.pets, color: Colors.greenAccent, size: 14),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  SizedBox _services() {
    return SizedBox(
      height: 32,
      // color: Colors.cyan,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 22),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => SizedBox(width: 15),
        itemCount: Services.all().length,
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: selectService == index
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
              border: selectService == index
                  ? BoxBorder.all(
                      color: Color(0xFFF1E5E5).withOpacity(.22),
                      width: 2,
                    )
                  : null,
            ),

            child: InkWell(
              onTap: () {},
              child: Center(
                child: Text(
                  Services.all()[index],
                  style: TextStyle(
                    color: selectService == index ? Colors.white : Colors.grey,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Padding _search() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey[200],
          prefixIcon: Icon(Icons.search, color: Color(0xFFCACACA)),
          hint: Text(
            'Find best vaccinate, treatment...',
            style: TextStyle(
              color: Color(0xFFCACACA),
              height: 150 / 100,
              fontWeight: FontWeight.bold,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  AspectRatio _cart() {
    return AspectRatio(
      aspectRatio: 336 / 184,
      child: Container(
        clipBehavior: Clip.hardEdge,
        margin: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.deepPurple.shade300,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Stack(
          children: [
            Image.asset(
              'assets/image/cat.jpg',
              height: double.maxFinite,
              width: double.maxFinite,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'Your',
                      style: TextStyle(color: Colors.black, fontSize: 15),
                      children: [
                        TextSpan(
                          text: ' Catrine ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' will get \n Grooming '),
                        TextSpan(
                          text: ' tomorrow\n at 07.00 am!',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white.withOpacity(0.12),
                    ),
                    child: Text(
                      'See details',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _greetings() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Hello, Human!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.deepPurpleAccent,
                  size: 24,
                ),
              ),
              Positioned(
                right: 7,
                top: 8,
                child: Container(
                  height: 15,
                  width: 15,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(7.5),
                    color: Colors.red,
                  ),
                  child: Center(
                    child: Text(
                      '2',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

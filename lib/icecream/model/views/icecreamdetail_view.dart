import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:learn_flutter/icecream/icecream.dart';

class IcecreamdetailView extends StatelessWidget {
  const IcecreamdetailView({super.key, required this.icecream});

  final Icecreams icecream;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(icecream.flavor!)),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Row(
                children: [
                  Hero(
                    tag: icecream.image!,
                    child: CircleAvatar(
                      radius: 100,
                      backgroundImage: CachedNetworkImageProvider(
                        icecream.image!,
                      ),
                      // fit: BoxFit.cover,
                      // color: Colors.deepOrange.withOpacity(0.5),
                      // colorBlendMode: BlendMode.color,
                      // width: MediaQuery.sizeOf(context).width,
                      // height: 300,
                    ),
                  ),
                  //  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "\$${icecream.price.toString()}",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                icecream.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 20),

              Text(
                "Toppings for you",

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(
                height: 100,
                child: ListView.builder(
                  // shrinkWrap: true,
                  itemBuilder: (context, index) {
                    //   final toppings = selectedicecream!.toppings![index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Chip(
                        label: Text(icecream.toppings![index]),
                        backgroundColor: Colors.grey.shade400,
                      ),
                    );
                  },

                  scrollDirection: Axis.horizontal,

                  itemCount: icecream.toppings!.length,
                ),
              ),
              SizedBox(height: 20),

              Text(
                "Ingredients",

                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),

              ListView.builder(
                controller: ScrollController(),
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final ing = icecream.ingredients![index];
                  return Card(
                    child: ListTile(
                      title: Text(ing.name!),
                      subtitle: Text("Quantity -${ing.quantity}"),
                    ),
                  );
                },

                itemCount: icecream.ingredients!.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

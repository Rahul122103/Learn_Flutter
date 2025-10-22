import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_flutter/icecream/icecream.dart';
import 'package:learn_flutter/icecream/model/views/icecreamdetail_view.dart';

class IcecreamView extends StatelessWidget {
  const IcecreamView({super.key});

  // dynamic decodeicecream;
  // Map<String, dynamic>? decodeicecream;

  Future<List<Icecreams>?> loadicecream() async {
    final rowicream = await rootBundle.loadString("assets/icecream.json");
    await Future.delayed(Duration(seconds: 1));

    final icecreams = icecreamDataFromJson(rowicream);
    return icecreams.icecreams;

    // print(decodeicecream);
  }

  @override
  Widget build(BuildContext context) {
    Icecreams? selectedicecream;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Icecream",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),

          Text(
            "We have something yummy for you",
            style: Theme.of(context).textTheme.bodySmall,
          ),
          SizedBox(height: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                FutureBuilder<List<Icecreams>?>(
                  future: loadicecream(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: const CircularProgressIndicator.adaptive(),
                      );
                    } else if (snapshot.hasData) {
                      final icecreams = snapshot.data;
                      selectedicecream = icecreams![0];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            // height: 100,
                            width: MediaQuery.sizeOf(context).width,
                            height: MediaQuery.sizeOf(context).height / 2,

                            //width: double.infinity,
                            child: ListView.builder(
                              // shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final icecream = icecreams[index];

                                return InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            IcecreamdetailView(
                                              icecream: icecream,
                                            ),
                                      ),
                                    );
                                  },
                                  child: SizedBox(
                                    // icecream card - learning purpose
                                    width: 200,
                                    child: Card(
                                      clipBehavior: Clip.hardEdge,
                                      color: Colors.orange.shade100,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          Hero(
                                            tag: icecream.image!,
                                            child: CachedNetworkImage(
                                              imageUrl: icecream.image!,
                                              fit: BoxFit.cover,
                                              color: Colors.deepOrange
                                                  .withOpacity(0.5),
                                              colorBlendMode: BlendMode.color,
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.bottomLeft,
                                            child: Container(
                                              padding: const EdgeInsets.all(16),
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(16),
                                                  bottomRight: Radius.circular(
                                                    16,
                                                  ),
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    icecream.flavor!,
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(
                                                    "\$${icecream.price.toString()}",
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },

                              scrollDirection: Axis.horizontal,

                              itemCount: icecreams.length,
                            ),
                          ),
                          SizedBox(height: 20),
                        ],
                      );
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    } else {
                      return const Text("No data");
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

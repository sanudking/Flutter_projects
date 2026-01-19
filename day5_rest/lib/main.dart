import 'package:day5_rest/api_service.dart';
import 'package:day5_rest/product_model.dart';
import 'package:flutter/material.dart';
import 'package:day5_rest/product_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF011526),
        appBar: AppBar(
          title: const Text(
            "ROBO Ma-r-ket",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              color: Colors.cyanAccent,
            ),
          ),
          backgroundColor: Colors.black,
          centerTitle: true,

        ),
        body: FutureBuilder<List<Product>>(
            future: ApiService().fetchProducts(), builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          else if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          else {
            final products = snapshot.data!;
            return Column(
              children: [
                const SizedBox(height: 24),
                Expanded(
                  child: Container(

                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // 2 items per row
                        crossAxisSpacing: 10, // horizontal gap
                        mainAxisSpacing: 10, // vertical gap
                        childAspectRatio: 1.1, // card height/width ratio
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return Card.outlined(
                          color: const Color(0xFF012E40),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(color: Colors.tealAccent),),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ProductDetailPage(
                                              product: products[index]),
                                    ),
                                  );
                                },
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 8),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        products[index].thumbnail,
                                        width: 80,
                                        height: 80,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      products[index].title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.cyanAccent,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Text("₹ ${(products[index].price * 10)}"
                                    ,style: TextStyle(color: Colors.cyanAccent),),
                                  ],
                                ),
                              ),
                            );
                        },
                    ),
                  ),
                ),
              ],
            );
          }
        })
    );
  }
}
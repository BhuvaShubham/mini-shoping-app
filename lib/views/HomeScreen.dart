import 'package:flutter/material.dart' show AppBar, BoxDecoration, BoxShape, BuildContext, Center, CircularProgressIndicator, Colors, Container, EdgeInsets, GridView, Icon, IconButton, Icons, MaterialPageRoute, Navigator, Positioned, Scaffold, SliverGridDelegateWithFixedCrossAxisCount, Stack, State, StatefulWidget, Text, TextStyle, Widget;
import 'package:provider/provider.dart';
import 'package:mini_shopping_app/viewmodel/Product ViewModel.dart';
import 'package:mini_shopping_app/widgets/Product Card Widget.dart';
import 'package:mini_shopping_app/views/Cart Screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductViewModel>(context, listen: false).loadProducts();
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductViewModel>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              if (provider.cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red,
                    ),
                    child: Text(
                      provider.cart.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      body: provider.products.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: provider.products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return ProductCard(product: provider.products[index]);
        },
      ),
    );
  }
}
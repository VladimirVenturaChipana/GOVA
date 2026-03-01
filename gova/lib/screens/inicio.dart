import 'package:flutter/material.dart';
import 'package:gova/screens/tienda/store.dart';
import 'package:gova/screens/ventas/sales.dart';
import 'package:gova/services/auth/auth.dart';
import 'package:gova/screens/inventario/inventory.dart';

class HomeScreen extends StatefulWidget {
  final String userId;
  const HomeScreen({super.key, required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<String> titles = ["Tienda", "Inventario", "Ventas"];

  List<Widget> screens = [StoreScreen(), InventoryScreen(), SalesScreen()];

  int currentPageIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[currentPageIndex], style: Theme.of(context).textTheme.titleLarge),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
          IconButton(
            onPressed: () => logoutFromGoogle(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: IndexedStack(index: currentPageIndex, children: screens,),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store),
            label: 'Tienda',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2),
            label: 'Inventario',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Ventas',
          ),
        ],
        selectedIndex: currentPageIndex,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
      ),

    );
  }
}
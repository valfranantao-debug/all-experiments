import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Food Delivery'),
      ),
      drawer: AppDrawer(),
      body: DefaultTabController(
        length: 3, // Number of tabs
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              tabs: [
                Tab(text: 'Home'),
                Tab(text: 'Search'),
                Tab(text: 'Orders'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              HomeTab(),
              SearchTab(),
              OrdersTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.orange,
            ),
            child: Text(
              'Food Delivery App',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: Text('Profile'),
            onTap: () {
              // Navigate to profile page (you can implement profile functionality)
            },
          ),
          ListTile(
            title: Text('Cart'),
            onTap: () {
              // Navigate to cart page
            },
          ),
          ListTile(
            title: Text('Logout'),
            onTap: () {
              // Logout functionality
            },
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,  // For example, 5 restaurants
      itemBuilder: (context, index) {
        return ListTile(
          title: Text('Restaurant ${index + 1}'),
          subtitle: Text('Cuisine Type'),
          trailing: Icon(Icons.arrow_forward),
          onTap: () {
            // Navigate to restaurant details page (implement later)
          },
        );
      },
    );
  }
}

class SearchTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Search for food or restaurants here'),
    );
  }
}

class OrdersTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Order> orders = [
      Order(
        restaurantName: 'Pizza Hut',
        items: ['Pepperoni Pizza', 'Garlic Bread'],
        status: 'Delivered',
      ),
      Order(
        restaurantName: 'Burger King',
        items: ['Whopper', 'Fries'],
        status: 'In Progress',
      ),
      Order(
        restaurantName: 'Sushi World',
        items: ['California Roll', 'Miso Soup'],
        status: 'Delivered',
      ),
    ];

    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: EdgeInsets.all(8.0),
          child: ListTile(
            title: Text(order.restaurantName),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Items: ${order.items.join(', ')}'),
                Text('Status: ${order.status}'),
              ],
            ),
            trailing: Icon(Icons.arrow_forward),
            onTap: () {
              // Navigate to order details page
            },
          ),
        );
      },
    );
  }
}

class Order {
  final String restaurantName;
  final List<String> items;
  final String status;

  Order({
    required this.restaurantName,
    required this.items,
    required this.status,
  });
}

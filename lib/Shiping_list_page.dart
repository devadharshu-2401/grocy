import 'package:flutter/material.dart';

class ShoppingListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                "Your Shopping List",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Shopping List Section",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.black),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Text("Add Item", style: TextStyle(color: Colors.black)),
                        Icon(Icons.arrow_forward, color: Colors.black),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // Shopping List Items
              _buildShoppingItem("Broccoli", "1 lb", "₹50.5", "StoreA",
                  Icons.check_box_outline_blank),
              _buildShoppingItem("Bread", "1 Loaf", "₹25.00", "StoreB",
                  Icons.check_box_outline_blank),

              SizedBox(height: 20),

              // Category Filters
              Text("Category Filters",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children: [
                  _buildCategoryChip("Vegetables"),
                  _buildCategoryChip("Dairy"),
                  _buildCategoryChip("Meat"),
                  _buildCategoryChip("Grains"),
                  _buildCategoryChip("Snacks"),
                ],
              ),
              SizedBox(height: 20),

              // Store-wise Price Breakdown
              Text("Store-wise Price Breakdown",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildStoreRow("Store A", Icons.shopping_cart),
              _buildStoreRow("Store B", Icons.storefront),
              _buildStoreRow("Store C", Icons.shopping_bag),
              SizedBox(height: 20),

              // Suggested Alternatives
              Text("Suggested Alternatives",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              _buildSuggestionCard(),

              SizedBox(height: 20),

              // Budget Tracking
              Text("Budget Tracking",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBudgetCard("Planned Budget", "₹XX.XX"),
                  _buildBudgetCard("Current Total", "₹YY.YY"),
                  _buildBudgetCard("Savings Achieved", "₹ZZ.ZZ"),
                ],
              ),
              SizedBox(height: 20),

              // Checkout Buttons
              OutlinedButton(
                onPressed: () {

                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.black),
                  minimumSize: Size(double.infinity, 50),
                ),
                child:
                Text("Proceed to Checkout", style: TextStyle(fontSize: 16)),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: Size(double.infinity, 50),
                ),
                child: Text("Download/Print List",
                    style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
              SizedBox(height: 20),

              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildFooterIcon(Icons.link, "Quick Links"),
                  _buildFooterIcon(Icons.phone_android, "Social Media"),
                  _buildFooterIcon(Icons.phone, "Contact Support"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for Shopping List Item
  Widget _buildShoppingItem(
      String name, String quantity, String price, String store, IconData icon) {
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset("assets/${name.toLowerCase()}.png",
                  width: 30, height: 30, errorBuilder: (_, __, ___) {
                    return Icon(Icons.fastfood, size: 30);
                  }),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(quantity, style: TextStyle(color: Colors.grey)),
                ],
              ),
            ],
          ),
          Column(
            children: [
              Text(price,
                  style:
                  TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("($store)", style: TextStyle(color: Colors.grey)),
            ],
          ),
          Icon(icon, color: Colors.grey),
        ],
      ),
    );
  }

  // Widget for Category Filter Chip
  Widget _buildCategoryChip(String label) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.grey[200],
    );
  }

  // Widget for Store Row
  Widget _buildStoreRow(String storeName, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(storeName, style: TextStyle(fontSize: 16)),
    );
  }

  // Widget for Suggestion Card
  Widget _buildSuggestionCard() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            color: Colors.grey[400],
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Save ₹X by choosing a different brand/store.",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text("Example suggestion text here.",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget for Budget Card
  Widget _buildBudgetCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
          ],
        ),
      ),
    );
  }

  // Widget for Footer Icon
  Widget _buildFooterIcon(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.black54),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

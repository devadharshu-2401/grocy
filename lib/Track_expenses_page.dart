import 'package:flutter/material.dart';


class TrackExpensesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        title: Text("Track Expenses",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Track Your Grocery Expenses",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Monitor your spending and optimize your grocery budget.",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 15),

            // Add New Expense Section
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Row(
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
                            Text("Add New Expense",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(
                              "Item Name     Store     Category     Date     Price     Payment",
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            Text("Manually enter or auto-sync your purchases.",
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),

            // Expense Input Fields
            _buildTextField("Item Name", "Enter item name"),
            SizedBox(height: 10),

            // Store Selection
            _buildLabel("Store"),
            Wrap(
              spacing: 10,
              children: [
                _buildCategoryChip("Walmart"),
                _buildCategoryChip("Target"),
                _buildCategoryChip("Kroger"),
                _buildCategoryChip("Whole Foods"),
              ],
            ),
            SizedBox(height: 10),

            // Category Selection
            _buildLabel("Category"),
            Wrap(
              spacing: 10,
              children: [
                _buildCategoryChip("Dairy"),
                _buildCategoryChip("Vegetables"),
                _buildCategoryChip("Meat"),
                _buildCategoryChip("Grains"),
                _buildCategoryChip("Snacks"),
              ],
            ),
            SizedBox(height: 10),

            // Date Field
            _buildLabel("Date"),
            _buildTextField("Select purchase date", ""),
            SizedBox(height: 10),

            // Price Field
            _buildLabel("Price"),
            _buildTextField("Enter price paid", ""),
            SizedBox(height: 10),

            // Payment Methods
            _buildLabel("Payment Method"),
            Wrap(
              spacing: 10,
              children: [
                _buildCategoryChip("Cash"),
                _buildCategoryChip("Credit Card"),
                _buildCategoryChip("Debit Card"),
                _buildCategoryChip("EBT"),
              ],
            ),
            SizedBox(height: 10),

            // Notes Field
            _buildLabel("Notes"),
            _buildTextField("Add any additional notes (optional)", ""),
            SizedBox(height: 15),

            // Add Expense Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Add Expense",
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
            SizedBox(height: 20),

            // Expense List
            Text("Expense List (Recent Purchases)",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            _buildExpenseItem("Milk", "Dairy", "₹30.00", "milk"),
            _buildExpenseItem("Bread", "Grains", "₹50.50", "bread"),
            _buildExpenseItem("Chicken", "Meat", "₹120.00", "chicken"),
            SizedBox(height: 20),

            // Monthly Spending Overview
            Text("Monthly Spending Overview",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            _buildSpendingCategory("Dairy", "15%"),
            _buildSpendingCategory("Meat", "35%"),
            _buildSpendingCategory("Vegetables", "20%"),
            _buildSpendingCategory("Grains", "10%"),
            _buildSpendingCategory("Snacks", "20%"),
            SizedBox(height: 20),

            // Smart Expense Insights
            Text("Smart Expense Insights & Alerts",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildInsightCard("Your grocery budget", "80%\nspent"),
                _buildInsightCard("You saved", "₹5\nthis week"),
                _buildInsightCard("Your average", "₹50"),
              ],
            ),
            SizedBox(height: 15),

            // Action Buttons
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("View Cheapest Store Options",
                  style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Set Budget Limits", style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 10),

            // Download Button
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text("Download Expense Report (PDF/CSV)",
                  style: TextStyle(fontSize: 16, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for Label
  Widget _buildLabel(String text) {
    return Text(text,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold));
  }

  // Widget for TextField
  Widget _buildTextField(String hint, String helperText) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(),
        helperText: helperText.isNotEmpty ? helperText : null,
      ),
    );
  }

  // Widget for Category Chip
  Widget _buildCategoryChip(String label) {
    return Chip(label: Text(label), backgroundColor: Colors.grey[200]);
  }

  // Widget for Expense Item
  Widget _buildExpenseItem(String name, String category, String price, String icon) {
    return ListTile(
      leading: Icon(Icons.fastfood, color: Colors.black54),
      title: Text(name, style: TextStyle(fontSize: 16)),
      subtitle: Text(category, style: TextStyle(color: Colors.grey)),
      trailing: Text(price, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  // Widget for Spending Category
  Widget _buildSpendingCategory(String category, String percentage) {
    return ListTile(
      title: Text(category, style: TextStyle(fontSize: 16)),
      subtitle: Text(percentage, style: TextStyle(color: Colors.grey)),
    );
  }

  // Widget for Insight Card
  Widget _buildInsightCard(String title, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(title, textAlign: TextAlign.center),
          SizedBox(height: 5),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

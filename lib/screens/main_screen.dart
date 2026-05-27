// lib/screens/main_screen.dart

import 'package:flutter/material.dart';
import 'package:price_sorter/widgets/app_footer.dart';
import 'package:price_sorter/widgets/app_header.dart';

class ProductItem {
  final String name;
  final double quantity;
  final double price;
  final double pricePerUnit;

  ProductItem({
    required this.name,
    required this.quantity,
    required this.price,
    required this.pricePerUnit,
  });
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  final List<ProductItem> _items = [];

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  void _addItem() {
    final name = _nameController.text.trim();
    final quantityText = _quantityController.text.trim();
    final priceText = _priceController.text.trim();

    if (name.isEmpty || quantityText.isEmpty || priceText.isEmpty) {
      _showToast("Please fill all fields");
      return;
    }

    final quantity = double.tryParse(quantityText);
    final price = double.tryParse(priceText);

    if (quantity == null || price == null) {
      _showToast("Please enter valid numeric values");
      return;
    }

    if (quantity <= 0) {
      _showToast("Quantity must be greater than zero");
      return;
    }

    final pricePerUnit = price / quantity;

    final item = ProductItem(
      name: name,
      quantity: quantity,
      price: price,
      pricePerUnit: pricePerUnit,
    );

    setState(() {
      _items.add(item);

      _items.sort((a, b) => a.pricePerUnit.compareTo(b.pricePerUnit));
    });

    _nameController.clear();
    _quantityController.clear();
    _priceController.clear();
  }

  void _clearList() {
    setState(() {
      _items.clear();
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppHeader(title: 'Main'),

      bottomNavigationBar: const AppFooter(),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // INPUT SECTION
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Input Section",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: "Name",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: _quantityController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Quantity",
                          hintText: "Give all values in same unit",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: _priceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: "Price",
                          border: OutlineInputBorder(),
                        ),
                      ),

                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _addItem,
                          child: const Text("Add"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // LIST SECTION
              Expanded(
                child: Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Sorted List",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            TextButton(
                              onPressed: _clearList,
                              child: const Text("Clear List"),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Expanded(
                          child: _items.isEmpty
                              ? const Center(child: Text("No items added"))
                              : ListView.separated(
                                  itemCount: _items.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    final item = _items[index];

                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 14,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Colors.grey.shade300,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 3,
                                            child: Text(
                                              item.name,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              item.quantity.toString(),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Text(
                                              item.price.toStringAsFixed(2),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),

                                          Expanded(
                                            flex: 3,
                                            child: Text(
                                              item.pricePerUnit.toStringAsFixed(
                                                2,
                                              ),
                                              textAlign: TextAlign.end,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),

                                          IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _items.removeAt(index);
                                              });

                                              _showToast("Item removed");
                                            },
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'Controller/InventoryProductsapi.dart';

class Product {
  final String name;
  final int quantity;
  final String uom;
  final double price;

  const Product({
    required this.name,
    required this.quantity,
    required this.uom,
    required this.price,
  });
}

class ProductListScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const ProductListScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<dynamic> products = [];
  bool isLoading = true;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  // Helper function to safely convert quantity to int
  int _getQuantity(dynamic value) {
    if (value == null) return 0;

    if (value is int) return value;

    if (value is double) return value.toInt();

    if (value is String) {
      return double.tryParse(value)?.toInt() ?? 0;
    }

    return 0;
  }

  // Helper function to safely convert price to double
  double _getPrice(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Future<void> loadProducts() async {
    try {
      final response = await ProductApiService().getProducts();
      final allProducts = response['data'] as List<dynamic>? ?? [];

      setState(() {
        products = allProducts.where((item) {
          return item['category_id'] == widget.categoryId;
        }).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // Optional: Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading products: $e')),
      );
    }
  }

  List<dynamic> get filteredProducts {
    return products.where((item) {
      final itemName = item['product_name']?.toString() ?? '';
      return itemName.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Color(0xFF1A2340),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.filter_list_rounded),
          //   onPressed: () {},
          //   tooltip: 'Filter',
          // ),
          const SizedBox(width: 8),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // Search Bar
          Container(
            color: Color(0xFF1A2340),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search products...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.8)),
                filled: true,
                fillColor: Colors.white.withOpacity(0.15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          // Summary Card
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _SummaryChip(
                  label: 'Total Products',
                  value: '${filteredProducts.length}',
                  color: const Color(0xFF1A73E8),
                ),
                const SizedBox(width: 12),
                _SummaryChip(
                  label: 'In Stock',
                  value: '${filteredProducts.where((p) => _getQuantity(p['quantity']) > 0).length}',
                  color: const Color(0xFF34A853),
                ),
                _SummaryChip(
                  label: 'Out of Stock',
                  value: '${filteredProducts.where((p) => _getQuantity(p['quantity']) <= 0).length}',
                  color: const Color(0xFFEA4335),
                ),
              ],
            ),
          ),
          // Table Header
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Color(0xFF1A2340),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 4,
                  child: _HeaderCell(label: 'Product Name'),
                ),
                Expanded(
                  flex: 2,
                  child: _HeaderCell(label: 'Quantity', centered: true),
                ),
                Expanded(
                  flex: 2,
                  child: _HeaderCell(label: 'UOM', centered: true),
                ),
                Expanded(
                  flex: 2,
                  child: _HeaderCell(label: 'RS', centered: true),
                ),
              ],
            ),
          ),
          // Table Body
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: filteredProducts.isEmpty
                  ? const Center(
                child: Text(
                  'No products found',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              )
                  : ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: filteredProducts.length,
                separatorBuilder: (_, __) => const Divider(
                  height: 1,
                  color: Color(0xFFEEEEEE),
                  indent: 16,
                  endIndent: 16,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  final isEven = index % 2 == 0;

                  return _ProductRow(
                    isEven: isEven,
                    productName: product['product_name']?.toString() ?? '',
                    quantity: _getQuantity(product['quantity']),
                    uom: product['uom_name']?.toString() ?? '',
                    price: _getPrice(product['price']),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {},
      //   backgroundColor: const Color(0xFF1A73E8),
      //   foregroundColor: Colors.white,
      //   icon: const Icon(Icons.add),
      //   label: const Text('Add Product'),
      // ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  final String productName;
  final int quantity;
  final String uom;
  final double price;
  final bool isEven;

  const _ProductRow({
    required this.productName,
    required this.quantity,
    required this.uom,
    required this.price,
    required this.isEven,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isEven ? Colors.white : const Color(0xFFF9FBFF),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              productName,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                quantity.toString(),
                style: TextStyle(
                  color: quantity <= 0 ? Colors.red : Colors.black,
                  fontWeight: quantity <= 0 ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              uom,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              NumberFormat('#,##0').format(
                double.tryParse(price.toString()) ?? 0,
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String label;
  final bool centered;

  const _HeaderCell({required this.label, this.centered = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: centered ? TextAlign.center : TextAlign.left,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryChip({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF5F6368),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
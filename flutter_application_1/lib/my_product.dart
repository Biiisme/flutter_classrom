import 'package:flutter/material.dart';
import 'package:flutter_application_1/api.dart';
import 'package:flutter_application_1/model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  late Future<List<Product>> _futureProducts;

  // Dữ liệu sau khi load
  List<Product> _allProducts = [];
  List<Product> _filteredProducts = [];

  // Tìm kiếm & lọc
  String _searchText = '';
  String _selectedCategory = 'Tất cả';
  List<String> _categories = ['Tất cả'];

  @override
  void initState() {
    super.initState();
    _futureProducts = test_api.getAllProduct();
  }

  void _applyFilter() {
    List<Product> temp = _allProducts;

    // Lọc theo category
    if (_selectedCategory != 'Tất cả') {
      temp = temp
          .where((p) =>
              (p.category).toLowerCase() == _selectedCategory.toLowerCase())
          .toList();
    }

    // Tìm kiếm theo title
    if (_searchText.isNotEmpty) {
      temp = temp
          .where((p) =>
              p.title.toLowerCase().contains(_searchText.toLowerCase()))
          .toList();
    }

    setState(() {
      _filteredProducts = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    // KHÔNG tính itemHeight nữa, chỉ cần tỉ lệ tương đối
    final size = MediaQuery.of(context).size;
    final itemWidth = size.width / 2;
    // Card chỉ hơi cao hơn chiều rộng 1 chút → ít khoảng trống thừa
    final aspectRatio = itemWidth / (itemWidth * 1.2); // ~ 0.83

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sản phẩm'),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FutureBuilder<List<Product>>(
          future: _futureProducts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text('Có lỗi xảy ra: ${snapshot.error}'),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text('Không có sản phẩm nào'),
              );
            }

            if (_allProducts.isEmpty) {
              _allProducts = snapshot.data!;
              final setCate = <String>{};
              for (var p in _allProducts) {
                setCate.add(p.category);
              }
              _categories = ['Tất cả', ...setCate.toList()];
              _filteredProducts = List.from(_allProducts);
            }

            return Column(
              children: [
                _buildSearchAndFilterBar(),
                const SizedBox(height: 8),
                Expanded(
                  child: _filteredProducts.isEmpty
                      ? const Center(child: Text('Không tìm thấy sản phẩm phù hợp'))
                      : GridView.builder(
                          itemCount: _filteredProducts.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: aspectRatio,
                          ),
                          itemBuilder: (context, index) {
                            final p = _filteredProducts[index];
                            return _buildGridItem(context, p);
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchAndFilterBar() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Tìm kiếm sản phẩm...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 12,
              ),
            ),
            onChanged: (value) {
              _searchText = value;
              _applyFilter();
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 1,
          child: DropdownButtonFormField<String>(
            value: _selectedCategory,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 0,
              ),
            ),
            icon: const Icon(Icons.filter_list),
            items: _categories
                .map(
                  (c) => DropdownMenuItem<String>(
                    value: c,
                    child: Text(
                      c,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _selectedCategory = value;
              });
              _applyFilter();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGridItem(BuildContext context, Product p) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // sau này có thể mở màn hình chi tiết
        },
        child: Padding(
          padding: const EdgeInsets.all(6.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // 👉 card cao vừa nội dung
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ảnh
              SizedBox(
                height: 120,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    p.image,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.image_not_supported),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 6),

              // Tiêu đề
              Text(
                p.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),

              // Category + icon
              Row(
                children: [
                  const Icon(Icons.category, size: 14),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      p.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // Giá
              Row(
                children: [
                  const Icon(Icons.attach_money, size: 16, color: Colors.green),
                  Expanded(
                    child: Text(
                      '${p.price}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Nút "Thêm"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Đã thêm "${p.title}" vào giỏ hàng'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                  icon: const Icon(Icons.add_shopping_cart, size: 16),
                  label: const Text(
                    'Thêm',
                    style: TextStyle(fontSize: 12),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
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

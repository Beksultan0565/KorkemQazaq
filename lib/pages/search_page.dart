import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'Барлығы';
  RangeValues _priceRange = const RangeValues(0, 100000);
  double _minRating = 0.0;
  String _selectedRegion = 'Барлық облыстар';

  // Цветовая схема из HomePage
  static const Color primaryDark = Color(0xFF1A1F36);
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentTeal = Color(0xFF00BFA6);
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  // База данных мест
  final List<Map<String, dynamic>> _allPlaces = [
    {
      'name': 'Бурабай',
      'region': 'Ақмола облысы',
      'category': 'Табиғат',
      'price': 20000,
      'rating': 4.8,
      'duration': '2 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTvp12GDw-rj_JwhtuTH38ogtsPRa1wE8i1vA&s',
      'description': 'Керемет табиғи көрікті орын',
    },
    {
      'name': 'Алматы',
      'region': 'Алматы қаласы',
      'category': 'Қалалар',
      'price': 15000,
      'rating': 4.9,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNaaLIf6U9kq6aM_6BVLbkDldqB7pxjioDGw&s',
      'description': 'Қазақстанның оңтүстік астанасы',
    },
    {
      'name': 'Шарын каньоны',
      'region': 'Алматы облысы',
      'category': 'Табиғат',
      'price': 18000,
      'rating': 4.7,
      'duration': '1 күн',
      'image':
          'https://avatars.mds.yandex.net/i?id=c7f805658c2dd5717a288e675a264ab03256acaf-9181167-images-thumbs&n=13',
      'description': 'Ежелгі тау қазындысы',
    },
    {
      'name': 'Катон Қарағай',
      'region': 'Шығыс Қазақстан облысы',
      'category': 'Тау',
      'price': 25000,
      'rating': 4.8,
      'duration': '2 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRxupKq3Rr8Gz7RGBKYxpmUB5fwpT8YkPap2R3JCkMQb5RYYiXnsT8btQrppQ9JD843NJQ&usqp=CAU',
      'description': 'Альп таулары тәрізді көрікті аймақ',
    },
    {
      'name': 'Үстірт қорығы',
      'region': 'Маңғыстау облысы',
      'category': 'Табиғат',
      'price': 15000,
      'rating': 4.9,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTEwvOObqX8bk49afU3oCNVV8N8-Gk-UAM2YQ&s',
      'description': 'Ерекше табиғи қорық',
    },
    {
      'name': 'Көлсай көлдері',
      'region': 'Алматы облысы',
      'category': 'Табиғат',
      'price': 18000,
      'rating': 4.7,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQfktCvJ8z93DbQ8reayCXlDvmNDOpM-ZMoA&s',
      'description': 'Үш сұлу көл жүйесі',
    },
    {
      'name': 'Астана',
      'region': 'Астана қаласы',
      'category': 'Қалалар',
      'price': 12000,
      'rating': 4.6,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQXqnKp5VH3rj4LHYzK8H2PdZYLJ3VWYqVr0w&s',
      'description': 'Қазақстанның астанасы',
    },
    {
      'name': 'Қожа Ахмет Яссауи кесенесі',
      'region': 'Түркістан облысы',
      'category': 'Тарих',
      'price': 10000,
      'rating': 4.9,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR9yLVD3j9hkR0vQGZWXqHLqPJkHd_HqFQxhA&s',
      'description': 'Тарихи мұра нысаны',
    },
    {
      'name': 'Тамғалы Тас',
      'region': 'Алматы облысы',
      'category': 'Тарих',
      'price': 8000,
      'rating': 4.5,
      'duration': '4 сағат',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSB9kJGNnP8qVMhBXIKQhEh7VQXkKPJl9M3Sw&s',
      'description': 'Ежелгі тас жазулар',
    },
    {
      'name': 'Хан Тәңірі',
      'region': 'Алматы облысы',
      'category': 'Тау',
      'price': 30000,
      'rating': 4.8,
      'duration': '3 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnH7yEYNIpxh8cVJFVkSWH4nCaGPQIqGjxSg&s',
      'description': 'Қазақстанның ең биік шыңы',
    },
    {
      'name': 'Баянауыл ұлттық саябағы',
      'region': 'Павлодар облысы',
      'category': 'Табиғат',
      'price': 16000,
      'rating': 4.6,
      'duration': '2 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT8xW7qPJhLZH7P8p5BVaGxPQmXRp6YBqBJ-g&s',
      'description': 'Ерекше табиғат саябағы',
    },
    {
      'name': 'Түркістан',
      'region': 'Түркістан облысы',
      'category': 'Тарих',
      'price': 11000,
      'rating': 4.8,
      'duration': '1 күн',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcShQYh7NP4yYX5tP8qLqVQhJXKPNXWZBqBJ-g&s',
      'description': 'Қазақстанның рухани астанасы',
    },
  ];

  List<Map<String, dynamic>> get _filteredPlaces {
    return _allPlaces.where((place) {
      // Категория фильтрі
      if (_selectedCategory != 'Барлығы' &&
          place['category'] != _selectedCategory) {
        return false;
      }

      // Облыс фильтрі
      if (_selectedRegion != 'Барлық облыстар' &&
          place['region'] != _selectedRegion) {
        return false;
      }

      // Баға фильтрі
      if (place['price'] < _priceRange.start ||
          place['price'] > _priceRange.end) {
        return false;
      }

      // Рейтинг фильтрі
      if (place['rating'] < _minRating) {
        return false;
      }

      // Іздеу сұранысы
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final name = place['name'].toString().toLowerCase();
        final region = place['region'].toString().toLowerCase();
        final description = place['description'].toString().toLowerCase();

        return name.contains(query) ||
            region.contains(query) ||
            description.contains(query);
      }

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedCategory = 'Барлығы';
      _selectedRegion = 'Барлық облыстар';
      _priceRange = const RangeValues(0, 100000);
      _minRating = 0.0;
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredPlaces = _filteredPlaces;

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: cardWhite,
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.05),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: primaryBlue),
          onPressed: () => Navigator.pop(context),
        ),
        title: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [primaryBlue, accentTeal],
          ).createShader(bounds),
          child: const Text(
            "Іздеу",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        actions: [
          if (_searchQuery.isNotEmpty ||
              _selectedCategory != 'Барлығы' ||
              _selectedRegion != 'Барлық облыстар' ||
              _minRating > 0.0)
            IconButton(
              icon: Icon(Icons.clear_all_rounded, color: accentOrange),
              onPressed: _clearFilters,
              tooltip: 'Фильтрді тазалау',
            ),
        ],
      ),
      body: Column(
        children: [
          // Іздеу өрісі
          Container(
            padding: const EdgeInsets.all(20),
            color: cardWhite,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: bgLight,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _searchQuery.isNotEmpty
                          ? primaryBlue
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Қала немесе туристік нысан енгізіңіз",
                      hintStyle: TextStyle(color: textGray, fontSize: 15),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: primaryBlue,
                        size: 24,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: Icon(Icons.clear_rounded, color: textGray),
                              onPressed: () {
                                setState(() {
                                  _searchController.clear();
                                  _searchQuery = '';
                                });
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                // Категория фильтрлері
                SizedBox(
                  height: 42,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _categoryChip('Барлығы', Icons.grid_view_rounded),
                      _categoryChip('Табиғат', Icons.nature_outlined),
                      _categoryChip('Тарих', Icons.museum_outlined),
                      _categoryChip('Қалалар', Icons.location_city_outlined),
                      _categoryChip('Тау', Icons.terrain_outlined),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Фильтр батырмалары
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            color: cardWhite,
            child: Row(
              children: [
                Expanded(
                  child: _filterButton(
                    Icons.tune_rounded,
                    'Фильтр',
                    _showFilterSheet,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: bgLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Text(
                    '${filteredPlaces.length} нәтиже',
                    style: TextStyle(
                      color: textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Нәтижелер
          Expanded(
            child: filteredPlaces.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredPlaces.length,
                    itemBuilder: (context, index) {
                      return _buildPlaceCard(filteredPlaces[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip(String label, IconData icon) {
    final isSelected = _selectedCategory == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : textGray),
            const SizedBox(width: 6),
            Text(label),
          ],
        ),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : textDark,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
          fontSize: 13,
        ),
        backgroundColor: cardWhite,
        selectedColor: primaryBlue,
        checkmarkColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? primaryBlue : Colors.grey[300]!,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        onSelected: (selected) {
          setState(() {
            _selectedCategory = label;
          });
        },
      ),
    );
  }

  Widget _filterButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: primaryBlue.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceCard(Map<String, dynamic> place) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () {
          _showPlaceDetails(place);
        },
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Сурет
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              child: Stack(
                children: [
                  Image.network(
                    place['image'],
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 64,
                          color: textGray,
                        ),
                      );
                    },
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            place['rating'].toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryBlue.withOpacity(0.9),
                            accentTeal.withOpacity(0.9),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        place['category'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Ақпарат
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place['name'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: textGray,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          place['region'],
                          style: TextStyle(color: textGray, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    place['description'],
                    style: TextStyle(color: textGray, fontSize: 13),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.schedule_outlined,
                            size: 16,
                            color: textGray,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            place['duration'],
                            style: TextStyle(
                              color: textGray,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "${place['price']} ₸",
                        style: TextStyle(
                          color: primaryBlue,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(color: bgLight, shape: BoxShape.circle),
              child: Icon(Icons.search_off_rounded, size: 80, color: textGray),
            ),
            const SizedBox(height: 24),
            Text(
              "Нәтижелер табылмады",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Іздеу параметрлерін өзгертіп көріңіз\nнемесе фильтрді тазалаңыз",
              textAlign: TextAlign.center,
              style: TextStyle(color: textGray, fontSize: 15),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _clearFilters,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Фильтрді тазалау"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      backgroundColor: cardWhite,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    "Фильтр",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Облыс таңдау
                  Text(
                    "Аймақ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: bgLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: DropdownButton<String>(
                      value: _selectedRegion,
                      isExpanded: true,
                      underline: const SizedBox(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      borderRadius: BorderRadius.circular(12),
                      items:
                          [
                            'Барлық облыстар',
                            'Алматы қаласы',
                            'Алматы облысы',
                            'Астана қаласы',
                            'Ақмола облысы',
                            'Шығыс Қазақстан облысы',
                            'Маңғыстау облысы',
                            'Түркістан облысы',
                            'Павлодар облысы',
                          ].map((region) {
                            return DropdownMenuItem(
                              value: region,
                              child: Text(region),
                            );
                          }).toList(),
                      onChanged: (value) {
                        setModalState(() {
                          _selectedRegion = value!;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Баға диапазоны
                  Text(
                    "Бағасы: ${_priceRange.start.toInt()} - ${_priceRange.end.toInt()} ₸",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  RangeSlider(
                    values: _priceRange,
                    min: 0,
                    max: 100000,
                    divisions: 20,
                    activeColor: primaryBlue,
                    inactiveColor: Colors.grey[300],
                    labels: RangeLabels(
                      '${_priceRange.start.toInt()} ₸',
                      '${_priceRange.end.toInt()} ₸',
                    ),
                    onChanged: (values) {
                      setModalState(() {
                        _priceRange = values;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Минималды рейтинг
                  Text(
                    "Минималды рейтинг: ${_minRating.toStringAsFixed(1)}",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Slider(
                    value: _minRating,
                    min: 0,
                    max: 5,
                    divisions: 10,
                    activeColor: primaryBlue,
                    inactiveColor: Colors.grey[300],
                    label: _minRating.toStringAsFixed(1),
                    onChanged: (value) {
                      setModalState(() {
                        _minRating = value;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  // Қолдану батырмасы
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setModalState(() {
                              _selectedRegion = 'Барлық облыстар';
                              _priceRange = const RangeValues(0, 100000);
                              _minRating = 0.0;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: BorderSide(color: primaryBlue),
                          ),
                          child: Text(
                            "Тазалау",
                            style: TextStyle(
                              color: primaryBlue,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [primaryBlue, accentTeal],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: primaryBlue.withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                // Применяем фильтры
                              });
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Қолдану",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showPlaceDetails(Map<String, dynamic> place) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: BoxDecoration(
            color: cardWhite,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: ListView(
            controller: scrollController,
            padding: EdgeInsets.zero,
            children: [
              // Сурет
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    child: Image.network(
                      place['image'],
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(Icons.close_rounded, color: textDark),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            place['rating'].toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            place['name'],
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.favorite_border_rounded,
                            color: accentOrange,
                            size: 28,
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text("Таңдаулыларға қосылды"),
                                backgroundColor: accentOrange,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          color: primaryBlue,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          place['region'],
                          style: TextStyle(color: textGray, fontSize: 16),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      place['description'],
                      style: TextStyle(
                        color: textDark,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        _infoCard(
                          Icons.schedule_outlined,
                          "Ұзақтығы",
                          place['duration'],
                        ),
                        const SizedBox(width: 12),
                        _infoCard(
                          Icons.category_outlined,
                          "Категория",
                          place['category'],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryBlue.withOpacity(0.1),
                            accentTeal.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Баға",
                                style: TextStyle(color: textGray, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${place['price']} ₸",
                                style: TextStyle(
                                  color: primaryBlue,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [primaryBlue, accentTeal],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "${place['name']} броньдалды",
                                    ),
                                    backgroundColor: primaryBlue,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                              ),
                              child: const Text(
                                "Броньдау",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(IconData icon, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Column(
          children: [
            Icon(icon, color: primaryBlue, size: 28),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(color: textGray, fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: textDark,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class RestaurantsPage extends StatefulWidget {
  const RestaurantsPage({Key? key}) : super(key: key);

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  String _selectedCuisine = 'Барлығы';
  String _selectedPriceRange = 'Барлығы';
  double _minRating = 0.0;

  // Цветовая схема
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentTeal = Color(0xFF00BFA6);
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  // База мейрамханалар
  final List<Map<String, dynamic>> _allRestaurants = [
    {
      'name': 'Қазақ Ауылы',
      'image':
          'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=500',
      'cuisine': 'Қазақ асханасы',
      'city': 'Алматы',
      'rating': 4.8,
      'reviews': 342,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Достық д-лы 123',
      'phone': '+7 727 123 4567',
      'workingHours': '10:00 - 23:00',
      'specialties': ['Бесбармақ', 'Қуырдақ', 'Шұжық'],
      'features': ['Parking', 'WiFi', 'Терраса', 'Жеке кабинет'],
      'description': 'Дәстүрлі қазақ тағамдарын ұсынатын үздік мейрамхана',
      'avgBill': 8000,
      'tables': 45,
    },
    {
      'name': 'Алаша',
      'image':
          'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500',
      'cuisine': 'Қазақ асханасы',
      'city': 'Астана',
      'rating': 4.9,
      'reviews': 521,
      'priceRange': '₸₸₸₸',
      'priceValue': 4,
      'address': 'Мәңгілік Ел д-лы 55',
      'phone': '+7 717 234 5678',
      'workingHours': '11:00 - 00:00',
      'specialties': ['Құйрық-бауыр', 'Кеспе', 'Иримшік'],
      'features': ['Parking', 'WiFi', 'Live музыка', 'VIP залдар'],
      'description': 'Астананың жүрегіндегі премиум қазақ мейрамханасы',
      'avgBill': 15000,
      'tables': 60,
    },
    {
      'name': 'Bella Italia',
      'image':
          'https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?w=500',
      'cuisine': 'Итальян',
      'city': 'Алматы',
      'rating': 4.7,
      'reviews': 289,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Фурманов к-сі 78',
      'phone': '+7 727 345 6789',
      'workingHours': '12:00 - 23:00',
      'specialties': ['Пицца', 'Паста', 'Ризотто'],
      'features': ['WiFi', 'Терраса', 'Детская зона'],
      'description': 'Шынайы итальян тағамдары мен атмосфера',
      'avgBill': 7000,
      'tables': 35,
    },
    {
      'name': 'Sushi Master',
      'image':
          'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?w=500',
      'cuisine': 'Жапон',
      'city': 'Алматы',
      'rating': 4.6,
      'reviews': 412,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Абай д-лы 150',
      'phone': '+7 727 456 7890',
      'workingHours': '11:00 - 22:00',
      'specialties': ['Суши', 'Роллдар', 'Сашими'],
      'features': ['WiFi', 'Жеткізу', 'Takeaway'],
      'description': 'Жаңа жапон тағамдарының үздік дәмі',
      'avgBill': 6500,
      'tables': 28,
    },
    {
      'name': 'Гриль Хаус',
      'image':
          'https://images.unsplash.com/photo-1544025162-d76694265947?w=500',
      'cuisine': 'Европа',
      'city': 'Шымкент',
      'rating': 4.5,
      'reviews': 198,
      'priceRange': '₸₸',
      'priceValue': 2,
      'address': 'Тәуке хан д-лы 23',
      'phone': '+7 725 567 8901',
      'workingHours': '10:00 - 23:00',
      'specialties': ['Стейк', 'Шашлық', 'Бургер'],
      'features': ['Parking', 'Терраса', 'Детская зона'],
      'description': 'Сапалы ет тағамдары мен грильдер',
      'avgBill': 5000,
      'tables': 40,
    },
    {
      'name': 'Дастархан',
      'image':
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=500',
      'cuisine': 'Қазақ асханасы',
      'city': 'Шымкент',
      'rating': 4.7,
      'reviews': 267,
      'priceRange': '₸₸',
      'priceValue': 2,
      'address': 'Байтұрсынов к-сі 45',
      'phone': '+7 725 678 9012',
      'workingHours': '09:00 - 22:00',
      'specialties': ['Палау', 'Самса', 'Сорпа'],
      'features': ['WiFi', 'Жеткізу', 'Takeaway'],
      'description': 'Үй жағдайындағы дәмді қазақ тағамдары',
      'avgBill': 3500,
      'tables': 30,
    },
    {
      'name': 'Thai Garden',
      'image':
          'https://images.unsplash.com/photo-1559339352-11d035aa65de?w=500',
      'cuisine': 'Тай',
      'city': 'Астана',
      'rating': 4.8,
      'reviews': 356,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Кабанбай батыр д-лы 34',
      'phone': '+7 717 789 0123',
      'workingHours': '11:00 - 23:00',
      'specialties': ['Том Ям', 'Пад Тай', 'Карри'],
      'features': ['WiFi', 'Терраса', 'Live музыка'],
      'description': 'Экзотикалық тай дәмдері Астанада',
      'avgBill': 7500,
      'tables': 38,
    },
    {
      'name': 'Чайхана №1',
      'image':
          'https://images.unsplash.com/photo-1552566626-52f8b828add9?w=500',
      'cuisine': 'Орта Азия',
      'city': 'Түркістан',
      'rating': 4.6,
      'reviews': 445,
      'priceRange': '₸',
      'priceValue': 1,
      'address': 'Тәуке хан д-лы 12',
      'phone': '+7 725 890 1234',
      'workingHours': '08:00 - 23:00',
      'specialties': ['Палау', 'Лагман', 'Манты'],
      'features': ['Parking', 'Терраса', 'Жеке кабинет'],
      'description': 'Дәстүрлі орта азия тағамдары мен шай',
      'avgBill': 2500,
      'tables': 50,
    },
  ];

  List<Map<String, dynamic>> get _filteredRestaurants {
    return _allRestaurants.where((restaurant) {
      // Тағам түрі фильтрі
      if (_selectedCuisine != 'Барлығы' &&
          restaurant['cuisine'] != _selectedCuisine) {
        return false;
      }

      // Баға фильтрі
      if (_selectedPriceRange != 'Барлығы') {
        int priceValue = _selectedPriceRange.length;
        if (restaurant['priceValue'] != priceValue) {
          return false;
        }
      }

      // Рейтинг фильтрі
      if (restaurant['rating'] < _minRating) {
        return false;
      }

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedCuisine = 'Барлығы';
      _selectedPriceRange = 'Барлығы';
      _minRating = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredRestaurants = _filteredRestaurants;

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
            "Мейрамханалар",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.tune_rounded, color: primaryBlue),
            onPressed: _showFilterSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          // Статистика
          Container(
            padding: const EdgeInsets.all(20),
            color: cardWhite,
            child: Row(
              children: [
                Expanded(
                  child: _statsCard(
                    Icons.restaurant_outlined,
                    '${filteredRestaurants.length}',
                    'Мейрамхана',
                    accentTeal,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.star_outline,
                    '4.7',
                    'Орт. рейтинг',
                    Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.restaurant_menu_outlined,
                    '50+',
                    'Тағамдар',
                    accentOrange,
                  ),
                ),
              ],
            ),
          ),

          // Асхана түрлері
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _filterChip('Барлығы', _selectedCuisine == 'Барлығы', () {
                  setState(() => _selectedCuisine = 'Барлығы');
                }),
                _filterChip(
                  'Қазақ асханасы',
                  _selectedCuisine == 'Қазақ асханасы',
                  () {
                    setState(() => _selectedCuisine = 'Қазақ асханасы');
                  },
                ),
                _filterChip('Итальян', _selectedCuisine == 'Итальян', () {
                  setState(() => _selectedCuisine = 'Итальян');
                }),
                _filterChip('Жапон', _selectedCuisine == 'Жапон', () {
                  setState(() => _selectedCuisine = 'Жапон');
                }),
                _filterChip('Европа', _selectedCuisine == 'Европа', () {
                  setState(() => _selectedCuisine = 'Европа');
                }),
                _filterChip('Тай', _selectedCuisine == 'Тай', () {
                  setState(() => _selectedCuisine = 'Тай');
                }),
                _filterChip('Орта Азия', _selectedCuisine == 'Орта Азия', () {
                  setState(() => _selectedCuisine = 'Орта Азия');
                }),
              ],
            ),
          ),

          // Мейрамханалар тізімі
          Expanded(
            child: filteredRestaurants.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredRestaurants.length,
                    itemBuilder: (context, index) {
                      return _buildRestaurantCard(filteredRestaurants[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _statsCard(IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: textGray,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, bool isSelected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Text(label),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : textDark,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
          fontSize: 13,
        ),
        backgroundColor: cardWhite,
        selectedColor: accentTeal,
        checkmarkColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? accentTeal : Colors.grey[300]!,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        onSelected: (_) => onTap(),
      ),
    );
  }

  Widget _buildRestaurantCard(Map<String, dynamic> restaurant) {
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
        onTap: () => _showRestaurantDetails(restaurant),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Сурет
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    restaurant['image'],
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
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
                          restaurant['rating'].toString(),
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
                        colors: [accentTeal, accentTeal.withOpacity(0.8)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      restaurant['priceRange'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // Ақпарат
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant['name'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.restaurant_menu, size: 16, color: textGray),
                      const SizedBox(width: 6),
                      Text(
                        restaurant['cuisine'],
                        style: TextStyle(color: textGray, fontSize: 14),
                      ),
                      const SizedBox(width: 16),
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: textGray,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        restaurant['city'],
                        style: TextStyle(color: textGray, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_outlined,
                        size: 16,
                        color: textGray,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        restaurant['workingHours'],
                        style: TextStyle(color: textGray, fontSize: 13),
                      ),
                      const Spacer(),
                      Text(
                        '${restaurant['reviews']} пікір',
                        style: TextStyle(
                          color: primaryBlue,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (restaurant['features'] as List<String>)
                        .take(3)
                        .map(
                          (feature) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: bgLight,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: Text(
                              feature,
                              style: TextStyle(
                                color: textDark,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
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
              child: Icon(Icons.restaurant_outlined, size: 80, color: textGray),
            ),
            const SizedBox(height: 24),
            Text(
              "Мейрамханалар табылмады",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Іздеу параметрлерін өзгертіп көріңіз",
              textAlign: TextAlign.center,
              style: TextStyle(color: textGray, fontSize: 15),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _clearFilters,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Фильтрді тазалау"),
              style: ElevatedButton.styleFrom(
                backgroundColor: accentTeal,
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
        builder: (context, setModalState) => Padding(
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
              // Баға
              Text(
                "Баға диапазоны",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['Барлығы', '₸', '₸₸', '₸₸₸', '₸₸₸₸']
                    .map(
                      (price) => FilterChip(
                        selected: _selectedPriceRange == price,
                        label: Text(price),
                        onSelected: (_) {
                          setModalState(() => _selectedPriceRange = price);
                        },
                        selectedColor: accentTeal,
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          color: _selectedPriceRange == price
                              ? Colors.white
                              : textDark,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              // Рейтинг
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
                activeColor: accentTeal,
                label: _minRating.toStringAsFixed(1),
                onChanged: (value) {
                  setModalState(() => _minRating = value);
                },
              ),
              const SizedBox(height: 24),
              // Батырмалар
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setModalState(() {
                          _selectedCuisine = 'Барлығы';
                          _selectedPriceRange = 'Барлығы';
                          _minRating = 0.0;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: accentTeal),
                      ),
                      child: Text(
                        "Тазалау",
                        style: TextStyle(
                          color: accentTeal,
                          fontWeight: FontWeight.bold,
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
                          colors: [accentTeal, accentTeal.withOpacity(0.8)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {});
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
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRestaurantDetails(Map<String, dynamic> restaurant) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.75,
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
                      restaurant['image'],
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: Icon(Icons.close_rounded, color: textDark),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [accentTeal, accentTeal.withOpacity(0.8)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${restaurant['rating']} (${restaurant['reviews']})',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Ақпарат
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            restaurant['name'],
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ),
                        Text(
                          restaurant['priceRange'],
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: accentTeal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      restaurant['description'],
                      style: TextStyle(
                        color: textDark,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _detailRow(
                      Icons.restaurant_menu,
                      'Асхана түрі',
                      restaurant['cuisine'],
                    ),
                    _detailRow(
                      Icons.location_on_outlined,
                      'Мекенжайы',
                      restaurant['address'],
                    ),
                    _detailRow(
                      Icons.access_time_outlined,
                      'Жұмыс уақыты',
                      restaurant['workingHours'],
                    ),
                    _detailRow(
                      Icons.phone_outlined,
                      'Телефон',
                      restaurant['phone'],
                    ),
                    _detailRow(
                      Icons.table_restaurant_outlined,
                      'Үстелдер',
                      '${restaurant['tables']} үстел',
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Ерекшеліктері",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: (restaurant['specialties'] as List<String>)
                          .map(
                            (specialty) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    accentTeal.withOpacity(0.15),
                                    accentTeal.withOpacity(0.05),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: accentTeal.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                specialty,
                                style: TextStyle(
                                  color: accentTeal,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Қызметтер",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: (restaurant['features'] as List<String>)
                          .map(
                            (feature) => Chip(
                              label: Text(feature),
                              backgroundColor: bgLight,
                              labelStyle: TextStyle(
                                color: textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            accentTeal.withOpacity(0.1),
                            accentTeal.withOpacity(0.05),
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
                                "Орташа чек",
                                style: TextStyle(color: textGray, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "~${restaurant['avgBill']} ₸",
                                style: TextStyle(
                                  color: accentTeal,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  accentTeal,
                                  accentTeal.withOpacity(0.8),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(context);
                                _bookTable(restaurant);
                              },
                              icon: const Icon(Icons.event_available_outlined),
                              label: const Text("Үстел броньдау"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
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

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: accentTeal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: accentTeal, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: textGray, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    color: textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _bookTable(Map<String, dynamic> restaurant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [accentTeal, accentTeal.withOpacity(0.8)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.check_circle_outline_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text("Үстел броньдалды!", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
        content: Text(
          "${restaurant['name']} мейрамханасынан үстел сәтті броньдадыңыз. Жақын арада сізге хабарласамыз.",
          style: TextStyle(color: textDark),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Жақсы",
              style: TextStyle(
                color: accentTeal,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class HotelsPage extends StatefulWidget {
  const HotelsPage({Key? key}) : super(key: key);

  @override
  State<HotelsPage> createState() => _HotelsPageState();
}

class _HotelsPageState extends State<HotelsPage> {
  String _selectedStars = 'Барлығы';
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

  // База қонақүйлер
  final List<Map<String, dynamic>> _allHotels = [
    {
      'name': 'Rixos Borovoe',
      'image':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=500',
      'stars': 5,
      'city': 'Бурабай',
      'rating': 4.9,
      'reviews': 542,
      'pricePerNight': 85000,
      'priceRange': '₸₸₸₸',
      'priceValue': 4,
      'address': 'Бурабай к.о., Окжетпес к-сі 10',
      'phone': '+7 716 770 0000',
      'rooms': 156,
      'description': 'Бурабайдың жүрегіндегі 5 жұлдызды люкс қонақүй',
      'amenities': [
        'WiFi',
        'Parking',
        'Бассейн',
        'SPA',
        'Спортзал',
        'Мейрамхана',
        'Конференц-зал',
        'Трансфер',
      ],
      'roomTypes': ['Standart', 'Deluxe', 'Suite', 'Presidential Suite'],
    },
    {
      'name': 'Grand Hotel Astana',
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=500',
      'stars': 5,
      'city': 'Астана',
      'rating': 4.8,
      'reviews': 687,
      'pricePerNight': 65000,
      'priceRange': '₸₸₸₸',
      'priceValue': 4,
      'address': 'Мәңгілік Ел д-лы 8',
      'phone': '+7 717 111 2222',
      'rooms': 234,
      'description': 'Астананың орталығындағы заманауи бизнес-қонақүй',
      'amenities': [
        'WiFi',
        'Parking',
        'Бассейн',
        'SPA',
        'Спортзал',
        'Мейрамхана',
        'Бизнес-орталық',
        'Консьерж',
      ],
      'roomTypes': ['Standart', 'Business', 'Suite', 'Executive Suite'],
    },
    {
      'name': 'The Ritz-Carlton Almaty',
      'image':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=500',
      'stars': 5,
      'city': 'Алматы',
      'rating': 5.0,
      'reviews': 892,
      'pricePerNight': 120000,
      'priceRange': '₸₸₸₸₸',
      'priceValue': 5,
      'address': 'Әл-Фараби д-лы 77/7',
      'phone': '+7 727 333 4444',
      'rooms': 145,
      'description': 'Әлемдік деңгейдегі қызмет көрсету мен роскошь',
      'amenities': [
        'WiFi',
        'Parking',
        'Бассейн',
        'SPA',
        'Спортзал',
        'Мейрамхана',
        'Бар',
        'Консьерж',
        'Лимузин қызметі',
      ],
      'roomTypes': ['Deluxe Room', 'Club Room', 'Suite', 'Presidential Suite'],
    },
    {
      'name': 'Dostyk Hotel',
      'image':
          'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=500',
      'stars': 4,
      'city': 'Алматы',
      'rating': 4.6,
      'reviews': 423,
      'pricePerNight': 35000,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Құрманғазы к-сі 36',
      'phone': '+7 727 555 6666',
      'rooms': 98,
      'description': 'Қаланың орталығындағы жайлы қонақүй',
      'amenities': [
        'WiFi',
        'Parking',
        'Мейрамхана',
        'Конференц-зал',
        'Таңғы ас',
      ],
      'roomTypes': ['Standart', 'Superior', 'Junior Suite'],
    },
    {
      'name': 'Comfort Inn Shymkent',
      'image':
          'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=500',
      'stars': 3,
      'city': 'Шымкент',
      'rating': 4.4,
      'reviews': 267,
      'pricePerNight': 18000,
      'priceRange': '₸₸',
      'priceValue': 2,
      'address': 'Төле би к-сі 156',
      'phone': '+7 725 777 8888',
      'rooms': 65,
      'description': 'Баға мен сапаның тамаша үйлесімі',
      'amenities': ['WiFi', 'Parking', 'Таңғы ас', 'Кондиционер'],
      'roomTypes': ['Standart', 'Deluxe'],
    },
    {
      'name': 'Park Hotel Turkistan',
      'image':
          'https://images.unsplash.com/photo-1455587734955-081b22074882?w=500',
      'stars': 4,
      'city': 'Түркістан',
      'rating': 4.7,
      'reviews': 312,
      'pricePerNight': 28000,
      'priceRange': '₸₸',
      'priceValue': 2,
      'address': 'Тәуке хан д-лы 5',
      'phone': '+7 725 999 0000',
      'rooms': 75,
      'description': 'Түркістанның тарихи орталығына жақын орналасқан',
      'amenities': [
        'WiFi',
        'Parking',
        'Мейрамхана',
        'Конференц-зал',
        'Таңғы ас',
        'Трансфер',
      ],
      'roomTypes': ['Standart', 'Superior', 'Family Room'],
    },
    {
      'name': 'Mountain Resort Chimbulak',
      'image':
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=500',
      'stars': 4,
      'city': 'Алматы',
      'rating': 4.8,
      'reviews': 445,
      'pricePerNight': 55000,
      'priceRange': '₸₸₸',
      'priceValue': 3,
      'address': 'Шымбұлақ тау курорты',
      'phone': '+7 727 888 9999',
      'rooms': 120,
      'description': 'Тау шаңғы курортындағы керемет қонақүй',
      'amenities': [
        'WiFi',
        'Parking',
        'Мейрамхана',
        'SPA',
        'Шаңғы жабдықтары',
        'Спортзал',
        'Трансфер',
      ],
      'roomTypes': ['Mountain View', 'Deluxe', 'Chalet'],
    },
    {
      'name': 'City Hotel Karaganda',
      'image':
          'https://images.unsplash.com/photo-1564501049412-61c2a3083791?w=500',
      'stars': 3,
      'city': 'Қарағанды',
      'rating': 4.3,
      'reviews': 189,
      'pricePerNight': 15000,
      'priceRange': '₸',
      'priceValue': 1,
      'address': 'Бұқар жырау д-лы 38',
      'phone': '+7 721 666 7777',
      'rooms': 52,
      'description': 'Қарағандының орталығындағы үнемді баға',
      'amenities': ['WiFi', 'Parking', 'Таңғы ас'],
      'roomTypes': ['Standart', 'Superior'],
    },
  ];

  List<Map<String, dynamic>> get _filteredHotels {
    return _allHotels.where((hotel) {
      // Жұлдызша фильтрі
      if (_selectedStars != 'Барлығы') {
        int stars = int.tryParse(_selectedStars.replaceAll('★', '')) ?? 0;
        if (hotel['stars'] != stars) {
          return false;
        }
      }

      // Баға фильтрі
      if (_selectedPriceRange != 'Барлығы') {
        int priceValue = _selectedPriceRange.length;
        if (hotel['priceValue'] != priceValue) {
          return false;
        }
      }

      // Рейтинг фильтрі
      if (hotel['rating'] < _minRating) {
        return false;
      }

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedStars = 'Барлығы';
      _selectedPriceRange = 'Барлығы';
      _minRating = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredHotels = _filteredHotels;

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
            "Қонақүйлер",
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
                    Icons.hotel_outlined,
                    '${filteredHotels.length}',
                    'Қонақүй',
                    primaryBlue,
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
                    Icons.bed_outlined,
                    '1000+',
                    'Бөлмелер',
                    accentTeal,
                  ),
                ),
              ],
            ),
          ),

          // Жұлдызша фильтрлері
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _filterChip('Барлығы', _selectedStars == 'Барлығы', () {
                  setState(() => _selectedStars = 'Барлығы');
                }),
                _filterChip('5★', _selectedStars == '5★', () {
                  setState(() => _selectedStars = '5★');
                }),
                _filterChip('4★', _selectedStars == '4★', () {
                  setState(() => _selectedStars = '4★');
                }),
                _filterChip('3★', _selectedStars == '3★', () {
                  setState(() => _selectedStars = '3★');
                }),
              ],
            ),
          ),

          // Қонақүйлер тізімі
          Expanded(
            child: filteredHotels.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredHotels.length,
                    itemBuilder: (context, index) {
                      return _buildHotelCard(filteredHotels[index]);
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
        onSelected: (_) => onTap(),
      ),
    );
  }

  Widget _buildHotelCard(Map<String, dynamic> hotel) {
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
        onTap: () => _showHotelDetails(hotel),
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
                    hotel['image'],
                    width: double.infinity,
                    height: 200,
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
                          hotel['rating'].toString(),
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
                        colors: [primaryBlue, primaryBlue.withOpacity(0.8)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: List.generate(
                        hotel['stars'],
                        (index) => const Icon(
                          Icons.star_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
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
                    hotel['name'],
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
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
                      const SizedBox(width: 6),
                      Text(
                        hotel['city'],
                        style: TextStyle(color: textGray, fontSize: 14),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.bed_outlined, size: 16, color: textGray),
                      const SizedBox(width: 6),
                      Text(
                        '${hotel['rooms']} бөлме',
                        style: TextStyle(color: textGray, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Бастап',
                            style: TextStyle(color: textGray, fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${hotel['pricePerNight']} ₸',
                            style: TextStyle(
                              color: primaryBlue,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'түнге',
                            style: TextStyle(color: textGray, fontSize: 11),
                          ),
                        ],
                      ),
                      Text(
                        '${hotel['reviews']} пікір',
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
                    children: (hotel['amenities'] as List<String>)
                        .take(4)
                        .map(
                          (amenity) => Container(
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
                              amenity,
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
              child: Icon(Icons.hotel_outlined, size: 80, color: textGray),
            ),
            const SizedBox(height: 24),
            Text(
              "Қонақүйлер табылмады",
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
                children: ['Барлығы', '₸', '₸₸', '₸₸₸', '₸₸₸₸', '₸₸₸₸₸']
                    .map(
                      (price) => FilterChip(
                        selected: _selectedPriceRange == price,
                        label: Text(price),
                        onSelected: (_) {
                          setModalState(() => _selectedPriceRange = price);
                        },
                        selectedColor: primaryBlue,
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
                activeColor: primaryBlue,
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
                          _selectedStars = 'Барлығы';
                          _selectedPriceRange = 'Барлығы';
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

  void _showHotelDetails(Map<String, dynamic> hotel) {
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
                      hotel['image'],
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
                          colors: [primaryBlue, primaryBlue.withOpacity(0.8)],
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
                            '${hotel['rating']} (${hotel['reviews']})',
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
                            hotel['name'],
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ),
                        Row(
                          children: List.generate(
                            hotel['stars'],
                            (index) => Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      hotel['description'],
                      style: TextStyle(
                        color: textDark,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _detailRow(
                      Icons.location_on_outlined,
                      'Мекенжайы',
                      hotel['address'],
                    ),
                    _detailRow(Icons.phone_outlined, 'Телефон', hotel['phone']),
                    _detailRow(
                      Icons.bed_outlined,
                      'Бөлмелер',
                      '${hotel['rooms']} бөлме',
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Бөлме түрлері",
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
                      children: (hotel['roomTypes'] as List<String>)
                          .map(
                            (roomType) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    primaryBlue.withOpacity(0.15),
                                    primaryBlue.withOpacity(0.05),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: primaryBlue.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                roomType,
                                style: TextStyle(
                                  color: primaryBlue,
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
                      children: (hotel['amenities'] as List<String>)
                          .map(
                            (amenity) => Chip(
                              avatar: Icon(
                                _getAmenityIcon(amenity),
                                size: 18,
                                color: primaryBlue,
                              ),
                              label: Text(amenity),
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
                                "Бастап",
                                style: TextStyle(color: textGray, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${hotel['pricePerNight']} ₸",
                                style: TextStyle(
                                  color: primaryBlue,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "түнге",
                                style: TextStyle(color: textGray, fontSize: 12),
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
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(context);
                                _bookRoom(hotel);
                              },
                              icon: const Icon(Icons.event_available_outlined),
                              label: const Text("Броньдау"),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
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
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: primaryBlue, size: 20),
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

  IconData _getAmenityIcon(String amenity) {
    switch (amenity) {
      case 'WiFi':
        return Icons.wifi;
      case 'Parking':
        return Icons.local_parking;
      case 'Бассейн':
        return Icons.pool;
      case 'SPA':
        return Icons.spa;
      case 'Спортзал':
        return Icons.fitness_center;
      case 'Мейрамхана':
        return Icons.restaurant;
      case 'Таңғы ас':
        return Icons.free_breakfast;
      default:
        return Icons.check_circle_outline;
    }
  }

  void _bookRoom(Map<String, dynamic> hotel) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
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
              child: Text("Броньдалды!", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
        content: Text(
          "${hotel['name']} қонақүйінен бөлме сәтті броньдадыңыз. Жақын арада сізге хабарласамыз.",
          style: TextStyle(color: textDark),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Жақсы",
              style: TextStyle(
                color: primaryBlue,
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

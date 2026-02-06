import 'package:flutter/material.dart';

class TransportPage extends StatefulWidget {
  const TransportPage({Key? key}) : super(key: key);

  @override
  State<TransportPage> createState() => _TransportPageState();
}

class _TransportPageState extends State<TransportPage> {
  String _selectedRegion = 'Барлығы';
  String _selectedTransportType = 'Барлығы';
  double _maxPrice = 500000;

  // Цветовая схема
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentTeal = Color(0xFF00BFA6);
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  // База данных көліктер
  final List<Map<String, dynamic>> _allTransports = [
    {
      'name': 'Air Astana',
      'type': 'Ұшақ',
      'region': 'Астана',
      'destination': 'Алматы',
      'image':
          'https://img.forbes.kz/forbes-photobank/media/2024-05-15/0ed7d29e-dbe7-4302-996d-279d343f44c6.jpeg',
      'price': 35000,
      'duration': '1 сағат 30 мин',
      'seats': 180,
      'availableSeats': 45,
      'rating': 4.7,
      'reviews': 342,
      'features': ['WiFi', 'Тамақ', 'Багаж 20кг'],
      'company': 'Air Astana',
    },
    {
      'name': 'SCAT Airlines',
      'type': 'Ұшақ',
      'region': 'Алматы',
      'destination': 'Шымкент',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQW0GqLwsluJFC6NlllwlFQa9m1brsVGOvzOg&s',
      'price': 25000,
      'duration': '1 сағат',
      'seats': 150,
      'availableSeats': 62,
      'rating': 4.5,
      'reviews': 215,
      'features': ['WiFi', 'Багаж 15кг'],
      'company': 'SCAT Airlines',
    },
    {
      'name': 'Air Astana Express',
      'type': 'Ұшақ',
      'region': 'Астана',
      'destination': 'Қарағанды',
      'image':
          'https://img.forbes.kz/forbes-photobank/media/2024-05-15/0ed7d29e-dbe7-4302-996d-279d343f44c6.jpeg',
      'price': 22000,
      'duration': '50 мин',
      'seats': 120,
      'availableSeats': 35,
      'rating': 4.6,
      'reviews': 198,
      'features': ['WiFi', 'Тамақ', 'Багаж 15кг'],
      'company': 'Air Astana',
    },
    {
      'name': 'Тұлпар экспресс',
      'type': 'Теміржол',
      'region': 'Астана',
      'destination': 'Алматы',
      'image': 'https://inbusiness.kz/uploads/25/images/0zrZuKf9.jpg',
      'price': 18000,
      'duration': '12 сағат',
      'seats': 450,
      'availableSeats': 125,
      'rating': 4.8,
      'reviews': 567,
      'features': ['WiFi', 'Ресторан', 'Жатын орын', 'Кондиционер'],
      'company': 'ҚТЖ',
    },
    {
      'name': 'Қарағанды - Астана',
      'type': 'Теміржол',
      'region': 'Қарағанды',
      'destination': 'Астана',
      'image': 'https://tr.ru/sites/default/files/2016/9idfn_croper_ru1.jpeg',
      'price': 8500,
      'duration': '5 сағат',
      'seats': 400,
      'availableSeats': 98,
      'rating': 4.6,
      'reviews': 289,
      'features': ['WiFi', 'Буфет', 'Кондиционер'],
      'company': 'ҚТЖ',
    },
    {
      'name': 'Алматы - Астана',
      'type': 'Теміржол',
      'region': 'Алматы',
      'destination': 'Астана',
      'image': 'https://inbusiness.kz/uploads/25/images/0zrZuKf9.jpg',
      'price': 19000,
      'duration': '13 сағат',
      'seats': 480,
      'availableSeats': 156,
      'rating': 4.7,
      'reviews': 423,
      'features': ['WiFi', 'Ресторан', 'Жатын орын', 'Душ'],
      'company': 'ҚТЖ',
    },
    {
      'name': 'Toyota Land Cruiser 200',
      'type': 'Жеңіл көлік',
      'region': 'Алматы',
      'destination': 'Бурабай',
      'image':
          'https://kolesa-photos.kcdn.online/webp/30/30f01f72-9f57-4489-b34b-a0ca0f7f9201/3-320x175.jpg',
      'price': 45000,
      'duration': '14 сағат',
      'seats': 7,
      'availableSeats': 4,
      'rating': 4.9,
      'reviews': 178,
      'features': ['Жүргізуші', 'Кондиционер', 'Жайлы орындық', 'Багажник'],
      'company': 'ComfortDrive',
    },
    {
      'name': 'Mercedes-Benz Sprinter',
      'type': 'Жеңіл көлік',
      'region': 'Астана',
      'destination': 'Бурабай',
      'image':
          'https://busrent.kz/wp-content/uploads/2024/11/Sprinter-business-class-9.jpg',
      'price': 38000,
      'duration': '3 сағат 30 мин',
      'seats': 18,
      'availableSeats': 8,
      'rating': 4.7,
      'reviews': 134,
      'features': ['Жүргізуші', 'WiFi', 'Кондиционер', 'USB қуат'],
      'company': 'TravelGroup',
    },
    {
      'name': 'Lexus LX 570',
      'type': 'Жеңіл көлік',
      'region': 'Алматы',
      'destination': 'Шымкент',
      'image':
          'https://kolesa-photos.kcdn.online/webp/30/30f01f72-9f57-4489-b34b-a0ca0f7f9201/3-320x175.jpg',
      'price': 42000,
      'duration': '12 сағат',
      'seats': 7,
      'availableSeats': 5,
      'rating': 4.8,
      'reviews': 145,
      'features': ['Жүргізуші', 'Кондиционер', 'Массаж орындық', 'Музыка'],
      'company': 'LuxTransfer',
    },
    {
      'name': 'УАЗ Патриот 4x4',
      'type': 'Жол талғамайтын',
      'region': 'Алматы',
      'destination': 'Шарын шатқалы',
      'image': 'https://4x4vezde.ru/upload/iblock/39b/Uaz_patriot_33_1.jpg',
      'price': 28000,
      'duration': '4 сағат',
      'seats': 7,
      'availableSeats': 3,
      'rating': 4.8,
      'reviews': 92,
      'features': ['4x4', 'Тәжірибелі жүргізуші', 'Су қоры', 'Алғашқы көмек'],
      'company': 'OffRoad Kazakhstan',
    },
    {
      'name': 'Land Rover Defender',
      'type': 'Жол талғамайтын',
      'region': 'Алматы',
      'destination': 'Көлсай көлдері',
      'image':
          'https://www.landroverdefenderusa.com/wp-content/uploads/2024/03/land-rover-defender-110-3-scaled.jpg',
      'price': 55000,
      'duration': '6 сағат',
      'seats': 5,
      'availableSeats': 2,
      'rating': 5.0,
      'reviews': 67,
      'features': ['4x4', 'GPS навигация', 'Кемпинг жабдық', 'Рация'],
      'company': 'Mountain Explorers',
    },
    {
      'name': 'Niva 4x4',
      'type': 'Жол талғамайтын',
      'region': 'Катонқарағай',
      'destination': 'Марқакөл',
      'image':
          'https://4x4vezde.ru/upload/iblock/0ca/niva_4x4_offroad_tuning_1.jpg',
      'price': 22000,
      'duration': '5 сағат',
      'seats': 5,
      'availableSeats': 3,
      'rating': 4.6,
      'reviews': 54,
      'features': ['4x4', 'Таулы жол тәжірибесі', 'Су қоры'],
      'company': 'Altai Tours',
    },
    {
      'name': 'Toyota Hilux 4x4',
      'type': 'Жол талғамайтын',
      'region': 'Қарағанды',
      'destination': 'Каркаралы',
      'image': 'https://4x4vezde.ru/upload/iblock/39b/Uaz_patriot_33_1.jpg',
      'price': 32000,
      'duration': '4 сағат',
      'seats': 5,
      'availableSeats': 2,
      'rating': 4.7,
      'reviews': 78,
      'features': ['4x4', 'Кемпинг жабдық', 'GPS', 'Радио'],
      'company': 'Safari KZ',
    },
    {
      'name': 'Airbus H125 тікұшақ',
      'type': 'Тікұшақ',
      'region': 'Алматы',
      'destination': 'Катонқарағай',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnB5mFKlqJGYp7hKVH_qxJCK2ZPJvRQxqE2Q&s',
      'price': 450000,
      'duration': '2 сағат 30 мин',
      'seats': 6,
      'availableSeats': 4,
      'rating': 5.0,
      'reviews': 23,
      'features': [
        'Панорамалық көрініс',
        'Кәсіби ұшқыш',
        'VIP қызмет',
        'Сақтандыру',
      ],
      'company': 'Sky Kazakhstan',
    },
    {
      'name': 'Bell 407 тікұшақ',
      'type': 'Тікұшақ',
      'region': 'Алматы',
      'destination': 'Көлсай көлдері',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzJ8vPQK7XnGN6CyVxLZPJCqR5hBxYvmQzgQ&s',
      'price': 380000,
      'duration': '1 сағат 15 мин',
      'seats': 6,
      'availableSeats': 2,
      'rating': 5.0,
      'reviews': 18,
      'features': ['Әуе экскурсиясы', 'Фото сессия', 'Қауіпсіздік', 'Шампан'],
      'company': 'Mountain Air',
    },
    {
      'name': 'Robinson R44 тікұшақ',
      'type': 'Тікұшақ',
      'region': 'Астана',
      'destination': 'Бурабай',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4JcH5yqVxLPQYKcJBv7zNnP_5rXQwLmZ7hQ&s',
      'price': 280000,
      'duration': '45 мин',
      'seats': 3,
      'availableSeats': 1,
      'rating': 4.9,
      'reviews': 31,
      'features': ['Жеке рейс', 'Көрікті маршрут', 'Сақтандыру'],
      'company': 'AirView',
    },
    {
      'name': 'Eurocopter EC130 тікұшақ',
      'type': 'Тікұшақ',
      'region': 'Катонқарағай',
      'destination': 'Рахманов көзі',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTnB5mFKlqJGYp7hKVH_qxJCK2ZPJvRQxqE2Q&s',
      'price': 420000,
      'duration': '1 сағат 30 мин',
      'seats': 6,
      'availableSeats': 3,
      'rating': 5.0,
      'reviews': 15,
      'features': ['VIP салон', 'Фотосъемка', 'Гид қызметі', 'Тұнбалы тоқтау'],
      'company': 'Altai Helicopters',
    },
  ];

  List<Map<String, dynamic>> get _filteredTransports {
    return _allTransports.where((transport) {
      if (_selectedRegion != 'Барлығы' &&
          transport['region'] != _selectedRegion) {
        return false;
      }
      if (_selectedTransportType != 'Барлығы' &&
          transport['type'] != _selectedTransportType) {
        return false;
      }
      if (transport['price'] > _maxPrice) {
        return false;
      }
      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedRegion = 'Барлығы';
      _selectedTransportType = 'Барлығы';
      _maxPrice = 500000;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransports = _filteredTransports;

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
            "Көлік",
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
          Container(
            padding: const EdgeInsets.all(20),
            color: cardWhite,
            child: Row(
              children: [
                Expanded(
                  child: _statsCard(
                    Icons.directions_bus_outlined,
                    '${filteredTransports.length}',
                    'Көліктер',
                    primaryBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.location_on_outlined,
                    '20+',
                    'Бағыттар',
                    accentTeal,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.star_outline,
                    '4.7',
                    'Рейтинг',
                    Colors.amber,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _filterChip(
                  'Барлығы',
                  Icons.directions_outlined,
                  _selectedTransportType == 'Барлығы',
                  () => setState(() => _selectedTransportType = 'Барлығы'),
                ),
                _filterChip(
                  'Ұшақ',
                  Icons.flight_outlined,
                  _selectedTransportType == 'Ұшақ',
                  () => setState(() => _selectedTransportType = 'Ұшақ'),
                ),
                _filterChip(
                  'Теміржол',
                  Icons.train_outlined,
                  _selectedTransportType == 'Теміржол',
                  () => setState(() => _selectedTransportType = 'Теміржол'),
                ),
                _filterChip(
                  'Жеңіл көлік',
                  Icons.directions_car_outlined,
                  _selectedTransportType == 'Жеңіл көлік',
                  () => setState(() => _selectedTransportType = 'Жеңіл көлік'),
                ),
                _filterChip(
                  'Жол талғамайтын',
                  Icons.terrain_outlined,
                  _selectedTransportType == 'Жол талғамайтын',
                  () => setState(
                    () => _selectedTransportType = 'Жол талғамайтын',
                  ),
                ),
                _filterChip(
                  'Тікұшақ',
                  Icons.flight,
                  _selectedTransportType == 'Тікұшақ',
                  () => setState(() => _selectedTransportType = 'Тікұшақ'),
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredTransports.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredTransports.length,
                    itemBuilder: (context, index) {
                      return _buildTransportCard(filteredTransports[index]);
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
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    String label,
    IconData icon,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isSelected,
        label: Row(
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
        onSelected: (_) => onTap(),
      ),
    );
  }

  Widget _buildTransportCard(Map<String, dynamic> transport) {
    IconData typeIcon;
    Color typeColor;

    switch (transport['type']) {
      case 'Ұшақ':
        typeIcon = Icons.flight_outlined;
        typeColor = primaryBlue;
        break;
      case 'Теміржол':
        typeIcon = Icons.train_outlined;
        typeColor = accentTeal;
        break;
      case 'Жеңіл көлік':
        typeIcon = Icons.directions_car_outlined;
        typeColor = accentOrange;
        break;
      case 'Жол талғамайтын':
        typeIcon = Icons.terrain_outlined;
        typeColor = Colors.brown;
        break;
      case 'Тікұшақ':
        typeIcon = Icons.flight;
        typeColor = Colors.deepPurple;
        break;
      default:
        typeIcon = Icons.directions_outlined;
        typeColor = textGray;
    }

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
        onTap: () => _showTransportDetails(transport),
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    transport['image'],
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: typeColor,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: typeColor.withOpacity(0.3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(typeIcon, color: Colors.white, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          transport['type'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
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
                          transport['rating'].toString(),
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
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transport['name'],
                    style: TextStyle(
                      fontSize: 18,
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
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${transport['region']} → ${transport['destination']}',
                          style: TextStyle(color: textGray, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: bgLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_outlined,
                              size: 16,
                              color: primaryBlue,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              transport['duration'],
                              style: TextStyle(
                                color: textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.airline_seat_recline_normal,
                              size: 16,
                              color: accentTeal,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${transport['availableSeats']}/${transport['seats']}',
                              style: TextStyle(
                                color: textDark,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: (transport['features'] as List<String>)
                        .take(3)
                        .map(
                          (feature) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: primaryBlue.withOpacity(0.3),
                              ),
                            ),
                            child: Text(
                              feature,
                              style: TextStyle(
                                color: primaryBlue,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Бағасы',
                            style: TextStyle(color: textGray, fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${transport['price']} ₸',
                            style: TextStyle(
                              color: primaryBlue,
                              fontSize: 20,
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
                          boxShadow: [
                            BoxShadow(
                              color: primaryBlue.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () => _bookTransport(transport),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Броньдау',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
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
              child: Icon(
                Icons.directions_bus_outlined,
                size: 80,
                color: textGray,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Көліктер табылмады",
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
              Text(
                "Аймақ",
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
                children:
                    ['Барлығы', 'Алматы', 'Астана', 'Қарағанды', 'Катонқарағай']
                        .map(
                          (region) => FilterChip(
                            selected: _selectedRegion == region,
                            label: Text(region),
                            onSelected: (_) {
                              setModalState(() => _selectedRegion = region);
                            },
                            selectedColor: primaryBlue,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              color: _selectedRegion == region
                                  ? Colors.white
                                  : textDark,
                            ),
                          ),
                        )
                        .toList(),
              ),
              const SizedBox(height: 24),
              Text(
                "Максималды баға: ${_maxPrice.toInt()} ₸",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
              const SizedBox(height: 12),
              Slider(
                value: _maxPrice,
                min: 10000,
                max: 500000,
                divisions: 49,
                activeColor: primaryBlue,
                label: '${_maxPrice.toInt()} ₸',
                onChanged: (value) {
                  setModalState(() => _maxPrice = value);
                },
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setModalState(() {
                          _selectedRegion = 'Барлығы';
                          _selectedTransportType = 'Барлығы';
                          _maxPrice = 500000;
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

  void _showTransportDetails(Map<String, dynamic> transport) {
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
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    child: Image.network(
                      transport['image'],
                      height: 250,
                      width: double.infinity,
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
                        icon: Icon(Icons.close, color: textDark),
                        onPressed: () => Navigator.pop(context),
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
                            transport['name'],
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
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
                                '${transport['rating']} (${transport['reviews']})',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      transport['company'],
                      style: TextStyle(color: textGray, fontSize: 15),
                    ),
                    const SizedBox(height: 24),
                    _detailRow(
                      Icons.location_on_outlined,
                      'Маршрут',
                      '${transport['region']} → ${transport['destination']}',
                    ),
                    _detailRow(
                      Icons.schedule_outlined,
                      'Ұзақтығы',
                      transport['duration'],
                    ),
                    _detailRow(
                      Icons.airline_seat_recline_normal,
                      'Бос орындар',
                      '${transport['availableSeats']} / ${transport['seats']}',
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "Мүмкіндіктер",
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
                      children: (transport['features'] as List<String>)
                          .map(
                            (feature) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    primaryBlue.withOpacity(0.1),
                                    accentTeal.withOpacity(0.1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: primaryBlue.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle_outline,
                                    size: 16,
                                    color: primaryBlue,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    feature,
                                    style: TextStyle(
                                      color: primaryBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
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
                                "Баға",
                                style: TextStyle(color: textGray, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${transport['price']} ₸",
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
                                Navigator.pop(context);
                                _bookTransport(transport);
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

  void _bookTransport(Map<String, dynamic> transport) {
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
          "${transport['name']} көлігін сәтті броньдадыңыз. Жақын арада сізге хабарласамыз.",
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

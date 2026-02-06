import 'package:flutter/material.dart';

class GuidesPage extends StatefulWidget {
  const GuidesPage({Key? key}) : super(key: key);

  @override
  State<GuidesPage> createState() => _GuidesPageState();
}

class _GuidesPageState extends State<GuidesPage> {
  String _selectedLanguage = 'Барлығы';
  String _selectedSpecialization = 'Барлығы';
  double _minRating = 0.0;

  // Цветовая схема
  static const Color primaryBlue = Color(0xFF4A90E2);
  static const Color accentTeal = Color(0xFF00BFA6);
  static const Color accentOrange = Color(0xFFFF6B6B);
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  // База данных гидов
  final List<Map<String, dynamic>> _allGuides = [
    {
      'name': 'Айдын Қасымов',
      'avatar': 'https://randomuser.me/api/portraits/men/32.jpg',
      'specialization': 'Тарихи орындар',
      'languages': ['Қазақша', 'Русский', 'English'],
      'experience': '8 жыл',
      'rating': 4.9,
      'reviews': 156,
      'price': 15000,
      'city': 'Алматы',
      'description':
          'Қазақстанның тарихи орындары жөнінде терең білімі бар тәжірибелі гид',
      'tours': 340,
    },
    {
      'name': 'Сәуле Нұрғалиева',
      'avatar': 'https://randomuser.me/api/portraits/women/44.jpg',
      'specialization': 'Табиғи орындар',
      'languages': ['Қазақша', 'English', 'Deutsch'],
      'experience': '6 жыл',
      'rating': 4.8,
      'reviews': 128,
      'price': 12000,
      'city': 'Алматы',
      'description':
          'Табиғат әуесқойлары үшін керемет гид, тау және көлдер маманы',
      'tours': 285,
    },
    {
      'name': 'Ерлан Төлеуов',
      'avatar': 'https://randomuser.me/api/portraits/men/45.jpg',
      'specialization': 'Қала туризмі',
      'languages': ['Қазақша', 'Русский'],
      'experience': '5 жыл',
      'rating': 4.7,
      'reviews': 94,
      'price': 10000,
      'city': 'Астана',
      'description': 'Астананың барлық қызықты жерлерін білетін қала гиді',
      'tours': 220,
    },
    {
      'name': 'Динара Өмірзақова',
      'avatar': 'https://randomuser.me/api/portraits/women/68.jpg',
      'specialization': 'Мәдени туризм',
      'languages': ['Қазақша', 'Русский', 'English', 'Français'],
      'experience': '10 жыл',
      'rating': 5.0,
      'reviews': 203,
      'price': 18000,
      'city': 'Түркістан',
      'description': 'Қазақ мәдениеті мен дәстүрлері жөнінде білікті маман гид',
      'tours': 412,
    },
    {
      'name': 'Бауыржан Жұмабаев',
      'avatar': 'https://randomuser.me/api/portraits/men/51.jpg',
      'specialization': 'Экстремалды туризм',
      'languages': ['Қазақша', 'English'],
      'experience': '7 жыл',
      'rating': 4.8,
      'reviews': 167,
      'price': 20000,
      'city': 'Алматы',
      'description': 'Тау альпинизмі және экстремалды спорт маманы',
      'tours': 198,
    },
    {
      'name': 'Гүлнәр Сейітова',
      'avatar': 'https://randomuser.me/api/portraits/women/29.jpg',
      'specialization': 'Тарихи орындар',
      'languages': ['Қазақша', 'Русский', 'English'],
      'experience': '4 жыл',
      'rating': 4.6,
      'reviews': 72,
      'price': 11000,
      'city': 'Шымкент',
      'description': 'Оңтүстік Қазақстанның тарихын жақсы білетін гид',
      'tours': 145,
    },
  ];

  List<Map<String, dynamic>> get _filteredGuides {
    return _allGuides.where((guide) {
      // Тіл фильтрі
      if (_selectedLanguage != 'Барлығы' &&
          !guide['languages'].contains(_selectedLanguage)) {
        return false;
      }

      // Мамандық фильтрі
      if (_selectedSpecialization != 'Барлығы' &&
          guide['specialization'] != _selectedSpecialization) {
        return false;
      }

      // Рейтинг фильтрі
      if (guide['rating'] < _minRating) {
        return false;
      }

      return true;
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _selectedLanguage = 'Барлығы';
      _selectedSpecialization = 'Барлығы';
      _minRating = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredGuides = _filteredGuides;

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
            "Гидтер",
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
                    Icons.person_outline,
                    '${filteredGuides.length}',
                    'Гидтер',
                    primaryBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.star_outline,
                    '4.8',
                    'Орт. рейтинг',
                    Colors.amber,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _statsCard(
                    Icons.tour_outlined,
                    '1600+',
                    'Турлар',
                    accentTeal,
                  ),
                ),
              ],
            ),
          ),

          // Фильтр чиптері
          Container(
            height: 50,
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _filterChip(
                  'Барлығы',
                  _selectedSpecialization == 'Барлығы',
                  () {
                    setState(() => _selectedSpecialization = 'Барлығы');
                  },
                ),
                _filterChip(
                  'Тарихи орындар',
                  _selectedSpecialization == 'Тарихи орындар',
                  () {
                    setState(() => _selectedSpecialization = 'Тарихи орындар');
                  },
                ),
                _filterChip(
                  'Табиғи орындар',
                  _selectedSpecialization == 'Табиғи орындар',
                  () {
                    setState(() => _selectedSpecialization = 'Табиғи орындар');
                  },
                ),
                _filterChip(
                  'Қала туризмі',
                  _selectedSpecialization == 'Қала туризмі',
                  () {
                    setState(() => _selectedSpecialization = 'Қала туризмі');
                  },
                ),
                _filterChip(
                  'Мәдени туризм',
                  _selectedSpecialization == 'Мәдени туризм',
                  () {
                    setState(() => _selectedSpecialization = 'Мәдени туризм');
                  },
                ),
                _filterChip(
                  'Экстремалды туризм',
                  _selectedSpecialization == 'Экстремалды туризм',
                  () {
                    setState(
                      () => _selectedSpecialization = 'Экстремалды туризм',
                    );
                  },
                ),
              ],
            ),
          ),

          // Гидтер тізімі
          Expanded(
            child: filteredGuides.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredGuides.length,
                    itemBuilder: (context, index) {
                      return _buildGuideCard(filteredGuides[index]);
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

  Widget _buildGuideCard(Map<String, dynamic> guide) {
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
        onTap: () => _showGuideDetails(guide),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  // Аватар
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: primaryBlue, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: primaryBlue.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(guide['avatar']),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Ақпарат
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          guide['name'],
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: textGray,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              guide['city'],
                              style: TextStyle(color: textGray, fontSize: 13),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    size: 14,
                                    color: Colors.amber,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    guide['rating'].toString(),
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${guide['reviews']} пікір',
                              style: TextStyle(color: textGray, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Қосымша ақпарат
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: bgLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.work_outline, size: 16, color: primaryBlue),
                        const SizedBox(width: 8),
                        Text(
                          guide['specialization'],
                          style: TextStyle(
                            color: textDark,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.schedule_outlined,
                          size: 16,
                          color: textGray,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          guide['experience'],
                          style: TextStyle(color: textGray, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(
                          Icons.language_rounded,
                          size: 16,
                          color: accentTeal,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: (guide['languages'] as List<String>)
                                .map(
                                  (lang) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: accentTeal.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: accentTeal.withOpacity(0.3),
                                      ),
                                    ),
                                    child: Text(
                                      lang,
                                      style: TextStyle(
                                        color: accentTeal,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Баға және батырма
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
                        '${guide['price']} ₸/күн',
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
                      onPressed: () => _bookGuide(guide),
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
                Icons.person_search_rounded,
                size: 80,
                color: textGray,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Гидтер табылмады",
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
              // Тіл
              Text(
                "Тіл",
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
                children: ['Барлығы', 'Қазақша', 'Русский', 'English']
                    .map(
                      (lang) => FilterChip(
                        selected: _selectedLanguage == lang,
                        label: Text(lang),
                        onSelected: (_) {
                          setModalState(() => _selectedLanguage = lang);
                        },
                        selectedColor: primaryBlue,
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          color: _selectedLanguage == lang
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
                          _selectedLanguage = 'Барлығы';
                          _selectedSpecialization = 'Барлығы';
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

  void _showGuideDetails(Map<String, dynamic> guide) {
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
              // Заголовок
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [primaryBlue, accentTeal]),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                      ),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(guide['avatar']),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      guide['name'],
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            color: Colors.amber,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${guide['rating']} (${guide['reviews']} пікір)',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Ақпарат
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Туралы",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      guide['description'],
                      style: TextStyle(
                        color: textDark,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _detailRow(
                      Icons.work_outline,
                      'Мамандығы',
                      guide['specialization'],
                    ),
                    _detailRow(
                      Icons.location_on_outlined,
                      'Қала',
                      guide['city'],
                    ),
                    _detailRow(
                      Icons.schedule_outlined,
                      'Тәжірибе',
                      guide['experience'],
                    ),
                    _detailRow(
                      Icons.tour_outlined,
                      'Өткізген турлар',
                      '${guide['tours']} тур',
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Тілдер",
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
                      children: (guide['languages'] as List<String>)
                          .map(
                            (lang) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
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
                              child: Text(
                                lang,
                                style: TextStyle(
                                  color: primaryBlue,
                                  fontWeight: FontWeight.w600,
                                ),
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
                                "${guide['price']} ₸",
                                style: TextStyle(
                                  color: primaryBlue,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "күніне",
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
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                _bookGuide(guide);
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

  void _bookGuide(Map<String, dynamic> guide) {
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
              child: Text("Гид броньдалды!", style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
        content: Text(
          "${guide['name']} гидін сәтті броньдадыңыз. Жақын арада сізге хабарласамыз.",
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

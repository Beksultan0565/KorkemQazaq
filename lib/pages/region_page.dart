import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../favorites_provider.dart';

class RegionPage extends StatefulWidget {
  final String regionName;
  final Color regionColor;

  const RegionPage({
    Key? key,
    required this.regionName,
    this.regionColor = const Color(0xFF4A90E2),
  }) : super(key: key);

  @override
  State<RegionPage> createState() => _RegionPageState();
}

class _RegionPageState extends State<RegionPage> {
  // Современная цветовая схема
  static const Color bgLight = Color(0xFFF8F9FC);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2D3748);
  static const Color textGray = Color(0xFF718096);

  List<Map<String, String>> _getPlaces() {
    switch (widget.regionName) {
      case "Батыс Қазақстан":
        return [
          {
            "title": "Каспий теңізі",
            "history": "Әлемдегі ең үлкен тұйық су айдыны.",
            "description":
                "Каспий теңізі - әлемдегі ең ірі көл. Оның жағалауында көптеген сирек табиғат ескерткіштері бар.",
            "category": "Табиғат",
            "rating": "4.6",
            "duration": "3 күн",
            "price": "35,000",
            "location": "Батыс Қазақстан",
            "image":
                "https://api.otpannews.kz/news/images/%D0%BA%D0%B0%D1%81%D0%BF%D0%B8%D0%B8%D1%86.jpg",
          },
          {
            "title": "Шаған өзені",
            "history": "Өзен бойында табиғи әдемі ландшафт бар.",
            "description":
                "Шаған өзені өзінің табиғи әсемдігімен және экологиялық маңызымен танымал.",
            "category": "Өзен",
            "rating": "4.5",
            "duration": "2 күн",
            "price": "28,000",
            "location": "Батыс Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTwgpqDFcPQeTxBAzvzUFVDYm_ReUQwWwHUfA&s",
          },
          {
            "title": "Үстірт плато",
            "history": "Ежелгі тарихи мекен.",
            "description": "Үстірт - ерекше геологиялық құрылымы бар плато.",
            "category": "Жер бедері",
            "rating": "4.4",
            "duration": "2 күн",
            "price": "30,000",
            "location": "Батыс Қазақстан",
            "image":
                "https://avatars.mds.yandex.net/i?id=5816102bdc54e89ee36b10a06e77d69b9e1922b4-4473780-images-thumbs&n=13",
          },
        ];
      case "Шығыс Қазақстан":
        return [
          {
            "title": "Белуха тауы",
            "history": "Алтайдың ең биік шыңы, 4506 м.",
            "description":
                "Белуха - Қазақстан мен Ресейдің шекарасындағы ең биік тау шыңы.",
            "category": "Тау",
            "rating": "4.9",
            "duration": "4 күн",
            "price": "45,000",
            "location": "Шығыс Қазақстан",
            "image":
                "https://avatars.mds.yandex.net/get-vertis-journal/4466156/Untitled-2.jpg_1729052814348/1600x1600",
          },
          {
            "title": "Рахман қайнары",
            "history": "Шипалы минералды ыстық су көздері.",
            "description":
                "Рахман қайнары - бірегей минералды және шипалы қасиеттері бар термалды көз.",
            "category": "Қайнар",
            "rating": "4.8",
            "duration": "3 күн",
            "price": "38,000",
            "location": "Шығыс Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRjF8wpqxi74HEsK4Bk-4zYOqyxKjHneXQD0w&s",
          },
          {
            "title": "Маркакөл көлі",
            "history": "Таудағы тамаша көл.",
            "description":
                "Маркакөл - Алтай тауларындағы ең әдемі көлдердің бірі.",
            "category": "Көл",
            "rating": "4.7",
            "duration": "2 күн",
            "price": "32,000",
            "location": "Шығыс Қазақстан",
            "image":
                "https://avatars.mds.yandex.net/i?id=db24f49f64e476aee10de66b0673eb15fd8a7198-4965167-images-thumbs&n=13",
          },
        ];
      case "Оңтүстік Қазақстан":
        return [
          {
            "title": "Қожа Ахмет Ясауи кесенесі",
            "history": "XIV ғ. Әмір Темір салдырған тарихи ескерткіш.",
            "description":
                "Әмір Темір салдырған керемет сәулет өнерінің үлгісі.",
            "category": "Тарих",
            "rating": "4.9",
            "duration": "1 күн",
            "price": "22,000",
            "location": "Оңтүстік Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1XzVLcx-C8o5APsH9HFMNbWrwF2IxbxoPHw&s",
          },
          {
            "title": "Түрген сарқырамасы",
            "history": "Негізгі сарқырама биіктігі — 40 метр",
            "description": "Түрген шатқалында 7 сарқырама бар.",
            "category": "Өзен",
            "rating": "4.3",
            "duration": "1 күн",
            "price": "18,000",
            "location": "Оңтүстік Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRb8dYQiAB_vyWl0tlHIfB9pDv9LbsyyA4uDA&s",
          },
          {
            "title": "Отырар қорғаны",
            "history": "Ежелгі қала орны.",
            "description": "Отырар - Ұлы Жібек жолындағы тарихи қала.",
            "category": "Археология",
            "rating": "4.6",
            "duration": "1 күн",
            "price": "20,000",
            "location": "Оңтүстік Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQQIeetdWLZMmTIoW-wd0j116hWObtGBlDLxQ&s",
          },
        ];
      case "Солтүстік Қазақстан":
        return [
          {
            "title": "Бурабай",
            "history": "Көкшетаудағы әдемі көлдер мен таулар мекені.",
            "description":
                "Бурабай - 'Қазақстанның Швейцариясы' деп аталатын табиғат аймағы.",
            "category": "Курорт",
            "rating": "4.9",
            "duration": "2 күн",
            "price": "25,000",
            "location": "Солтүстік Қазақстан",
            "image":
                "https://dynamic-media-cdn.tripadvisor.com/media/photo-o/17/42/74/3e/250.jpg?w=600&h=600&s=1",
          },
          {
            "title": "Зеренді",
            "history": "Табиғаты көркем тау-көлді аймақ.",
            "description":
                "Зеренді - таза ауасы мен әдемі табиғатымен танымал.",
            "category": "Табиғат",
            "rating": "4.7",
            "duration": "2 күн",
            "price": "23,000",
            "location": "Солтүстік Қазақстан",
            "image":
                "https://avatars.mds.yandex.net/i?id=bb9cb5d06f9de3911c110bb505c9dbcfa03df740-16422495-images-thumbs&n=13",
          },
          {
            "title": "Имантау көлі",
            "history": "Көкшетау облысының маржаны.",
            "description": "Імантау - тұщы су көлі, демалыс орны.",
            "category": "Көл",
            "rating": "4.5",
            "duration": "1 күн",
            "price": "18,000",
            "location": "Солтүстік Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTL_iXGtWArUK7a8KRFzPK5EP9qM7ZMEvaHhQ&s",
          },
        ];
      case "Орталық Қазақстан":
        return [
          {
            "title": "Қарқаралы таулары",
            "history": "Гранитті әсем таулар мен көлдер.",
            "description":
                "Қарқаралы - бірегей табиғаты мен тарихымен танымал.",
            "category": "Тау",
            "rating": "4.8",
            "duration": "2 күн",
            "price": "27,000",
            "location": "Орталық Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRe4TNkSRYNl0PYUOhWh5MKba0cAMg5oJHlUg&s",
          },
          {
            "title": "Ұлытау",
            "history": "Тарихи және қасиетті мекен.",
            "description": "Ұлытау - қазақ халқының рухани орталығы.",
            "category": "Тарих",
            "rating": "4.9",
            "duration": "3 күн",
            "price": "35,000",
            "location": "Орталық Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN_25l9XQQGz2LNOfFkKJVpIY2JVAR2NrQYA&s",
          },
          {
            "title": "Баянауыл",
            "history": "Ұлттық табиғи парк.",
            "description": "Баянауыл - көлдері мен тау массивтерімен әйгілі.",
            "category": "Парк",
            "rating": "4.7",
            "duration": "2 күн",
            "price": "24,000",
            "location": "Орталық Қазақстан",
            "image":
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSawISd7P7_t9mSVAGKPL1fFsVgSYERWOOePlrV8j5711q5MjlqhZ2mouxhgp3tN6ZeR9w&usqp=CAU",
          },
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final places = _getPlaces();
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: bgLight,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: widget.regionColor,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.share_rounded, color: Colors.white),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text("Бөлісу функциясы әзірленуде"),
                        backgroundColor: widget.regionColor,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.regionName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: 56, bottom: 16),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      widget.regionColor,
                      widget.regionColor.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: widget.regionColor.withOpacity(0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _infoItem(
                    Icons.place_outlined,
                    "${places.length}",
                    "Орындар",
                  ),
                  Container(width: 1, height: 40, color: Colors.grey[200]),
                  _infoItem(
                    Icons.explore_outlined,
                    "Аймақ",
                    widget.regionName.split(' ').first,
                  ),
                  Container(width: 1, height: 40, color: Colors.grey[200]),
                  _infoItem(
                    Icons.favorite_outline,
                    "${favoritesProvider.favoritesCount}",
                    "Таңдалған",
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Көрнекті орындар",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.regionColor.withOpacity(0.2),
                          widget.regionColor.withOpacity(0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${places.length} орын",
                      style: TextStyle(
                        color: widget.regionColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _buildPlaceCard(places[index], favoritesProvider),
                childCount: places.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                widget.regionColor.withOpacity(0.2),
                widget.regionColor.withOpacity(0.1),
              ],
            ),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: widget.regionColor, size: 22),
        ),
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
    );
  }

  Widget _buildPlaceCard(
    Map<String, String> place,
    FavoritesProvider favoritesProvider,
  ) {
    final isFavorite = favoritesProvider.isFavorite(place["title"]!);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                child: Image.network(
                  place["image"]!,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 220,
                    color: Colors.grey[300],
                    child: Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 60,
                        color: textGray,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.3),
                      ],
                    ),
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
                    color: widget.regionColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: widget.regionColor.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.category_outlined,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place["category"]!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        place["rating"]!,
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
                bottom: 16,
                right: 16,
                child: GestureDetector(
                  onTap: () {
                    final favoritePlace = FavoritePlace(
                      title: place["title"]!,
                      duration: place["duration"]!,
                      price: place["price"]!,
                      rating: place["rating"]!,
                      image: place["image"]!,
                      location: place["location"]!,
                      category: place["category"]!,
                      description: place["description"]!,
                      history: place["history"]!,
                    );

                    favoritesProvider.toggleFavorite(favoritePlace);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isFavorite
                              ? "${place["title"]} таңдаулылардан өшірілді"
                              : "${place["title"]} таңдаулыларға қосылды",
                        ),
                        backgroundColor: isFavorite
                            ? const Color(0xFFFF6B6B)
                            : widget.regionColor,
                        behavior: SnackBarBehavior.floating,
                        duration: const Duration(seconds: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isFavorite
                          ? const Color(0xFFFF6B6B)
                          : Colors.white.withOpacity(0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_outline_rounded,
                      color: isFavorite ? Colors.white : textGray,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place["title"]!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  place["history"]!,
                  style: TextStyle(
                    fontSize: 14,
                    color: widget.regionColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  place["description"]!,
                  style: TextStyle(fontSize: 14, color: textGray, height: 1.5),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.regionColor,
                          widget.regionColor.withOpacity(0.7),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: widget.regionColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${place["title"]} - Толық ақпарат"),
                            backgroundColor: widget.regionColor,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(
                        Icons.info_outline_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: const Text(
                        "Толығырақ білу",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

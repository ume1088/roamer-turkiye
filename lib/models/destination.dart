/// One place in Türkiye that the user can browse.
class Destination {
  final String id;
  final String name;
  final String location;
  final String category;
  final String description;
  final List<String> attractions;
  final String wikiTitle; // Wikipedia article title, used to fetch a photo
  final double latitude; // used for the weather API
  final double longitude;

  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.description,
    required this.attractions,
    required this.wikiTitle,
    required this.latitude,
    required this.longitude,
  });
}

/// Local sample data (no API needed for this).
const List<Destination> destinations = [
  Destination(
    id: 'bosphorus_bridge',
    name: 'Bosphorus Bridge',
    location: 'Istanbul',
    category: 'Cities',
    description:
        'The Bosphorus Bridge, officially the 15 July Martyrs Bridge, is a suspension bridge that connects the European and Asian sides of Istanbul across the Bosphorus strait. It opened in 1973.',
    attractions: [
      'Views of the Bosphorus',
      'Ortaköy Mosque nearby',
      'Bosphorus cruises',
    ],
    wikiTitle: '15_July_Martyrs_Bridge',
    latitude: 41.0451,
    longitude: 29.0340,
  ),
  Destination(
    id: 'blue_mosque',
    name: 'Blue Mosque',
    location: 'Sultanahmet, Istanbul',
    category: 'Historical',
    description:
        'The Blue Mosque (Sultanahmet Camii) was built in the early 17th century. It is known for its six minarets and the blue İznik tiles that decorate its interior.',
    attractions: [
      'Six minarets',
      'İznik tile interior',
      'Sultanahmet Square',
      'Hagia Sophia nearby',
    ],
    wikiTitle: 'Sultan_Ahmed_Mosque',
    latitude: 41.0054,
    longitude: 28.9768,
  ),
  Destination(
    id: 'cevahir_mall',
    name: 'Istanbul Cevahir Mall',
    location: 'Şişli, Istanbul',
    category: 'Shopping',
    description:
        'Istanbul Cevahir is one of the largest shopping centres in Istanbul, located in the Şişli district, with many shops and restaurants. It opened in 2005.',
    attractions: ['Shopping', 'Dining', 'Entertainment'],
    wikiTitle: 'Istanbul_Cevahir',
    latitude: 41.0627,
    longitude: 28.9946,
  ),
  Destination(
    id: 'grand_bazaar',
    name: 'Grand Bazaar',
    location: 'Fatih, Istanbul',
    category: 'Shopping',
    description:
        'The Grand Bazaar (Kapalıçarşı) is one of the largest covered markets in the world, with thousands of shops along a network of covered streets. It dates back to the 15th century.',
    attractions: [
      'Jewellery',
      'Carpets and textiles',
      'Ceramics',
      'Turkish lamps',
    ],
    wikiTitle: 'Grand_Bazaar,_Istanbul',
    latitude: 41.0107,
    longitude: 28.9680,
  ),
  Destination(
    id: 'cappadocia',
    name: 'Cappadocia',
    location: 'Nevşehir, Central Anatolia',
    category: 'Nature',
    description:
        'Cappadocia is a region in central Anatolia famous for its fairy chimneys, rock-cut churches and cave dwellings, and for hot air balloon flights at sunrise.',
    attractions: [
      'Göreme Open Air Museum',
      'Fairy chimneys',
      'Love Valley',
      'Uçhisar Castle',
      'Hot air balloon flights',
    ],
    wikiTitle: 'Cappadocia',
    latitude: 38.6431,
    longitude: 34.8289,
  ),
  Destination(
    id: 'pamukkale',
    name: 'Pamukkale',
    location: 'Denizli, Aegean Region',
    category: 'Nature',
    description:
        'Pamukkale is known for its white travertine terraces and thermal pools. It sits beside the ancient city of Hierapolis, and together they are a UNESCO World Heritage Site.',
    attractions: [
      'Travertine terraces',
      'Hierapolis ancient city',
      'Antique Pool',
    ],
    wikiTitle: 'Pamukkale',
    latitude: 37.9203,
    longitude: 29.1214,
  ),
  Destination(
    id: 'antalya',
    name: 'Antalya',
    location: 'Mediterranean Coast',
    category: 'Beaches',
    description:
        "Antalya is a major city on Türkiye's Mediterranean coast, known for its beaches, the old town of Kaleiçi and the nearby Taurus Mountains.",
    attractions: [
      'Kaleiçi old town',
      "Hadrian's Gate",
      'Konyaaltı Beach',
      'Düden Waterfalls',
    ],
    wikiTitle: 'Antalya',
    latitude: 36.8969,
    longitude: 30.7133,
  ),
  Destination(
    id: 'ephesus',
    name: 'Ephesus',
    location: 'Selçuk, İzmir',
    category: 'Historical',
    description:
        'Ephesus is a well-preserved ancient Greek and Roman city near Selçuk. Its best-known sights include the Library of Celsus and the Great Theatre.',
    attractions: ['Library of Celsus', 'Great Theatre', 'Terrace Houses'],
    wikiTitle: 'Ephesus',
    latitude: 37.9396,
    longitude: 27.3410,
  ),

  Destination(
    id: 'istanbul',
    name: 'Istanbul',
    location: 'Marmara Region',
    category: 'Cities',
    description:
        "Istanbul is Türkiye's largest city, spread across Europe and Asia on both sides of the Bosphorus. It is known for its historic mosques, palaces, bazaars and waterfront.",
    attractions: [
      'Sultanahmet historic area',
      'Bosphorus ferries',
      'Grand Bazaar',
      'Galata and Karaköy',
    ],
    wikiTitle: 'Istanbul',
    latitude: 41.0082,
    longitude: 28.9784,
  ),
  Destination(
    id: 'hagia_sophia',
    name: 'Hagia Sophia',
    location: 'Sultanahmet, Istanbul',
    category: 'Historical',
    description:
        'Hagia Sophia was built in the 6th century as a cathedral. It later served as a mosque and a museum, and today it is a mosque again. It is famous for its huge central dome.',
    attractions: [
      'Massive central dome',
      'Byzantine mosaics',
      'Sultanahmet Square nearby',
    ],
    wikiTitle: 'Hagia_Sophia',
    latitude: 41.0086,
    longitude: 28.9802,
  ),
  Destination(
    id: 'galata_tower',
    name: 'Galata Tower',
    location: 'Beyoğlu, Istanbul',
    category: 'Historical',
    description:
        'The Galata Tower is a medieval stone tower from the 14th century. It stands above the Galata neighbourhood and is known for its views over the city.',
    attractions: [
      'Panoramic city views',
      'Galata neighbourhood',
      'Golden Horn views',
    ],
    wikiTitle: 'Galata_Tower',
    latitude: 41.0256,
    longitude: 28.9744,
  ),
  Destination(
    id: 'topkapi_palace',
    name: 'Topkapı Palace',
    location: 'Sultanahmet, Istanbul',
    category: 'Historical',
    description:
        'Topkapı Palace was the main residence of the Ottoman sultans for centuries. Today it is a museum with courtyards, pavilions and collections from the Ottoman era.',
    attractions: [
      'Imperial courtyards',
      'Harem section',
      'Imperial Treasury',
      'Bosphorus views',
    ],
    wikiTitle: 'Topkapı_Palace',
    latitude: 41.0115,
    longitude: 28.9834,
  ),
  Destination(
    id: 'trabzon',
    name: 'Trabzon',
    location: 'Black Sea Region',
    category: 'Nature',
    description:
        "Trabzon is a port city on Türkiye's Black Sea coast, surrounded by green mountains. Sights in the region include Sümela Monastery and the mountain lake of Uzungöl.",
    attractions: [
      'Sümela Monastery (nearby)',
      'Uzungöl (nearby)',
      'Black Sea coast',
    ],
    wikiTitle: 'Trabzon',
    latitude: 41.0027,
    longitude: 39.7168,
  ),
  Destination(
    id: 'uzungol',
    name: 'Uzungöl',
    location: 'Trabzon, Black Sea Region',
    category: 'Nature',
    description:
        'Uzungöl is a mountain lake and village in Trabzon Province, surrounded by forested hills.',
    attractions: ['Lake views', 'Forest walks', 'Mountain scenery'],
    wikiTitle: 'Uzungöl',
    latitude: 40.6191,
    longitude: 40.2929,
  ),
  Destination(
    id: 'bursa',
    name: 'Bursa',
    location: 'Marmara Region',
    category: 'Historical',
    description:
        'Bursa was an early capital of the Ottoman state and is known for its historic mosques and tombs. Uludağ mountain rises above the city.',
    attractions: ['Grand Mosque (Ulu Cami)', 'Green Mosque', 'Uludağ mountain'],
    wikiTitle: 'Bursa',
    latitude: 40.1826,
    longitude: 29.0665,
  ),
  Destination(
    id: 'izmir',
    name: 'İzmir',
    location: 'Aegean Coast',
    category: 'Cities',
    description:
        "İzmir is a large city on Türkiye's Aegean coast, known for its seafront promenade, historic bazaar district and relaxed atmosphere.",
    attractions: ['Kordon waterfront', 'Kemeraltı Bazaar', 'Konak Clock Tower'],
    wikiTitle: 'Izmir',
    latitude: 38.4237,
    longitude: 27.1428,
  ),
  Destination(
    id: 'fethiye',
    name: 'Fethiye',
    location: 'Turquoise Coast',
    category: 'Beaches',
    description:
        'Fethiye is a coastal town on the Turquoise Coast, close to bays, islands and ancient Lycian rock tombs.',
    attractions: ['Lycian rock tombs', 'Boat trips', 'Ölüdeniz nearby'],
    wikiTitle: 'Fethiye',
    latitude: 36.6217,
    longitude: 29.1164,
  ),
  Destination(
    id: 'oludeniz',
    name: 'Ölüdeniz',
    location: 'Fethiye, Turquoise Coast',
    category: 'Beaches',
    description:
        'Ölüdeniz is a beach and lagoon near Fethiye, known for its calm turquoise water and for paragliding from Babadağ mountain.',
    attractions: ['Blue Lagoon', 'Paragliding', 'Beach'],
    wikiTitle: 'Ölüdeniz',
    latitude: 36.5497,
    longitude: 29.1167,
  ),
  Destination(
    id: 'bodrum',
    name: 'Bodrum',
    location: 'Aegean Coast',
    category: 'Beaches',
    description:
        'Bodrum is a popular seaside town on the Aegean coast. Its harbour is overlooked by Bodrum Castle, and the area has beaches, bays and a lively marina.',
    attractions: ['Bodrum Castle', 'Marina', 'Beaches and bays'],
    wikiTitle: 'Bodrum',
    latitude: 37.0344,
    longitude: 27.4305,
  ),
];

import '../models/heritage_site.dart';

/// All heritage sites in the app.
///
/// To add a site: add one [HeritageSite] below and put its picture in
/// `assets/images/`. No screen needs to change.
const List<HeritageSite> heritageSites = [
  HeritageSite(
    id: 'hundred-islands',
    name: 'Hundred Islands National Park',
    location: 'Alaminos City, Pangasinan',
    category: SiteCategory.natural,
    summary:
        'Over a hundred limestone islets in the Lingayen Gulf, made for island hopping and snorkeling.',
    description:
        'The Hundred Islands are a group of small limestone islands off the coast of Alaminos City, '
        'protected as a national park since 1940. Visitors hire boats from Lucap Wharf to hop between '
        'the islands, swim at sandy coves, explore caves and climb viewpoints overlooking the gulf.',
    image: 'assets/images/hundred-islands.png',
    highlights: [
      'Island hopping from Lucap Wharf',
      "Governor's Island viewpoint",
      'Snorkeling and cave exploring',
    ],
    bestTime: 'November to May (dry season)',
    contact: 'Alaminos City Tourism Office at Lucap Wharf',
  ),
  HeritageSite(
    id: 'cape-bolinao-lighthouse',
    name: 'Cape Bolinao Lighthouse',
    location: 'Bolinao, Pangasinan',
    category: SiteCategory.historical,
    summary:
        'An American-era lighthouse on a hilltop above the West Philippine Sea, first lit in 1905.',
    description:
        'Standing on a hill at the western tip of Pangasinan, the Cape Bolinao Lighthouse has guided '
        'ships along the coast for more than a century. It is one of the tallest lighthouses in the '
        'Philippines, and its grounds give wide views of the sea and the Bolinao coastline.',
    image: 'assets/images/bolinao-lighthouse.png',
    highlights: [
      'Century-old lighthouse tower',
      'Panoramic sea views',
      'Sunset photography spot',
    ],
    bestTime: 'Late afternoon for the sunset',
    contact: 'Bolinao Municipal Tourism Office',
  ),
  HeritageSite(
    id: 'balungao-hot-spring',
    name: 'Balungao Hot Spring',
    location: 'Balungao, Pangasinan',
    category: SiteCategory.recreational,
    summary:
        'Natural hot spring pools at the foot of Mount Balungao, popular with families.',
    description:
        'The Balungao Hot Spring Resort is fed by natural hot springs at the base of Mount Balungao in '
        'eastern Pangasinan. Its pools range from warm to hot, and the resort also has picnic cottages '
        'and adventure activities, making it a favorite weekend stop for families.',
    image: 'assets/images/balungao-hot-spring.png',
    highlights: [
      'Natural hot and warm pools',
      'View of Mount Balungao',
      'Family picnic cottages',
    ],
    bestTime: 'Year-round; cool mornings are best',
    contact: 'Balungao Hot Spring Resort front desk',
  ),
  HeritageSite(
    id: 'manaoag-basilica',
    name: 'Minor Basilica of Our Lady of Manaoag',
    location: 'Manaoag, Pangasinan',
    category: SiteCategory.religious,
    summary:
        'One of the most visited pilgrimage churches in the Philippines, home of Our Lady of the Rosary.',
    description:
        'The Minor Basilica of Our Lady of the Rosary of Manaoag draws pilgrims from across the country '
        'throughout the year. Visitors come to pray before the centuries-old image of the Virgin, '
        'light candles, and visit the church museum and gardens.',
    image: 'assets/images/manaoag-basilica.png',
    highlights: [
      'Image of Our Lady of the Rosary',
      'Candle gallery',
      'Church museum',
    ],
    bestTime: 'Weekdays, to avoid weekend crowds',
    contact: 'Basilica parish office',
  ),
  HeritageSite(
    id: 'provincial-capitol',
    name: 'Pangasinan Provincial Capitol',
    location: 'Lingayen, Pangasinan',
    category: SiteCategory.historical,
    summary:
        'A grand neoclassical capitol facing Lingayen Gulf, beautifully lit at night.',
    description:
        'The Pangasinan Provincial Capitol in Lingayen is an American-era neoclassical building that was '
        'rebuilt after the Second World War. Its wide lawns and the nearby Lingayen Beach make the '
        'capitol complex a gathering place for festivals and evening walks.',
    image: 'assets/images/provincial-capitol.png',
    highlights: [
      'Neoclassical architecture',
      'Capitol grounds and park',
      'Short walk to Lingayen Beach',
    ],
    bestTime: 'Early evening, when the building is lit',
    contact: 'Pangasinan Provincial Tourism Office, Lingayen',
  ),
  HeritageSite(
    id: 'bolinao-falls',
    name: 'Bolinao Falls',
    location: 'Bolinao, Pangasinan',
    category: SiteCategory.natural,
    summary:
        'Turquoise pools and cascading falls hidden in the countryside, ideal for a cool swim.',
    description:
        'Bolinao Falls is a series of waterfalls that drop into clear turquoise pools surrounded by '
        'forest. Visitors swim, jump from the rocks into the deep basin and relax in the shade.',
    image: 'assets/images/bolinao-falls.png',
    highlights: [
      'Turquoise swimming pools',
      'Rock jumping',
      'Shaded picnic areas',
    ],
    bestTime: 'Dry season, when the water is clearest',
    contact: 'Bolinao Municipal Tourism Office',
  ),
  HeritageSite(
    id: 'patar-beach',
    name: 'Patar Beach',
    location: 'Bolinao, Pangasinan',
    category: SiteCategory.natural,
    summary:
        'A long stretch of fine cream-white sand with calm water and quiet sunsets.',
    description:
        'Patar Beach is one of the longest white-sand beaches in Pangasinan. Its gentle waves and '
        'laid-back resorts make it a calm alternative to busier beaches, and it pairs well with a '
        'visit to the nearby lighthouse.',
    image: 'assets/images/patar-beach.png',
    highlights: [
      'Fine white sand',
      'Calm swimming water',
      'Near Cape Bolinao Lighthouse',
    ],
    bestTime: 'March to May',
  ),
  HeritageSite(
    id: 'enchanted-cave',
    name: 'Enchanted Cave',
    location: 'Bolinao, Pangasinan',
    category: SiteCategory.natural,
    summary:
        'A limestone cave with a crystal-clear underground spring pool you can swim in.',
    description:
        'The Enchanted Cave in Bolinao hides a natural pool of clear spring water beneath limestone '
        'formations. Steps lead down into the cave, where soft lighting shows off the rock walls and '
        'the bright blue water.',
    image: 'assets/images/enchanted-cave.png',
    highlights: [
      'Underground spring pool',
      'Limestone formations',
      'Easy-access stairway',
    ],
    bestTime: 'Year-round',
    contact: 'Enchanted Cave resort entrance',
  ),
  HeritageSite(
    id: 'bolinao-church',
    name: 'St. James the Great Parish Church',
    location: 'Bolinao, Pangasinan',
    category: SiteCategory.religious,
    summary:
        'A Spanish-era stone church, one of the oldest places of worship in Pangasinan.',
    description:
        'The St. James the Great Parish Church in the town center of Bolinao dates back to the '
        'Spanish colonial period. Its thick stone walls and weathered facade make it a quiet stop '
        'for visitors interested in the history of the western coast.',
    image: 'assets/images/bolinao-church.png',
    highlights: [
      'Spanish-era stone facade',
      'Historic town plaza',
      'Combine with a Bolinao day trip',
    ],
    bestTime: 'Morning, outside mass schedules',
    contact: 'Bolinao parish office',
  ),
  HeritageSite(
    id: 'tondaligan-beach',
    name: 'Tondaligan Beach Park',
    location: 'Dagupan City, Pangasinan',
    category: SiteCategory.recreational,
    summary:
        "Dagupan City's public beach park on the Lingayen Gulf, a favorite for sunset strolls.",
    description:
        'Tondaligan Beach Park is the main public beach of Dagupan City. Families gather along its '
        'shore for picnics, swimming and sunsets over the Lingayen Gulf, and it is close to the '
        "city's famous bangus (milkfish) restaurants.",
    image: 'assets/images/tondaligan-beach.png',
    highlights: [
      'Sunset over the Lingayen Gulf',
      'Picnic huts and open shore',
      'Near Dagupan bangus restaurants',
    ],
    bestTime: 'Late afternoon',
    contact: 'Dagupan City Tourism Office',
  ),
];

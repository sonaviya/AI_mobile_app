import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/quebec_information/culture/tradition/tradition.dart';

final quebecTraditionListProvider = Provider<List<Tradition>>(
  (ref) {
    return [
      const Tradition(
        title: 'The Saint John Baptiste day',
        description: '''
Saint-Jean-Baptiste Day is a profound celebration of Quebec's identity and Francophone pride, marked by parades, fireworks, and community gatherings. Held annually on June 24th, this day symbolizes the unity and resilience of Quebec’s people, offering a vivid expression of cultural heritage.

As Quebec’s national holiday, the day brings communities together in vibrant celebrations that highlight the province’s rich traditions. From grand parades to lively concerts, the festivities immerse participants in the dynamic spirit of Quebec, fostering a deep sense of belonging and pride.

The diverse events across Quebec reflect the region’s unique cultural fabric, with each community adding its own flavor to the celebrations. Whether in urban centers or rural areas, Saint-Jean-Baptiste Day is a powerful reminder of Quebec’s enduring cultural legacy.

Beyond the festivities, this day serves as a moment of reflection on Quebec's past and future. It is a day to celebrate the province's achievements and to envision the continued growth and vitality of Quebec’s Francophone community.
''',
        imagePaths: [
          'https://media.timeout.com/images/105460669/image.jpg',
          'https://upload.wikimedia.org/wikipedia/commons/a/a5/F%C3%AAte_nationale_du_Quebec.jpg',
          'https://i2.wp.com/thelasource.com/en/files/2012/06/E_P3_JeanBaptiste_1.jpg?resize=538%2C393',
          'https://www.mtlblog.com/media-library/image.jpg?id=26891603&width=1245&height=700&coordinates=40%2C0%2C40%2C0',
        ],
      ),

      /// [The Quebec winter carnival]
      const Tradition(
        title: 'The Quebec winter carnival',
        description: '''
The Quebec Winter Carnival is a dazzling showcase of winter’s beauty and Quebec's cultural vibrancy. Celebrated annually in January and February, it is one of the largest and oldest winter carnivals in the world, drawing visitors from far and wide to experience its magic.

The festival is famous for its ice sculptures, which transform the city into a glittering wonderland, and its nighttime parades, where lights and music create an enchanting atmosphere. The Bonhomme Carnaval, the festival's beloved mascot, embodies the joyous spirit of the event, bringing smiles to all.

Participants are immersed in a world of snow and ice, with activities ranging from ice canoe races to snow baths. The carnival fosters a deep appreciation for Quebec’s winter traditions, offering both locals and visitors a chance to embrace the cold with warmth and joy.

The diverse events and activities throughout the carnival reflect Quebec’s unique winter culture, where resilience and creativity come together. The carnival is a testament to Quebec’s ability to turn winter’s challenges into opportunities for celebration and community.
''',
        imagePaths: [
          'https://www.quebec-cite.com/sites/otq/files/styles/gallery_desktop_retina/public/blog/francisgagnon_170131_0031_cor.webp?itok=nsUhfOxk',
          'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcQBgu9KuqCZekDD8Gf7_uOU05YdWowSQzB150Rufwpx30ghSiFE',
          'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcSZTtLahggDiIagerNxiWvxxOoxH83CfPHbs9XJfBwQgmUpqHOw',
          'https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcS3BA3VjzRS3S1SgM_7LnZ3rbRfHhkLxma4q0wQKuYMSYYKQuU_'
        ],
      ),

      /// [The Quebec Sugar shacks]
      const Tradition(
        title: 'The Quebec Sugar shacks',
        description: '''
Sugar shacks, or "cabanes à sucre," are a cherished Quebecois tradition that celebrates the arrival of spring. Families and friends gather to enjoy hearty meals centered around maple syrup, a symbol of Quebec’s natural bounty and cultural heritage.

At sugar shacks, the air is filled with the sweet scent of boiling sap, as maple syrup is produced right on site. Traditional dishes like baked beans, oreilles de crisse, and pancakes are generously drizzled with fresh maple syrup, creating a feast that delights the senses.

These gatherings are more than just meals; they are a celebration of Quebec’s rural traditions and the deep connection between people and the land. The communal nature of sugar shacks fosters a sense of togetherness, as participants share stories and laughter over delicious food.

The tradition of visiting sugar shacks is passed down through generations, ensuring that each spring, Quebecers can reconnect with their cultural roots. It is a time to honor the hard work of those who produce maple syrup and to celebrate the sweetness of life in Quebec.

''',
        imagePaths: [
          'https://media-proc.singtao.ca/photo.php?s=https://media.singtao.ca/wp-content/uploads/dushi_toronto/2019/03/2019-03-08_124553.png&f=webp&w=696&q=75&v=1',
          'https://prod-static.curiocity.com/uploads/2024/03/shutterstock_187656203-1-1265x600.jpg',
          'https://montreall.com/wp-content/uploads/2014/03/Cabane-a-Sucre-Au-Pied-De-Cochon-4.jpg',
          'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTtUmLgTQZF-o0_MMz7N_vW3rNUnf2h4LWH5AUPlLQsfptng6Xu'
        ],
      ),

      /// [The Quebec Maple taffy on snow]
      const Tradition(
        title: 'The Quebec Maple taffy on snow',
        description: '''
Maple taffy on snow, known as "tire d’érable," is a beloved springtime tradition in Quebec. During the sugaring season, hot maple syrup is poured onto fresh snow, creating a sweet, sticky treat that captures the essence of Quebec’s maple heritage.

This simple yet delightful experience brings together people of all ages, as they gather at sugar shacks or outdoor festivals to enjoy this unique confection. The process of making maple taffy is a ritual in itself, as participants carefully roll the cooling syrup onto sticks, savoring the taste of pure maple goodness.

Maple taffy on snow is more than just a treat; it is a celebration of the changing seasons and the renewal of life. The tradition is deeply rooted in Quebec’s history, reflecting the importance of maple syrup in the province’s culture and economy.

Each bite of maple taffy is a reminder of Quebec’s rich natural resources and the skills passed down through generations. It is a sweet way to welcome the arrival of spring and to enjoy the simple pleasures of life in Quebec.
''',
        imagePaths: [
          'https://www.raisingedmonton.com/wp-content/uploads/2019/03/26233235_1133991143407907_2407853131419615111_o.jpg',
          'https://www.havocinthekitchen.com/wp-content/uploads/2022/01/Canadian-Maple-Taffy-8-640x847.jpg',
          'https://cdn.apartmenttherapy.info/image/upload/f_auto,q_auto:eco,c_fit,w_730,h_525/k%2Farchive%2F0369a21e467067aa14f0f66affec602dd5e6480a',
          'https://content.instructables.com/FB1/92H0/I6C2KDH6/FB192H0I6C2KDH6.png?auto=webp&frame=1&width=913&fit=bounds&md=MjAxNS0wMi0xOSAxMTozMTozNS4w',
        ],
      ),

      const Tradition(
        title: 'The New France Festival',
        description: '''
The New France Festival, held every August in Quebec City, is a vibrant celebration of Quebec's French colonial past. Participants don period costumes and immerse themselves in historical reenactments, parades, and activities that transport them back to the 17th century.

The festival is a dynamic expression of Quebec’s rich history, offering a unique opportunity to explore the daily lives of the early settlers. From cooking demonstrations to traditional crafts, the event fosters a deep appreciation for the skills and resilience of those who built New France.

Throughout the festival, the streets of Quebec City come alive with music, dance, and the sounds of a bygone era. The authenticity of the reenactments and the attention to historical detail create an immersive experience that captivates both locals and visitors alike.

The New France Festival is not just a look back at history; it is a celebration of the enduring influence of French culture in Quebec. The event highlights the connections between past and present, showcasing the cultural legacy that continues to shape Quebec’s identity.
''',
        imagePaths: [
          'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c6/CompagnieFrancheMarine_Qc-3.jpg/1280px-CompagnieFrancheMarine_Qc-3.jpg',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNvICnZCnTqOvDxuekzXUjhd7hSb_TA_MqaTryxuMpjznIRhi0i9obJXcZGRFnyLuk2k4&usqp=CAU',
          'https://todaysparent.mblycdn.com/tp/resized/2019/06/767x431/summer-festivals-worth-checking-out-across-canada-New-France-Festival-Simon-Armstrong-1280x960.jpg',
          'https://www.travelwithachallenge.com/wp-content/uploads/2017/05/New-France-Festival-Costumes.jpg'
        ],
      ),
      const Tradition(
        title: 'The Quebec Ice fishing',
        description: '''
Ice fishing is a cherished winter tradition in Quebec, where families and friends gather on frozen lakes to fish through holes drilled in the ice. This activity combines the tranquility of nature with the excitement of the catch, offering a unique way to enjoy the winter landscape.

Participants set up small huts or shelters on the ice, creating cozy spaces where they can relax and socialize while waiting for a bite. The warmth of a hot drink and the camaraderie of those around you make ice fishing a beloved pastime during the coldest months.

Ice fishing is more than just a sport; it is a cultural tradition that reflects Quebec’s deep connection to the land and its natural resources. The activity is often accompanied by hearty meals cooked on site, turning a day of fishing into a festive gathering.

The tradition of ice fishing is passed down through generations, ensuring that each winter, Quebecers can experience the joys of this simple, yet rewarding activity. It is a way to embrace the season, build lasting memories, and connect with the natural beauty of Quebec’s winter landscapes.
''',
        imagePaths: [
          'https://familyactivities.ca/images/listing/1784/2507dc99bb86c977752620dcc54b24bd-peche-blanche-du-fjord-client-satisfait-de-sa-morue.jpg',
          'https://media-cdn.tripadvisor.com/media/photo-s/09/97/aa/f3/alaska-northern-lights.jpg',
          'https://www.quebecgetaways.com/images/photos/photos_320_240/les_petits_poissons_des_chenaux_1_h.jpg',
          'https://ftw.usatoday.com/wp-content/uploads/sites/90/2024/01/halibut-1.jpeg?w=1000&h=600&crop=1',
        ],
      ),
      const Tradition(
        title: 'The Quebec Christmas Eve',
        description: '''
Christmas Eve, or "Réveillon," is a deeply rooted tradition in Quebec, where families come together for a festive meal after midnight mass. The evening is filled with warmth, laughter, and the comforting aromas of traditional dishes like tourtière, turkey, and Yule log cake.

The Réveillon is more than just a meal; it is a celebration of togetherness and the bonds that unite families. The table is set with care, and the meal is often accompanied by the exchange of small gifts and stories, creating a sense of continuity and tradition.

As the evening progresses, the joy and love shared around the table are palpable, reflecting the importance of family in Quebec’s culture. The tradition of Réveillon is passed down from generation to generation, ensuring that the spirit of Christmas Eve remains strong in Quebec homes.

Beyond the feast, Christmas Eve is a time for reflection and gratitude, as families give thanks for the year that has passed and look forward to the year to come. It is a night that embodies the true meaning of the holiday season in Quebec.
''',
        imagePaths: [
          'https://static.toiimg.com/thumb/imgsize-173824,msid-88469271,width-600,height-335,resizemode-75/88469271.jpg',
          'https://e0.pxfuel.com/wallpapers/520/557/desktop-wallpaper-quebec-city-s-german-christmas-market-deutscher-thumbnail.jpg',
          'https://www.traveloffpath.com/wp-content/uploads/2020/12/snowy-christmas-scene-in-old-Quebec.jpg.webp',
          'https://localfoodtours.com/quebec/wp-content/uploads/sites/3/2023/10/quebec-city-christmas-marche-de-noel.jpg'
        ],
      ),
      const Tradition(
        title: 'The Quebec New Years Day',
        description: '''
New Year’s Day in Quebec is a time for family, reflection, and the sharing of traditional dishes like tourtière. The day begins with hearty meals, where families gather to celebrate the start of a new year and to exchange wishes for happiness and health.

The tradition of visiting family members on January 1st is deeply rooted in Quebec’s culture. It is a day to reconnect with loved ones, to share in the joy of the season, and to strengthen the bonds that hold families together.

New Year’s Day is more than just a holiday; it is a celebration of resilience and renewal. The day’s customs, from the special meals to the family visits, reflect the values of community and togetherness that are central to Quebec’s way of life.

As the new year begins, the hopes and dreams of Quebecers are carried forward with optimism and determination. The traditions of New Year’s Day serve as a reminder of the importance of family, community, and the enduring spirit of Quebec’s people.
''',
        imagePaths: [
          'https://dpdajlq3ew794.cloudfront.net/20191218085509/47585236_319788312210536_8080223642338619486_n.jpg?format=auto&width=1080',
          'https://news3lv.com/resources/media2/original/full/1600/center/80/b8c6f13e-38a9-4b79-abda-21cef80707f4-201802820026.JPG',
          'https://www.quebec-cite.com/sites/otq/files/styles/slider_map/public/media/image/toboggan_grande_allee.webp?itok=I8SR0Q-o',
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4H07bGeRvwCCTh0qV7l_UU2ql2gKZyXyhtnGX_KOQYF8V1Ah6'
        ],
      )
    ];
  },
);

import '../../models/historical_figures/historical_figures_model.dart';
import '../../models/onborading/on_boarding.dart';
import '../assets_names/images_names.dart';

class AppLists {
  static List<HistoricalFigure> historicalFigures = [
    HistoricalFigure(
        name: 'Samuel de Champlain',
        born: 'C. 1567, Brouage, France',
        died: 'December 25, 1635, Quebec City, New France',
        imageUrl: Images.samuelImage,
        description:
            """Samuel de Champlain was a pivotal figure in French exploration and colonization of North America. Renowned as the "Father of New France," he established Quebec City in 1608, laying the foundation for enduring French presence in the region.
    
Champlain's exploration extended beyond Quebec, encompassing the St. Lawrence River, the Great Lakes, and the Hudson River Valley. His detailed maps and accounts of the region were invaluable resources for future explorers and settlers.
    
Beyond exploration, Champlain played a crucial role in diplomacy, forging alliances with Indigenous nations. His efforts to understand and respect their cultures were essential for the survival and growth of the French colony."""),
    HistoricalFigure(
        name: 'Jacques Cartier',
        born: '1491, Saint Malo, France',
        died: 'September 01, 1557, Saint Malo, France',
        imageUrl: Images.jacquesImage,
        description:
            """Jacques Cartier was a pivotal figure in French exploration and colonization of North America. Renowned as the "Father of New France," he established Quebec City in 1608, laying the foundation for enduring French presence in the region.
    
Champlain's exploration extended beyond Quebec, encompassing the St. Lawrence River, the Great Lakes, and the Hudson River Valley. His detailed maps and accounts of the region were invaluable resources for future explorers and settlers.
    
Beyond exploration, Champlain played a crucial role in diplomacy, forging alliances with Indigenous nations. His efforts to understand and respect their cultures were essential for the survival and growth of the French colony."""),
  ];

  static List<Map<String, String>> events = [
    {
      'title': 'The October crisis (1970)',
      'description':
          "The October Crisis is one of the most dramatic events in modern Quebec history. In October 1970, the Front de libération du Québec (FLQ), a radical separatist group, kidnapped British diplomat James Cross and Quebec Minister Pierre Laporte. The crisis reached its peak when the federal government, led by Pierre Elliott Trudeau, invoked the War Measures Act, suspending civil rights and deploying the army in the streets of Montreal. The crisis ended with the release of James Cross and the death of Pierre Laporte, marking a turning point in the Quebec separatist movement, which subsequently abandoned violence for legitimate political avenues."
    },
    {
      'title': 'The Meech Lake Accord (1987-1990)',
      'description':
          "The Meech Lake Accord was an attempt at constitutional reform aimed at securing Quebec's endorsement of the 1982 Canadian Constitution, which it had refused to sign. The accord, negotiated by Prime Minister Brian Mulroney, sought to recognize Quebec as a 'distinct society.' However, it failed in 1990 after two provinces, Manitoba and Newfoundland, refused to ratify it. This failure was seen as a rejection of the recognition of Quebec within the Canadian federation, reigniting the sovereignty movement and leading directly to the 1995 referendum."
    },
    {
      'title': 'The night of the long knives (1981)',
      'description':
          "The Night of the Long Knives refers to a series of secret constitutional negotiations that took place in November 1981 without Quebec's participation. During this night, the federal government and the nine other Canadian provinces reached an agreement to repatriate the Canadian Constitution from London and include a Charter of Rights and Freedoms. Quebec, led by Premier René Lévesque, was excluded from the final discussions and refused to sign the agreement. This event is considered a betrayal by many Quebecers and exacerbated tensions between Quebec and the rest of Canada."
    },
    {
      'title': 'The francophonie summit in Quebec city (1987)',
      'description':
          "In 1987, Quebec City hosted the Francophonie Summit, bringing together heads of state and government from French-speaking countries. This event was a key moment for Quebec on the international stage, affirming its leadership role in the Francophone world. The summit allowed Quebec to strengthen its cultural and economic ties with other Francophone countries while asserting its distinct identity within Canada. It was also an opportunity for Quebec to promote the French language and engage in discussions on global issues affecting Francophone countries."
    },
    {
      'title': 'The 1995 referendum',
      'description':
          'The 1995 Referendum was the second referendum on Quebec sovereignty. The question asked Quebecers whether they wanted Quebec to become a sovereign country while maintaining an economic association with Canada. The "Yes" side received 49.42% of the vote, while the "No" side won with 50.58%, an extremely narrow margin. This result led to a period of deep reflection in Quebec and Canada on the future of federal-provincial relations. Although the referendum did not result in sovereignty, it profoundly influenced Quebec and Canadian politics for years to come.'
    },
    {
      'title': "The women's march against poverty (1995)",
      'description':
          "In 1995, hundreds of Quebec women participated in a historic march against poverty, organized by the Fédération des femmes du Québec. This march, also known as the 'Bread and Roses March,' crossed several regions of Quebec and drew attention to the difficult socio-economic conditions faced by women, particularly those living in poverty. The march culminated in a series of demands addressed to the provincial and federal governments to improve the living conditions of women. This event was a significant moment in the struggle for women's rights and led to several important social reforms in Quebec."
    },
    {
      'title': 'The defeat of the Quebec nordiques (1995)',
      'description':
          "Although this event may seem less significant politically, the defeat and relocation of the Quebec Nordiques in 1995 had a profound impact on the cultural identity and morale of Quebec City. The Nordiques were more than just a hockey team; they represented an essential part of Quebec pride and identity. Their move to Denver, where they became the Colorado Avalanche, left a void in the hearts of Quebec sports fans and was seen as a loss of stature for Quebec City on the national stage."
    },
    {
      'title': 'The truth and reconciliation commission (2008-2015)',
      'description':
          "While the Truth and Reconciliation Commission was a national process, it had significant repercussions in Quebec. The commission was established to investigate the abuses suffered by Indigenous children in residential schools across Canada, including in Quebec. The commission's final report revealed the extent of the abuse and trauma experienced by Indigenous communities and made recommendations for reconciliation. In Quebec, this event led to increased awareness of historical injustices committed against Indigenous peoples and efforts to improve relations between Quebecers and Indigenous communities."
    },
  ];

  static List<Map<String, String>> historyData = [
    {
      'title': 'Quebec History',
      'description':
          "Quebec history is rich and complex, marked by a series of events and transformations that have shaped this French-speaking province within a predominantly English-speaking Canada. From the first permanent European settlement in North America to its current role as a bastion of French culture and language in America, Quebec has a unique history that is deeply rooted in its identity."
    },
    {
      'title': 'The First Nations',
      'description':
          "Before the arrival of Europeans, the territory that is now Quebec was inhabited by various aboriginal peoples, including the Iroquoians, Algonquians and Inuit. These peoples lived by hunting, fishing and farming, and had developed complex cultures and societies."
    },
    {
      'title': 'New France (1534-1763)',
      'description':
          "Quebec's colonial history begins with the arrival of Jacques Cartier in 1534, who claimed the territory for France. In 1608, Samuel de Champlain founded the city of Quebec, which became the center of New France. The colony developed slowly, with an economy based on the fur trade and agriculture. The seigneurial system was established to encourage settlement, and society was structured around the Catholic religion, the French language, and a social hierarchy imported from France."
    },
    {
      'title': 'The British conquest and the royal proclamation (1763)',
      'description':
          "After the Seven Years' War, France ceded New France to Great Britain through the Treaty of Paris. This change of sovereignty marked the beginning of British influence over Quebec. The Royal Proclamation of 1763 established the Province of Quebec and attempted to assimilate the French Canadians by encouraging British immigration and imposing British laws and institutions. However, this policy met with resistance from the Canadians, who remained predominantly French-speaking and Catholic."
    },
    {
      'title': 'The Quebec act (1774)',
      'description':
          "To ease tensions and ensure the loyalty of the French Canadians, the British government passed the Quebec Act in 1774. This act expanded the boundaries of the Province of Quebec, recognized French civil law, and granted religious freedom to Catholics. This allowed the Canadians to retain their language, religion, and customs, which would contribute to shaping Quebec's identity."
    },
    {
      'title': 'The Rebellion of 1837-1838',
      'description':
          "In the early 19th century, political and social tensions increased in Lower Canada (present-day Quebec) as French Canadians demanded more political power in the face of a dominant British elite. These tensions culminated in the Rebellion of 1837-1838, an uprising against the colonial government. Although the rebellion was suppressed, it left a lasting mark on Quebec's national consciousness."
    },
    {
      'title': 'Canadian confederation (1867)',
      'description':
          "In 1867, Quebec became one of the four founding provinces of Canada with the adoption of the British North America Act. Confederation was a compromise that allowed Quebec to retain its legal system, language, and religion while integrating into a new federation dominated by English speakers. This linguistic and cultural duality became a permanent feature of Canada."
    },
    {
      'title': 'The 20th century - Modernization and the quiet revolution',
      'description':
          "The 20th century saw the transformation of Quebec from a rural and conservative society to a modern and urban one. The Quiet Revolution of the 1960s marked a major turning point, with the secularization of society, the nationalization of key industries such as hydroelectricity, and the assertion of a distinct Quebec identity. The separatist movement gained strength, culminating in the referendums on sovereignty in 1980 and 1995, both of which were narrowly defeated."
    },
  ];

  static List<OnboardingData> onboardingPages = [
    OnboardingData(
      image: Images.onBoard1Img, // Replace with your actual image path
      title: "Welcome to your new adventure in Quebec!",
      description: "Everything you need to get started is right here.",
    ),
    OnboardingData(
      image: Images.onBoard2Img, // Replace with your actual image path
      title: "Your personal guide to successful integration",
      description: "Access key resources for a smooth transition.",
    ),
    OnboardingData(
      image: Images.onBoard3Img, // Replace with your actual image path
      title: "Join the community",
      description: "Connect with other newcomers and local residents.",
    ),
  ];


  final List<Map<String, String>> growingSectorList = [
    {
      'title': 'Technology',
      'imagePath': Images.technologyImg,
    },
    {
      'title': 'Healthcare',
      'imagePath': Images.healthCare,
    },
    {
      'title': 'Education',
      'imagePath': Images.education,
    },
    {
      'title': 'Agriculture',
      'imagePath': Images.agriculture,
    },
    {
      'title': 'Professional Services',
      'imagePath': Images.professionalService,
    },
    {
      'title': 'Creative Industries',
      'imagePath': Images.creative_industry,
    },
    {
      'title': 'Renewable Energy',
      'imagePath': Images.renewable_energy,
    },
    {
      'title': 'Construction',
      'imagePath': Images.construction,
    },
    {
      'title': 'Real Estate',
      'imagePath': Images.real_estate,
    },
    {
      'title': 'Tourism',
      'imagePath': Images.tourism,
    },
    {
      'title': 'Food & Beverage',
      'imagePath': Images.food_and_beverages,
    },
  ];
  final List<Map<String, String>> inDemandProfessions = [
    {
      'title': 'Software Developers',
      'imagePath': Images.software_developers,
    },
    {
      'title': 'Healthcare Professionals',
      'imagePath': Images.health_care_professionals,
    },
    {
      'title': 'Engineers',
      'imagePath': Images.engineers,
    },
    {
      'title': 'Teachers',
      'imagePath': Images.teachers,
    },
    {
      'title': 'Financial Analysts',
      'imagePath': Images.financial_analytics,
    },
    {
      'title': 'Marketing & Sales',
      'imagePath': Images.sales_and_marketing,
    },
    {
      'title': 'Traders people',
      'imagePath': Images.trader_people,
    },
    {
      'title': 'Digital Marketers',
      'imagePath': Images.digital_marketer,
    },
  ];
  static  List<Map<String, dynamic>> employmentStatisticList = [
    {
      'title': 'Education',
      'description': 'out of total populations',
      'prices': '5%',
      'imagePath': Images.unemployment,
      'imageBackground': Images.lightBlueBg,
    },
    {
      'title': 'Average Wages',
      'description': 'per year',
      'prices': '\$68,697',
      'imagePath': Images.average_wages,
      'imageBackground': Images.lightGreenBg,
    },
    {
      'title': 'Average Cost of Housing',
      'description': 'per month',
      'prices': '\$487,000',
      'imagePath': Images.average_cost_of_housing,
      'imageBackground': Images.lightYellowBg,
    },
    {
      'title': 'Average Cost of Living',
      'description': 'per month',
      'prices': '\$2,500',
      'imagePath': Images.average_cost_of_living,
      'imageBackground': Images.lightPinkBg,
    },
  ];
  static List<Map<String, String>> jobSearchAdviceList = [
    {
      'title': 'Crafting a stellar CV',
      'subTitle':
      'A meticulously crafted CV is your passport to securing your desired role',
      'imagePath': Images.crafting_cv,
    },
    {
      'title': 'Mastering the interview process',
      'subTitle':
      'With preparation and the right mindset, you can transform the interview from a nerve-wracking',
      'imagePath': Images.drugInsurancePng,
    },
    {
      'title': 'Understanding the Job Market',
      'subTitle': 'What industries are growing? Which skills are in demand?',
      'imagePath': Images.leverage_professional_relationship,
    },
  ];
  static List<Map<String, dynamic>> integrationResourcesList = [
    {
      'title': 'Acces accueil action',
      'description': 'Community Center Lorem Ipsum',
      'prices': '5%',
      'imagePath': Images.abl,
      'imageBackground':Images.lightBlueBg,
    },
    {
      'title': 'Jaisi Zaroorat, Waisa Stay!',
      'description': 'Forteresse',
      'prices': '\$68,697',
      'imagePath': Images.abl,
      'imageBackground':Images.lightGreenBg,
    },
    {
      'title': 'Acces accueil action',
      'description': 'Community Center Lorem Ipsum',
      'prices': '\$487,000',
      'imagePath': Images.abl,
      'imageBackground':Images.lightYellowBg,
    },
    {
      'title': 'Jaisi Zaroorat, Waisa Stay!',
      'description': 'Forteresse',
      'prices': '\$2,500',
      'imagePath': Images.abl,
      'imageBackground':Images.lightPinkBg,
    },
  ];
  static List<Map<String, String>> reachOutAssistantItems = [
    {
      'imagePath': Images.your_duties, // Replace with actual path
      'title': 'Your duties',
      'description':
      'Your employment agreement lays out your job and duties. You can be asked to do related tasks, but not a different job. If you feel forced to do a different job, call the Tipline.',
    },
    {
      'imagePath': Images.your_pay, // Replace with actual path
      'title': 'Your pay',
      'description':
      'The wages in your employment agreement are what you should be paid. Payments should be regular and not late. If your wages are different, or you were not paid, talk to your employer first as it may be an error. If not fixed, call the Tipline.',
    },
    {
      'imagePath': Images.your_health, // Replace with actual path
      'title': 'Your health',
      'description':
      'Employers must obtain and pay for private health insurance until your free provincial health insurance starts. If you are hired through the Seasonal Agricultural Worker Program (SAWP), your insurance is covered under your SAWP contract. Talk to your employer first, and if you are still unsure you have health insurance, call the Tipline.',
    },
    {
      'imagePath': Images.your_hour_of_work, // Replace with actual path
      'title': 'Your hours of work',
      'description':
      'Your employment agreement may specify your hours of work. You have the right to refuse or accept more hours. Talk to your employer if you are unable to work longer hours. If you feel forced to work additional hours, call the Tipline.',
    },
    {
      'imagePath': Images.your_living_situatio, // Replace with actual path
      'title': 'Your living situation',
      'description':
      'If your employer provides your accommodation, it should not be overcrowded, dirty, or have pests or broken appliances and furniture. Talk to your employer. If the problems are not fixed, call the Tipline.',
    },
    {
      'imagePath': Images.your_workplace,
      'title': 'Your workplace',
      'description':
      'Abuse can be from anyone. Some forms of abuse are name-calling, harmful comments, physical violence, keeping your documents from you, and threatening to deport you. This is unacceptable. Talk to your employer, and if not fixed or if you are unable to talk to the employer, call the Tipline.',
    },
    {
      'imagePath': Images.your_well_beign, // Replace with actual path
      'title': 'Your wellbeing',
      'description':
      'If you don’t feel well, tell your employer. They can help you get medical help. If you need to see a doctor and are not allowed to, or if you are asked to work while sick, call the Tipline.',
    },
    {
      'imagePath': Images.your_physece, // Replace with actual path
      'title': 'Your paycheque',
      'description':
      'Keep your paystubs for your records. The only money your employer can take from your pay is government deductions (like taxes) and what you agreed to in writing. If your employer is deducting money you did not agree to, talk to your employer as it may be an error. If not fixed, call the Tipline.',
    },
  ];
}

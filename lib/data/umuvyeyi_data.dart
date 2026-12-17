class ParentModule {
  final int number;
  final String titleFr;
  final String titleRn;
  final String summaryFr;
  final String summaryRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const ParentModule({
    required this.number,
    required this.titleFr,
    required this.titleRn,
    required this.summaryFr,
    required this.summaryRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class ParentSituation {
  final String scenarioFr;
  final String scenarioRn;
  final List<String> optionsFr;
  final List<String> optionsRn;
  final int bestIndex;
  final String feedbackFr;
  final String feedbackRn;

  const ParentSituation({
    required this.scenarioFr,
    required this.scenarioRn,
    required this.optionsFr,
    required this.optionsRn,
    required this.bestIndex,
    required this.feedbackFr,
    required this.feedbackRn,
  });
}

class ChildNeedTip {
  final String titleFr;
  final String titleRn;
  final List<String> adviceFr;
  final List<String> adviceRn;

  const ChildNeedTip({
    required this.titleFr,
    required this.titleRn,
    required this.adviceFr,
    required this.adviceRn,
  });
}

class ParentCommitment {
  final String id;
  final String textFr;
  final String textRn;

  const ParentCommitment({
    required this.id,
    required this.textFr,
    required this.textRn,
  });
}

const List<ParentModule> parentModules = [
  ParentModule(
    number: 1,
    titleFr: 'Comprendre les besoins de mon enfant',
    titleRn: 'Gutahura ivyo umwana wanje akeneye',
    summaryFr: 'Les besoins physiques, affectifs, sociaux et psychologiques selon l’âge.',
    summaryRn: 'Ivyo umwana akeneye ku mubiri, mu mutima no mu mubano.',
    pointsFr: [
      'Un enfant a besoin d’amour, d’attention, de sécurité et de protection chaque jour.',
      'Les besoins évoluent entre la petite enfance et l’adolescence.',
      'Écouter son enfant l’aide à se sentir respecté et compris.',
    ],
    pointsRn: [
      'Umwana akeneye urukundo, kwitwararikwa, umutekano no gukingirwa iminsi yose.',
      'Ivyo umwana akeneye birahinduka uko akura.',
      'Kumva umwana bituma yumva ko yubashwe kandi atahuwe.',
    ],
  ),
  ParentModule(
    number: 2,
    titleFr: 'Éduquer sans violence',
    titleRn: 'Kurera utarwanije canke udakubita',
    summaryFr: 'Corriger un comportement sans coups, cris ni humiliations.',
    summaryRn: 'Gukosora umwana utamukubise, utamututse kandi utamutetereje.',
    pointsFr: [
      'Les coups et humiliations créent la peur et diminuent la confiance en soi.',
      'Établissez des règles familiales claires et expliquées calmement.',
      'Appliquez des conséquences éducatives justes et non violentes.',
    ],
    pointsRn: [
      'Inkoni n’ibitutsi bitera ubwoba bikagabanya ukwigirira icizere.',
      'Shira ingingo z’umuryango zisobanutse kandi uzisigure utekanye.',
      'Koresha ibihano vyubaka kandi bitarimwo iterabwoba.',
    ],
  ),
  ParentModule(
    number: 3,
    titleFr: 'Développer la confiance de mon enfant',
    titleRn: 'Gukomeza ukwigirira icizere kw’umwana',
    summaryFr: 'Encourager, valoriser les efforts et éviter les comparaisons humiliantes.',
    summaryRn: 'Gushima utwigoro tw’umwana no kwirinda kumugereranya n’abandi nabi.',
    pointsFr: [
      'Reconnaissez ses efforts même lorsque le résultat n’est pas encore parfait.',
      'Évitez de le comparer négativement à ses frères, sœurs ou camarades.',
      'Permettez-lui d’exprimer ses idées dans un climat de respect.',
    ],
    pointsRn: [
      'Shima utwigoro akora n’iyo atarashika ku rugero rwiza cane.',
      'Irinda kumugereranya nabi n’abandi bana.',
      'Muhe akanya ko gushikiriza ivyiyumviro vyiwe mu cubahiro.',
    ],
  ),
  ParentModule(
    number: 4,
    titleFr: 'Apprendre à écouter mon enfant',
    titleRn: 'Kwiga gutega amatwi umwana wanje',
    summaryFr: 'Accueillir les émotions et dialoguer calmement, y compris avec un adolescent.',
    summaryRn: 'Kwakira inyiyumvo z’umwana no kuganira nawe mutekanye.',
    pointsFr: [
      'Écoutez sans interrompre ni vous moquer de ses sentiments.',
      'Trouvez un moment calme pour discuter lorsqu’un enfant a peur.',
      'Résolvez les désaccords par le dialogue plutôt que par l’intimidation.',
    ],
    pointsRn: [
      'Mutegere amatwi utamuciramwo kandi utamutwenga.',
      'Rondera umwanya utekanye wo kuganira igihe afise ubwoba.',
      'Tunga impari biciye mu kiyago aho gukoresha ubwoba.',
    ],
  ),
  ParentModule(
    number: 5,
    titleFr: 'Respecter les différences',
    titleRn: 'Kwubaha ubudasa bw’abandi',
    summaryFr: 'Vivre en paix, accepter les autres croyances et encourager les amitiés respectueuses.',
    summaryRn: 'Kubana mu mahoro no kwemera abafise ukwemera canke imico itandukanye.',
    pointsFr: [
      'Un enfant peut garder les valeurs de sa famille tout en respectant ses camarades différents.',
      'Les amitiés entre enfants de communautés différentes enseignent la solidarité et la paix.',
      'Évitez les préjugés et les paroles de rejet à la maison.',
    ],
    pointsRn: [
      'Umwana arashobora gukomeza indero y’umuryango wiwe yubaha n’abandi badahuje.',
      'Ubugenzi hagati y’abana badahuje bwigisha amahoro n’ugufashanya.',
      'Irinda amajambo yo guheza abandi muhira.',
    ],
  ),
  ParentModule(
    number: 6,
    titleFr: 'Gérer mes émotions comme parent',
    titleRn: 'Gucungera ishavu ryanje nk’umuvyeyi',
    summaryFr: 'Se calmer avant de corriger et ne pas décharger son stress sur les enfants.',
    summaryRn: 'Gutekana imbere yo gukosora umwana no kutamukorera ishavu.',
    pointsFr: [
      'Reconnaissez les signes de colère : cœur qui bat vite, voix qui monte, tension.',
      'Faites une pause et respirez profondément avant de réagir.',
      'N’hésitez pas à demander du soutien lorsque le stress familial est trop lourd.',
    ],
    pointsRn: [
      'Menya ibimenyetso vy’ishavu: ijwi riduga, umutima utera cane.',
      'Banza ufate akaruhuko uhema neza imbere yo kugira ico ukora.',
      'Saba ubufasha igihe ibibazo vy’umuryango bigukomereye.',
    ],
  ),
];

const List<ParentSituation> parentSituations = [
  ParentSituation(
    scenarioFr: 'Votre enfant refuse de faire ses devoirs et vous commencez à vous mettre en colère. Que faites-vous ?',
    scenarioRn: 'Umwana wawe yanse gukora udukorwa tw’ishure kandi utanguye gushavura. Wokora iki?',
    optionsFr: [
      'Le frapper pour qu’il obéisse immédiatement.',
      'L’insulter et lui dire qu’il ne réussira jamais.',
      'Chercher à comprendre pourquoi il refuse, lui expliquer calmement l’importance des devoirs et fixer un moment adapté.',
    ],
    optionsRn: [
      'Kumukubita kugira akwumvire ubwo nyene.',
      'Kumutuka ukamubwira ko atazotera imbere.',
      'Kurondera gutahura igituma yanse, ukamusigura utekanye kandi mugashinga umwanya ubereye.',
    ],
    bestIndex: 2,
    feedbackFr: 'Comprendre la cause du refus et instaurer une routine calme aide l’enfant à apprendre sans peur.',
    feedbackRn: 'Gutahura igituma yanse no gutunganya umwanya mwiza biramufasha kwiga ata bwoba.',
  ),
  ParentSituation(
    scenarioFr: 'Votre enfant souhaite jouer avec un camarade appartenant à une autre croyance. Comment réagissez-vous ?',
    scenarioRn: 'Umwana wawe ashaka gukinana na mugenziwe badasangiye ukwemera. Wovuga iki?',
    optionsFr: [
      'Lui interdire formellement de lui parler.',
      'Lui permettre de développer une amitié respectueuse tout en gardant les valeurs de votre famille.',
      'Le punir pour avoir posé la question.',
    ],
    optionsRn: [
      'Kumubuza burundu kuvugana nawe.',
      'Kumurekurira kugirana ubugenzi bwubaha abandi mubandanya mubungabunga indero y’umuryango.',
      'Kumuhana kuko yabajije.',
    ],
    bestIndex: 1,
    feedbackFr: 'Respecter ses convictions familiales et respecter les autres ne s’opposent pas : cela développe la tolérance et la paix.',
    feedbackRn: 'Kwubaha ukwemera kw’umuryango no kwubaha abandi birajyana kandi bikwigisha amahoro.',
  ),
  ParentSituation(
    scenarioFr: 'Votre enfant vous dit qu’il a peur de vous parler parce que vous le punissez souvent. Que faites-vous ?',
    scenarioRn: 'Umwana wawe akubwiye ko afise ubwoba bwo kukuvugisha kuko umuhana kenshi. Wokora iki?',
    optionsFr: [
      'Lui dire qu’il doit se taire et obéir sans discuter.',
      'L’écouter calmement, reconnaître sa peur, éviter les menaces et rétablir la confiance.',
      'Le punir à nouveau pour insolence.',
    ],
    optionsRn: [
      'Kumubwira ngo ahore yumvire ata mpari.',
      'Kumutega amatwi utekanye, ugasaba imbabazi aho bikenewe, ugakomeza icizere.',
      'Kumuhana kandi.',
    ],
    bestIndex: 1,
    feedbackFr: 'Un enfant qui n’a pas peur de parler à ses parents se confiera plus facilement lorsqu’il a un problème ou un danger.',
    feedbackRn: 'Umwana adafise ubwoba bwo kuvugana n’abavyeyi arashobora kuvuga igihe ari mu kaga.',
  ),
];

const List<ChildNeedTip> childNeedTips = [
  ChildNeedTip(
    titleFr: 'Mon enfant a peur de me parler',
    titleRn: 'Umwana wanje afise ubwoba bwo kumvugisha',
    adviceFr: [
      'Évitez de le menacer ou de crier.',
      'Trouvez un moment calme pour discuter seul avec lui.',
      'Laissez-le parler sans l’interrompre ni vous moquer de ses sentiments.',
      'Si la peur persiste, demandez un accompagnement professionnel.',
    ],
    adviceRn: [
      'Irinda kumutera ubwoba canke gusakuza.',
      'Rondera umwanya utekanye wo kuganira nawe.',
      'Mureke avuge utamuciramwo kandi utamutwenga.',
      'Nimba ubwoba buguma bukomeye, saba impanuro umuhinga.',
    ],
  ),
  ChildNeedTip(
    titleFr: 'Mon enfant est souvent silencieux ou s’isole',
    titleRn: 'Umwana wanje arahoreza kenshi canke agahunga abandi',
    adviceFr: [
      'Passez un petit moment quotidien avec lui sans téléphone ni pression.',
      'Posez des questions douces sur sa journée et ses amis.',
      'Montrez-lui qu’il est aimé quoi qu’il arrive.',
    ],
    adviceRn: [
      'Marana umwanya muto iminsi yose mutagira ikibakurangaza.',
      'Mubaze n’ineza uko umusi wiwe wagenze.',
      'Mwereke ko akunzwe uko ari kose.',
    ],
  ),
  ChildNeedTip(
    titleFr: 'Mon enfant se met facilement en colère',
    titleRn: 'Umwana wanje arashavura vuba cane',
    adviceFr: [
      'Restez vous-même calme pour lui servir d’exemple.',
      'Aidez-le à mettre des mots sur ce qu’il ressent plutôt que de crier.',
      'Faites une courte pause ensemble avant de reprendre la discussion.',
    ],
    adviceRn: [
      'Guma utekanye kugira umubere akarorero keza.',
      'Mufashe kuvuga ico yumva mu mutima aho gusakuza.',
      'Banza mufate akaruhuko imbere yo kubandanya ikiyago.',
    ],
  ),
];

const List<ParentCommitment> weeklyCommitments = [
  ParentCommitment(
    id: 'c1',
    textFr: 'Je m’engage à ne pas frapper mon enfant cette semaine.',
    textRn: 'Niyemeje kutakubita umwana wanje muri iyi ndwi.',
  ),
  ParentCommitment(
    id: 'c2',
    textFr: 'Je m’engage à écouter mon enfant 10 minutes chaque jour sans interrompre.',
    textRn: 'Niyemeje gutega amatwi umwana wanje iminota 10 iminsi yose.',
  ),
  ParentCommitment(
    id: 'c3',
    textFr: 'Je m’engage à reconnaître et féliciter les efforts de mon enfant.',
    textRn: 'Niyemeje gushima utwigoro tw’umwana wanje.',
  ),
  ParentCommitment(
    id: 'c4',
    textFr: 'Je m’engage à respecter les amitiés respectueuses de mon enfant.',
    textRn: 'Niyemeje kwubaha ubugenzi bwiza bw’umwana wanje.',
  ),
  ParentCommitment(
    id: 'c5',
    textFr: 'Je m’engage à partager les responsabilités éducatives en famille.',
    textRn: 'Niyemeje gusangira ibikorwa vyo kurera mu muryango.',
  ),
];

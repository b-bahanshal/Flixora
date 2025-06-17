class MovieModel {
  // معرف الفيلم
  final int id;

  // عنوان الفيلم
  final String title;

  // العنوان الأصلي للفيلم
  final String originalTitle;

  // ملخص أو وصف الفيلم
  final String overview;

  // مسار صورة الملصق (قد يكون فارغًا)
  final String? posterPath;

  // مسار صورة الخلفية (قد يكون فارغًا)
  final String? backdropPath;

  // هل الفيلم موجه للكبار فقط
  final bool adult;

  // قائمة بمعرفات التصنيفات (genres) الخاصة بالفيلم
  final List<int> genreIds;

  // لغة الفيلم الأصلية
  final String originalLanguage;

  // شعبية الفيلم كنسبة أو قيمة عددية
  final double popularity;

  // تاريخ إصدار الفيلم كسلسلة نصية
  final String releaseDate;

  // هل يحتوي الفيلم على فيديو (مثل إعلان أو مقطع)
  final bool video;

  // متوسط تقييم الفيلم (مثل النجوم)
  final double voteAverage;

  // عدد التقييمات التي حصل عليها الفيلم
  final int voteCount;

  // خريطة معرفات التصنيفات إلى أسمائها
  static const Map<int, String> genreMap = {
    // Action - أكشن
    // Films with intense physical activity, fights, chases and explosions
    // أفلام تحتوي على حركة بدنية مكثفة، معارك، مطاردات وانفجارات
    28: 'Action',

    // Adventure - مغامرة
    // Films about exciting journeys, exploration and risky experiences
    // أفلام عن رحلات مثيرة، استكشاف وتجارب محفوفة بالمخاطر
    12: 'Adventure',

    // Animation - رسوم متحركة
    // Films created using frame-by-frame animation techniques
    // أفلام تم إنشاؤها باستخدام تقنيات الرسوم المتحركة إطارًا بإطار
    16: 'Animation',

    // Comedy - كوميديا
    // Films designed to make the audience laugh through humor
    // أفلام مصممة لإضحاك الجمهور من خلال الفكاهة
    35: 'Comedy',

    // Crime - جريمة
    // Films centered around criminal activities and the justice system
    // أفلام تتمحور حول الأنشطة الإجرامية ونظام العدالة
    80: 'Crime',

    // Documentary - وثائقي
    // Non-fictional films documenting reality for education or record
    // أفلام غير خيالية توثق الواقع لأغراض تعليمية أو توثيقية
    99: 'Documentary',

    // Drama - دراما
    // Serious films focusing on realistic characters and emotional themes
    // أفلام جادة تركز على شخصيات واقعية ومواضيع عاطفية
    18: 'Drama',

    // Family - عائلي
    // Films suitable for and often appealing to all age groups
    // أفلام مناسبة وغالبًا ما تكون جذابة لجميع الفئات العمرية
    10751: 'Family',

    // Fantasy - فانتازيا
    // Films with magical or supernatural elements not based in reality
    // أفلام تحتوي على عناصر سحرية أو خارقة للطبيعة غير واقعية
    14: 'Fantasy',

    // History - تاريخي
    // Films that dramatize historical events or figures
    // أفلام تقدم أحداث أو شخصيات تاريخية بشكل درامي
    36: 'History',

    // Horror - رعب
    // Films meant to scare, shock and thrill through fear
    // أفلام تهدف إلى إخافة وإثارة الجمهور من خلال الرعب
    27: 'Horror',

    // Music - موسيقي
    // Films where music plays a central role in the narrative
    // أفلام حيث تلعب الموسيقى دورًا محوريًا في السرد
    10402: 'Music',

    // Mystery - غموض
    // Films centered on solving a puzzle or uncovering secrets
    // أفلام تتمحور حول حل لغز أو كشف الأسرار
    9648: 'Mystery',

    // Romance - رومانسي
    // Films focusing on love and romantic relationships
    // أفلام تركز على الحب والعلاقات الرومانسية
    10749: 'Romance',

    // Science Fiction - خيال علمي
    // Films with futuristic technology, space travel, aliens, etc.
    // أفلام تحتوي على تكنولوجيا مستقبلية، سفر فضائي، كائنات فضائية، إلخ
    878: 'Science Fiction',

    // TV Movie - فيلم تلفزيوني
    // Films produced for television rather than theatrical release
    // أفلام منتجة للتلفزيون بدلاً من العرض السينمائي
    10770: 'TV Movie',

    // Thriller - إثارة
    // Films that create suspense, tension and excitement
    // أفلام تخلق التشويق والتوتر والإثارة
    53: 'Thriller',

    // War - حرب
    // Films focused on warfare and military conflicts
    // أفلام تركز على الحروب والنزاعات العسكرية
    10752: 'War',

    // Western - غربي
    // Films set in the American Old West (typically 19th century)
    // أفلام تدور أحداثها في الغرب الأمريكي القديم (عادة القرن التاسع عشر)
    37: 'Western',
};

  // المُنشئ الرئيسي للكلاس مع كل الحقول المطلوبة
  MovieModel({
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.adult,
    required this.genreIds,
    required this.originalLanguage,
    required this.popularity,
    required this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  // إنشاء كائن MovieModel من خريطة بيانات JSON
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'],
      originalTitle: json['original_title'],
      overview: json['overview'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      adult: json['adult'] ?? false,
      genreIds: List<int>.from(json['genre_ids'] ?? []),
      originalLanguage: json['original_language'],
      popularity: (json['popularity']?.toDouble() ?? 0.0),
      releaseDate: json['release_date'] ?? '',
      video: json['video'] ?? false,
      voteAverage: (json['vote_average']?.toDouble() ?? 0.0),
      voteCount: json['vote_count'] ?? 0,
    );
  }

  // تحويل كائن MovieModel إلى JSON (خريطة بيانات)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'original_title': originalTitle,
      'overview': overview,
      'poster_path': posterPath,
      'backdrop_path': backdropPath,
      'adult': adult,
      'genre_ids': genreIds,
      'original_language': originalLanguage,
      'popularity': popularity,
      'release_date': releaseDate,
      'video': video,
      'vote_average': voteAverage,
      'vote_count': voteCount,
    };
  }

  // رابط كامل لصورة الملصق، وإذا لم توجد صورة يتم إظهار صورة بديلة
  String get fullPosterUrl {
    return posterPath != null 
        ? 'https://image.tmdb.org/t/p/w500$posterPath'
        : 'https://via.placeholder.com/500x750?text=No+Poster';
  }

  // رابط كامل لصورة الخلفية، وإذا لم توجد صورة يتم إظهار صورة بديلة
  String get fullBackdropUrl {
    return backdropPath != null
        ? 'https://image.tmdb.org/t/p/w1280$backdropPath'
        : 'https://via.placeholder.com/1280x720?text=No+Backdrop';
  }

  // تحويل قائمة معرفات التصنيفات إلى قائمة أسماء التصنيفات
  List<String> get genreNames => genreIds.map((id) => genreMap[id] ?? 'Unknown').toList();
}

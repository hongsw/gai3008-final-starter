// 데이터 모양 — server/db.json의 "places" 한 항목.
// 내 앱으로 바꿀 때: 클래스 이름(Place)과 필드만 바꾸고, fromJson/toJson을 같이 고친다.

class Place {
  const Place({
    required this.id,
    required this.title,
    required this.category,
    this.memo = '',
    this.rating = 0,
  });

  /// json-server 0.17은 숫자 id, 1.x는 문자 id를 만든다 → 둘 다 받도록 문자열로 보관
  final String id;
  final String title;
  final String category;
  final String memo;
  final int rating; // 0~5

  /// 형식이 틀린 항목은 null (앱을 멈추지 않는다, Dart 3 패턴 매칭)
  static Place? fromJson(Object? json) {
    return switch (json) {
      {'id': Object id, 'title': String title, 'category': String category} =>
        Place(
          id: '$id',
          title: title,
          category: category,
          memo: switch (json['memo']) {
            String m => m,
            _ => '',
          },
          rating: switch (json['rating']) {
            num r => r.toInt(),
            _ => 0,
          },
        ),
      _ => null,
    };
  }

  /// 서버로 보낼 JSON (id는 json-server가 정하므로 넣지 않는다)
  Map<String, Object?> toJson() => {
    'title': title,
    'category': category,
    'memo': memo,
    'rating': rating,
  };

  /// 불변 객체 — 바꿀 때는 복사본을 만든다 (14주 copyWith)
  Place copyWith({String? title, String? category, String? memo, int? rating}) {
    return Place(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      memo: memo ?? this.memo,
      rating: rating ?? this.rating,
    );
  }
}

/// 카테고리 목록 (폼의 드롭다운 · 목록 아이콘에서 같이 쓴다)
const placeCategories = ['카페', '식당', '공부', '산책', '기타'];

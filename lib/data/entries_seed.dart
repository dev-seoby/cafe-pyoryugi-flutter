import '../models/diary_entry.dart';

const List<DiaryEntry> seedEntries = [
  DiaryEntry(
    id: 'e1',
    cafeId: '3',
    date: '2026.07.18',
    rating: 5,
    tags: ['혼자만의시간', '고소함'],
    text: '로스팅실 문을 열자마자 훅 끼치는 원두 향. 사장님이 오늘 내린 원두는 과테말라라고 하셨다. 표류 열다섯 번째 기록.',
    photos: 3,
  ),
  DiaryEntry(
    id: 'e2',
    cafeId: '5',
    date: '2026.07.11',
    rating: 4,
    tags: ['레트로', '느긋함'],
    text: '턴테이블이 튀는 소리마저 정겨운 오후. LP 한 판이 다 돌아가는 동안 아무 말도 하지 않았다.',
    photos: 2,
  ),
  DiaryEntry(
    id: 'e3',
    cafeId: '1',
    date: '2026.06.29',
    rating: 5,
    tags: ['조용함', '책'],
    text: '창가 자리에 앉아 읽던 책을 반쯤 덮어두고 창밖을 봤다. 표류하듯 흘러가는 오후가 좋았다.',
    photos: 4,
  ),
  DiaryEntry(
    id: 'e4',
    cafeId: '2',
    date: '2026.06.15',
    rating: 4,
    tags: ['노을', '루프탑'],
    text: '옥상에서 마주한 노을에 커피가 식는 줄도 몰랐다. 을지로의 낮과 밤이 바뀌는 순간.',
    photos: 5,
  ),
];

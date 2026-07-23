import '../models/friend.dart';

const List<Friend> seedFriends = [
  Friend(id: 'f1', name: '민지', bio: '루프탑과 노을 마니아', cafesVisited: 34, mutual: 3),
  Friend(id: 'f2', name: '현우', bio: '로스터리 투어 대장', cafesVisited: 51, mutual: 5),
  Friend(id: 'f3', name: '소연', bio: '책방카페 덕후', cafesVisited: 22, mutual: 2),
];

/// 처음부터 팔로우 중인 친구 id 목록 (목업 초기 상태와 동일).
const Set<String> seedFollowedIds = {'f2'};

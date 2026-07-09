class ChatRoomService {
  static String createRoomId(
    String user1,
    String user2,
  ) {
    final ids = [user1, user2];
    ids.sort();

    return "${ids[0]}_${ids[1]}";
  }
}
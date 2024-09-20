import 'dart:convert';

import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/models/chat_list_item_model.dart';
import 'package:glasses/data/responses/api_list_response.dart';
import 'package:glasses/domain/repositories/chat_repository.dart';

class ChatRepositoryImp implements ChatRepository {
  final ApiClient client;
  const ChatRepositoryImp({required this.client});

  @override
  Future<ApiListResponse<ChatListItemModel>> fetchChatList() async {
    // Response response = await client.get(ApiEndpoints.chat);
    const jsonData = '''
      {
        "page_size": 10,
        "current_page": 1,
        "total_pages": 5,
        "total_items": 50,
        "items": [
          {
            "id": "1",
            "sender_name": "Kim Anh Nguyễn Kim Anh Nguyễn Kim Anh Nguyễn Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến còn 10 phút nữa em sẽ đi đến",
            "time": "2024-09-20T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "2",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-19T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "3",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút",
            "time": "2024-09-19T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "4",
            "sender_name": "Konichiwa",
            "message": "Chào bạn",
            "time": "2024-09-09T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "5",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến",
            "time": "2024-09-20T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "6",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-21T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "7",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến...",
            "time": "2024-09-22T00:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "8",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-23T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "9",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến...",
            "time": "2024-09-19T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "10",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-19T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "11",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến...",
            "time": "2024-09-19T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "12",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-19T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "13",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến...",
            "time": "2024-09-19T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          },
          {
            "id": "14",
            "sender_name": "Hà My Trần",
            "message": "Chào bạn, tôi đang trên đường.",
            "time": "2024-09-19T08:45:00Z",
            "is_read": false,
            "is_online": false,
            "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg"
          },
          {
            "id": "15",
            "sender_name": "Kim Anh Nguyễn",
            "message": "Còn 10 phút nữa em sẽ đi đến...",
            "time": "2024-09-19T09:00:00Z",
            "is_read": true,
            "is_online": true,
            "profile_image_url": "https://img.freepik.com/premium-photo/asian-woman-with-beautiful-face-perfect-clean-fresh-skin-cute-female_771687-25.jpg"
          }
        ]
      }
  ''';
    final data = json.decode(jsonData) as Map<String, dynamic>;
    return ApiListResponse.fromJson(
      data,
      (json) => ChatListItemModel.fromJson(json as Map<String, dynamic>),
    );
  }

  @override
  Future<void> deleteConversation(String id) async {}

  @override
  Future<dynamic> searchConversation(String id) async {}
}

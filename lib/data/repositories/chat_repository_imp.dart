import 'dart:convert';

import 'package:glasses/data/datasources/remote/api_client.dart';
import 'package:glasses/data/models/chat_list_item_model.dart';
import 'package:glasses/data/models/chat_message_model.dart';
import 'package:glasses/data/requests/message_info.dart';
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

  @override
  Future<void> sendMessage(MessageInfo messageInfo) async {}

  @override
  Future<ApiListResponse<ChatMessageModel>> fetchConversation(
    String conversationId,
  ) async {
    const jsonData = '''
    {
      "page_size": 10,
      "current_page": 1,
      "total_pages": 1,
      "total_items": 10,
      "items": [
        {
          "id": "msg_002",
          "senderName": "Me",
          "message": "Anh khỏe, cảm ơn em. Còn em thế nào?",
          "message_type": "text",
          "time": "2024-09-21T11:28:00Z",
          "is_read": false,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_001",
          "senderName": "Kim Anh Nguyễn",
          "message": "Chào anh, hôm nay anh có khỏe không? Chào anh, hôm nay anh có khỏe không?",
          "message_type": "text",
          "time": "2024-09-21T11:00:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_001",
          "senderName": "Kim Anh Nguyễn",
          "message": "Chào anh, hôm nay anh có khỏe không?",
          "message_type": "text",
          "time": "2024-09-21T11:00:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_001",
          "senderName": "Kim Anh Nguyễn",
          "message": "Chào anh, hôm nay anh có khỏe không?",
          "message_type": "text",
          "time": "2024-09-21T11:00:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_002",
          "senderName": "Me",
          "message": "Anh khỏe, cảm ơn em. Còn em thế nào? Anh khỏe, cảm ơn em. Còn em thế nào? Anh khỏe, cảm ơn em. Còn em thế nào?",
          "message_type": "text",
          "time": "2024-09-21T09:05:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_002",
          "senderName": "Me",
          "message": "Anh khỏe, cảm ơn em. Còn em thế nào?",
          "message_type": "text",
          "time": "2024-09-21T09:05:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_002",
          "senderName": "Me",
          "message": "Anh khỏe, cảm ơn em. Còn em thế nào?",
          "message_type": "text",
          "time": "2024-09-21T09:05:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_003",
          "senderName": "Kim Anh Nguyễn",
          "message": "Em cũng khỏe. Hôm nay anh có kế hoạch gì không?",
          "message_type": "text",
          "time": "2024-09-21T09:10:00Z",
          "is_read": true,
          "is_online": false,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_003",
          "senderName": "Kim Anh Nguyễn",
          "message": "Em cũng khỏe. Hôm nay anh có kế hoạch gì không?",
          "message_type": "text",
          "time": "2024-09-21T09:10:00Z",
          "is_read": true,
          "is_online": false,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_004",
          "senderName": "Me",
          "message": "Anh định ra ngoài đi dạo một chút, còn em?",
          "message_type": "text",
          "time": "2024-09-21T09:15:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_004",
          "senderName": "Me",
          "message": "Anh định ra ngoài đi dạo một chút, còn em?",
          "message_type": "text",
          "time": "2024-09-21T09:15:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_005",
          "senderName": "Kim Anh Nguyễn",
          "message": "Em có vài việc phải làm, chắc hôm khác mới ra ngoài được.",
          "message_type": "text",
          "time": "2024-09-21T09:20:00Z",
          "is_read": false,
          "is_online": false,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_006",
          "senderName": "Me",
          "message": "Không sao, khi nào rảnh ta gặp nhé!",
          "message_type": "text",
          "time": "2024-09-21T09:25:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_007",
          "senderName": "Kim Anh Nguyễn",
          "message": "Vâng, để hôm nào em báo anh nhé.",
          "message_type": "text",
          "time": "2024-09-21T09:30:00Z",
          "is_read": false,
          "is_online": true,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_008",
          "senderName": "Me",
          "message": "Ok, hẹn em hôm đó nhé!",
          "message_type": "text",
          "time": "2024-09-21T09:35:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        },
        {
          "id": "msg_009",
          "senderName": "Kim Anh Nguyễn",
          "message": "Dạ, anh nhớ giữ sức khỏe nhé.",
          "message_type": "text",
          "time": "2024-09-20T09:40:00Z",
          "is_read": false,
          "is_online": true,
          "profile_image_url": "https://www.elle.vn/wp-content/uploads/2024/02/19/571656/image001-1.jpg",
          "image_urls": null
        },
        {
          "id": "msg_010",
          "senderName": "Me",
          "message": "Cảm ơn em!",
          "message_type": "text",
          "time": "2022-09-21T12:45:00Z",
          "is_read": true,
          "is_online": true,
          "profile_image_url": "https://example.com/images/anh_minh.jpg",
          "image_urls": null
        }
      ]
    }
    ''';
    final data = json.decode(jsonData) as Map<String, dynamic>;
    return ApiListResponse.fromJson(
      data,
      (json) => ChatMessageModel.fromJson(json as Map<String, dynamic>),
    );
  }
}

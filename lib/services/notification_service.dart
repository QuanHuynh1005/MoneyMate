
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/notification_model.dart';

class NotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get _userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Vui lòng đăng nhập để xem thông báo.');
    }

    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get _notificationCollection {
    return _firestore
        .collection('users')
        .doc(_userId)
        .collection('notifications');
  }

  // Lấy danh sách thông báo
  Stream<List<AppNotification>> getNotifications() {
    return _notificationCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return AppNotification.fromMap(doc.id, doc.data());
      }).toList();
    });
  }

  // Tạo hoặc cập nhật thông báo theo ID cố định
  Future<void> createNotification({
    required String id,
    required String title,
    required String message,
    required String type,
    required String budgetId,
  }) async {
    await _notificationCollection.doc(id).set({
      'title': title,
      'message': message,
      'type': type,
      'budgetId': budgetId,
      'isRead': false,
      'createdAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> createNotificationIfNotExists({
    required String id,
    required String title,
    required String message,
    required String type,
    required String budgetId,
  }) async {
    final docRef = _notificationCollection.doc(id);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);

      // Không tạo lại nếu thông báo đã tồn tại.
      if (snapshot.exists) return;

      transaction.set(docRef, {
        'title': title,
        'message': message,
        'type': type,
        'budgetId': budgetId,
        'isRead': false,
        'createdAt': FieldValue.serverTimestamp(),
      });
    });
}

  // Đánh dấu một thông báo đã đọc
  Future<void> markAsRead(String notificationId) async {
    if (notificationId.isEmpty) {
      throw Exception('ID thông báo không hợp lệ.');
    }

    await _notificationCollection.doc(notificationId).update({
      'isRead': true,
    });
  }

  // Đánh dấu tất cả thông báo đã đọc
  Future<void> markAllAsRead() async {
    final snapshot = await _notificationCollection
        .where('isRead', isEqualTo: false)
        .get();

    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }

    await batch.commit();
  }

  // Đếm số thông báo chưa đọc
  Stream<int> getUnreadCount() {
    return _notificationCollection
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  // Xóa thông báo
  Future<void> deleteNotification(String notificationId) async {
    if (notificationId.isEmpty) {
      throw Exception('ID thông báo không hợp lệ.');
    }

    await _notificationCollection.doc(notificationId).delete();
  }
}

import 'package:flutter/material.dart';
import 'package:tipapp/widgets/log_with_text.dart';

class NotificationsTemp extends StatelessWidget {
  const NotificationsTemp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        elevation: 0,
      ),
      body: Column(
        children: [
          const Center(child: LogoWithText()),
          const SizedBox(height: 30),
          const Text(
            'Notifications',
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Padding(
                padding: EdgeInsets.all(20), child: NotificationsList()),
          ),
        ],
      ),
    );
  }
}

class NotificationsList extends StatelessWidget {
  NotificationsList({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> notifications = List.generate(
    10,
    (index) => {
      'type': index % 3 == 1 ? 'announcement' : 'tip',
      'title': index % 3 == 1 ? 'Announcement' : 'Tip Sent Successfully',
      'description':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      'time': index == 0
          ? 'Just Now'
          : index == 1
              ? '09:00'
              : index == 2
                  ? 'Yesterday at 21:00'
                  : '21 Dec 2024 at 21:00',
      'image': index % 3 == 1
          ? 'lib/utils/home/myprofile.png'
          : 'lib/utils/home/myprofile.png',
    },
  );

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(notification['image']),
          ),
          title: Text(
            notification['title'],
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification['description'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                notification['time'],
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          isThreeLine: true,
        );
      },
    );
  }
}

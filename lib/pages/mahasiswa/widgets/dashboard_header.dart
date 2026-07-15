// import 'package:flutter/material.dart';

// import '../../../config/app_text_style.dart';
// import '../../../models/user_model.dart';
// import '../../../services/auth_service.dart';
// import '../../auth/login_page.dart';
// import '../edit_profile_page.dart';
// import '../../../models/notification_model.dart';
// import '../../../services/notification_service.dart';

// class DashboardHeader extends StatefulWidget {
//   const DashboardHeader({super.key});

//   @override
//   State<DashboardHeader> createState() => _DashboardHeaderState();
// }

// class _DashboardHeaderState extends State<DashboardHeader> {
//   final NotificationService notificationService = NotificationService();
//   final GlobalKey notificationKey = GlobalKey();
//   late Future<List<NotificationModel>> futureNotification;
//   late Future<UserModel> futureUser;

//   @override
//   void initState() {
//     super.initState();

//     futureNotification = notificationService.getNotifications();
//     futureUser = AuthService().getUser();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<UserModel>(
//       future: futureUser,
//       builder: (context, snapshot) {
//         final userName = snapshot.data?.name ?? 'Mahasiswa';

//         return Row(
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('Halo, $userName 👋', style: AppTextStyle.title),

//                 const SizedBox(height: 5),

//                 Text(
//                   'Selamat datang kembali di CampusCare.',
//                   style: AppTextStyle.subtitle,
//                 ),
//               ],
//             ),

//             const Spacer(),

//             FutureBuilder<List<NotificationModel>>(
//               future: futureNotification,

//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const CircularProgressIndicator();
//                 }

//                 if (snapshot.hasError) {
//                   return Text(snapshot.error.toString());
//                 }

//                 final notifications = snapshot.data ?? [];

//                 final unread = notifications.where((e) => !e.isRead).length;

//                 debugPrint("TOTAL = ${notifications.length}");
//                 debugPrint("UNREAD = $unread");

//                 return Stack(
//                   clipBehavior: Clip.none,

//                   children: [
//                     IconButton(
//                       key: notificationKey,
//                       onPressed: () async {
//                         final RenderBox button =
//                             notificationKey.currentContext!.findRenderObject()
//                                 as RenderBox;

//                         final RenderBox overlay =
//                             Overlay.of(context).context.findRenderObject()
//                                 as RenderBox;

//                         final position = RelativeRect.fromRect(
//                           Rect.fromPoints(
//                             button.localToGlobal(
//                               Offset.zero,
//                               ancestor: overlay,
//                             ),

//                             button.localToGlobal(
//                               button.size.bottomRight(Offset.zero),
//                               ancestor: overlay,
//                             ),
//                           ),

//                           Offset.zero & overlay.size,
//                         );

//                         await notificationService.readAll();

//                         await showMenu(
//                           context: context,

//                           color: Colors.transparent,

//                           elevation: 0,

//                           position: position,

//                           items: [
//                             PopupMenuItem(
//                               enabled: false,

//                               padding: EdgeInsets.zero,

//                               child: NotificationPopup(),
//                             ),
//                           ],
//                         );

//                         setState(() {
//                           futureNotification = notificationService
//                               .getNotifications();
//                         });
//                       },
//                       icon: const Icon(Icons.notifications),
//                     ),

//                     if (unread > 0)
//                       Positioned(
//                         right: 2,
//                         top: 2,

//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 6,
//                             vertical: 3,
//                           ),

//                           decoration: const BoxDecoration(
//                             color: Colors.red,
//                             shape: BoxShape.circle,
//                           ),

//                           child: Text(
//                             unread.toString(),

//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 );
//               },
//             ),

//             const SizedBox(width: 10),

//             GestureDetector(
//               onTap: () async {
//                 await showDialog(
//                   context: context,
//                   barrierColor: Colors.black26,
//                   builder: (_) => const ProfilePopup(),
//                 );

//                 setState(() {
//                   futureUser = AuthService().getUser();
//                 });
//               },

//               child: CircleAvatar(
//                 radius: 22,
//                 backgroundColor: Colors.blue.shade100,

//                 child: Text(
//                   userName.isNotEmpty
//                       ? userName.substring(0, 1).toUpperCase()
//                       : "M",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class ProfilePopup extends StatelessWidget {
//   const ProfilePopup({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder<UserModel>(
//       future: AuthService().getUser(),

//       builder: (context, snapshot) {
//         final user = snapshot.data;

//         if (user == null) {
//           return const SizedBox();
//         }

//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(24),
//           ),

//           child: Container(
//             width: 360,

//             padding: const EdgeInsets.all(24),

//             child: Column(
//               mainAxisSize: MainAxisSize.min,

//               children: [
//                 CircleAvatar(
//                   radius: 40,
//                   backgroundColor: Colors.blue.shade100,

//                   child: Text(
//                     user.name.substring(0, 1).toUpperCase(),

//                     style: const TextStyle(
//                       fontSize: 28,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.blue,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 Text(
//                   user.name,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 22,
//                   ),
//                 ),

//                 Text(user.role, style: const TextStyle(color: Colors.grey)),

//                 const Divider(height: 35),

//                 ListTile(
//                   leading: const Icon(Icons.badge_outlined),
//                   title: const Text("NIM"),
//                   subtitle: Text(user.nim),
//                 ),

//                 ListTile(
//                   leading: const Icon(Icons.email_outlined),
//                   title: const Text("Email"),
//                   subtitle: Text(user.email),
//                 ),

//                 const Divider(),

//                 ListTile(
//                   leading: const Icon(Icons.edit_outlined),
//                   title: const Text("Edit Profil"),
//                   onTap: () async {
//                     Navigator.pop(context);

//                     await Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const EditProfilePage(),
//                       ),
//                     );
//                   },
//                 ),

//                 ListTile(
//                   leading: const Icon(
//                     Icons.logout,
//                     color: Color.fromARGB(255, 9, 29, 72),
//                   ),
//                   title: const Text(
//                     "Logout",
//                     style: TextStyle(color: Color.fromARGB(255, 9, 29, 72)),
//                   ),
//                   onTap: () async {
//                     final logout = await showDialog<bool>(
//                       context: context,
//                       builder: (_) => AlertDialog(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(18),
//                         ),
//                         title: const Text("Logout"),
//                         content: const Text(
//                           "Apakah Anda yakin ingin keluar dari akun?",
//                         ),
//                         actions: [
//                           TextButton(
//                             onPressed: () => Navigator.pop(context, false),
//                             child: const Text("Batal"),
//                           ),
//                           ElevatedButton(
//                             onPressed: () => Navigator.pop(context, true),
//                             child: const Text("Logout"),
//                           ),
//                         ],
//                       ),
//                     );

//                     if (logout != true) return;

//                     await AuthService().logout();

//                     if (!context.mounted) return;

//                     Navigator.pushAndRemoveUntil(
//                       context,
//                       MaterialPageRoute(builder: (_) => const LoginPage()),
//                       (route) => false,
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

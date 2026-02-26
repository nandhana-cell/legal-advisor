// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/changepassword.dart';
// import 'package:legaladvisor/admin/verifiedadvocate.dart';
// import 'package:legaladvisor/admin/viewadvocateandverify.dart';
// import 'package:legaladvisor/admin/viewcaserequest.dart';
// import 'package:legaladvisor/admin/viewcases.dart';
// import 'package:legaladvisor/admin/viewcomplaint.dart';
// import 'package:legaladvisor/admin/viewdailyreport.dart';
// import 'package:legaladvisor/admin/viewfeedback.dart';
// import 'package:legaladvisor/admin/viewsendreply.dart';
// import 'package:legaladvisor/admin/viewuser.dart';
//
// import '../login.dart';
//
// void main(){
//   runApp(adminhome());
// }
//
// class adminhome extends StatelessWidget {
//   const adminhome({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: adminhomesub(),);
//   }
// }
//
// class adminhomesub extends StatefulWidget {
//   const adminhomesub({Key? key}) : super(key: key);
//
//   @override
//   State<adminhomesub> createState() => _State();
// }
//
// class _State extends State<adminhomesub> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text("Home"),),drawer: Drawer(child: Column(
//       children: [
//         ListTile(title: Text("Home"),leading: Icon(Icons.home),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>adminhome()));
//         },),
//         ListTile(title: Text("Advocate Verification"),leading: Icon(Icons.fact_check_outlined),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewadvocateandverify()));
//         },),
//         ListTile(title: Text("Verified Advocate"),leading: Icon(Icons.verified_user_outlined),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>VerifiedAdvocateApp()));
//         },),
//         ListTile(title: Text("User"),leading: Icon(Icons.person),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewuser()));
//         },),
//         // ListTile(title: Text("viewcases"),leading: Icon(Icons.accessibility),onTap: (){
//         //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewcases()));
//         // },),
//         ListTile(title: Text("Case Request"),leading: Icon(Icons.request_quote),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewcaserequest()));
//         },),
//         ListTile(title: Text("Daily report"),leading: Icon(Icons.report),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewdailyreport()));
//         },),
//         ListTile(title: Text("Feedback"),leading: Icon(Icons.feed_outlined),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewfeedback()));
//         },),
//         ListTile(title: Text("Complaint"),leading: Icon(Icons.comment),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>viewcomplaint()));
//         },),
//
//         ListTile(title: Text("Password"),leading: Icon(Icons.lock),onTap: (){
//           Navigator.push(context, MaterialPageRoute(builder: (context)=>changepassword()));
//         },),
//
//         ListTile(title: Text("Logout"),leading: Icon(Icons.arrow_back),onTap: (){
//           Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginApp()));
//         },),
//
//
//
//       ]
//     ),),);
//   }
// }



























// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/changepassword.dart';
// import 'package:legaladvisor/admin/verifiedadvocate.dart';
// import 'package:legaladvisor/admin/viewadvocateandverify.dart';
// import 'package:legaladvisor/admin/viewcaserequest.dart';
// import 'package:legaladvisor/admin/viewcases.dart';
// import 'package:legaladvisor/admin/viewcomplaint.dart';
// import 'package:legaladvisor/admin/viewdailyreport.dart';
// import 'package:legaladvisor/admin/viewfeedback.dart';
// import 'package:legaladvisor/admin/viewsendreply.dart';
// import 'package:legaladvisor/admin/viewuser.dart';
// import '../login.dart';
//
// void main() {
//   runApp(adminhome());
// }
//
// class adminhome extends StatelessWidget {
//   const adminhome({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: adminhomesub(),
//       theme: ThemeData(
//         primaryColor: const Color(0xFF6A11CB),
//         scaffoldBackgroundColor: const Color(0xFFF8FAFF),
//         fontFamily: 'Inter',
//         useMaterial3: true,
//       ),
//       debugShowCheckedModeBanner: true,
//     );
//   }
// }
//
// class adminhomesub extends StatefulWidget {
//   const adminhomesub({Key? key}) : super(key: key);
//
//   @override
//   State<adminhomesub> createState() => _State();
// }
//
// class _State extends State<adminhomesub> {
//   bool _isDrawerOpen = false;
//   bool _isWeb = false;
//   late double _screenWidth;
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _screenWidth = MediaQuery.of(context).size.width;
//     _isWeb = _screenWidth > 768; // Tablet/Desktop breakpoint
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isLargeScreen = constraints.maxWidth > 768;
//
//         return Scaffold(
//           appBar: isLargeScreen ? null : _buildAppBar(),
//           drawer: isLargeScreen ? null : _buildMobileDrawer(),
//           body: SafeArea(
//             child: isLargeScreen ? _buildWebLayout() : _buildMobileLayout(),
//           ),
//         );
//       },
//     );
//   }
//
//   AppBar _buildAppBar() {
//     return AppBar(
//       title: const Text(
//         "Admin Dashboard",
//         style: TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       centerTitle: true,
//       backgroundColor: const Color(0xFF6A11CB),
//       elevation: 4,
//       shadowColor: Colors.purple.withOpacity(0.2),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(15),
//           bottomRight: Radius.circular(15),
//         ),
//       ),
//       leading: IconButton(
//         icon: const Icon(Icons.menu_rounded, color: Colors.white),
//         onPressed: () => Scaffold.of(context).openDrawer(),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//           onPressed: () => setState(() {}),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMobileLayout() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Color(0xFFF8FAFF),
//             Color(0xFFE8F4FD),
//             Color(0xFFF3E5F5),
//           ],
//         ),
//       ),
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _buildWelcomeCard(),
//               const SizedBox(height: 24),
//               _buildQuickStatsGrid(isMobile: true),
//               const SizedBox(height: 24),
//               _buildSystemManagementCard(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildWebLayout() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFFF8FAFF),
//             Color(0xFFE8F4FD),
//             Color(0xFFF3E5F5),
//           ],
//         ),
//       ),
//       child: Row(
//         children: [
//           // Sidebar for Web
//           _buildWebSidebar(),
//           // Main Content Area
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(32),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildWelcomeCard(),
//                     const SizedBox(height: 32),
//                     _buildQuickStatsGrid(isMobile: false),
//                     const SizedBox(height: 32),
//                     _buildSystemManagementCard(),
//                     const SizedBox(height: 32),
//                     _buildRecentActivitySection(),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWebSidebar() {
//     return Container(
//       width: 280,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 20,
//             offset: const Offset(2, 0),
//           ),
//         ],
//         border: Border(
//           right: BorderSide(
//             color: Colors.grey.shade200,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Column(
//         children: [
//           // Sidebar Header
//           Container(
//             height: 220,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF6A11CB),
//                   Colors.purple.shade700,
//                   Colors.pink.shade600,
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Container(
//                     width: 70,
//                     height: 70,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(0.2),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.3),
//                         width: 2,
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.admin_panel_settings_rounded,
//                       color: Colors.white,
//                       size: 28,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "Legal Admin",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   Text(
//                     "Dashboard",
//                     style: TextStyle(fontWeight:FontWeight.bold
//                       ,fontSize: 14,
//                       color: Colors.white.withOpacity(0.9),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 20,),
//           // Menu Items
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                 child: Column(
//                   children: _buildMenuItems(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Drawer _buildMobileDrawer() {
//     return Drawer(
//       width: 280,
//       backgroundColor: Colors.white,
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Colors.white,
//               Color(0xFFF0F4FF),
//               Color(0xFFF5F0FF),
//             ],
//           ),
//         ),
//         child: Column(
//           children: [
//             // Drawer Header
//             Container(
//               height: 180,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     const Color(0xFF6A11CB),
//                     Colors.purple.shade700,
//                     Colors.pink.shade600,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       width: 60,
//                       height: 60,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.2),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.3),
//                           width: 2,
//                         ),
//                       ),
//                       child: const Icon(
//                         Icons.admin_panel_settings_rounded,
//                         color: Colors.white,
//                         size: 32,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     const Text(
//                       "Admin Panel",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       "Legal Advisor System",
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             // Menu Items
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                   child: Column(
//                     children: _buildMenuItems(),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> _buildMenuItems() {
//     final menuItems = [
//       _buildMenuItem(
//         icon: Icons.home_rounded,
//         title: "Dashboard",
//         color: const Color(0xFF6A11CB),
//         onTap: () => _navigateTo(context, adminhome()),
//       ),
//       _buildMenuItem(
//         icon: Icons.fact_check_rounded,
//         title: "Advocate Verification",
//         color: Colors.orange,
//         onTap: () => _navigateTo(context, viewadvocateandverify()),
//       ),
//       _buildMenuItem(
//         icon: Icons.verified_user_rounded,
//         title: "Verified Advocates",
//         color: Colors.green,
//         onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//       ),
//       _buildMenuItem(
//         icon: Icons.people_rounded,
//         title: "User Management",
//         color: Colors.blue,
//         onTap: () => _navigateTo(context, viewuser()),
//       ),
//       _buildMenuItem(
//         icon: Icons.request_quote_rounded,
//         title: "Case Requests",
//         color: Colors.purple,
//         onTap: () => _navigateTo(context, viewcaserequest()),
//       ),
//       _buildMenuItem(
//         icon: Icons.assignment_rounded,
//         title: "Daily Reports",
//         color: Colors.teal,
//         onTap: () => _navigateTo(context, viewdailyreport()),
//       ),
//       _buildMenuItem(
//         icon: Icons.feedback_rounded,
//         title: "User Feedback",
//         color: Colors.amber,
//         onTap: () => _navigateTo(context, viewfeedback()),
//       ),
//       _buildMenuItem(
//         icon: Icons.comment_rounded,
//         title: "Complaints",
//         color: Colors.red,
//         onTap: () => _navigateTo(context, viewcomplaint()),
//       ),
//       _buildMenuItem(
//         icon: Icons.lock_rounded,
//         title: "Security Settings",
//         color: Colors.indigo,
//         onTap: () => _navigateTo(context, changepassword()),
//       ),
//       const SizedBox(height: 20),
//       const Divider(height: 1, color: Colors.grey),
//       const SizedBox(height: 20),
//       _buildMenuItem(
//         icon: Icons.logout_rounded,
//         title: "Logout",
//         color: Colors.grey.shade700,
//         onTap: () => _navigateTo(context, LoginApp()),
//       ),
//     ];
//
//     return menuItems;
//   }
//
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.08),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ListTile(
//         leading: Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: color.withOpacity(0.1),
//             border: Border.all(
//               color: color.withOpacity(0.2),
//               width: 1.5,
//             ),
//           ),
//           child: Icon(
//             icon,
//             color: color,
//             size: 20,
//           ),
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: Colors.grey.shade800,
//           ),
//         ),
//         trailing: Icon(
//           Icons.arrow_forward_ios_rounded,
//           color: Colors.grey.shade400,
//           size: 16,
//         ),
//         onTap: onTap,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       ),
//     );
//   }
//
//   Widget _buildWelcomeCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             const Color(0xFF6A11CB),
//             Colors.purple.shade600,
//             Colors.pink.shade500,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.purple.withOpacity(0.3),
//             blurRadius: 25,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 70,
//             height: 70,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.2),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//                 width: 2,
//               ),
//             ),
//             child: const Icon(
//               Icons.admin_panel_settings_rounded,
//               color: Colors.white,
//               size: 36,
//             ),
//           ),
//           const SizedBox(width: 20),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Welcome to Admin Dashboard",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Manage your legal advisor system with powerful tools and insights",
//                   style: TextStyle(
//                     fontSize: 15,
//                     color: Colors.white.withOpacity(0.9),
//                     height: 1.5,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildQuickStatsGrid({required bool isMobile}) {
//     final crossAxisCount = isMobile ? 2 : 4;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Quick Access",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Color(0xFF6A11CB),
//           ),
//         ),
//         const SizedBox(height: 16),
//         GridView.count(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           crossAxisCount: crossAxisCount,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1.1,
//           children: [
//             _buildStatCard(
//               title: "Advocates",
//               subtitle: "Verify Status",
//               icon: Icons.gavel_rounded,
//               color: Colors.orange,
//               onTap: () => _navigateTo(context, viewadvocateandverify()),
//             ),
//             _buildStatCard(
//               title: "Users",
//               subtitle: "View All",
//               icon: Icons.people_alt_rounded,
//               color: Colors.blue,
//               onTap: () => _navigateTo(context, viewuser()),
//             ),
//             _buildStatCard(
//               title: "Cases",
//               subtitle: "Manage Requests",
//               icon: Icons.cases_rounded,
//               color: Colors.purple,
//               onTap: () => _navigateTo(context, viewcaserequest()),
//             ),
//             _buildStatCard(
//               title: "Reports",
//               subtitle: "Daily Analysis",
//               icon: Icons.analytics_rounded,
//               color: Colors.teal,
//               onTap: () => _navigateTo(context, viewdailyreport()),
//             ),
//             _buildStatCard(
//               title: "Feedback",
//               subtitle: "View & Respond",
//               icon: Icons.feedback_rounded,
//               color: Colors.amber,
//               onTap: () => _navigateTo(context, viewfeedback()),
//             ),
//             _buildStatCard(
//               title: "Complaints",
//               subtitle: "Handle Issues",
//               icon: Icons.report_problem_rounded,
//               color: Colors.red,
//               onTap: () => _navigateTo(context, viewcomplaint()),
//             ),
//             _buildStatCard(
//               title: "Verified",
//               subtitle: "Advocate List",
//               icon: Icons.verified_rounded,
//               color: Colors.green,
//               onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//             ),
//             _buildStatCard(
//               title: "Security",
//               subtitle: "Change Password",
//               icon: Icons.lock_rounded,
//               color: Colors.indigo,
//               onTap: () => _navigateTo(context, changepassword()),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildStatCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.1),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.grey.shade200,
//           width: 1,
//         ),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(15),
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(15),
//           hoverColor: color.withOpacity(0.05),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 48,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: color.withOpacity(0.1),
//                     border: Border.all(
//                       color: color.withOpacity(0.2),
//                       width: 1.5,
//                     ),
//                   ),
//                   child: Icon(
//                     icon,
//                     color: color,
//                     size: 24,
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSystemManagementCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.withOpacity(0.1),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.grey.shade200,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "System Management",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF6A11CB),
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "Manage security settings and system configurations for enhanced control",
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.grey.shade700,
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.indigo.withOpacity(0.2),
//                         blurRadius: 15,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: ElevatedButton.icon(
//                     onPressed: () => _navigateTo(context, changepassword()),
//                     icon: const Icon(Icons.lock_rounded, size: 22),
//                     label: const Text(
//                       "Change Password",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.indigo.shade600,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 18),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       elevation: 0,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRecentActivitySection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.withOpacity(0.1),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.grey.shade200,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Recent Activity",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Color(0xFF6A11CB),
//             ),
//           ),
//           const SizedBox(height: 16),
//           ..._buildActivityItems(),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _buildActivityItems() {
//     return [
//       _buildActivityItem(
//         icon: Icons.verified_user_rounded,
//         title: "Advocate Verification",
//         subtitle: "5 new advocates pending review",
//         color: Colors.orange,
//         time: "10 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.feedback_rounded,
//         title: "New Feedback",
//         subtitle: "12 new feedback received",
//         color: Colors.amber,
//         time: "30 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.report_problem_rounded,
//         title: "Complaints",
//         subtitle: "3 new complaints registered",
//         color: Colors.red,
//         time: "1 hour ago",
//       ),
//     ];
//   }
//
//   Widget _buildActivityItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color color,
//     required String time,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Colors.grey.shade200,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.1),
//               border: Border.all(
//                 color: color.withOpacity(0.2),
//                 width: 1.5,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.grey.shade600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey.shade500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _navigateTo(BuildContext context, Widget page) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => page),
//     );
//   }
// }
//
//
//
//
//
//
//
//


















////last code

// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/changepassword.dart';
// import 'package:legaladvisor/admin/verifiedadvocate.dart';
// import 'package:legaladvisor/admin/viewadvocateandverify.dart';
// import 'package:legaladvisor/admin/viewcaserequest.dart';
// import 'package:legaladvisor/admin/viewcases.dart';
// import 'package:legaladvisor/admin/viewcomplaint.dart';
// import 'package:legaladvisor/admin/viewdailyreport.dart';
// import 'package:legaladvisor/admin/viewfeedback.dart';
// import 'package:legaladvisor/admin/viewsendreply.dart';
// import 'package:legaladvisor/admin/viewuser.dart';
// import '../login.dart';
//
// void main() {
//   runApp(adminhome());
// }
//
// class adminhome extends StatelessWidget {
//   const adminhome({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: adminhomesub(),
//       theme: ThemeData(
//         primaryColor: const Color(0xFF6A11CB),
//         scaffoldBackgroundColor: const Color(0xFF1A0B2E), // Changed to deep blue purple
//         fontFamily: 'Inter',
//         useMaterial3: true,
//       ),
//       debugShowCheckedModeBanner: true,
//     );
//   }
// }
//
// class adminhomesub extends StatefulWidget {
//   const adminhomesub({Key? key}) : super(key: key);
//
//   @override
//   State<adminhomesub> createState() => _State();
// }
//
// class _State extends State<adminhomesub> {
//   bool _isDrawerOpen = false;
//   bool _isWeb = false;
//   late double _screenWidth;
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _screenWidth = MediaQuery.of(context).size.width;
//     _isWeb = _screenWidth > 768; // Tablet/Desktop breakpoint
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isLargeScreen = constraints.maxWidth > 768;
//
//         return Scaffold(
//           appBar: isLargeScreen ? null : _buildAppBar(),
//           drawer: isLargeScreen ? null : _buildMobileDrawer(),
//           body: SafeArea(
//             child: isLargeScreen ? _buildWebLayout() : _buildMobileLayout(),
//           ),
//         );
//       },
//     );
//   }
//
//   AppBar _buildAppBar() {
//     return AppBar(
//       title: const Text(
//         "Admin Dashboard",
//         style: TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       centerTitle: true,
//       backgroundColor: const Color(0xFF2D1B69), // Darker purple for app bar
//       elevation: 4,
//       shadowColor: Colors.purple.withOpacity(0.3),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(15),
//           bottomRight: Radius.circular(15),
//         ),
//       ),
//       leading: IconButton(
//         icon: const Icon(Icons.menu_rounded, color: Colors.white),
//         onPressed: () => Scaffold.of(context).openDrawer(),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//           onPressed: () => setState(() {}),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMobileLayout() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [
//             Color(0xFF1A0B2E), // Deep blue purple
//             Color(0xFF2D1B69), // Medium purple
//             Color(0xFF4A2C92), // Lighter purple
//           ],
//         ),
//       ),
//       child: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _buildWelcomeCard(),
//               const SizedBox(height: 24),
//               _buildQuickStatsGrid(isMobile: true),
//               const SizedBox(height: 24),
//               _buildSystemManagementCard(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildWebLayout() {
//     return Container(
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xFF1A0B2E), // Deep blue purple
//             Color(0xFF2A184E), // Slightly lighter
//             Color(0xFF3D2573), // Medium purple
//           ],
//         ),
//       ),
//       child: Row(
//         children: [
//           // Sidebar for Web
//           _buildWebSidebar(),
//           // Main Content Area
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(32),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildWelcomeCard(),
//                     const SizedBox(height: 32),
//                     _buildQuickStatsGrid(isMobile: false),
//                     const SizedBox(height: 32),
//                     _buildSystemManagementCard(),
//                     const SizedBox(height: 32),
//                     _buildRecentActivitySection(),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWebSidebar() {
//     return Container(
//       width: 280,
//       decoration: BoxDecoration(
//         color: const Color(0xFF2D1B69).withOpacity(0.95), // Dark purple
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(2, 0),
//           ),
//         ],
//         border: Border(
//           right: BorderSide(
//             color: Colors.purple.shade800,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Column(
//         children: [
//           // Sidebar Header
//           Container(
//             height: 220,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF2D1B69),
//                   const Color(0xFF4A2C92),
//                   Colors.purple.shade700,
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Container(
//                     width: 70,
//                     height: 70,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(0.2),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.3),
//                         width: 2,
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.admin_panel_settings_rounded,
//                       color: Colors.white,
//                       size: 28,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "Legal Admin",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   Text(
//                     "Dashboard",
//                     style: TextStyle(fontWeight:FontWeight.bold
//                       ,fontSize: 14,
//                       color: Colors.white.withOpacity(0.9),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 20,),
//           // Menu Items
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                 child: Column(
//                   children: _buildMenuItems(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Drawer _buildMobileDrawer() {
//     return Drawer(
//       width: 280,
//       backgroundColor: const Color(0xFF2D1B69).withOpacity(0.98), // Dark purple
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF2D1B69),
//               Color(0xFF3D2573),
//               Color(0xFF4A2C92),
//             ],
//           ),
//         ),
//         child: Column(
//           children: [
//             // Drawer Header
//             Container(
//               height: 180,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     const Color(0xFF2D1B69),
//                     const Color(0xFF4A2C92),
//                     Colors.purple.shade700,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       width: 60,
//                       height: 60,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.2),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.3),
//                           width: 2,
//                         ),
//                       ),
//                       child: const Icon(
//                         Icons.admin_panel_settings_rounded,
//                         color: Colors.white,
//                         size: 32,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     const Text(
//                       "Admin Panel",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       "Legal Advisor System",
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             // Menu Items
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                   child: Column(
//                     children: _buildMenuItems(),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> _buildMenuItems() {
//     final menuItems = [
//       _buildMenuItem(
//         icon: Icons.home_rounded,
//         title: "Dashboard",
//         color: const Color(0xFF8B5CF6), // Bright purple
//         onTap: () => _navigateTo(context, adminhome()),
//       ),
//       _buildMenuItem(
//         icon: Icons.fact_check_rounded,
//         title: "Advocate Verification",
//         color: Colors.orange,
//         onTap: () => _navigateTo(context, viewadvocateandverify()),
//       ),
//       _buildMenuItem(
//         icon: Icons.verified_user_rounded,
//         title: "Verified Advocates",
//         color: Colors.green,
//         onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//       ),
//       _buildMenuItem(
//         icon: Icons.people_rounded,
//         title: "User Management",
//         color: Colors.blue,
//         onTap: () => _navigateTo(context, viewuser()),
//       ),
//       _buildMenuItem(
//         icon: Icons.request_quote_rounded,
//         title: "Case Requests",
//         color: Colors.purple,
//         onTap: () => _navigateTo(context, viewcaserequest()),
//       ),
//       _buildMenuItem(
//         icon: Icons.assignment_rounded,
//         title: "Daily Reports",
//         color: Colors.teal,
//         onTap: () => _navigateTo(context, viewdailyreport()),
//       ),
//       _buildMenuItem(
//         icon: Icons.feedback_rounded,
//         title: "User Feedback",
//         color: Colors.amber,
//         onTap: () => _navigateTo(context, viewfeedback()),
//       ),
//       _buildMenuItem(
//         icon: Icons.comment_rounded,
//         title: "Complaints",
//         color: Colors.red,
//         onTap: () => _navigateTo(context, viewcomplaint()),
//       ),
//       _buildMenuItem(
//         icon: Icons.lock_rounded,
//         title: "Security Settings",
//         color: Colors.indigo,
//         onTap: () => _navigateTo(context, changepassword()),
//       ),
//       const SizedBox(height: 20),
//       const Divider(height: 1, color: Colors.purple),
//       const SizedBox(height: 20),
//       _buildMenuItem(
//         icon: Icons.logout_rounded,
//         title: "Logout",
//         color: Colors.grey.shade300,
//         onTap: () => _navigateTo(context, LoginApp()),
//       ),
//     ];
//
//     return menuItems;
//   }
//
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: const Color(0xFF3D2573).withOpacity(0.8), // Purple background
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ListTile(
//         leading: Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: color.withOpacity(0.2),
//             border: Border.all(
//               color: color.withOpacity(0.4),
//               width: 1.5,
//             ),
//           ),
//           child: Icon(
//             icon,
//             color: color,
//             size: 20,
//           ),
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: Colors.white,
//           ),
//         ),
//         trailing: Icon(
//           Icons.arrow_forward_ios_rounded,
//           color: Colors.white.withOpacity(0.7),
//           size: 16,
//         ),
//         onTap: onTap,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       ),
//     );
//   }
//
//   Widget _buildWelcomeCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             const Color(0xFF2D1B69),
//             const Color(0xFF4A2C92),
//             Colors.purple.shade600,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.purple.withOpacity(0.4),
//             blurRadius: 25,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 70,
//             height: 70,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.2),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//                 width: 2,
//               ),
//             ),
//             child: const Icon(
//               Icons.admin_panel_settings_rounded,
//               color: Colors.white,
//               size: 36,
//             ),
//           ),
//           const SizedBox(width: 20),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Welcome to Admin Dashboard",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Manage your legal advisor system with powerful tools and insights",
//                   style: TextStyle(
//                     fontSize: 15,
//                     color: Colors.white.withOpacity(0.9),
//                     height: 1.5,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildQuickStatsGrid({required bool isMobile}) {
//     final crossAxisCount = isMobile ? 2 : 4;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Quick Access",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 16),
//         GridView.count(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           crossAxisCount: crossAxisCount,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1.1,
//           children: [
//             _buildStatCard(
//               title: "Advocates",
//               subtitle: "Verify Status",
//               icon: Icons.gavel_rounded,
//               color: Colors.orange,
//               onTap: () => _navigateTo(context, viewadvocateandverify()),
//             ),
//             _buildStatCard(
//               title: "Users",
//               subtitle: "View All",
//               icon: Icons.people_alt_rounded,
//               color: Colors.blue,
//               onTap: () => _navigateTo(context, viewuser()),
//             ),
//             _buildStatCard(
//               title: "Cases",
//               subtitle: "Manage Requests",
//               icon: Icons.cases_rounded,
//               color: Colors.purple,
//               onTap: () => _navigateTo(context, viewcaserequest()),
//             ),
//             _buildStatCard(
//               title: "Reports",
//               subtitle: "Daily Analysis",
//               icon: Icons.analytics_rounded,
//               color: Colors.teal,
//               onTap: () => _navigateTo(context, viewdailyreport()),
//             ),
//             _buildStatCard(
//               title: "Feedback",
//               subtitle: "View & Respond",
//               icon: Icons.feedback_rounded,
//               color: Colors.amber,
//               onTap: () => _navigateTo(context, viewfeedback()),
//             ),
//             _buildStatCard(
//               title: "Complaints",
//               subtitle: "Handle Issues",
//               icon: Icons.report_problem_rounded,
//               color: Colors.red,
//               onTap: () => _navigateTo(context, viewcomplaint()),
//             ),
//             _buildStatCard(
//               title: "Verified",
//               subtitle: "Advocate List",
//               icon: Icons.verified_rounded,
//               color: Colors.green,
//               onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//             ),
//             _buildStatCard(
//               title: "Security",
//               subtitle: "Change Password",
//               icon: Icons.lock_rounded,
//               color: Colors.indigo,
//               onTap: () => _navigateTo(context, changepassword()),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildStatCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF3D2573).withOpacity(0.9), // Dark purple background
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1,
//         ),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(15),
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(15),
//           hoverColor: color.withOpacity(0.1),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 48,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: color.withOpacity(0.2),
//                     border: Border.all(
//                       color: color.withOpacity(0.4),
//                       width: 1.5,
//                     ),
//                   ),
//                   child: Icon(
//                     icon,
//                     color: color,
//                     size: 24,
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.white.withOpacity(0.8),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSystemManagementCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: const Color(0xFF3D2573).withOpacity(0.9), // Dark purple background
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "System Management",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "Manage security settings and system configurations for enhanced control",
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.white.withOpacity(0.9),
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.indigo.withOpacity(0.4),
//                         blurRadius: 15,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: ElevatedButton.icon(
//                     onPressed: () => _navigateTo(context, changepassword()),
//                     icon: const Icon(Icons.lock_rounded, size: 22),
//                     label: const Text(
//                       "Change Password",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.indigo.shade700,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 18),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       elevation: 0,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRecentActivitySection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: const Color(0xFF3D2573).withOpacity(0.9), // Dark purple background
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Recent Activity",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 16),
//           ..._buildActivityItems(),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _buildActivityItems() {
//     return [
//       _buildActivityItem(
//         icon: Icons.verified_user_rounded,
//         title: "Advocate Verification",
//         subtitle: "5 new advocates pending review",
//         color: Colors.orange,
//         time: "10 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.feedback_rounded,
//         title: "New Feedback",
//         subtitle: "12 new feedback received",
//         color: Colors.amber,
//         time: "30 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.report_problem_rounded,
//         title: "Complaints",
//         subtitle: "3 new complaints registered",
//         color: Colors.red,
//         time: "1 hour ago",
//       ),
//     ];
//   }
//
//   Widget _buildActivityItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color color,
//     required String time,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Colors.purple.shade700,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.2),
//               border: Border.all(
//                 color: color.withOpacity(0.4),
//                 width: 1.5,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.white.withOpacity(0.7),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _navigateTo(BuildContext context, Widget page) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => page),
//     );
//   }
// }















































//
//
// import 'package:flutter/material.dart';
// import 'package:legaladvisor/admin/changepassword.dart';
// import 'package:legaladvisor/admin/verifiedadvocate.dart';
// import 'package:legaladvisor/admin/viewadvocateandverify.dart';
// import 'package:legaladvisor/admin/viewcaserequest.dart';
// import 'package:legaladvisor/admin/viewcases.dart';
// import 'package:legaladvisor/admin/viewcomplaint.dart';
// import 'package:legaladvisor/admin/viewdailyreport.dart';
// import 'package:legaladvisor/admin/viewfeedback.dart';
// import 'package:legaladvisor/admin/viewsendreply.dart';
// import 'package:legaladvisor/admin/viewuser.dart';
// import '../login.dart';
//
// void main() {
//   runApp(adminhome());
// }
//
// class adminhome extends StatelessWidget {
//   const adminhome({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: adminhomesub(),
//       theme: ThemeData(
//         primaryColor: const Color(0xFF6A11CB),
//         scaffoldBackgroundColor: const Color(0xFF4B1C88),
//         fontFamily: 'Inter',
//         useMaterial3: true,
//       ),
//       debugShowCheckedModeBanner: true,
//     );
//   }
// }
//
// class adminhomesub extends StatefulWidget {
//   const adminhomesub({Key? key}) : super(key: key);
//
//   @override
//   State<adminhomesub> createState() => _State();
// }
//
// class _State extends State<adminhomesub> {
//   bool _isDrawerOpen = false;
//   bool _isWeb = false;
//   late double _screenWidth;
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _screenWidth = MediaQuery.of(context).size.width;
//     _isWeb = _screenWidth > 768;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final isLargeScreen = constraints.maxWidth > 768;
//
//         return Scaffold(
//           appBar: isLargeScreen ? null : _buildAppBar(),
//           drawer: isLargeScreen ? null : _buildMobileDrawer(),
//           body: SafeArea(
//             child: isLargeScreen ? _buildWebLayout() : _buildMobileLayout(),
//           ),
//         );
//       },
//     );
//   }
//
//   AppBar _buildAppBar() {
//     return AppBar(
//       title: const Text(
//         "Admin Dashboard",
//         style: TextStyle(
//           fontSize: 20,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       centerTitle: true,
//       backgroundColor: const Color(0xFF6245C4),
//       elevation: 4,
//       shadowColor: Colors.purple.withOpacity(0.3),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(15),
//           bottomRight: Radius.circular(15),
//         ),
//       ),
//       leading: IconButton(
//         icon: const Icon(Icons.menu_rounded, color: Colors.white),
//         onPressed: () => Scaffold.of(context).openDrawer(),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.refresh_rounded, color: Colors.white),
//           onPressed: () => setState(() {}),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMobileLayout() {
//     return Container(
//       decoration: BoxDecoration(
//         image: DecorationImage(
//           image: AssetImage('assets/images/legal_bg.jpg'), // Add your image to assets folder
//           fit: BoxFit.cover,
//           colorFilter: ColorFilter.mode(
//             Colors.black.withOpacity(0.6), // Dark overlay for better text readability
//             BlendMode.darken,
//           ),
//         ),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFF97209A).withOpacity(0.7),
//               Color(0xFFCA66D9).withOpacity(0.6),
//               Color(0xFFB66ED3).withOpacity(0.5),
//             ],
//           ),
//         ),
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 _buildWelcomeCard(),
//                 const SizedBox(height: 24),
//                 _buildQuickStatsGrid(isMobile: true),
//                 const SizedBox(height: 24),
//                 _buildSystemManagementCard(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildWebLayout() {
//     return Container(
//       decoration: BoxDecoration(
//         image: DecorationImage(
//           image: AssetImage('assets/images/legal_bg.jpg'), // Add your image to assets folder
//           fit: BoxFit.cover,
//           colorFilter: ColorFilter.mode(
//             Colors.black.withOpacity(0.6),
//             BlendMode.darken,
//           ),
//         ),
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF4A1460).withOpacity(0.7),
//               Color(0xFF721D85).withOpacity(0.6),
//               Color(0xFF522056).withOpacity(0.5),
//             ],
//           ),
//         ),
//         child: Row(
//           children: [
//             _buildWebSidebar(),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.all(32),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _buildWelcomeCard(),
//                       const SizedBox(height: 32),
//                       _buildQuickStatsGrid(isMobile: false),
//                       const SizedBox(height: 32),
//                       _buildSystemManagementCard(),
//                       const SizedBox(height: 32),
//                       _buildRecentActivitySection(),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildWebSidebar() {
//     return Container(
//       width: 280,
//       decoration: BoxDecoration(
//         color: const Color(0xFF2D1B69).withOpacity(0.95),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(2, 0),
//           ),
//         ],
//         border: Border(
//           right: BorderSide(
//             color: Colors.purple.shade800,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             height: 220,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   const Color(0xFF2D1B69),
//                   const Color(0xFF4A2C92),
//                   Colors.purple.shade700,
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   Container(
//                     width: 70,
//                     height: 70,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.white.withOpacity(0.2),
//                       border: Border.all(
//                         color: Colors.white.withOpacity(0.3),
//                         width: 2,
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.admin_panel_settings_rounded,
//                       color: Colors.white,
//                       size: 28,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "Legal Admin",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                   SizedBox(height: 20,),
//                   Text(
//                     "Dashboard",
//                     style: TextStyle(fontWeight:FontWeight.bold
//                       ,fontSize: 14,
//                       color: Colors.white.withOpacity(0.9),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 20,),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                 child: Column(
//                   children: _buildMenuItems(),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Drawer _buildMobileDrawer() {
//     return Drawer(
//       width: 280,
//       backgroundColor: const Color(0xFF553CA8).withOpacity(0.98),
//       child: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [
//               Color(0xFF2D1B69),
//               Color(0xFF3D2573),
//               Color(0xFF4A2C92),
//             ],
//           ),
//         ),
//         child: Column(
//           children: [
//             Container(
//               height: 180,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     const Color(0xFF2D1B69),
//                     const Color(0xFF4A2C92),
//                     Colors.purple.shade700,
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Container(
//                       width: 60,
//                       height: 60,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.2),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.3),
//                           width: 2,
//                         ),
//                       ),
//                       child: const Icon(
//                         Icons.admin_panel_settings_rounded,
//                         color: Colors.white,
//                         size: 32,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     const Text(
//                       "Admin Panel",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     Text(
//                       "Legal Advisor System",
//                       style: TextStyle(
//                         fontSize: 14,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//                   child: Column(
//                     children: _buildMenuItems(),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   List<Widget> _buildMenuItems() {
//     final menuItems = [
//       _buildMenuItem(
//         icon: Icons.home_rounded,
//         title: "Dashboard",
//         color: const Color(0xFF8B5CF6),
//         onTap: () => _navigateTo(context, adminhome()),
//       ),
//       _buildMenuItem(
//         icon: Icons.fact_check_rounded,
//         title: "Advocate Verification",
//         color: Colors.orange,
//         onTap: () => _navigateTo(context, viewadvocateandverify()),
//       ),
//       _buildMenuItem(
//         icon: Icons.verified_user_rounded,
//         title: "Verified Advocates",
//         color: Colors.green,
//         onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//       ),
//       _buildMenuItem(
//         icon: Icons.people_rounded,
//         title: "User Management",
//         color: Colors.blue,
//         onTap: () => _navigateTo(context, viewuser()),
//       ),
//       _buildMenuItem(
//         icon: Icons.request_quote_rounded,
//         title: "Case Requests",
//         color: Colors.purple,
//         onTap: () => _navigateTo(context, viewcaserequest()),
//       ),
//       _buildMenuItem(
//         icon: Icons.assignment_rounded,
//         title: "Daily Reports",
//         color: Colors.teal,
//         onTap: () => _navigateTo(context, viewdailyreport()),
//       ),
//       _buildMenuItem(
//         icon: Icons.feedback_rounded,
//         title: "User Feedback",
//         color: Colors.amber,
//         onTap: () => _navigateTo(context, viewfeedback()),
//       ),
//       _buildMenuItem(
//         icon: Icons.comment_rounded,
//         title: "Complaints",
//         color: Colors.red,
//         onTap: () => _navigateTo(context, viewcomplaint()),
//       ),
//       _buildMenuItem(
//         icon: Icons.lock_rounded,
//         title: "Security Settings",
//         color: Colors.indigo,
//         onTap: () => _navigateTo(context, changepassword()),
//       ),
//       const SizedBox(height: 20),
//       const Divider(height: 1, color: Colors.purple),
//       const SizedBox(height: 20),
//       _buildMenuItem(
//         icon: Icons.logout_rounded,
//         title: "Logout",
//         color: Colors.grey.shade300,
//         onTap: () => _navigateTo(context, LoginApp()),
//       ),
//     ];
//
//     return menuItems;
//   }
//
//   Widget _buildMenuItem({
//     required IconData icon,
//     required String title,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12),
//         color: const Color(0xFF3D2573).withOpacity(0.8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: ListTile(
//         leading: Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: color.withOpacity(0.2),
//             border: Border.all(
//               color: color.withOpacity(0.4),
//               width: 1.5,
//             ),
//           ),
//           child: Icon(
//             icon,
//             color: color,
//             size: 20,
//           ),
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: 15,
//             fontWeight: FontWeight.w500,
//             color: Colors.white,
//           ),
//         ),
//         trailing: Icon(
//           Icons.arrow_forward_ios_rounded,
//           color: Colors.white.withOpacity(0.7),
//           size: 16,
//         ),
//         onTap: onTap,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       ),
//     );
//   }
//
//   Widget _buildWelcomeCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             const Color(0xFF2D1B69),
//             const Color(0xFF4A2C92),
//             Colors.purple.shade600,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.purple.withOpacity(0.4),
//             blurRadius: 25,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 70,
//             height: 70,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.2),
//               border: Border.all(
//                 color: Colors.white.withOpacity(0.3),
//                 width: 2,
//               ),
//             ),
//             child: const Icon(
//               Icons.admin_panel_settings_rounded,
//               color: Colors.white,
//               size: 36,
//             ),
//           ),
//           const SizedBox(width: 20),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Welcome to Admin Dashboard",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   "Manage your legal advisor system with powerful tools and insights",
//                   style: TextStyle(
//                     fontSize: 15,
//                     color: Colors.white.withOpacity(0.9),
//                     height: 1.5,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildQuickStatsGrid({required bool isMobile}) {
//     final crossAxisCount = isMobile ? 2 : 4;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Quick Access",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 16),
//         GridView.count(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           crossAxisCount: crossAxisCount,
//           crossAxisSpacing: 16,
//           mainAxisSpacing: 16,
//           childAspectRatio: 1.1,
//           children: [
//             _buildStatCard(
//               title: "Advocates",
//               subtitle: "Verify Status",
//               icon: Icons.gavel_rounded,
//               color: Colors.orange,
//               onTap: () => _navigateTo(context, viewadvocateandverify()),
//             ),
//             _buildStatCard(
//               title: "Users",
//               subtitle: "View All",
//               icon: Icons.people_alt_rounded,
//               color: Colors.blue,
//               onTap: () => _navigateTo(context, viewuser()),
//             ),
//             _buildStatCard(
//               title: "Cases",
//               subtitle: "Manage Requests",
//               icon: Icons.cases_rounded,
//               color: Colors.purple,
//               onTap: () => _navigateTo(context, viewcaserequest()),
//             ),
//             _buildStatCard(
//               title: "Reports",
//               subtitle: "Daily Analysis",
//               icon: Icons.analytics_rounded,
//               color: Colors.teal,
//               onTap: () => _navigateTo(context, viewdailyreport()),
//             ),
//             _buildStatCard(
//               title: "Feedback",
//               subtitle: "View & Respond",
//               icon: Icons.feedback_rounded,
//               color: Colors.amber,
//               onTap: () => _navigateTo(context, viewfeedback()),
//             ),
//             _buildStatCard(
//               title: "Complaints",
//               subtitle: "Handle Issues",
//               icon: Icons.report_problem_rounded,
//               color: Colors.red,
//               onTap: () => _navigateTo(context, viewcomplaint()),
//             ),
//             _buildStatCard(
//               title: "Verified",
//               subtitle: "Advocate List",
//               icon: Icons.verified_rounded,
//               color: Colors.green,
//               onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
//             ),
//             _buildStatCard(
//               title: "Security",
//               subtitle: "Change Password",
//               icon: Icons.lock_rounded,
//               color: Colors.indigo,
//               onTap: () => _navigateTo(context, changepassword()),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   Widget _buildStatCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFF3D2573).withOpacity(0.9),
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1,
//         ),
//       ),
//       child: Material(
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(15),
//         child: InkWell(
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(15),
//           hoverColor: color.withOpacity(0.1),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   width: 48,
//                   height: 48,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: color.withOpacity(0.2),
//                     border: Border.all(
//                       color: color.withOpacity(0.4),
//                       width: 1.5,
//                     ),
//                   ),
//                   child: Icon(
//                     icon,
//                     color: color,
//                     size: 24,
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: Colors.white.withOpacity(0.8),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSystemManagementCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: const Color(0xFF3D2573).withOpacity(0.9),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "System Management",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "Manage security settings and system configurations for enhanced control",
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.white.withOpacity(0.9),
//               height: 1.5,
//             ),
//           ),
//           const SizedBox(height: 24),
//           Row(
//             children: [
//               Expanded(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.indigo.withOpacity(0.4),
//                         blurRadius: 15,
//                         offset: const Offset(0, 6),
//                       ),
//                     ],
//                   ),
//                   child: ElevatedButton.icon(
//                     onPressed: () => _navigateTo(context, changepassword()),
//                     icon: const Icon(Icons.lock_rounded, size: 22),
//                     label: const Text(
//                       "Change Password",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.indigo.shade700,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(vertical: 18),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       elevation: 0,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildRecentActivitySection() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: const Color(0xFF997FD2).withOpacity(0.9),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//           ),
//         ],
//         border: Border.all(
//           color: Colors.purple.shade700,
//           width: 1.5,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Recent Activity",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 16),
//           ..._buildActivityItems(),
//         ],
//       ),
//     );
//   }
//
//   List<Widget> _buildActivityItems() {
//     return [
//       _buildActivityItem(
//         icon: Icons.verified_user_rounded,
//         title: "Advocate Verification",
//         subtitle: "5 new advocates pending review",
//         color: Colors.orange,
//         time: "10 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.feedback_rounded,
//         title: "New Feedback",
//         subtitle: "12 new feedback received",
//         color: Colors.amber,
//         time: "30 min ago",
//       ),
//       _buildActivityItem(
//         icon: Icons.report_problem_rounded,
//         title: "Complaints",
//         subtitle: "3 new complaints registered",
//         color: Colors.red,
//         time: "1 hour ago",
//       ),
//     ];
//   }
//
//   Widget _buildActivityItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required Color color,
//     required String time,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Colors.purple.shade700,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.2),
//               border: Border.all(
//                 color: color.withOpacity(0.4),
//                 width: 1.5,
//               ),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: 14,
//                     color: Colors.white.withOpacity(0.8),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             time,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.white.withOpacity(0.7),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _navigateTo(BuildContext context, Widget page) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => page),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:legaladvisor/admin/changepassword.dart';
import 'package:legaladvisor/admin/verifiedadvocate.dart';
import 'package:legaladvisor/admin/viewadvocateandverify.dart';
import 'package:legaladvisor/admin/viewcaserequest.dart';
import 'package:legaladvisor/admin/viewcases.dart';
import 'package:legaladvisor/admin/viewcomplaint.dart';
import 'package:legaladvisor/admin/viewdailyreport.dart';
import 'package:legaladvisor/admin/viewfeedback.dart';
import 'package:legaladvisor/admin/viewsendreply.dart';
import 'package:legaladvisor/admin/viewuser.dart';
import '../login.dart';

void main() {
  runApp(adminhome());
}

class adminhome extends StatelessWidget {
  const adminhome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: adminhomesub(),
      theme: ThemeData(
        primaryColor: const Color(0xFF6A11CB),
        scaffoldBackgroundColor: const Color(0xFF1A0B2E),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: true,
    );
  }
}

class adminhomesub extends StatefulWidget {
  const adminhomesub({Key? key}) : super(key: key);

  @override
  State<adminhomesub> createState() => _State();
}

class _State extends State<adminhomesub> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isDrawerOpen = false;
  bool _isWeb = false;
  late double _screenWidth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _screenWidth = MediaQuery.of(context).size.width;
    _isWeb = _screenWidth > 768;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLargeScreen = constraints.maxWidth > 768;

        return Scaffold(
          key: _scaffoldKey,
          appBar: isLargeScreen ? null : _buildAppBar(),
          drawer: isLargeScreen ? null : _buildMobileDrawer(),
          body: SafeArea(
            child: isLargeScreen ? _buildWebLayout() : _buildMobileLayout(),
          ),
        );
      },
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text(
        "Admin Dashboard",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      backgroundColor: const Color(0xFF2D1B69),
      elevation: 4,
      shadowColor: Colors.purple.withOpacity(0.3),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(15),
          bottomRight: Radius.circular(15),
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: Colors.white),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh_rounded, color: Colors.white),
          onPressed: () => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/legal_bg.jpg'), // Add your image to assets folder
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3), // Lighter overlay to see background better
            BlendMode.darken,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A0B2E).withOpacity(0.3),
              Color(0xFF2D1B69).withOpacity(0.2),
              Color(0xFF4A2C92).withOpacity(0.1),
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildWelcomeCard(),
                const SizedBox(height: 24),
                _buildQuickStatsGrid(isMobile: true),
                const SizedBox(height: 24),
                _buildSystemManagementCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWebLayout() {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/legal_bg.jpg'), // Add your image to assets folder
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3), // Lighter overlay
            BlendMode.darken,
          ),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A0B2E).withOpacity(0.3),
              Color(0xFF2A184E).withOpacity(0.2),
              Color(0xFF3D2573).withOpacity(0.1),
            ],
          ),
        ),
        child: Row(
          children: [
            _buildWebSidebar(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildWelcomeCard(),
                      const SizedBox(height: 32),
                      _buildQuickStatsGrid(isMobile: false),
                      const SizedBox(height: 32),
                      _buildSystemManagementCard(),
                      const SizedBox(height: 32),
                      _buildRecentActivitySection(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWebSidebar() {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: const Color(0xFF2D1B69).withOpacity(0.85), // More transparent
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(2, 0),
          ),
        ],
        border: Border(
          right: BorderSide(
            color: Colors.purple.shade800.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 220,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF2D1B69),
                  const Color(0xFF4A2C92),
                  Colors.purple.shade700,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.2),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.admin_panel_settings_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Legal Admin",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text(
                    "Dashboard",
                    style: TextStyle(fontWeight:FontWeight.bold
                      ,fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20,),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                child: Column(
                  children: _buildMenuItems(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Drawer _buildMobileDrawer() {
    return Drawer(
      width: 280,
      backgroundColor: const Color(0xFF2D1B69).withOpacity(0.85), // More transparent
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2D1B69).withOpacity(0.9),
              Color(0xFF3D2573).withOpacity(0.85),
              Color(0xFF4A2C92).withOpacity(0.8),
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF2D1B69),
                    const Color(0xFF4A2C92),
                    Colors.purple.shade700,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.2),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.admin_panel_settings_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Admin Panel",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Legal Advisor System",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                  child: Column(
                    children: _buildMenuItems(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuItems() {
    final menuItems = [
      _buildMenuItem(
        icon: Icons.home_rounded,
        title: "Dashboard",
        color: const Color(0xFF8B5CF6),
        onTap: () => _navigateTo(context, adminhome()),
      ),
      _buildMenuItem(
        icon: Icons.fact_check_rounded,
        title: "Advocate Verification",
        color: Colors.orange,
        onTap: () => _navigateTo(context, viewadvocateandverify()),
      ),
      _buildMenuItem(
        icon: Icons.verified_user_rounded,
        title: "Verified Advocates",
        color: Colors.green,
        onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
      ),
      _buildMenuItem(
        icon: Icons.people_rounded,
        title: "User Management",
        color: Colors.blue,
        onTap: () => _navigateTo(context, viewuser()),
      ),
      _buildMenuItem(
        icon: Icons.request_quote_rounded,
        title: "Case Requests",
        color: Colors.purple,
        onTap: () => _navigateTo(context, viewcaserequest()),
      ),
      _buildMenuItem(
        icon: Icons.assignment_rounded,
        title: "Daily Reports",
        color: Colors.teal,
        onTap: () => _navigateTo(context, viewdailyreport()),
      ),
      _buildMenuItem(
        icon: Icons.feedback_rounded,
        title: "User Feedback",
        color: Colors.amber,
        onTap: () => _navigateTo(context, viewfeedback()),
      ),
      _buildMenuItem(
        icon: Icons.comment_rounded,
        title: "Complaints",
        color: Colors.red,
        onTap: () => _navigateTo(context, viewcomplaint()),
      ),
      _buildMenuItem(
        icon: Icons.lock_rounded,
        title: "Security Settings",
        color: Colors.indigo,
        onTap: () => _navigateTo(context, changepassword()),
      ),
      const SizedBox(height: 20),
      const Divider(height: 1, color: Colors.purple),
      const SizedBox(height: 20),
      _buildMenuItem(
        icon: Icons.logout_rounded,
        title: "Logout",
        color: Colors.grey.shade300,
        onTap: () => _navigateTo(context, LoginApp()),
      ),
    ];

    return menuItems;
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF3D2573).withOpacity(0.4), // More transparent
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.2),
            border: Border.all(
              color: color.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: Colors.white.withOpacity(0.7),
          size: 16,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF2D1B69).withOpacity(0.7),
            const Color(0xFF4A2C92).withOpacity(0.6),
            Colors.purple.shade600.withOpacity(0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.4),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.admin_panel_settings_rounded,
              color: Colors.white,
              size: 36,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome to Admin Dashboard",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Manage your legal advisor system with powerful tools and insights",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withOpacity(0.9),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsGrid({required bool isMobile}) {
    final crossAxisCount = isMobile ? 2 : 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Access",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.1,
          children: [
            _buildStatCard(
              title: "Advocates",
              subtitle: "Verify Status",
              icon: Icons.gavel_rounded,
              color: Colors.orange,
              onTap: () => _navigateTo(context, viewadvocateandverify()),
            ),
            _buildStatCard(
              title: "Users",
              subtitle: "View All",
              icon: Icons.people_alt_rounded,
              color: Colors.blue,
              onTap: () => _navigateTo(context, viewuser()),
            ),
            _buildStatCard(
              title: "Cases",
              subtitle: "Manage Requests",
              icon: Icons.cases_rounded,
              color: Colors.purple,
              onTap: () => _navigateTo(context, viewcaserequest()),
            ),
            _buildStatCard(
              title: "Reports",
              subtitle: "Daily Analysis",
              icon: Icons.analytics_rounded,
              color: Colors.teal,
              onTap: () => _navigateTo(context, viewdailyreport()),
            ),
            _buildStatCard(
              title: "Feedback",
              subtitle: "View & Respond",
              icon: Icons.feedback_rounded,
              color: Colors.amber,
              onTap: () => _navigateTo(context, viewfeedback()),
            ),
            _buildStatCard(
              title: "Complaints",
              subtitle: "Handle Issues",
              icon: Icons.report_problem_rounded,
              color: Colors.red,
              onTap: () => _navigateTo(context, viewcomplaint()),
            ),
            _buildStatCard(
              title: "Verified",
              subtitle: "Advocate List",
              icon: Icons.verified_rounded,
              color: Colors.green,
              onTap: () => _navigateTo(context, VerifiedAdvocateApp()),
            ),
            _buildStatCard(
              title: "Security",
              subtitle: "Change Password",
              icon: Icons.lock_rounded,
              color: Colors.indigo,
              onTap: () => _navigateTo(context, changepassword()),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF3D2573).withOpacity(0.5), // More transparent
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: Colors.purple.shade700.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          hoverColor: color.withOpacity(0.1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withOpacity(0.2),
                    border: Border.all(
                      color: color.withOpacity(0.4),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    icon,
                    color: color,
                    size: 24,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSystemManagementCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF3D2573).withOpacity(0.5), // More transparent
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: Colors.purple.shade700.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "System Management",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "Manage security settings and system configurations for enhanced control",
            style: TextStyle(
              fontSize: 15,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () => _navigateTo(context, changepassword()),
                    icon: const Icon(Icons.lock_rounded, size: 22),
                    label: const Text(
                      "Change Password",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivitySection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF3D2573).withOpacity(0.5), // More transparent
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: Colors.purple.shade700.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recent Activity",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          ..._buildActivityItems(),
        ],
      ),
    );
  }

  List<Widget> _buildActivityItems() {
    return [
      _buildActivityItem(
        icon: Icons.verified_user_rounded,
        title: "Advocate Verification",
        subtitle: "5 new advocates pending review",
        color: Colors.orange,
        time: "10 min ago",
      ),
      _buildActivityItem(
        icon: Icons.feedback_rounded,
        title: "New Feedback",
        subtitle: "12 new feedback received",
        color: Colors.amber,
        time: "30 min ago",
      ),
      _buildActivityItem(
        icon: Icons.report_problem_rounded,
        title: "Complaints",
        subtitle: "3 new complaints registered",
        color: Colors.red,
        time: "1 hour ago",
      ),
    ];
  }

  Widget _buildActivityItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String time,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.purple.shade700,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.2),
              border: Border.all(
                color: color.withOpacity(0.4),
                width: 1.5,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
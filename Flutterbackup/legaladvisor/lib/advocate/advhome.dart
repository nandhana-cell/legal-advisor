// import 'package:flutter/material.dart';
// import 'package:legaladvisor/advocate/chatbot.dart';
// import 'package:legaladvisor/advocate/view cases.dart';
// import 'package:legaladvisor/advocate/view%20profile.dart';
// import 'package:legaladvisor/advocate/view%20request%20send.dart';
// import 'package:legaladvisor/advocate/view%20request%20verify.dart';
// import 'package:legaladvisor/login.dart';
//
// import 'add hearing dates.dart';
// import 'advfeedback.dart';
// import 'change password.dart';
//
//
// void main(){
//   runApp(advhome());
// }
//
// class advhome extends StatelessWidget {
//   const advhome({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: advhomesub(),);
//   }
// }
//
// class advhomesub extends StatefulWidget {
//   const advhomesub({Key? key}) : super(key: key);
//
//   @override
//   State<advhomesub> createState() => _State();
// }
//
// class _State extends State<advhomesub> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(appBar: AppBar(title: Text("Home"),),drawer: Drawer(child: Column(
//         children: [
//           ListTile(title: Text("Home"),leading: Icon(Icons.home),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>advhome()));
//           },),
//           // ListTile(title: Text("Add Hearingdates"),leading: Icon(Icons.date_range),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>addhearingdates()));
//           // },),
//           ListTile(title: Text("Profile"),leading: Icon(Icons.person),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>viewprofile()));
//           },),
//           ListTile(title: Text("Cases"),leading: Icon(Icons.cases_sharp),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>viewcases()));
//           },),
//
//           // ListTile(title: Text("smart legal chatbot"),leading: Icon(Icons.accessibility),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>smartlegalchatbot()));
//           // },),
//           // ListTile(title: Text("Cases Send"),leading: Icon(Icons.send),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewcasessend()));
//           // },),
//
//           // ListTile(title: Text("Daily Report"),leading: Icon(Icons.report),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewdailyreport()));
//           // },),
//           // ListTile(title: Text("Hearing Dates"),leading: Icon(Icons.date_range),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewhearingdates()));
//           // },),
//
//           ListTile(title: Text("Handling cases"),leading: Icon(Icons.verified_user_outlined),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>viewrequestverify()));
//           },),
//
//           ListTile(title: Text("Request History "),leading: Icon(Icons.request_page),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>viewrequestsend()));
//           },),
//
//           //
//           // ListTile(title: Text("Request Status"),leading: Icon(Icons.remove_from_queue_outlined),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewrequeststatus()));
//           // },),
//           //
//           ListTile(title: Text("Feedback"),leading: Icon(Icons.remove_from_queue_outlined),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>AdvFeedbackApp()));
//           },),
//           ListTile(title: Text("Chatbot"),leading: Icon(Icons.chat_bubble_outline),onTap: (){
//             // Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatboyApp()));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatboyApp()));
//           },),
//
//           ListTile(title: Text("Password"),leading: Icon(Icons.lock),onTap: (){
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>changepassword()));
//           },),
//
//           ListTile(title: Text("Logout"),leading: Icon(Icons.arrow_back),onTap: (){
//             // Navigator.push(context, MaterialPageRoute(builder: (context)=>MyChatboyApp()));
//             Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
//           },),
//
//           // ListTile(title: Text("view request verify"),leading: Icon(Icons.accessibility),onTap: (){
//           //   Navigator.push(context, MaterialPageRoute(builder: (context)=>viewrequestverify()));
//           // },),
//
//
//
//         ]
//     ),),);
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
//
//
//
//
















import 'package:flutter/material.dart';
import 'package:legaladvisor/advocate/chatbot.dart';
import 'package:legaladvisor/advocate/view cases.dart';
import 'package:legaladvisor/advocate/view%20profile.dart';
import 'package:legaladvisor/advocate/view%20request%20send.dart';
import 'package:legaladvisor/advocate/view%20request%20verify.dart';
import 'package:legaladvisor/login.dart';

import 'add hearing dates.dart';
import 'advfeedback.dart';
import 'change password.dart';

void main() {
  runApp(advhome());
}

class advhome extends StatelessWidget {
  const advhome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: advhomesub(),
      theme: ThemeData(
        primaryColor: const Color(0xFFEC407A),
        scaffoldBackgroundColor: const Color(0xFF1A0B2E),
        fontFamily: 'Inter',
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class advhomesub extends StatefulWidget {
  const advhomesub({Key? key}) : super(key: key);

  @override
  State<advhomesub> createState() => _State();
}

class _State extends State<advhomesub> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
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
        "Advocate Dashboard",
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      backgroundColor: const Color(0xFF2D1B69),
      elevation: 4,
      shadowColor: const Color(0xFFEC407A).withOpacity(0.3),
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
          image: AssetImage('assets/images/legal_bg2.jpg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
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
              Color(0xFF4A148C).withOpacity(0.1),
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
          image: AssetImage('assets/images/judicial.jpg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.3),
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
        color: const Color(0xFF2D1B69).withOpacity(0.85),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(2, 0),
          ),
        ],
        border: Border(
          right: BorderSide(
            color: Color(0xFFEC407A).withOpacity(0.3),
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
                  const Color(0xFF4A148C),
                  const Color(0xFFEC407A),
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
                      Icons.gavel_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Advocate Panel",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Dashboard",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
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
      backgroundColor: const Color(0xFF2D1B69).withOpacity(0.85),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2D1B69),
              Color(0xFF3D2573),
              Color(0xFF4A148C),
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
                    const Color(0xFF4A148C),
                    const Color(0xFFEC407A),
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
                        Icons.gavel_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Advocate Panel",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Legal Services System",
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
        title: "Home",
        color: const Color(0xFFEC407A),
        onTap: () => _navigateTo(context, advhome()),
      ),
      _buildMenuItem(
        icon: Icons.person_rounded,
        title: "Profile",
        color: const Color(0xFFAB47BC),
        onTap: () => _navigateTo(context, viewprofile()),
      ),
      _buildMenuItem(
        icon: Icons.cases_rounded,
        title: "Cases",
        color: const Color(0xFF7E57C2),
        onTap: () => _navigateTo(context, viewcases()),
      ),
      _buildMenuItem(
        icon: Icons.verified_user_rounded,
        title: "Handling Cases",
        color: const Color(0xFFBA68C8),
        onTap: () => _navigateTo(context, viewrequestverify()),
      ),
      _buildMenuItem(
        icon: Icons.request_page_rounded,
        title: "Request History",
        color: const Color(0xFFE91E63),
        onTap: () => _navigateTo(context, viewrequestsend()),
      ),
      _buildMenuItem(
        icon: Icons.feedback_rounded,
        title: "Feedback",
        color: const Color(0xFFCE93D8),
        onTap: () => _navigateTo(context, AdvFeedbackApp()),
      ),
      _buildMenuItem(
        icon: Icons.chat_bubble_rounded,
        title: "Chatbot",
        color: const Color(0xFF9575CD),
        onTap: () => _navigateTo(context, MyChatboyApp()),
      ),
      _buildMenuItem(
        icon: Icons.lock_rounded,
        title: "Password",
        color: const Color(0xFF8E24AA),
        onTap: () => _navigateTo(context, changepassword()),
      ),
      const SizedBox(height: 20),
      const Divider(height: 1, color: Color(0xFFEC407A)),
      const SizedBox(height: 20),
      _buildMenuItem(
        icon: Icons.logout_rounded,
        title: "Logout",
        color: const Color(0xFFF48FB1),
        onTap: () => _navigateTo(context, LoginScreen()),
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
        color: const Color(0xFF3D2573).withOpacity(0.4),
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
            const Color(0xFF4A148C).withOpacity(0.6),
            const Color(0xFFEC407A).withOpacity(0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEC407A).withOpacity(0.4),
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
              Icons.gavel_rounded,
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
                  "Welcome to Advocate Dashboard",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Manage your legal cases and clients efficiently",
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
              title: "Profile",
              subtitle: "View Details",
              icon: Icons.person_rounded,
              color: const Color(0xFFAB47BC),
              onTap: () => _navigateTo(context, viewprofile()),
            ),
            _buildStatCard(
              title: "Cases",
              subtitle: "Manage All",
              icon: Icons.cases_rounded,
              color: const Color(0xFF7E57C2),
              onTap: () => _navigateTo(context, viewcases()),
            ),
            _buildStatCard(
              title: "Handling",
              subtitle: "Active Cases",
              icon: Icons.verified_user_rounded,
              color: const Color(0xFFBA68C8),
              onTap: () => _navigateTo(context, viewrequestverify()),
            ),
            _buildStatCard(
              title: "Requests",
              subtitle: "View History",
              icon: Icons.request_page_rounded,
              color: const Color(0xFFE91E63),
              onTap: () => _navigateTo(context, viewrequestsend()),
            ),
            _buildStatCard(
              title: "Feedback",
              subtitle: "Client Reviews",
              icon: Icons.feedback_rounded,
              color: const Color(0xFFCE93D8),
              onTap: () => _navigateTo(context, AdvFeedbackApp()),
            ),
            _buildStatCard(
              title: "Chatbot",
              subtitle: "AI Assistant",
              icon: Icons.chat_bubble_rounded,
              color: const Color(0xFF9575CD),
              onTap: () => _navigateTo(context, MyChatboyApp()),
            ),
            _buildStatCard(
              title: "Security",
              subtitle: "Change Password",
              icon: Icons.lock_rounded,
              color: const Color(0xFF8E24AA),
              onTap: () => _navigateTo(context, changepassword()),
            ),
            _buildStatCard(
              title: "Logout",
              subtitle: "Exit System",
              icon: Icons.logout_rounded,
              color: const Color(0xFFF48FB1),
              onTap: () => _navigateTo(context, LoginScreen()),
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
        color: const Color(0xFF3D2573).withOpacity(0.5),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: color.withOpacity(0.3),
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
        color: const Color(0xFF3D2573).withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFEC407A).withOpacity(0.3),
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
                        color: const Color(0xFF8E24AA).withOpacity(0.4),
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
                      backgroundColor: const Color(0xFF8E24AA),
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

  void _navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }
}
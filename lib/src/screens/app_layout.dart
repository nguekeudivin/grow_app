import 'package:grow/src/config/app_colors.dart';
import 'package:grow/src/screens/home_screen/home_screen_2.dart';
import 'package:grow/src/screens/login/login_screen.dart';
import 'package:grow/src/screens/projects/projects_screen.dart';
import 'package:grow/src/services/app_service.dart';
import 'package:grow/src/services/connexion_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppLayout extends StatefulWidget {
  @override
  State<AppLayout> createState() => _AppLayoutState();
}

class _AppLayoutState extends State<AppLayout> {
  static final List<Widget> _pages = <Widget>[
    const HomeScreen2(), // 0
    const ProjectsScreen(), // 1

    // const ProfileScreen(), //5
  ];

  @override
  void initState() {
    super.initState();

    // Check login status.
    Future.delayed(Duration.zero, () async {
      // Check login status.
      ConnexionService connService = ConnexionService();

      connService.checkConnexionStatus().then((status) {
        if (!status) {
          connService.logout();
          Navigator.push(
            // ignore: use_build_context_synchronously
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
          );
        }
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ConnexionProvider>(context, listen: false).loadConnexion();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppLayoutNavigationProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: _pages[provider.active],
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: AppColors.primary,
            type: BottomNavigationBarType.fixed,
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.business),
                label: 'Projects',
              ),
            ],
            currentIndex: provider.active,
            selectedItemColor: AppColors.secondaryLight,
            unselectedItemColor: Colors.white,
            onTap: (index) {
              provider.setActive(index);
            },
          ),
        );
      },
    );
  }
}

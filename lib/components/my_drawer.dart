import 'package:flutter/material.dart';

import '../pages/setting_page.dart';
import '../services/auth/auth_services.dart';
class MyDrawer extends StatelessWidget {
  void logout(){
    // get auth service
    final _auth = AuthServices();
    _auth.signOut();
  }
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Column(
               children: [
                 DrawerHeader(child: Center(
                     child: Icon(Icons.message,
                       color: Theme.of(context).colorScheme.primary,
                       size: 40,)),
                 ),
                 // home list tile
                 Padding(
                   padding: const EdgeInsets.only(left: 25.0),
                   child: ListTile(
                     title: Text("H O M E",style: TextStyle(
                         color: Theme.of(context).colorScheme.primary
                     ),),
                     leading: Icon(Icons.home,
                         color: Theme.of(context).colorScheme.primary),
                     onTap: (){
                       // pop the drawer
                       Navigator.pop(context);
                     },
                   ),
                 ),

                 // setting tile
                 Padding(
                   padding: const EdgeInsets.only(left: 25.0),
                   child: ListTile(
                     title: Text("S E T T I N G",
                       style: TextStyle(
                           color: Theme.of(context).colorScheme.primary
                       ),),
                     leading: Icon(Icons.settings,
                       color: Theme.of(context).colorScheme.primary,),
                     onTap: (){
                       // pop the drawer
                       Navigator.pop(context);

                       // navigate to setting page
                       Navigator.push(context, MaterialPageRoute(builder: (context) => SettingPage(),));
                     },
                   ),
                 ),
               ],
             ),
        // Logout tile
        Padding(
          padding: const EdgeInsets.only(left: 25.0, bottom: 25),
          child: ListTile(
            title: Text("L O G O U T",
              style: TextStyle(
                  color: Theme.of(context).colorScheme.primary
              ),),
            leading: Icon(Icons.logout,
              color: Theme.of(context).colorScheme.primary,),
            onTap: logout,
          ),
        ),
      ],
      ),
    );
  }
}

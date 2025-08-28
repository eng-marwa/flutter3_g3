import 'package:flutter/material.dart';
import 'package:flutter3_g3/ui_model/ui_constants.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  List<Widget> pages = [
    Center(child: Text('Home Page')),
    Center(child: Text('Notifications Page')),
    Center(child: Text('Settings Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColors[_selectedIndex],
      body: navItems[_selectedIndex].page,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: navItems
                  .map(
                    (e) => Expanded(
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            _selectedIndex = navItems.indexOf(e);
                          });
                        },
                        icon: Icon(
                          e.icon,
                          color: _selectedIndex == navItems.indexOf(e)
                              ? Colors.white
                              : Colors.white70,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),

            Row(
              children: navItems
                  .map(
                    (e) => Expanded(
                      child: AnimatedContainer(margin: EdgeInsets.symmetric(horizontal: 50),
                        height: 6,
                        duration: Duration(seconds: 1),
                        curve: Curves.easeIn,
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
                          color: _selectedIndex == navItems.indexOf(e)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

/*
 BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        fixedColor: Colors.blueGrey,
        unselectedItemColor: Colors.blueGrey[200],
        showSelectedLabels: true,
        showUnselectedLabels: true,
        currentIndex: _selectedIndex,
        items: navItems
            .map(
              (e) =>
              BottomNavigationBarItem(icon: Icon(e.icon), label: e.title),
        )
            .toList(),
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
      ),

      ---------------------------------------------
      NavigationBar(
        indicatorColor: Colors.indigo[200],
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        destinations: navItems
            .map(
              (e) => NavigationDestination(icon: Icon(e.icon), label: e.title),
            )
            .toList(),
      ),
      ---------------------------------------------
      Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: Row(
          children: navItems
              .map(
                (e) => Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _selectedIndex = navItems.indexOf(e);
                          });
                        },
                        icon: Icon(
                          e.icon,
                          color: _selectedIndex == navItems.indexOf(e)
                              ? Colors.white
                              : Colors.white70,
                        ),
                      ),
                      _selectedIndex == navItems.indexOf(e)?Container(
                        width: 24,
                        height: 4,
                        padding: EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                        ),
                      ):SizedBox(height: 8),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
 */

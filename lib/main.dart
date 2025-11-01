import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

TextTheme buildTextTheme(TextTheme base) {
  return base.copyWith(
    headlineMedium: base.headlineMedium!.copyWith(
      fontFamily: 'Roboto', 
      fontSize: 28.0,
      fontWeight: FontWeight.w800,
      color: Colors.black,
    ),
    titleLarge: base.titleLarge!.copyWith(
      fontFamily: 'Roboto',
      fontSize: 20.0,
      fontWeight: FontWeight.w700,
      color: Colors.black,
    ),
    bodyMedium: base.bodyMedium!.copyWith(
      fontFamily: 'Roboto',
      fontSize: 14.0,
      fontWeight: FontWeight.w400,
      color: Colors.black54,
      height: 1.5,
    ),
    labelSmall: base.labelSmall!.copyWith(
      fontFamily: 'Roboto',
      fontSize: 12.0,
      fontWeight: FontWeight.w600,
      color: Colors.grey[600],
    ),
  );
}

enum TabSelection { latest, saved }

class CustomSegmentedControl extends StatefulWidget {
  @override
  _CustomSegmentedControlState createState() => _CustomSegmentedControlState();
}

class _CustomSegmentedControlState extends State<CustomSegmentedControl> {
  TabSelection _selectedTab = TabSelection.latest;
  
  void _updateSelection(TabSelection selection) {
    setState(() {
      _selectedTab = selection;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(30),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tabWidth = constraints.maxWidth / 2;
          
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                left: _selectedTab == TabSelection.latest ? 0 : tabWidth,
                top: 0,
                bottom: 0,
                width: tabWidth,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              
              Row(
                children: [
                  _buildTabItem(
                    title: 'Latest',
                    isSelected: _selectedTab == TabSelection.latest,
                    onTap: () => _updateSelection(TabSelection.latest),
                  ),
                  _buildTabItem(
                    title: 'Saved',
                    isSelected: _selectedTab == TabSelection.saved,
                    onTap: () => _updateSelection(TabSelection.saved),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.black : Colors.grey[600],
            ),
            child: Text(title),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: buildTextTheme(ThemeData.light().textTheme),
        useMaterial3: true,
      ),
      home: NewsDetailPage(),
    );
  }
}

class NewsDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Friday, 29 April',
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 4.0),
            Text(
              'Read the latest stories or browse saved list',
              style: textTheme.bodyMedium!.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: CustomSegmentedControl(),
            ),
            const SizedBox(height: 24.0),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  'assets/images/xona.png', 
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                Text(
                  'SPACES',
                  style: textTheme.labelSmall!.copyWith(
                    color: const Color.fromARGB(255, 59, 85, 218),
                    letterSpacing: 1.0,
                  ),
                ),
                Text(
                  ' 2 hours ago',
                  style: textTheme.labelSmall!.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4.0),
            Text(
              'Enveloping lounge chairs and lightweight office chairs from Arper feature on Dezeen Showroom',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 8.0),
            Row(
              children: [
                Text('2 min read', style: textTheme.labelSmall),
                const Text(' · ', style: TextStyle(color: Colors.grey)),
                Text(
                  'Designership',
                  style: textTheme.labelSmall!.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.send_outlined, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                const Icon(
                  CupertinoIcons.bookmark,
                  size: 20,
                  color: Colors.grey,
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Text(
              'Italian brand Arper has presented a selection of contemporary lounge chairs for the home and office on Dezeen Showroom, including a semi-spherical bowl chair and minimalist armchairs.',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

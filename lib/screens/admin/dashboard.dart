
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:travel_dna/core/utilitis/theme.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int selectedIndex = 0;

  final Color darkGreen = AppColors.primaryColor;
  final Color gold = AppColors.secondaryColor;
  final Color backgroundColor = AppColors.backgroundColor;

  final List<String> menuItems = [
    'Dashboard',
    'Manage Users',
    'Manage Destinations',
    'Manage Tour Guides',
    'Bookings',
    'Reviews',
    'AI Recommendations',
    'Settings',
  ];

  final List<IconData> menuIcons = [
    Icons.dashboard,
    Icons.people,
    Icons.place,
    Icons.tour,
    Icons.book_online,
    Icons.star,
    Icons.auto_awesome,
    Icons.settings,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isDesktop = constraints.maxWidth >= 1000;

        return Scaffold(
          backgroundColor: backgroundColor,

          drawer: isDesktop
              ? null
              : Drawer(
                  width: constraints.maxWidth < 600 ? 260 : 290,
                  child: buildSidebar(),
                ),

          body: Row(
            children: [
              // DESKTOP SIDEBAR
              if (isDesktop)
                SizedBox(
                  width: 250,
                  child: buildSidebar(),
                ),

              // MAIN CONTENT
              Expanded(
                child: Column(
                  children: [
                    buildTopBar(isDesktop),

                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, contentConstraints) {
                          double width = contentConstraints.maxWidth;

                          return SingleChildScrollView(
                            padding: EdgeInsets.all(
                              width < 400 ? 12 : 20,
                            ),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                buildWelcomeBanner(width),

                                const SizedBox(height: 25),

                                buildStatisticsCards(width),

                                const SizedBox(height: 25),

                                buildDashboardSections(width),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // SIDEBAR

  Widget buildSidebar() {
    return Material(
      color: darkGreen,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 25),

            const Icon(
              Icons.travel_explore,
              color: Colors.white,
              size: 45,
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'AI Travel DNA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // MENU ITEMS
            ...List.generate(menuItems.length, (index) {
              bool isSelected = selectedIndex == index;

              return Material(
                color: isSelected
                    ? Colors.white.withOpacity(0.12)
                    : Colors.transparent,
                child: ListTile(
                  leading: Icon(
                    menuIcons[index],
                    color: isSelected ? gold : Colors.white70,
                  ),
                  title: Text(
                    menuItems[index],
                    style: TextStyle(
                      color: isSelected ? gold : Colors.white,
                      fontSize: 14,
                    ),
                  ),
                  selected: isSelected,
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });

                    if (Scaffold.of(context).hasDrawer &&
                        Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                ),
              );
            }),

            const Divider(
              color: Colors.white24,
              indent: 15,
              endIndent: 15,
            ),

            // LOGOUT
            Material(
              color: Colors.transparent,
              child: ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: Colors.white,
                ),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Get.offAllNamed('/login');
                },
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  // TOP BAR

  Widget buildTopBar(bool isDesktop) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      color: const Color(0xFFFFF9EF),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: darkGreen,
                  ),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

          const Expanded(
            child: Text(
              'Admin Dashboard',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),

          const Icon(
            Icons.notifications_none,
            size: 26,
          ),

          const SizedBox(width: 15),

          CircleAvatar(
            backgroundColor: darkGreen,
            child: const Icon(
              Icons.person,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // WELCOME BANNER

  Widget buildWelcomeBanner(double screenWidth) {
    bool isWide = screenWidth >= 750;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: isWide
          ? Row(
              children: [
                Expanded(
                  child: welcomeText(),
                ),

                const SizedBox(width: 20),

                SizedBox(
                  width: screenWidth < 900 ? 220 : 280,
                  height: 220,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: welcomeImage(),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                welcomeText(),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 180,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: welcomeImage(),
                  ),
                ),
              ],
            ),
    );
  }

  // WELCOME TEXT

  Widget welcomeText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Welcome Back, Admin!',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          'Manage your Punjab tourism platform\nand explore travel insights.',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 15,
            height: 1.5,
          ),
        ),

        const SizedBox(height: 15),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: gold,
            foregroundColor: darkGreen,
          ),
          onPressed: () {},
          child: const Text('Explore Dashboard'),
        ),
      ],
    );
  }

  // WELCOME IMAGE

  Widget welcomeImage() {
    return Image.network(
      'https://images.unsplash.com/photo-1587474260584-136574528ed5?w=900',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.white12,
          child: const Center(
            child: Icon(
              Icons.mosque,
              color: Colors.white,
              size: 70,
            ),
          ),
        );
      },
    );
  }

  // STATISTICS CARDS

  Widget buildStatisticsCards(double width) {
    int columns = width < 380
        ? 1
        : width < 700
            ? 2
            : width < 1100
                ? 3
                : 4;

    double cardHeight = width < 380 ? 120 : 135;

    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      mainAxisExtent: cardHeight,
      children: [
        statCard(
          'Total Users',
          '1,250',
          Icons.people,
          Colors.blue,
        ),
        statCard(
          'Destinations',
          '85',
          Icons.place,
          AppColors.secondaryColor,
        ),
        statCard(
          'Bookings',
          '320',
          Icons.book_online,
          AppColors.primaryColor,
        ),
        statCard(
          'Tour Guides',
          '45',
          Icons.tour,
          Colors.purple,
        ),
      ],
    );
  }

  // SINGLE STAT CARD

  Widget statCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9EF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 28,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF77766D),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // DASHBOARD SECTIONS

  Widget buildDashboardSections(double width) {
    bool sideBySide = width >= 850;

    return Column(
      children: [
        if (sideBySide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: statisticsSection(),
              ),

              const SizedBox(width: 20),

              Expanded(
                child: destinationsSection(),
              ),
            ],
          )
        else ...[
          statisticsSection(),

          const SizedBox(height: 20),

          destinationsSection(),
        ],

        const SizedBox(height: 25),

        if (sideBySide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: bookingsSection(),
              ),

              const SizedBox(width: 20),

              Expanded(
                child: reviewsSection(),
              ),
            ],
          )
        else ...[
          bookingsSection(),

          const SizedBox(height: 20),

          reviewsSection(),
        ],
      ],
    );
  }

  // STATISTICS SECTION

  Widget statisticsSection() {
    return sectionContainer(
      'Travel Statistics',
      SizedBox(
        height: 180,
        child: Center(
          child: Icon(
            Icons.bar_chart,
            size: 100,
            color: darkGreen,
          ),
        ),
      ),
    );
  }

  // POPULAR DESTINATIONS

  Widget destinationsSection() {
    return sectionContainer(
      'Popular Destinations',
      Column(
        children: [
          destinationCard(
            'Lahore Fort',
            'https://upload.wikimedia.org/wikipedia/commons/7/74/Alamgiri_Gate_-_Lahore_Fort_entrance_with_Pakistani_Flag.jpg',
          ),

          destinationCard(
            'Badshahi Mosque',
            'https://images.unsplash.com/photo-1587474260584-136574528ed5?w=500',
          ),

          destinationCard(
            'Murree Hills',
            'https://upload.wikimedia.org/wikipedia/commons/thumb/b/bd/Murree%2C_Kashmir_Point.jpg/1280px-Murree%2C_Kashmir_Point.jpg',
          ),

          destinationCard(
            'Shalimar Gardens',
            'https://upload.wikimedia.org/wikipedia/commons/thumb/4/47/Shalimar_Gardens.jpg/1024px-Shalimar_Gardens.jpg',
          ),
        ],
      ),
    );
  }

  // DESTINATION CARD

  Widget destinationCard(String name, String imageUrl) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 85,
            height: 70,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.backgroundColor,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: AppColors.primaryColor,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // RECENT BOOKINGS

  Widget bookingsSection() {
    return sectionContainer(
      'Recent Bookings',
      const Column(
        children: [
          Material(
            color: Color(0xFFFFF9EF),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              leading: CircleAvatar(
                backgroundColor: AppColors.backgroundColor,
                child: Icon(
                  Icons.person,
                  color: AppColors.primaryColor,
                ),
              ),
              title: Text('Ali Ahmed'),
              subtitle: Text('Lahore Tour'),
              trailing: Text(
                'Confirmed',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                ),
              ),
            ),
          ),

          Material(
            color: Color(0xFFFFF9EF),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              leading: CircleAvatar(
                backgroundColor: AppColors.backgroundColor,
                child: Icon(
                  Icons.person,
                  color: AppColors.primaryColor,
                ),
              ),
              title: Text('Sara Khan'),
              subtitle: Text('Murree Tour'),
              trailing: Text(
                'Pending',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LATEST REVIEWS

  Widget reviewsSection() {
    return sectionContainer(
      'Latest Reviews',
      const Column(
        children: [
          Material(
            color: Color(0xFFFFF9EF),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              leading: Icon(
                Icons.star,
                color: AppColors.secondaryColor,
              ),
              title: Text('Great experience!'),
              subtitle: Text('Lahore Fort tour'),
            ),
          ),

          Material(
            color: Color(0xFFFFF9EF),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 4),
              leading: Icon(
                Icons.star,
                color: AppColors.secondaryColor,
              ),
              title: Text('Beautiful place!'),
              subtitle: Text('Murree trip'),
            ),
          ),
        ],
      ),
    );
  }

  // COMMON SECTION CONTAINER

  Widget sectionContainer(String title, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9EF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primaryColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          child,
        ],
      ),
    );
  }
}

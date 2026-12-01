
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
              if (isDesktop)
                SizedBox(
                  width: 250,
                  child: buildSidebar(),
                ),

              Expanded(
                child: Column(
                  children: [
                    buildTopBar(isDesktop),

                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildWelcomeBanner(constraints.maxWidth),

                            const SizedBox(height: 25),

                            buildStatisticsCards(constraints.maxWidth),

                            const SizedBox(height: 25),

                            buildDashboardSections(constraints.maxWidth),
                          ],
                        ),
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
    return Container(
      color: darkGreen,
      child: Column(
        children: [
          const SizedBox(height: 30),

          const Icon(
            Icons.travel_explore,
            color: Colors.white,
            size: 45,
          ),

          const SizedBox(height: 10),

          const Text(
            'AI Travel DNA',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 35),

          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedIndex == index;

                return ListTile(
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

                    if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                );
              },
            ),
          ),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.white),
            ),
            onTap: () {
              Get.offAllNamed('/login');
            },
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  // TOP BAR

  Widget buildTopBar(bool isDesktop) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: const Color(0xFFFFF9EF),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  icon: Icon(Icons.menu, color: darkGreen),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

          const Text(
            'Admin Dashboard',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),

          const Spacer(),

          const Icon(Icons.notifications_none, size: 26),

          const SizedBox(width: 15),

          CircleAvatar(
            backgroundColor: darkGreen,
            child: const Icon(Icons.person, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // WELCOME BANNER

  Widget buildWelcomeBanner(double screenWidth) {
    bool isMobile = screenWidth < 600;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: darkGreen,
        borderRadius: BorderRadius.circular(15),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                welcomeText(),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 180,
                  child: welcomeImage(),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: welcomeText(),
                ),

                const SizedBox(width: 20),

                SizedBox(
                  width: screenWidth < 1000 ? 250 : 320,
                  height: 220,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: welcomeImage(),
                  ),
                ),
              ],
            ),
    );
  }

  Widget welcomeText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
    int columns = width < 600 ? 2 : width < 1000 ? 3 : 4;

    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: width < 600 ? 1.5 : 1.8,
      children: [
        statCard('Total Users', '1,250', Icons.people, Colors.blue),
        statCard('Destinations', '85', Icons.place, AppColors.secondaryColor),
        statCard('Bookings', '320', Icons.book_online, AppColors.primaryColor),
        statCard('Tour Guides', '45', Icons.tour, Colors.purple),
      ],
    );
  }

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
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          Text(
            title,
            style: const TextStyle(color: Color(0xFF77766D)),
          ),
        ],
      ),
    );
  }

  // DASHBOARD SECTIONS

  Widget buildDashboardSections(double width) {
    bool sideBySide = width >= 700;

    return Column(
      children: [
        if (sideBySide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: statisticsSection()),
              const SizedBox(width: 20),
              Expanded(child: destinationsSection()),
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
              Expanded(child: bookingsSection()),
              const SizedBox(width: 20),
              Expanded(child: reviewsSection()),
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

  // POPULAR DESTINATIONS WITH PUNJAB PICTURES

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

  Widget bookingsSection() {
    return sectionContainer(
      'Recent Bookings',
      const Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.backgroundColor,
              child: Icon(Icons.person, color: AppColors.primaryColor),
            ),
            title: Text('Ali Ahmed'),
            subtitle: Text('Lahore Tour'),
            trailing: Text('Confirmed'),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.backgroundColor,
              child: Icon(Icons.person, color: AppColors.primaryColor),
            ),
            title: Text('Sara Khan'),
            subtitle: Text('Murree Tour'),
            trailing: Text('Pending'),
          ),
        ],
      ),
    );
  }

  Widget reviewsSection() {
    return sectionContainer(
      'Latest Reviews',
      const Column(
        children: [
          ListTile(
            leading: Icon(Icons.star, color: AppColors.secondaryColor),
            title: Text('Great experience!'),
            subtitle: Text('Lahore Fort tour'),
          ),
          ListTile(
            leading: Icon(Icons.star, color: AppColors.secondaryColor),
            title: Text('Beautiful place!'),
            subtitle: Text('Murree trip'),
          ),
        ],
      ),
    );
  }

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


import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  static const Color green = Color(0xFF174F3D);
  static const Color cream = Color(0xFFF7F6F0);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;

        bool isMobile = width < 600;
        bool isTablet = width >= 600 && width < 1000;

        return Scaffold(
          backgroundColor: cream,

          drawer: isMobile
              ? Drawer(
                  backgroundColor: cream,
                  child: sidebar(false),
                )
              : null,

          appBar: isMobile
              ? AppBar(
                  backgroundColor: cream,
                  elevation: 0,
                  title: const Text(
                    "AI Travel DNA",
                    style: TextStyle(
                      color: green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  iconTheme: const IconThemeData(color: green),
                )
              : null,

          body: Row(
            children: [
              if (!isMobile) sidebar(isTablet),

              Expanded(
                child: dashboardContent(
                  context,
                  isMobile,
                  isTablet,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // SIDEBAR
  Widget sidebar(bool compact) {
    return Container(
      width: compact ? 75 : 190,
      color: cream,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compact)
            const Text(
              "✨ AI Travel DNA",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            )
          else
            const Icon(Icons.travel_explore, color: green),

          const SizedBox(height: 30),

          if (!compact)
            const Text(
              "DISCOVER",
              style: TextStyle(fontSize: 10),
            ),

          const SizedBox(height: 15),

          sidebarItem(Icons.dashboard, "Dashboard", true, compact),
          sidebarItem(Icons.add, "Plan a Trip", false, compact),
          sidebarItem(Icons.travel_explore, "Explore Places", false, compact),
          sidebarItem(Icons.map, "My Travel DNA", false, compact),
          sidebarItem(Icons.checklist, "My Trips", false, compact),
          sidebarItem(Icons.favorite, "Favorites", false, compact),
          sidebarItem(Icons.smart_toy, "AI Assistant", false, compact),

          const Spacer(),

          sidebarItem(Icons.settings, "Settings", false, compact),
          sidebarItem(Icons.logout, "Logout", false, compact),
        ],
      ),
    );
  }

  // SIDEBAR ITEM
  Widget sidebarItem(
    IconData icon,
    String title,
    bool selected,
    bool compact,
  ) {
    return Tooltip(
      message: compact ? title : "",
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? green : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          mainAxisAlignment: compact
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 17,
              color: selected ? Colors.white : green,
            ),

            if (!compact) ...[
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 10,
                    color: selected ? Colors.white : green,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // MAIN DASHBOARD CONTENT
  Widget dashboardContent(
    BuildContext context,
    bool isMobile,
    bool isTablet,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double padding = isMobile ? 15 : 25;

        return SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Flexible(
                    child: Text(
                      "YOUR PERSONAL TRAVEL SPACE",
                      style: TextStyle(fontSize: 10),
                    ),
                  ),

                  if (!isMobile)
                    const Text(
                      "Search anything...   Ayesha Khan",
                      style: TextStyle(fontSize: 10),
                    ),
                ],
              ),

              const SizedBox(height: 30),

              // GREETING
              const Text(
                "YOUR NEXT CHAPTER",
                style: TextStyle(
                  color: green,
                  fontSize: 10,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                "Good morning, Ayesha.",
                style: TextStyle(
                  fontSize: isMobile ? 21 : 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "A new memory is closer than you think. "
                "Where will you journey next?",
                style: TextStyle(fontSize: 11),
              ),

              const SizedBox(height: 25),

              // TRAVEL DNA AND FOOTPRINT
              if (isMobile)
                Column(
                  children: [
                    travelDNA(),
                    const SizedBox(height: 15),
                    travelFootprint(),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: travelDNA(),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: travelFootprint(),
                    ),
                  ],
                ),

              const SizedBox(height: 25),

              // SAVED TRIP
              const Text(
                "Saved for your next escape",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              savedTrip(isMobile),

              const SizedBox(height: 25),

              // DESTINATIONS
              const Text(
                "Picked for your personality",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // RESPONSIVE DESTINATION CARDS
              LayoutBuilder(
                builder: (context, box) {
                  int columns = isMobile ? 2 : isTablet ? 2 : 3;

                  double spacing = 12;

                  double cardWidth =
                      (box.maxWidth - (spacing * (columns - 1))) /
                          columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      destinationCard(
                        "Rohtas Fort",
                        "Punjab • History",
                        Icons.castle,
                        "https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?w=800",
                        cardWidth,
                      ),

                      destinationCard(
                        "Soon Valley",
                        "Punjab • Nature",
                        Icons.landscape,
                        "https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=800",
                        cardWidth,
                      ),

                      destinationCard(
                        "Noor Mahal",
                        "Bahawalpur • Culture",
                        Icons.account_balance,
                        "https://images.unsplash.com/photo-1564507592333-c60657eea523?w=800",
                        cardWidth,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 25),

              // BOTTOM SECTION
              if (isMobile)
                Column(
                  children: [
                    recentlyViewed(),
                    const SizedBox(height: 15),
                    favorites(),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(child: recentlyViewed()),
                    const SizedBox(width: 15),
                    Expanded(child: favorites()),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  // TRAVEL DNA CARD
  Widget travelDNA() {
    return Container(
      width: double.infinity,
      height: 150,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: green,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "YOUR TRAVEL DNA",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),

          SizedBox(height: 15),

          Text(
            "History Explorer.\nNature Lover.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 8),

          Text(
            "Thoughtful journeys. Rich stories.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // TRAVEL FOOTPRINT
  Widget travelFootprint() {
    return Container(
      width: double.infinity,
      height: 150,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Your travel footprint",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),

          SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("12", style: TextStyle(fontSize: 20)),
              Text("08", style: TextStyle(fontSize: 20)),
              Text("04", style: TextStyle(fontSize: 20)),
            ],
          ),

          SizedBox(height: 8),

          Text(
            "Trips       Places       Cities",
            style: TextStyle(fontSize: 9),
          ),
        ],
      ),
    );
  }

  // SAVED TRIP CARD WITH IMAGE.NETWORK
  Widget savedTrip(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: isMobile ? 85 : 110,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                "https://images.unsplash.com/photo-1587474260584-136574528ed5?w=800",
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.brown.shade300,
                    child: const Icon(
                      Icons.account_balance,
                      size: 40,
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "UPCOMING TRIP",
                  style: TextStyle(
                    color: green,
                    fontSize: 9,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "Lahore heritage escape",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "3 days • Lahore • Pakistan",
                  style: TextStyle(fontSize: 10),
                ),

                SizedBox(height: 5),

                Text(
                  "View itinerary →",
                  style: TextStyle(
                    color: green,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // DESTINATION CARD WITH IMAGE.NETWORK
  Widget destinationCard(
    String title,
    String subtitle,
    IconData icon,
    String imageUrl,
    double width,
  ) {
    return Container(
      width: width,
      height: 190,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 90,
                  color: const Color(0xFFE8F0E8),
                  child: Icon(
                    icon,
                    size: 35,
                    color: green,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 9),
          ),

          const SizedBox(height: 5),

          const Text(
            "Explore →",
            style: TextStyle(
              color: green,
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  // RECENTLY VIEWED WITH IMAGE
  Widget recentlyViewed() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Recently viewed",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              "https://images.unsplash.com/photo-1564121211835-e88c852648ab?w=800",
              width: double.infinity,
              height: 110,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 110,
                  color: const Color(0xFFE8F0E8),
                  child: const Icon(
                    Icons.mosque,
                    size: 40,
                    color: green,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Badshahi Mosque • Lahore",
            style: TextStyle(fontSize: 11),
          ),

          const SizedBox(height: 8),

          const Text(
            "Continue exploring →",
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }

  // FAVORITES
  Widget favorites() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Favorite destinations",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 10),

          Text(
            "6 beautiful places on your shortlist",
            style: TextStyle(fontSize: 11),
          ),

          SizedBox(height: 8),

          Text(
            "View Favorites →",
            style: TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

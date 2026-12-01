import 'package:material_ui/material_ui.dart';

void main() => runApp(const TravelDNAApp());

const green = Color(0xFF0B4A32);
const lightGreen = Color(0xFFEAF3EC);
const accentGreen = Color(0xFF0B6B44);

class TravelDNAApp extends StatelessWidget {
  const TravelDNAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TravelDashboard(),
    );
  }
}

class TravelDashboard extends StatelessWidget {
  const TravelDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final mobile = width < 600;
        final tablet = width >= 600 && width < 1024;
        final desktop = width >= 1024;

        return Scaffold(
          backgroundColor: lightGreen,

          drawer: desktop ? null : Drawer(
            backgroundColor: green,
            child: const Sidebar(),
          ),

          body: Row(
            children: [
              if (desktop)
                const SizedBox(
                  width: 265,
                  child: Sidebar(),
                ),

              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(mobile ? 12 : 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // TOP BAR
                      Row(
                        children: [
                          if (!desktop)
                            Builder(
                              builder: (context) => IconButton(
                                icon: const Icon(Icons.menu),
                                onPressed: () =>
                                    Scaffold.of(context).openDrawer(),
                              ),
                            ),

                          const Text(
                            'Dashboard',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          if (!mobile)
                            SizedBox(
                              width: tablet ? 170 : 300,
                              height: 42,
                              child: const TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search travelers, tours...',
                                  prefixIcon: Icon(Icons.search),
                                  filled: true,
                                  fillColor: Colors.white,
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),

                          const SizedBox(width: 10),

                          const Icon(Icons.notifications_none, size: 27),

                          const SizedBox(width: 10),

                          const CircleAvatar(
                            radius: 20,
                            child: Icon(Icons.person),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // WELCOME
                      Text(
                        'Welcome back, Guide Sneha Ejaz',
                        style: TextStyle(
                          fontSize: mobile ? 23 : 30,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0B3D1E),
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Heritage Explorer Specialist • Punjab-Based AI Travel Planner',
                        style: TextStyle(fontSize: 13),
                      ),

                      const SizedBox(height: 20),

                      // STATISTICS
                      ResponsiveGrid(
                        columns: mobile ? 2 : 4,
                        ratio: mobile ? 1.3 : tablet ? 1.25 : 1.35,
                        children: const [
                          StatCard('🧳', 'My Tours', '12',
                              '+2 this month'),
                          StatCard('👥', 'AI Matches', '3 New',
                              'Ready to review', dark: true),
                          StatCard('💰', 'Total Earnings',
                              'Rs 85,000', '+12% this month'),
                          StatCard('⭐', 'Rating', '4.8',
                              '124 reviews'),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // MAIN SECTIONS
                      ResponsiveGrid(
                        columns: mobile ? 1 : tablet ? 2 : 3,
                        ratio: mobile ? 2.1 : tablet ? 1.4 : 1.3,
                        children: const [
                          MatchCard(),
                          ScheduleCard(),
                          EarningsCard(),
                          UpcomingCard(),
                          ZonesCard(),
                          ActiveCard(),
                          ReviewsCard(),
                          RecommendationsCard(),
                          PendingCard(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// RESPONSIVE GRID
class ResponsiveGrid extends StatelessWidget {
  final int columns;
  final double ratio;
  final List<Widget> children;

  const ResponsiveGrid({
    super.key,
    required this.columns,
    required this.ratio,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: columns,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: ratio,
      children: children,
    );
  }
}

// SIDEBAR
class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: green,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.explore, color: Colors.white, size: 30),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'AI Travel DNA\nPunjab',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 35),

          ...[
            '🏠  Dashboard',
            '👤  AI Matched Travelers',
            '🧳  My Tours',
            '📋  Tour Requests',
            '💰  My Earnings',
            '📅  My Schedule',
            '⭐  Reviews',
            '👤  Profile',
            '⚙️  Settings',
          ].asMap().entries.map(
            (entry) => Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 7),
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: entry.key == 0
                    ? const Color(0xFF146B4A)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                entry.value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
          ),

          const Spacer(),

          const Row(
            children: [
              CircleAvatar(
                child: Icon(Icons.person),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Sneha Ejaz\nHeritage Explorer Specialist',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// COMMON CARD
class WhiteCard extends StatelessWidget {
  final String title;
  final Widget child;

  const WhiteCard({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

// STAT CARD
class StatCard extends StatelessWidget {
  final String icon;
  final String title;
  final String value;
  final String sub;
  final bool dark;

  const StatCard(
    this.icon,
    this.title,
    this.value,
    this.sub, {
    super.key,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: dark ? accentGreen : Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 7),
          Text(
            title,
            style: TextStyle(
              color: dark ? Colors.white : Colors.black87,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: dark ? Colors.white : green,
              ),
            ),
          ),
          Text(
            sub,
            style: TextStyle(
              fontSize: 11,
              color: dark ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// AI MATCH
class MatchCard extends StatelessWidget {
  const MatchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return WhiteCard(
      title: 'AI Matched Travelers',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 25,
                child: Icon(Icons.person),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Travel DNA — Heritage Explorer\n'
                  'Lahore • 2 Days • Budget Rs 15,000\n'
                  'Food Explorer • Nature Lover',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '97% Match',
            style: TextStyle(
              color: accentGreen,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentGreen,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {},
                  child: const Text('Accept'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Decline'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// SCHEDULE
class ScheduleCard extends StatelessWidget {
  const ScheduleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: "Today's Schedule",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ScheduleItem('08:30 AM', 'Depart from Gujranwala'),
          ScheduleItem('10:15 AM', 'Lahore Fort'),
          ScheduleItem('01:00 PM', 'Badshahi Mosque'),
          ScheduleItem('03:30 PM', 'Food Street'),
        ],
      ),
    );
  }
}

class ScheduleItem extends StatelessWidget {
  final String time;
  final String title;

  const ScheduleItem(this.time, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          const Icon(Icons.circle, color: accentGreen, size: 11),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$time  $title',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// EARNINGS
class EarningsCard extends StatelessWidget {
  const EarningsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Earnings Overview',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📈  Week 1    Week 2    Week 3    Week 4',
            style: TextStyle(fontSize: 12),
          ),
          SizedBox(height: 15),
          Text(
            'Total: Rs 85,000',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text('+12% vs last month',
              style: TextStyle(color: accentGreen)),
        ],
      ),
    );
  }
}

// UPCOMING TOURS
class UpcomingCard extends StatelessWidget {
  const UpcomingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Upcoming Tours',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TourItem('Historical Lahore Tour', 'Oct 26 • 2 Guests', 'Confirmed'),
          TourItem('Potohar Nature Trail', 'Oct 29 • 4 Guests', 'Pending'),
          TourItem('Cultural Heritage Walk', 'Nov 02 • 2 Guests', 'Confirmed'),
        ],
      ),
    );
  }
}

class TourItem extends StatelessWidget {
  final String title;
  final String detail;
  final String status;

  const TourItem(this.title, this.detail, this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(detail, style: const TextStyle(fontSize: 12)),
          Text(
            status,
            style: TextStyle(
              fontSize: 12,
              color: status == 'Pending' ? Colors.orange : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}

// ZONES
class ZonesCard extends StatelessWidget {
  const ZonesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Punjab — 5 Zones Filter',
      child: Wrap(
        spacing: 7,
        runSpacing: 7,
        children: [
          ZoneChip('Central', true),
          ZoneChip('Northern', false),
          ZoneChip('Southern', false),
          ZoneChip('Western', false),
          ZoneChip('Potohar', false),
        ],
      ),
    );
  }
}

class ZoneChip extends StatelessWidget {
  final String title;
  final bool active;

  const ZoneChip(this.title, this.active, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        title,
        style: TextStyle(
          color: active ? Colors.white : green,
          fontSize: 11,
        ),
      ),
      backgroundColor: active ? accentGreen : lightGreen,
      side: BorderSide.none,
    );
  }
}

// ACTIVE TRAVELERS
class ActiveCard extends StatelessWidget {
  const ActiveCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Active Travelers',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('👤 Travel DNA • Lahore'),
          SizedBox(height: 12),
          Text('👤 Adnan • Murree'),
          SizedBox(height: 12),
          Text('👤 Ali • Lahore'),
        ],
      ),
    );
  }
}

// REVIEWS
class ReviewsCard extends StatelessWidget {
  const ReviewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Tourist Reviews',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('★★★★★'),
          Text('"Amazing guide, very knowledgeable!"'),
          Text('- Adnan'),
          SizedBox(height: 12),
          Text('★★★★★'),
          Text('"Great food tour in Lahore!"'),
          Text('- Ali'),
        ],
      ),
    );
  }
}

// RECOMMENDATIONS
class RecommendationsCard extends StatelessWidget {
  const RecommendationsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'AI Recommendations',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('📍 Offer a Food Tour in Lahore'),
          SizedBox(height: 8),
          Text('High demand • 4 travelers searching'),
          SizedBox(height: 14),
          Text('💰 Raise your price to Rs 4,500/day'),
          SizedBox(height: 8),
          Text('Based on your rating'),
        ],
      ),
    );
  }
}

// PENDING APPROVALS
class PendingCard extends StatelessWidget {
  const PendingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const WhiteCard(
      title: 'Pending Approvals',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('👤 Tour Request from Travel DNA'),
          SizedBox(height: 12),
          Text('💳 Payment Approval Rs 8,000'),
          SizedBox(height: 12),
          Text(
            'Pending',
            style: TextStyle(color: Colors.orange),
          ),
        ],
      ),
    );
  }
}
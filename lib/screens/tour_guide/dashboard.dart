import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

// ================= COLORS =================

const Color darkGreen = Color(0xFF193D30);
const Color forestGreen = Color(0xFF285943);
const Color sageGreen = Color(0xFFA8B99A);
const Color cream = Color(0xFFF8F3E8);
const Color beige = Color(0xFFE9DDC9);
const Color orange = Color(0xFFE88B36);
const Color white = Color(0xFFFFFFFF);

// ================= GETX CONTROLLER =================

class TourGuideController extends GetxController {
  RxInt selectedIndex = 0.obs;

  RxString matchStatus = "Pending".obs;

  RxString selectedZone = "Central".obs;

  void changeMenu(int index) {
    selectedIndex.value = index;
  }

  void acceptRequest() {
    matchStatus.value = "Accepted";
  }

  void declineRequest() {
    matchStatus.value = "Declined";
  }

  void changeZone(String zone) {
    selectedZone.value = zone;
  }
}

// ================= DASHBOARD =================

class TourGuideDashboard extends StatefulWidget {
  const TourGuideDashboard({super.key});

  @override
  State<TourGuideDashboard> createState() =>
      _TourGuideDashboardState();
}

class _TourGuideDashboardState
    extends State<TourGuideDashboard> {
  final TourGuideController controller =
      Get.put(TourGuideController());

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final isMobile = width < 600;
        final isTablet = width >= 600 && width < 1000;
        final isDesktop = width >= 1000;

        return Scaffold(
          backgroundColor: cream,

          drawer: !isDesktop
              ? Drawer(
                  backgroundColor: darkGreen,
                  width: isTablet ? 280 : 260,
                  child: _sidebar(context),
                )
              : null,

          body: Row(
            children: [
              if (isDesktop)
                SizedBox(
                  width: 250,
                  child: _sidebar(context),
                ),

              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(
                    isMobile ? 14 : isTablet ? 20 : 28,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      _topBar(
                        context,
                        isDesktop,
                        isTablet,
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        "Welcome back, Guide Sneha Ejaz",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Heritage Explorer Specialist • "
                        "Punjab-Based AI Travel Planner",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 25),

                      _statsSection(width),

                      const SizedBox(height: 25),

                      if (width >= 850)
                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 2,
                              child: _leftColumn(),
                            ),

                            const SizedBox(width: 20),

                            Expanded(
                              child: _rightColumn(),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            _leftColumn(),

                            const SizedBox(height: 20),

                            _rightColumn(),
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

  // ================= SIDEBAR =================

  Widget _sidebar(BuildContext context) {
    return Container(
      color: darkGreen,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 25),

            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.explore,
                    color: orange,
                    size: 35,
                  ),

                  SizedBox(width: 10),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "AI Travel DNA",
                        style: TextStyle(
                          color: white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "Punjab",
                        style: TextStyle(
                          color: sageGreen,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            _sideItem(
              Icons.home,
              "Dashboard",
              0,
              context,
            ),

            _sideItem(
              Icons.person_outline,
              "AI Matched Travelers",
              1,
              context,
            ),

            _sideItem(
              Icons.luggage,
              "My Tours",
              2,
              context,
            ),

            _sideItem(
              Icons.list_alt,
              "Tour Requests",
              3,
              context,
            ),

            _sideItem(
              Icons.account_balance_wallet_outlined,
              "My Earnings",
              4,
              context,
            ),

            _sideItem(
              Icons.calendar_today_outlined,
              "My Schedule",
              5,
              context,
            ),

            _sideItem(
              Icons.star_border,
              "Reviews",
              6,
              context,
            ),

            _sideItem(
              Icons.person_outline,
              "Profile",
              7,
              context,
            ),

            _sideItem(
              Icons.settings_outlined,
              "Settings",
              8,
              context,
            ),

            const Spacer(),

            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/100?img=47",
                    ),
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sneha Ejaz",
                          style: TextStyle(
                            color: white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Heritage Explorer Specialist",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= SIDEBAR ITEM =================

  Widget _sideItem(
    IconData icon,
    String title,
    int index,
    BuildContext context,
  ) {
    return Obx(() {
      final active =
          controller.selectedIndex.value == index;

      return InkWell(
        onTap: () {
          controller.changeMenu(index);

          Scaffold.maybeOf(context)?.closeDrawer();
        },
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 13,
          ),
          decoration: BoxDecoration(
            color: active
                ? forestGreen
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: active ? orange : white,
                size: 22,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: white,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ================= TOP BAR =================

  Widget _topBar(
    BuildContext context,
    bool isDesktop,
    bool isTablet,
  ) {
    return Row(
      children: [
        if (!isDesktop)
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(
                  Icons.menu,
                  color: darkGreen,
                ),
              );
            },
          ),

        const Expanded(
          child: Text(
            "Dashboard",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
        ),

        if (isDesktop || isTablet)
          Flexible(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 280,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.search,
                    color: Colors.grey,
                  ),

                  SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      "Search travelers...",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(width: 12),

        const Icon(
          Icons.notifications_none,
          size: 27,
          color: darkGreen,
        ),

        const SizedBox(width: 12),

        const CircleAvatar(
          radius: 19,
          backgroundImage: NetworkImage(
            "https://i.pravatar.cc/100?img=47",
          ),
        ),
      ],
    );
  }

  // ================= STATS SECTION =================

  Widget _statsSection(double width) {
    int columns;

    if (width >= 1100) {
      columns = 4;
    } else if (width >= 600) {
      columns = 2;
    } else {
      columns = 1;
    }

    const spacing = 14.0;

    final cardWidth =
        (width - spacing * (columns - 1)) / columns;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        SizedBox(
          width: cardWidth,
          child: _statCard(
            "My Tours",
            "12",
            "+2 this month",
            Icons.luggage,
          ),
        ),

        SizedBox(
          width: cardWidth,
          child: _statCard(
            "AI Matches",
            "3 New",
            "Ready to review",
            Icons.people_outline,
            isGreen: true,
          ),
        ),

        SizedBox(
          width: cardWidth,
          child: _statCard(
            "Total Earnings",
            "Rs 85,000",
            "+12% this month",
            Icons.account_balance_wallet,
          ),
        ),

        SizedBox(
          width: cardWidth,
          child: _statCard(
            "Rating",
            "4.8",
            "124 reviews",
            Icons.star,
          ),
        ),
      ],
    );
  }

  // ================= STAT CARD =================

  Widget _statCard(
    String title,
    String value,
    String sub,
    IconData icon, {
    bool isGreen = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isGreen ? forestGreen : white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isGreen
                  ? white.withOpacity(0.15)
                  : cream,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isGreen ? white : forestGreen,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isGreen ? white : darkGreen,
            ),
          ),

          const SizedBox(height: 5),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isGreen ? white : darkGreen,
              ),
            ),
          ),

          Text(
            sub,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isGreen ? white : forestGreen,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // ================= LEFT COLUMN =================

  Widget _leftColumn() {
    return Column(
      children: [
        _card(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 8,
                crossAxisAlignment:
                    WrapCrossAlignment.center,
                children: [
                  const Text(
                    "AI Matched Travelers",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),

                  _badge("3 New", forestGreen),
                ],
              ),

              const SizedBox(height: 20),

              LayoutBuilder(
                builder: (context, constraints) {
                  return Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(
                          "https://i.pravatar.cc/100?img=47",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Travel DNA — Heritage Explorer",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: darkGreen,
                              ),
                            ),

                            const SizedBox(height: 8),

                            _matchBadge(),

                            const SizedBox(height: 8),

                            const Text(
                              "Lahore • 2 Days • Budget Rs 15,000",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _chip("Food Explorer"),
                                _chip("Nature Lover"),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 20),

              Obx(() {
                final status =
                    controller.matchStatus.value;

                if (status != "Pending") {
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: status == "Accepted"
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    child: Text(
                      "Request $status",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: status == "Accepted"
                            ? Colors.green
                            : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed:
                            controller.acceptRequest,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: forestGreen,
                          padding: const EdgeInsets.all(13),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Accept",
                          style: TextStyle(
                            color: white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: OutlinedButton(
                        onPressed:
                            controller.declineRequest,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: forestGreen,
                          ),
                          padding: const EdgeInsets.all(13),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Decline",
                          style: TextStyle(
                            color: forestGreen,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _card(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                "Today's Schedule",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Today • Punjab Tour",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              _schedule(
                "08:30 AM",
                "Depart from Gujranwala",
                "Pickup from traveler location",
              ),

              _schedule(
                "10:15 AM",
                "Lahore Fort",
                "Guided tour • 1.5 hours",
              ),

              _schedule(
                "01:00 PM",
                "Badshahi Mosque",
                "Heritage tour • Prayer break",
              ),

              _schedule(
                "03:30 PM",
                "Food Street",
                "Local cuisine exploration",
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= RIGHT COLUMN =================

  Widget _rightColumn() {
    return Column(
      children: [
        _card(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                "Earnings Overview",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cream,
                  borderRadius:
                      BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "Earnings Chart",
                    style: TextStyle(
                      color: forestGreen,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Total: Rs 85,000 • +12%",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Upcoming Tours",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 15),

              _tour(
                "Historical Lahore Tour",
                "Oct 26 • 2 Guests • Rs 18,000",
                "Confirmed",
                Colors.green,
              ),

              _tour(
                "Potohar Nature Trail",
                "Oct 29 • 4 Guests • Rs 22,000",
                "Pending",
                orange,
              ),

              _tour(
                "Cultural Heritage Walk",
                "Nov 02 • 2 Guests • Rs 15,000",
                "Confirmed",
                Colors.green,
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _card(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                "Punjab — 5 Zones",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  "Central",
                  "Northern",
                  "Southern",
                  "Western",
                  "Potohar",
                ].map((zone) {
                  return Obx(() {
                    final selected =
                        controller.selectedZone.value ==
                            zone;

                    return InkWell(
                      onTap: () {
                        controller.changeZone(zone);
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? forestGreen
                              : cream,
                          border: Border.all(
                            color: sageGreen,
                          ),
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                        child: Text(
                          zone,
                          style: TextStyle(
                            color: selected
                                ? white
                                : darkGreen,
                          ),
                        ),
                      ),
                    );
                  });
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ================= REUSABLE CARD =================

  Widget _card({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: child,
    );
  }

  // ================= CHIP =================

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: forestGreen,
          fontSize: 12,
        ),
      ),
    );
  }

  // ================= BADGE =================

  Widget _badge(
    String text,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: white,
          fontSize: 12,
        ),
      ),
    );
  }

  // ================= MATCH BADGE =================

  Widget _matchBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Text(
        "97% Match",
        style: TextStyle(
          color: forestGreen,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ================= SCHEDULE =================

  Widget _schedule(
    String time,
    String title,
    String sub,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: orange,
                  shape: BoxShape.circle,
                ),
              ),

              Container(
                width: 2,
                height: 35,
                color: sageGreen,
              ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  "$time  $title",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: darkGreen,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  sub,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= TOUR =================

  Widget _tour(
    String title,
    String sub,
    String status,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 15,
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: cream,
              borderRadius:
                  BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.place,
              color: forestGreen,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: darkGreen,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  sub,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius:
                  BorderRadius.circular(7),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
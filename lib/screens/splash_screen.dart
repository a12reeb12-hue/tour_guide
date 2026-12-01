
import 'package:material_ui/material_ui.dart';
import 'package:travel_dna/core/utilitis/theme.dart';
import 'package:travel_dna/screens/visitors/page1.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {

            double screenWidth = constraints.maxWidth;

            bool isMobile = screenWidth < 600;
            bool isTablet = screenWidth >= 600 &&
                screenWidth < 1024;

            double headingSize =
                isMobile ? 32 : isTablet ? 38 : 46;

            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 1250,
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(isMobile ? 18 : 30),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const SizedBox(height: 15),

                        // Heading
                        Text(
                          "Let Your Travel\nPersonality\nGuide You!",
                          style: TextStyle(
                            fontSize: headingSize,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            color: AppColors.primaryColor,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Mobile Layout
                        if (isMobile) ...[

                          SizedBox(
                            width: double.infinity,
                            height: 230,
                            child: travelImage(),
                          ),

                          const SizedBox(height: 20),

                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              mobilePreference(
                                  screenWidth, Icons.eco,
                                  "NATURE", true),
                              mobilePreference(
                                  screenWidth,
                                  Icons.account_balance,
                                  "HISTORY", false),
                              mobilePreference(
                                  screenWidth,
                                  Icons.restaurant,
                                  "FOOD", false),
                              mobilePreference(
                                  screenWidth,
                                  Icons.landscape,
                                  "ADVENTURE", false),
                              mobilePreference(
                                  screenWidth,
                                  Icons.mosque,
                                  "CULTURE", false),
                            ],
                          ),
                        ]

                        // Tablet and Desktop Layout
                        else ...[

                          Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.center,
                            children: [

                              SizedBox(
                                width: screenWidth *
                                    (isTablet ? 0.55 : 0.57),
                                height: isTablet ? 330 : 430,
                                child: travelImage(),
                              ),

                              const SizedBox(width: 20),

                              Expanded(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [

                                    preference(
                                        Icons.eco, "NATURE", true),
                                    preference(
                                        Icons.account_balance,
                                        "HISTORY", false),
                                    preference(
                                        Icons.restaurant,
                                        "FOOD", false),
                                    preference(
                                        Icons.landscape,
                                        "ADVENTURE", false),
                                    preference(
                                        Icons.mosque,
                                        "CULTURE", false),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],

                        const SizedBox(height: 30),

                        // Tagline
                        const Center(
                          child: Text(
                            "Your Preferences. Our AI.\nThe perfect itinerary.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Get Started Button
                        SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: ElevatedButton(

                            // Navigate to Page1
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const Page1(),
                                ),
                              );
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColors.primaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(40),
                              ),
                            ),

                            child: const Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [

                                Text(
                                  "Get Started",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(width: 12),

                                Icon(Icons.arrow_forward),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Bottom Dots
                        const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [

                            CircleAvatar(
                              radius: 7,
                              backgroundColor:
                                  AppColors.secondaryColor,
                            ),

                            SizedBox(width: 12),

                            CircleAvatar(
                              radius: 7,
                              backgroundColor:
                                  AppColors.secondaryColor,
                            ),

                            SizedBox(width: 12),

                            CircleAvatar(
                              radius: 7,
                              backgroundColor:
                                  AppColors.primaryColor,
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Travel Image
  Widget travelImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        "https://images.unsplash.com/photo-1470770841072-f978cf4d019e",
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  // Desktop and Tablet Preference Card
  Widget preference(
    IconData icon,
    String title,
    bool selected,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 7),
      padding: const EdgeInsets.symmetric(
        vertical: 14,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primaryColor
            : AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: 24,
            color: selected
                ? Colors.white
                : AppColors.primaryColor,
          ),

          const SizedBox(width: 10),

          Flexible(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: selected
                    ? Colors.white
                    : AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Mobile Preference Card
  Widget mobilePreference(
    double screenWidth,
    IconData icon,
    String title,
    bool selected,
  ) {
    return SizedBox(
      width: (screenWidth - 48) / 2,
      child: preference(icon, title, selected),
    );
  }
}


import 'package:material_ui/material_ui.dart';
import 'package:travel_dna/core/utilitis/theme.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {

  final List<String> selectedOptions = [];

  final List<Map<String, String>> travellers = [
    {
      'title': 'Adventure Seeker',
      'image':
          'https://images.unsplash.com/photo-1551632811-561732d1e306?w=500',
    },
    {
      'title': 'Peaceful Explorer',
      'image':
          'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=500',
    },
    {
      'title': 'History Lover',
      'image':
          'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=500',
    },
    {
      'title': 'Budget Traveler',
      'image':
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=500',
    },
    {
      'title': 'Luxury Traveler',
      'image':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=500',
    },
    {
      'title': 'Cultural Explorer',
      'image':
          'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        title: const Text("Travel Questionnaire"),
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {

          double width = constraints.maxWidth;

          int columns;

          if (width < 600) {
            columns = 2;
          } else {
            columns = 3;
          }

          double imageHeight;

          if (width < 600) {
            imageHeight = 115;
          } else if (width < 1000) {
            imageHeight = 140;
          } else {
            imageHeight = 170;
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1100,
              ),

              child: Padding(
                padding: EdgeInsets.all(
                  width < 600 ? 15 : 25,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Question 2 of 6",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "What type of traveller are you?",
                      style: TextStyle(
                        fontSize: width < 600 ? 23 : 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Choose the travel personality that describes you best.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: GridView.builder(
                        itemCount: travellers.length,

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: imageHeight + 65,
                        ),

                        itemBuilder: (context, index) {

                          final option = travellers[index];

                          final name = option['title']!;

                          final isSelected =
                              selectedOptions.contains(name);

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (isSelected) {
                                  selectedOptions.remove(name);
                                } else {
                                  selectedOptions.add(name);
                                }
                              });
                            },

                            child: Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF9EF),

                                borderRadius:
                                    BorderRadius.circular(15),

                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : Colors.transparent,
                                  width: 3,
                                ),
                              ),

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  // Image Size
                                  ClipRRect(
                                    borderRadius:
                                        const BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),

                                    child: SizedBox(
                                      height: imageHeight,
                                      width: double.infinity,

                                      child: Image.network(
                                        option['image']!,
                                        fit: BoxFit.cover,

                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Container(
                                            color: AppColors.backgroundColor,
                                            child: const Center(
                                              child: Icon(
                                                Icons.image_not_supported,
                                                size: 35,
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),

                                      child: Row(
                                        children: [

                                          Expanded(
                                            child: Text(
                                              name,
                                              maxLines: 2,
                                              overflow:
                                                  TextOverflow.ellipsis,

                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight:
                                                    FontWeight.bold,
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                          ),

                                          if (isSelected)
                                            const Icon(
                                              Icons.check_circle,
                                              color: AppColors.secondaryColor,
                                              size: 20,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: selectedOptions.isEmpty
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const Page3(),
                                  ),
                                );
                              },

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors.primaryColor,
                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          "Next",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

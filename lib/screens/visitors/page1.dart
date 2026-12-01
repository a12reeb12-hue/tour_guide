
import 'package:material_ui/material_ui.dart';
import 'package:travel_dna/core/utilitis/theme.dart';
import 'page2.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {

  final List<String> selectedOptions = [];

  final List<Map<String, String>> options = [
    {
      'name': 'Nature and Mountains',
      'image':
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=500',
    },
    {
      'name': 'Historical Places',
      'image':
          'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=500',
    },
    {
      'name': 'Lakes and Waterfalls',
      'image':
          'https://images.unsplash.com/photo-1433086966358-54859d0ed716?w=500',
    },
    {
      'name': 'Food and Culture',
      'image':
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=500',
    },
    {
      'name': 'Architecture',
      'image':
          'https://images.unsplash.com/photo-1511818966892-d7d671e672a2?w=500',
    },
    {
      'name': 'Adventure and Hiking',
      'image':
          'https://images.unsplash.com/photo-1551632811-561732d1e306?w=500',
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
                      "Question 1 of 6",
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "What do you love exploring?",
                      style: TextStyle(
                        fontSize: width < 600 ? 23 : 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Choose the places that match your travel interests.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Expanded(
                      child: GridView.builder(
                        itemCount: options.length,

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,

                          mainAxisExtent: imageHeight + 65,
                        ),

                        itemBuilder: (context, index) {

                          final option = options[index];

                          final name = option['name']!;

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
                                        const Page2(),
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

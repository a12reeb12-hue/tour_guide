
import 'package:material_ui/material_ui.dart';
import 'package:travel_dna/core/utilitis/theme.dart';
import 'package:travel_dna/screens/authentication/login.dart';

class Page3 extends StatefulWidget {
  const Page3({super.key});

  @override
  State<Page3> createState() => _Page3State();
}

class _Page3State extends State<Page3> {

  String? selectedOption;

  final List<Map<String, String>> options = [
    {
      'name': 'Solo',
      'image':
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=500',
    },
    {
      'name': 'Friends',
      'image':
          'https://images.unsplash.com/photo-1529156069898-49953e39b3ac?w=500',
    },
    {
      'name': 'Family',
      'image':
          'https://images.unsplash.com/photo-1511895426328-dc8714191300?w=500',
    },
    {
      'name': 'Partner',
      'image':
          'https://images.unsplash.com/photo-1516589178581-6cd7833ae3b2?w=500',
    },
    {
      'name': 'Group Travel',
      'image':
          'https://images.unsplash.com/photo-1527529482837-4698179dc6ce?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    int crossAxisCount;

    if (width >= 900) {
      crossAxisCount = 3;
    } else if (width >= 600) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text(
          'Travel DNA',
          style: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                const SizedBox(height: 20),

                const Text(
                  'Who do you usually travel with?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Choose your favorite travel company',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF77766D),
                  ),
                ),

                const SizedBox(height: 30),

                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 950,
                  ),

                  child: GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount: options.length,

                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio:
                          width < 600 ? 0.90 : 1.15,
                    ),

                    itemBuilder: (context, index) {

                      final option = options[index];

                      bool isSelected =
                          selectedOption == option['name'];

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedOption = option['name'];
                          });
                        },

                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF9EF),
                            borderRadius:
                                BorderRadius.circular(16),

                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryColor
                                  : Colors.transparent,
                              width: 3,
                            ),

                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),

                          child: Column(
                            children: [

                              Expanded(
                                child: ClipRRect(
                                  borderRadius:
                                      const BorderRadius.vertical(
                                    top: Radius.circular(13),
                                  ),

                                  child: Image.network(
                                    option['image']!,
                                    width: double.infinity,
                                    fit: BoxFit.cover,

                                    errorBuilder:
                                        (context, error, stackTrace) {
                                      return const Center(
                                        child: Icon(
                                          Icons.image_not_supported,
                                          size: 40,
                                          color: AppColors.primaryColor,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),

                              Padding(
                                padding:
                                    const EdgeInsets.all(12),

                                child: Text(
                                  option['name']!,
                                  textAlign: TextAlign.center,

                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : const Color(0xFF26352B),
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

                const SizedBox(height: 30),

                SizedBox(
                  width: 200,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: selectedOption == null
                        ? null
                        : () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                   LoginScreen(),
                              ),
                            );
                          },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          AppColors.primaryColor,
                      disabledBackgroundColor:
                          const Color(0xFFA8B99A),
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                    ),

                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

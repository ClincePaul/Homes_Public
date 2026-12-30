import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:provider/provider.dart';

class ImagesWidget extends StatelessWidget {
  final List<String> imageUrls;
  final int selectedIndex;

  final String Function(String imageUrl) getImageUrl;

  final ValueChanged<int> onImageSelected;
  final VoidCallback onAddImage;
  final ValueChanged<int> onDeleteImage;

  const ImagesWidget({
    super.key,
    required this.imageUrls,
    required this.selectedIndex,
    required this.getImageUrl,
    required this.onImageSelected,
    required this.onAddImage,
    required this.onDeleteImage,
  });

  @override
  Widget build(BuildContext context) {
    final String selectedImage = getImageUrl(imageUrls[selectedIndex]);

    return Column(
      children: [
        // Main image
        Expanded(
          child: InkWell(
            onTap: onAddImage,
            child: Stack(
              children: [
                // Passport image
                Positioned.fill(
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Image.network(
                      selectedImage,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                          size: 30,
                        );
                      },
                    ),
                  ),
                ),

                // Delete button
                Positioned(
                  top: 3,
                  right: 3,
                  child: InkWell(
                    onTap: () => onDeleteImage(selectedIndex),
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.3),
                        shape: BoxShape.rectangle,
                        border: Border.all(
                          width: 1,
                          color: Colors.red,
                        ),
                      ),
                      child: const Icon(
                        Icons.delete,
                        size: 22,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Thumbnail row
        SizedBox(
          height: 35,
          child: Row(
            children: [
              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: imageUrls.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => onImageSelected(index),
                      child: Container(
                        width: 30,
                        height: 30,
                        margin: const EdgeInsets.only(
                          left: 3,
                          right: 2,
                          bottom: 3,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: selectedIndex == index ? 2 : 1,
                            color: selectedIndex == index
                                ? Colors.blue
                                : Colors.grey.shade400,
                          ),
                        ),
                        child: Image.network(
                          getImageUrl(imageUrls[index]),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.broken_image,
                              size: 15,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Add button
              InkWell(
                onTap: onAddImage,
                child: Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsets.only(
                    right: 3,
                    bottom: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Provider.of<ColorNotifier>(context).selectedColor,
                    border: Border.all(
                      color: Colors.blue.shade300,
                    ),
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

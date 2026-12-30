
import 'package:flutter/material.dart';


class PanelOneRightContainer extends StatefulWidget {
  final Color selectedColor;
  final Function(Color color) onColorChanged;

  const PanelOneRightContainer({
    super.key,
    required this.selectedColor,
    required this.onColorChanged,
  });

  @override
  State<PanelOneRightContainer> createState() => _PanelOneRightContainerState();
}

class _PanelOneRightContainerState extends State<PanelOneRightContainer> {
  double contrast = 25;
  double saturation = 25;
  double warmth = 25;
  double brightness = 25;

  static const double trackHeight = 98;
  static const double barWidth = 16;
  static const double maxValue = 50;

  late Color baseColor;

  @override
  void initState() {
    super.initState();
    baseColor = widget.selectedColor;
  }

  @override
  void didUpdateWidget(covariant PanelOneRightContainer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedColor != widget.selectedColor) {
      baseColor = widget.selectedColor;

      contrast = 25;
      saturation = 25;
      warmth = 25;
      brightness = 25;
    }
  }

  // Call this when user clicks Apply/Done
 void applyColor() {
  widget.onColorChanged(previewColor);
}

  void _updateValue(
    double value,
    String type, {
    bool isTap = false,
  }) {
    setState(() {
      if (isTap) {
        final newValue = ((trackHeight - value) / trackHeight) * maxValue;

        _setSliderValue(type, newValue);
      } else {
        final change = -value / trackHeight * maxValue;

        _setSliderValue(
          type,
          _getSliderValue(type) + change,
        );
      }
    });
    widget.onColorChanged(previewColor);
  }

  void _setSliderValue(String type, double value) {
    value = value.clamp(0, maxValue);

    switch (type) {
      case 'contrast':
        contrast = value;
        break;

      case 'saturation':
        saturation = value;
        break;

      case 'warmth':
        warmth = value;
        break;

      case 'brightness':
        brightness = value;
        break;
    }
  }

  double _getSliderValue(String type) {
    switch (type) {
      case 'contrast':
        return contrast;

      case 'saturation':
        return saturation;

      case 'warmth':
        return warmth;

      case 'brightness':
        return brightness;

      default:
        return 25;
    }
  }

  Color get previewColor {
    HSLColor hsl = HSLColor.fromColor(baseColor);

    // Saturation
    double newSaturation =
        (hsl.saturation + (saturation - 25) / 100).clamp(0.0, 1.0);

    // Brightness
    double newLightness =
        (hsl.lightness + (brightness - 25) / 100).clamp(0.0, 1.0);

    // Warmth
    double newHue = (hsl.hue + (warmth - 25) * 1.2) % 360;

    Color color = hsl
        .withSaturation(newSaturation)
        .withLightness(newLightness)
        .withHue(newHue)
        .toColor();

    // Contrast
    double contrastFactor = 1 + ((contrast - 25) / 25);

    int r = (((color.red / 255 - .5) * contrastFactor + .5) * 255)
        .clamp(0, 255)
        .round();

    int g = (((color.green / 255 - .5) * contrastFactor + .5) * 255)
        .clamp(0, 255)
        .round();

    int b = (((color.blue / 255 - .5) * contrastFactor + .5) * 255)
        .clamp(0, 255)
        .round();

    return Color.fromARGB(
      255,
      r,
      g,
      b,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      height: 195,
      padding: const EdgeInsets.only(
        left: 5,
        right: 5,
        top: 6,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Customize Selected Color',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Container(
                width: 45,
                height: 20,
                decoration: BoxDecoration(
                  color: previewColor,
                  border: Border.all(
                    color: Colors.black26,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: CustomPaint(
              painter: _AxisPainter(),
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 18,
                  right: 4,
                  bottom: 18,
                  top: 18,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _buildSliderBar(
                      'Contrast',
                      contrast,
                      'contrast',
                    ),
                    _buildSliderBar(
                      'Saturation',
                      saturation,
                      'saturation',
                    ),
                    _buildSliderBar(
                      'Warmth',
                      warmth,
                      'warmth',
                    ),
                    _buildSliderBar(
                      'Brightness',
                      brightness,
                      'brightness',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderBar(
    String label,
    double value,
    String type,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          value.toStringAsFixed(0),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (details) {
            _updateValue(
              details.localPosition.dy,
              type,
              isTap: true,
            );
          },
          onVerticalDragUpdate: (details) {
            _updateValue(
              details.delta.dy,
              type,
            );
          },
          child: Container(
            width: barWidth,
            height: trackHeight,
            color: Colors.grey.shade200,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedContainer(
                duration: const Duration(
                  milliseconds: 60,
                ),
                width: barWidth,
                height: trackHeight * (value / maxValue),
                color: previewColor,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 48,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
            ),
          ),
        ),
      ],
    );
  }
}

class _AxisPainter extends CustomPainter {
  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = Colors.black45
      ..strokeWidth = 1.2;

    const left = 16.0;
    const right = 4.0;

    const top = 25.0;
    const bottomSpace = 35.0;

    final bottom = size.height - bottomSpace;

    final rightX = size.width - right;

    canvas.drawLine(
      const Offset(left, top),
      Offset(left, bottom),
      paint,
    );

    canvas.drawLine(
      Offset(left, bottom),
      Offset(rightX, bottom),
      paint,
    );

    final labels = ['50', '25', '0'];

    for (int i = 0; i < labels.length; i++) {
      final y = top + (i / (labels.length - 1)) * (bottom - top);

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            fontSize: 9,
            color: Colors.black45,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(
        canvas,
        Offset(
          left - tp.width - 4,
          y - tp.height / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

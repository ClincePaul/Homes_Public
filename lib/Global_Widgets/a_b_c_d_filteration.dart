import 'package:flutter/material.dart';
import 'package:homes/Providers/Color_Changer_provider.dart';
import 'package:homes/constants/color_consts.dart';
import 'package:provider/provider.dart';

class AbcdFilteration extends StatefulWidget {
  final double? parrentwidth;
  final Function(String letter)? onLetterSelected;
  final bool disableExpandOnDrag;  // New param

  const AbcdFilteration({
    super.key,
    this.parrentwidth,
    this.onLetterSelected,
    this.disableExpandOnDrag = false,  // default false
  });

  @override
  State<AbcdFilteration> createState() => _AbcdFilterationState();
}

class _AbcdFilterationState extends State<AbcdFilteration>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  String? _selectedLetter;

  final List<String> _alphabet =
      List.generate(26, (index) => String.fromCharCode(index + 65)); // A-Z

  @override
  Widget build(BuildContext context) {
    final ColorNotifier colorNotifier = Provider.of<ColorNotifier>(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: _isExpanded
          ? MediaQuery.of(context).size.width >= 410
              ? 70
              : 105
          : 44,
      width: _isExpanded ? widget.parrentwidth ?? 200 : 40,
      decoration: BoxDecoration(
        color: _isExpanded ? ColorConstants.dialogueboxcolor : colorNotifier.selectedColor,
        borderRadius: BorderRadius.circular(3),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 33,
            height: 38,
            child: _isExpanded
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Collapse button (arrow)
                      InkWell(
                        onTap: () {
                          setState(() {
                            _isExpanded = false;
                          });
                        },
                        child: Icon(
                          Icons.arrow_right,
                          color: colorNotifier.selectedColor,
                          size: 20,
                        ),
                      ),
                    ],
                  )
                : Center(
                    // Expand button (tune icon)
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _isExpanded = true;
                        });
                      },
                      child: const Icon(
                        Icons.tune_outlined,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
          ),

          if (_isExpanded)
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 8,
                children: [
                  // "All" button
                  InkWell(
                    onTap: () {
                      setState(() {
                        _selectedLetter = null;
                      });
                      widget.onLetterSelected?.call('');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                      decoration: BoxDecoration(
                        color: _selectedLetter == null
                            ? colorNotifier.selectedColor
                            : Colors.transparent,
                        border: Border.all(
                          color: _selectedLetter == null
                              ? colorNotifier.selectedColor
                              : Colors.grey.shade400,
                        ),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        'All',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: _selectedLetter == null ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                  // A-Z buttons
                  ..._alphabet.map((letter) {
                    final isSelected = _selectedLetter == letter;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedLetter = letter;
                        });
                        widget.onLetterSelected?.call(letter);
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colorNotifier.selectedColor
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? colorNotifier.selectedColor
                                : Colors.grey.shade400,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          letter,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}


class DraggableAbcdFilteration extends StatefulWidget {
  final double? parrentwidth;
  final Function(String letter)? onLetterSelected;

  const DraggableAbcdFilteration({
    Key? key,
    this.parrentwidth,
    this.onLetterSelected,
  }) : super(key: key);

  @override
  State<DraggableAbcdFilteration> createState() => _DraggableAbcdFilterationState();
}

class _DraggableAbcdFilterationState extends State<DraggableAbcdFilteration>
    with SingleTickerProviderStateMixin {
  Offset _dragOffset = Offset.zero;
  late AnimationController _controller;
  late Animation<Offset> _animation;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _controller.addListener(() {
      setState(() {
        _dragOffset = _animation.value;
      });
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _isDragging = false;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _runResetAnimation() {
    _animation = Tween<Offset>(begin: _dragOffset, end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (_) {
        _isDragging = true;
        _controller.stop();
      },
      onPanUpdate: (details) {
        setState(() {
          double dx = _dragOffset.dx + details.delta.dx;
          double dy = _dragOffset.dy + details.delta.dy;

          // Restrict dragging to left and up only (no positive dx or dy)
          if (dx > 0) dx = 0;
          if (dy > 0) dy = 0;

          _dragOffset = Offset(dx, dy);
        });
      },
      onPanEnd: (_) {
        _runResetAnimation();
      },
      child: Transform.translate(
        offset: _dragOffset,
        child: AbcdFilteration(
          parrentwidth: widget.parrentwidth,
          onLetterSelected: widget.onLetterSelected,
          disableExpandOnDrag: _isDragging,
        ),
      ),
    );
  }
}

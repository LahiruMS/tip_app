import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // Import for TapGestureRecognizer

class BioSection extends StatefulWidget {
  final String bio;

  BioSection({required this.bio});

  @override
  _BioSectionState createState() => _BioSectionState();
}

class _BioSectionState extends State<BioSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isLongText = widget.bio.length > 200;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: DefaultTextStyle.of(context)
                .style, // Use default text style for main text
            children: [
              TextSpan(
                text: _isExpanded || !isLongText
                    ? widget.bio
                    : '${widget.bio.substring(0, 200)}...',
              ),
              if (isLongText) // Display "See More" if text is long and not expanded
                TextSpan(
                  text: _isExpanded ? ' See Less' : ' See More',
                  style: const TextStyle(
                    fontSize: 12, // Customize font size
                    color: Color.fromARGB(255, 48, 48, 48), // Customize color
                    fontWeight:
                        FontWeight.bold, // Optional: Customize font weight
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      setState(() {
                        _isExpanded = !_isExpanded;
                      });
                    },
                ),
            ],
          ),
        ),
      ],
    );
  }
}

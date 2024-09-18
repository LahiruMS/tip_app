import 'package:flutter/material.dart';

Widget buildSeparator(String text) {
  return Row(
    children: <Widget>[
      Expanded(
        child: Divider(
          color: Colors.grey[400], // Adjust color as needed
          thickness: 1,
          endIndent: 10,
        ),
      ),
      Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      Expanded(
        child: Divider(
          color: Colors.grey[400], // Adjust color as needed
          thickness: 1,
          indent: 10,
        ),
      ),
    ],
  );
}

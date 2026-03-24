import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget serviceContainer() {
  return Container(
    width: 171, // Fixed width prevents the error
    height: 212, // Fixed height
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10), // Radius from Figma
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06), // 6% opacity
          blurRadius: 100, // Exact blur from Figma
          offset: const Offset(0, 0),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image Section with Overlays
        Stack(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
              child: Image.asset(
                'assets/images/electric.jpg',
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            // Heart Icon
            const Positioned(
              top: 8,
              left: 8,
              child: Icon(Icons.favorite_border, color: Colors.white, size: 20),
            ),
            // Total Orders Overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: Color
                    (0xff1B1B1B).withOpacity(0.4),
                ),
                child: const Text(
                  "Total Orders : 16+", // From design
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
        // Text details
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Electrician", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.orange, size: 14),
                      Text(" 5.0", style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                "Fix wiring, Install lights, Repairing...", //
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
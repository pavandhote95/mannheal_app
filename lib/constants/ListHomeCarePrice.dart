import 'package:flutter/material.dart';

import '../models/homeCarePriceModel.dart';


final List<CarePlan> carePlans = [
  CarePlan(
    icon: Icons.list_alt,
    iconBgColor: Colors.deepPurple,
    title: "All Plans",
    duration: "Flexible Options",
    features: [
      "Covers Basic, Medical & Specialized Care",
      "Best for Family Use",
      "Save More on Bundle Plans",
    ],
    price: "Starting ₹1,999",
  ),
  CarePlan(
    icon: Icons.favorite,
    iconBgColor: Colors.blueAccent,
    title: "Basic Care Plan",
    duration: "1 Month",
    features: [
      "Daily Assistance",
      "Home Visits",
      "Medication Reminders",
    ],
    price: "₹2,999 / month",
  ),
  CarePlan(
    icon: Icons.health_and_safety,
    iconBgColor: Colors.redAccent,
    title: "Medical Care Plan",
    duration: "3 Months",
    features: [
      "Doctor Visits",
      "Nurse Support",
      "Emergency Care",
    ],
    price: "₹7,499 / 3 months",
  ),
  CarePlan(
    icon: Icons.elderly,
    iconBgColor: Colors.green,
    title: "Specialized Care Plan",
    duration: "6 Months",
    features: [
      "Elderly Support",
      "Chronic Illness Care",
      "Custom Treatment Plans",
    ],
    price: "₹12,999 / 6 months",
  ),
  CarePlan(
    icon: Icons.health_and_safety_outlined,
    iconBgColor: Colors.orangeAccent,
    title: "Recovery Plan",
    duration: "Post-Surgery / Illness",
    features: [
      "Physiotherapy Support",
      "Doctor Check-ins",
      "Home Nursing",
    ],
    price: "₹5,999",
  ),
];

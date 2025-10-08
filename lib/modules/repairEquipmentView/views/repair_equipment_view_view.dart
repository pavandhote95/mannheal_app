import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../controllers/repair_equipment_view_controller.dart';

class RepairEquipmentView extends GetView<RepairEquipmentViewController> {
  final RepairEquipmentViewController controller = Get.put(RepairEquipmentViewController());

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarIconBrightness: Brightness.dark),
    );
    return Scaffold(backgroundColor: Colors.white,
      bottomNavigationBar: BottomAppBar(
        height: 65,
        color: Color(0xFF096256),
        child: Padding(
          padding: const EdgeInsets.all(05),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    label: const Text("Emergency Repair"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_today),
                    label: const Text("Book Now"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5), // radius 5
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF096256), Color(0xFF0B865d)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "🛠️ Hassle-Free Repairs by Certified Experts – Right at Your Doorstep!",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    const SizedBox(height: 05),
                    const Text(
                      "Get Your Medical Equipment\nRepaired at Home",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 05),
                    const Text(
                      "Certified biomedical engineers. On-site inspection.\nTransparent pricing.",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    CustomButton(
                      text: "Book a Repair Now",
                      color: Colors.white,
                      textColor: Color(0xFF096256),
                      icon: Icons.calendar_month_outlined,
                    ),
                  ],
                ),
              ),

              // Quick Repair Request (title outside card)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "⚡ Quick Repair Request",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Full Name + Contact Number
                    Row(
                      children: [
                        Expanded(
                          child: CustomInputField(
                            hint: "Your name",
                            title: "Full Name*",
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomInputField(
                            hint: "+91 98765 43210",
                            title: "Contact Number*",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Address
                    CustomInputField(
                      hint: "Complete address with pincode",
                      title: "Address with PIN code*",
                    ),
                    const SizedBox(height: 10),

                    // Equipment Type + Preferred Date
                    Row(
                      children: [
                        Expanded(
                          child: CustomInputField(
                            hint: "Equipment Type",
                            title: "Equipment Type*",
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomInputField(
                            hint: "Preferred Date",
                            title: "Preferred Date*",
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Problem Description
                    CustomInputField(
                      hint: "Describe the problem you're facing...",
                      title: "Brief issue Description*",
                      maxLines: 3,
                    ),
                    const SizedBox(height: 10),

                    // Upload
                    UploadBox(),
                    const SizedBox(height: 15),

                    // Submit button
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF096256),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.engineering, size: 20),
                      label: const Text(
                        "Request Technician",
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ),

              // How it works
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "⚙️ How It Works",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SectionCard(
                child: Column(
                  children: const [
                    StepCard(
                      num: "1",
                      title: "Fill the Form",
                      subtitle:
                          "Submit your repair request with equipment details",
                    ),
                    StepCard(
                      num: "2",
                      title: "Home Inspection",
                      subtitle:
                          "Our technician inspects equipment at your location",
                    ),
                    StepCard(
                      num: "3",
                      title: "Instant Quote",
                      subtitle:
                          "Receive transparent pricing before any work begins",
                    ),
                    StepCard(
                      num: "4",
                      title: "Repair & Handover",
                      subtitle:
                          "On-site repair or service center processing as needed",
                    ),
                  ],
                ),
              ),

              // Services
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "🛠️ Services We Cover",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SectionCard(
                child: Center(
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: const [
                      ServiceCard("BiPAP & CPAP Machines", "😴"),
                      ServiceCard("Oxygen Concentrators", "🫁"),
                      ServiceCard("Hospital Beds", "🛏️"),
                      ServiceCard("Wheelchairs", "♿"),
                      ServiceCard("Suction Machines", "🧯"),
                      ServiceCard("Nebulizers", "🌫️"),
                      ServiceCard("Patient Monitors", "🖥️"),
                      ServiceCard("Custom Equipment", "🛠️"),
                    ],
                  ),
                ),
              ),

              // Why Choose Us
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "🏆 Why Choose Us",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SectionCard(
                child: Column(
                  children: const [
                    InfoTile("Certified Biomedical Technicians"),
                    InfoTile("Repairs at Your Doorstep"),
                    InfoTile("Transparent Quotation Before Work"),
                    InfoTile("Fast Turnaround Time"),
                    InfoTile("Safe & Sanitized Handling"),
                  ],
                ),
              ),

              // Transparent Pricing (not a card, just styled container)
              Container(
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade500, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "💰 Transparent Pricing.",
                      style: TextStyle(fontSize: 15),
                    ),
                    const Text(
                      "Inspection Charges: ₹199 only (adjustable in final bill).",
                      style: TextStyle(fontSize: 13),
                    ),
                    const Text(
                      "Final quotation provided post inspection.",
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),

              // Customer Reviews
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "💬 Customer Reviews",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SectionCard(
                child: Column(
                  children: const [
                    ReviewTile(
                      review: "Got my father's BiPAP fixed within 2 hours. Professional & prompt!",
                      author: "Rekha S.",
                    ),
                    ReviewTile(
                      review: "Saved us from buying new — their technician repaired our suction pump affordably.",
                      author: "Dr. Amit V.",
                    ),
                  ],
                ),
              ),

              // FAQs
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 15, bottom: 5),
                child: Text(
                  "❓ Frequently Asked Questions",
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Column(
                children: const [
                  FaqTile("What is the turnaround time?"),
                  FaqTile("Do you provide warranty after repair?"),
                  FaqTile("Do I need to bring equipment to you?"),
                  FaqTile("Are spare parts genuine?"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ---------------- REUSABLE WIDGETS ----------------

class CustomButton extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final IconData icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        padding: const EdgeInsets.symmetric(
          horizontal: 20, // wider
          vertical: 6, // less tall
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      onPressed: () {},
      icon: Icon(icon, size: 18),
      label: Text(text, style: const TextStyle(fontSize: 13)),
    );
  }
}

class CustomInputField extends StatelessWidget {
  final String hint;
  final String? title;
  final int maxLines;

  const CustomInputField({
    super.key,
    required this.hint,
    this.title,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
        ],
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5), // ✅ radius 5
              borderSide: BorderSide(
                color: Colors.grey.shade300,
                width: 1,
              ), // ✅ light grey border
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.grey.shade500,
                width: 1,
              ), // ✅ darker on focus
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
        ),
      ],
    );
  }
}

class UploadBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, size: 28, color: Colors.grey),
            SizedBox(height: 5),
            Text(
              "Tap to add photos or videos",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionCard extends StatelessWidget {
  final Widget child;

  const SectionCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey.shade300, // light divider color
          width: 1,
        ),
      ),
      child: child,
    );
  }
}

class StepCard extends StatelessWidget {
  final String num;
  final String title;
  final String subtitle;

  const StepCard({
    super.key,
    required this.num,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Color(0xFF096256),
        child: Text(num, style: const TextStyle(color: Colors.white)),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String emoji;

  const ServiceCard(this.title, this.emoji, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(emoji),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  final String text;

  const InfoTile(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      // ✅ flat look
      color: const Color(0xFF096256).withOpacity(0.1),
      // ✅ light inner background
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(
          color: Color(0xFF6FD6BE), // ✅ green boundary
          width: 1,
        ),
      ),
      child: ListTile(
        leading: const Icon(Icons.check_circle, color: Color(0xFF096256)),
        title: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF096256), // ✅ green text
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class ReviewTile extends StatelessWidget {
  final String review;
  final String author;

  const ReviewTile(  {super.key ,required this.review, required this.author,});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('"$review"', style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 6),
          Text(
            "- $author",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13 , color:Color(0xFF096256), ),
          ),
        ],
      ),
    );
  }
}

class FaqTile extends StatelessWidget {
  final String question;

  const FaqTile(this.question, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: const BorderRadius.all(Radius.circular(10)),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent, // ✅ remove collapse lines
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            childrenPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            title: Text(
              question,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
           // trailing: const Icon(Icons.add, color: Colors.black), // default icon
            onExpansionChanged: (isExpanded) {
              // rebuild to toggle +/-
            },
            children: const [
              Text(
                "Answer will go here...",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

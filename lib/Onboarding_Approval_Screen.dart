import 'package:flutter/material.dart';

class ProjectOnboardingApprovalScreen extends StatelessWidget {
  const ProjectOnboardingApprovalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1100;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 12 : 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// ======================================================
              /// TOP BAR
              /// ======================================================
              isMobile
                  ? Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: const Icon(Icons.menu),
                            ),

                            const Spacer(),

                            notificationIcon(),

                            const SizedBox(width: 10),

                            profileTile(),
                          ],
                        ),

                        const SizedBox(height: 14),

                        searchField(),
                      ],
                    )
                  : Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(Icons.menu),
                        ),

                        const Spacer(),

                        SizedBox(width: 350, child: searchField()),

                        const SizedBox(width: 16),

                        notificationIcon(),

                        const SizedBox(width: 16),

                        profileTile(),
                      ],
                    ),

              const SizedBox(height: 24),

              /// ======================================================
              /// BREADCRUMB
              /// ======================================================
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,

                children: const [
                  Text(
                    "Projects",
                    style: TextStyle(fontSize: 13, color: Color(0xFF2563EB)),
                  ),

                  Icon(Icons.chevron_right, size: 16),

                  Text(
                    "ST-2024-1256",
                    style: TextStyle(fontSize: 13, color: Color(0xFF2563EB)),
                  ),

                  Icon(Icons.chevron_right, size: 16),

                  Text(
                    "Onboarding & Approvals",
                    style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// ======================================================
              /// TITLE + BUTTONS
              /// ======================================================
              isMobile
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "Project Onboarding & Approvals",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ),

                            statusChip("In Progress"),
                          ],
                        ),

                        const SizedBox(height: 16),

                        Row(
                          children: [
                            Expanded(
                              child: topButton(Icons.arrow_back, "Back"),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: filledButton(Icons.dashboard, "Dashboard"),
                            ),
                          ],
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        const Expanded(
                          child: Text(
                            "Project Onboarding & Approvals",
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ),

                        statusChip("In Progress"),

                        const SizedBox(width: 16),

                        topButton(Icons.arrow_back, "Back to Project"),

                        const SizedBox(width: 12),

                        filledButton(Icons.dashboard, "Project Dashboard"),
                      ],
                    ),

              const SizedBox(height: 24),

              /// ======================================================
              /// PROJECT INFO CARD
              /// ======================================================
              Container(
                padding: EdgeInsets.all(isMobile ? 16 : 20),

                decoration: cardDecoration(),

                child: GridView.count(
                  crossAxisCount: 2,

                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),

                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,

                  childAspectRatio: 2.4,

                  children: [
                    infoItem("Project ID", "ST-2024-1256"),

                    infoItem("Client Name", "Amit Kumar"),

                    infoItem("Site Address", "Boring Road, Patna"),

                    infoItem("Work Type", "Modular + Civil"),

                    infoItem("Area (Sq.Ft.)", "1200"),

                    infoItem("Project Value", "₹12,80,000"),

                    infoItem("Quotation Approved", "22 May 2024"),

                    infoItem("Project Status", "In Progress"),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// ======================================================
              /// STEPPER
              /// ======================================================
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [
                    stepItem("1", "Quotation Approved","12 May 2024", true),

                    dottedLine(),

                    stepItem("2", "Work Order","Pending",false),

                    dottedLine(),

                    stepItem("3", "Project Signoff","Pending", false),

                    dottedLine(),

                    stepItem("4", "Material Selection","Pending", false),

                    dottedLine(),

                    stepItem("5", "Advance Payment","Pending", false),

                    dottedLine(),

                    stepItem("6", "Ready for Production","Pending", false),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// ======================================================
              /// PROCESS CARDS
              /// ======================================================
              GridView.count(
                crossAxisCount: isMobile
                    ? 1
                    : isTablet
                    ? 2
                    : 5,

                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                mainAxisSpacing: 16,
                crossAxisSpacing: 16,

                childAspectRatio: isMobile ? 1.4 : 1.1,

                children: [
                  processCard(
                    Icons.description,
                    Colors.green,
                    "1. Work Order",
                    "Upload signed work order to confirm the project.",
                    "Upload Work Order",
                  ),

                  processCard(
                    Icons.assignment,
                    Colors.purple,
                    "2. Project Signoff",
                    "Upload signed project signoff & final drawings.",
                    "Upload Signoff",
                  ),

                  processCard(
                    Icons.inventory_2,
                    Colors.orange,
                    "3. Material Selection",
                    "Complete material selection with client approval.",
                    "Go to Material",
                  ),

                  processCard(
                    Icons.payments,
                    Colors.green,
                    "4. Advance Payment",
                    "Record advance payment details & upload receipt.",
                    "Add Payment",
                  ),

                  processCard(
                    Icons.settings,
                    Colors.blue,
                    "5. Ready for Production",
                    "All approvals & payment completed.",
                    "Release",
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// ======================================================
              /// MIDDLE SECTION
              /// ======================================================
              isMobile
                  ? Column(
                      children: [
                        checklistCard(),
                        const SizedBox(height: 16),
                        recentActivityCard(),
                        const SizedBox(height: 16),
                        projectSummaryCard(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Expanded(flex: 2, child: checklistCard()),

                        const SizedBox(width: 16),

                        Expanded(flex: 2, child: recentActivityCard()),

                        const SizedBox(width: 16),

                        Expanded(child: projectSummaryCard()),
                      ],
                    ),

              const SizedBox(height: 24),

              /// ======================================================
              /// BOTTOM SECTION
              /// ======================================================
              isMobile
                  ? Column(
                      children: [
                        documentsCard(),
                        const SizedBox(height: 16),
                        notesCard(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Expanded(flex: 2, child: documentsCard()),

                        const SizedBox(width: 16),

                        Expanded(child: notesCard()),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  /// ======================================================
  /// SEARCH
  /// ======================================================

  static Widget searchField() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search projects, clients, documents...",

        prefixIcon: const Icon(Icons.search),

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(vertical: 0),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// ======================================================
  /// NOTIFICATION
  /// ======================================================

  static Widget notificationIcon() {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(12),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),

          child: const Icon(Icons.notifications_none),
        ),

        Positioned(
          right: 4,
          top: 4,

          child: Container(
            height: 18,
            width: 18,

            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),

            child: const Center(
              child: Text(
                "12",
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// ======================================================
  /// PROFILE TILE
  /// ======================================================

  static Widget profileTile() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),

      child: const Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage("assets/profile.jpg"),
          ),

          SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                "Karan Singh",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),

              Text("Admin", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// STATUS CHIP
  /// ======================================================

  static Widget statusChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),

      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(30),
      ),

      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF16A34A),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  /// ======================================================
  /// BUTTONS
  /// ======================================================

  static Widget topButton(IconData icon, String text) {
    return OutlinedButton.icon(
      onPressed: () {},

      icon: Icon(icon, size: 18),

      label: Text(text),

      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF374151),

        side: const BorderSide(color: Color(0xFFE5E7EB)),

        padding: const EdgeInsets.symmetric(vertical: 16),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static Widget filledButton(IconData icon, String text) {
    return ElevatedButton.icon(
      onPressed: () {},

      icon: Icon(icon, size: 18),

      label: Text(text),

      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2563EB),
        foregroundColor: Colors.white,
        elevation: 0,

        padding: const EdgeInsets.symmetric(vertical: 16),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  /// ======================================================
  /// INFO ITEM
  /// ======================================================

  static Widget infoItem(String title, String value) {
    return SizedBox(
      width: 180,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF6B7280),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// STEP ITEM
  /// ======================================================

  static Widget stepItem(String number, String title,String date, bool completed) {
    return SizedBox(
      width: 180,

      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: completed ? Colors.green : const Color(0xFFE5E7EB),

            child: completed
                ? const Icon(Icons.check, color: Colors.white)
                : Text(
                    number,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
          ),

          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              Text(
                  date,
                  style: const TextStyle(fontWeight: FontWeight.w400,color: Colors.grey),
                ),
            ],
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// DOTTED LINE
  /// ======================================================

  static Widget dottedLine() {
    return SizedBox(
      width: 50,

      child: Row(
        children: List.generate(
          6,
          (index) => Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: Colors.grey.shade300,
            ),
          ),
        ),
      ),
    );
  }

  /// ======================================================
  /// PROCESS CARD
  /// ======================================================

  static Widget processCard(
    IconData icon,
    Color color,
    String title,
    String desc,
    String btnText,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: cardDecoration(),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 18),

          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),

          const SizedBox(height: 4),

          Expanded(
            child: Text(desc, style: const TextStyle(color: Color(0xFF6B7280))),
          ),


          SizedBox(
            width: double.infinity,
            child: OutlinedButton(onPressed: () {}, child: Text(btnText)),
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// PROJECT ONBOARDING CHECKLIST UI
  /// ======================================================

  static Widget checklistCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// TITLE
          const Text(
            "Project Onboarding Checklist",

            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 18),

          /// HEADER
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),

              borderRadius: BorderRadius.circular(10),
            ),

            child: const Row(
              children: [
                Expanded(
                  child: Text(
                    "Task",

                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),

                Text(
                  "Status",

                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          /// ROWS
          checklistRow(
            "Quotation Approved",
            "Completed",
          ),

          checklistRow(
            "Work Order Uploaded",
            "Pending",
          ),

          checklistRow(
            "Project Signoff Uploaded",
            "Pending",
          ),

          checklistRow(
            "Material Selection Completed",
            "Pending",
          ),

          checklistRow(
            "Advance Payment Received",
            "Pending",
          ),

          checklistRow(
            "Ready for Production",
            "Locked",
          ),

          const SizedBox(height: 10),

          /// NOTE BOX
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: const Color(0xFFF5F7FF),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Icon(
                  Icons.info_outline,
                  color: Color(0xFF2563EB),
                  size: 20,
                ),

                SizedBox(width: 10),

                Expanded(
                  child: Text(
                    "Note: Production will start only after all the above steps are completed.",

                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF374151),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// CHECKLIST ROW
  /// ======================================================

  static Widget checklistRow(
      String title,
      String status,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 16,
      ),

      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFF3F4F6),
          ),
        ),
      ),

      child: Row(
        children: [
          /// ICON
          Icon(
            status == "Completed"
                ? Icons.check_circle
                : status == "Pending"
                ? Icons.radio_button_unchecked
                : Icons.lock,

            size: 20,

            color: status == "Completed"
                ? const Color(0xFF22C55E)
                : status == "Pending"
                ? const Color(0xFFD1D5DB)
                : const Color(0xFF9CA3AF),
          ),

          const SizedBox(width: 14),

          /// TITLE
          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF111827),
              ),
            ),
          ),

          /// STATUS CHIP
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color: status == "Completed"
                  ? const Color(0xFFDCFCE7)
                  : status == "Pending"
                  ? const Color(0xFFFEF3C7)
                  : const Color(0xFFF3F4F6),

              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              status,

              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,

                color: status == "Completed"
                    ? const Color(0xFF15803D)
                    : status == "Pending"
                    ? const Color(0xFFD97706)
                    : const Color(0xFF6B7280),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// =======================================================
  /// COMMON CARD WRAPPER
  /// =======================================================

  static Widget cardWrapper(
      String title,
      Widget child,
      ) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,

            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }

  /// ======================================================
  /// RECENT ACTIVITY
  /// ======================================================

  static Widget recentActivityCard() {
    return cardWrapper(
      "Recent Activity",

      Column(
        children: [
          activityTile(
            Icons.check_circle,
            Colors.green,
            "Quotation approved by Amit Kumar",
            "22 May 2024, 10:30 AM",
          ),

          activityTile(
            Icons.description,
            Colors.blue,
            "Project created",
            "22 May 2024, 11:25 AM",
          ),

          activityTile(
            Icons.send,
            Colors.purple,
            "Quotation sent to client",
            "20 May 2024, 04:30 PM",
          ),

          activityTile(
            Icons.straighten,
            Colors.orange,
            "Site measurement completed",
            "18 May 2024, 10:30 AM",
          ),
          activityTile(
            Icons.person,
            Colors.redAccent,
            "Lead Converted to project",
            "18 May 2024, 2:45 PM",
          ),
        ],
      ),
    );
  }

  static Widget activityTile(
    IconData icon,
    Color color,
    String title,
    String date,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: color, size: 18),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 4),

                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// SUMMARY CARD
  /// ======================================================

  static Widget projectSummaryCard() {
    return cardWrapper(
      "Project Summary",

      Column(
        children: [
          summaryRow("Client Name", "Amit Kumar"),
          summaryRow("Mobile Number", "+91 9876543210"),
          summaryRow("Email", "amitkumar@gmail.com"),
          summaryRow("Work Type", "Modular + Civil"),
          summaryRow("Property Type", "Apartment"),
          summaryRow("Area (Sq.Ft.)", "1200"),
          summaryRow("Project Value", "₹12,80,000"),
          summaryRow("Expected Delivery", "25 Jul 2024"),
          summaryRow("Project Manager", "Karan Singh"),
        ],
      ),
    );
  }

  static Widget summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Color(0xFF6B7280)),
            ),
          ),

          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  /// ======================================================
  /// DOCUMENTS CARD
  /// ======================================================

  static Widget documentsCard() {
    return cardWrapper(
      "Documents & Uploads",

      SizedBox(
        height: 145,

        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,

          child: Row(
            children: [
              documentItem(
                Icons.picture_as_pdf,
                Colors.green,
                "Work Order",
                "Not Uploaded",
                "Upload",
              ),

              const SizedBox(width: 12),

              documentItem(
                Icons.description,
                Colors.orange,
                "Project Signoff",
                "Not Uploaded",
                "Upload",
              ),

              const SizedBox(width: 12),

              documentItem(
                Icons.inventory_2,
                Colors.pink,
                "Material Selection List",
                "Not Completed",
                "Start Now",
              ),

              const SizedBox(width: 12),

              documentItem(
                Icons.payments,
                Colors.redAccent,
                "Advance Payment Receipt",
                "Not Uploaded",
                "Add Payment",
              ),

              const SizedBox(width: 12),

              documentItem(
                Icons.insert_drive_file,
                Colors.green,
                "Other Documents",
                "0 Files",
                "Upload",
              ),
            ],
          ),
        ),
      ),
    );
  }
  static Widget documentItem(
      IconData icon,
      Color color,
      String title,
      String subtitle,
      String buttonText,
      ) {
    return Container(
      width: 160,
      height: 120,

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// TOP ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: color.withOpacity(.10),

                  borderRadius: BorderRadius.circular(10),
                ),

                child: Icon(
                  icon,
                  color: color,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      title,

                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      subtitle,

                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Spacer(),

          /// BUTTON
          SizedBox(
            width: double.infinity,
            height: 32,

            child: OutlinedButton(
              onPressed: () {},

              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.zero,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              child: Text(
                buttonText,

                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ======================================================
  /// NOTES CARD
  /// ======================================================

  static Widget notesCard() {
    return cardWrapper(
      "Important Notes",

      Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          bulletText("Please upload all signed documents to avoid delays."),

          bulletText(
            "Material once approved cannot be changed without revision.",
          ),

          bulletText("Advance payment is mandatory before production."),

          bulletText("Contact your project manager for assistance."),
        ],
      ),
    );
  }

  /// ======================================================
  /// BULLET
  /// ======================================================

  static Widget bulletText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.only(top: 7),
            child: CircleAvatar(radius: 3, backgroundColor: Colors.black),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(text, style: const TextStyle(color: Color(0xFF374151))),
          ),
        ],
      ),
    );
  }



  /// ======================================================
  /// CARD DECORATION
  /// ======================================================

  static BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.04),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

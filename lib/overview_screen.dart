import 'package:flutter/material.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 9, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      body: NestedScrollView(
        physics: const BouncingScrollPhysics(),

        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            /// APP BAR
            SliverAppBar(
              backgroundColor: Colors.white,

              pinned: true,

              elevation: 0,

              automaticallyImplyLeading: false,

              titleSpacing: 0,

              toolbarHeight: 70,

              title: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: const Color(0xFF2563EB).withOpacity(.1),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.change_history,
                        color: Color(0xFF2563EB),
                        size: 22,
                      ),
                    ),

                    const Text(
                      "SiteTriangle",
                      style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const Spacer(),

                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.search, color: Color(0xFF64748B)),
                    ),

                    Stack(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.notifications_none_rounded,
                            color: Color(0xFF64748B),
                          ),
                        ),

                        Positioned(
                          right: 12,
                          top: 12,

                          child: Container(
                            width: 12,
                            height: 12,

                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),

                            child: const Center(
                              child: Text(
                                "2",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Container(
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 9,
                            backgroundColor: Color(0xFF2563EB),

                            child: Text(
                              "K",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          SizedBox(width: 2),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                "Karan Singh",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Row(
                                children: [
                                  Text("Admin", style: TextStyle(fontSize: 10)),
                                  SizedBox(width: 3),
                                  Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    size: 20,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// PROJECT HEADER
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,

                padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// BREADCRUMB
                    Row(
                      children: const [
                        Text(
                          "Projects",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF2563EB),
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(width: 4),

                        Icon(
                          Icons.chevron_right,
                          size: 14,
                          color: Color(0xFF94A3B8),
                        ),

                        SizedBox(width: 4),

                        Text(
                          "ST-2024-1256",
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    /// TITLE
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),

                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2FF),
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Icon(
                            Icons.home_work_outlined,
                            color: Color(0xFF2563EB),
                            size: 20,
                          ),
                        ),

                        const SizedBox(width: 12),

                        const Expanded(
                          child: Text(
                            "ST-2024-1256 – Amit Kumar Residence",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF111827),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    /// BADGE
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(50),
                      ),

                      child: const Text(
                        "Enquiry / Measurement",
                        style: TextStyle(
                          color: Color(0xFF16A34A),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// INFO
                    Wrap(
                      spacing: 18,
                      runSpacing: 10,

                      children: const [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: 14,
                              color: Color(0xFF94A3B8),
                            ),

                            SizedBox(width: 5),

                            Text(
                              "Boring Road, Patna, Bihar",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Client:",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF94A3B8),
                              ),
                            ),

                            SizedBox(width: 4),

                            Text(
                              "Amit Kumar",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "Mobile:",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF94A3B8),
                              ),
                            ),

                            SizedBox(width: 4),

                            Text(
                              "+91 9876543210",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// BUTTONS
                    if (isMobile) ...[
                      SizedBox(
                        width: double.infinity,

                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.share_outlined),
                          label: const Text("Share"),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,

                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text("Edit Project"),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(
                          onPressed: () {},

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2563EB),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),

                          child: const Text(
                            "Convert to Quotation",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ] else ...[
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.share_outlined),
                              label: const Text("Share"),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.edit_outlined),
                              label: const Text("Edit Project"),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            flex: 2,

                            child: ElevatedButton(
                              onPressed: () {},

                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),

                              child: const Text(
                                "Convert to Quotation",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),

            /// STATUS CARD
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 14, 16, 14),

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: GridView.count(
                  shrinkWrap: true,

                  physics: const NeverScrollableScrollPhysics(),

                  crossAxisCount: isMobile ? 2 : 6,

                  crossAxisSpacing: 16,

                  mainAxisSpacing: 16,

                  childAspectRatio: isMobile ? 1.8 : 2.3,

                  children: [
                    statusItem("Project Status", "Enquiry / Measurement", true),

                    statusItem("Work Type", "Modular + Civil", false),

                    statusItem("Property Type", "Apartment", false),

                    statusItem("Area (Sq. Ft.)", "1200", false),

                    statusItem("Expected Start Date", "15 Jul 2024", false),

                    statusItem("Estimated Budget", "₹12 - ₹15 Lakh", false),
                  ],
                ),
              ),
            ),

            /// TAB BAR
            SliverPersistentHeader(
              pinned: true,

              delegate: _StickyTabBarDelegate(
                TabBar(
                  controller: _tabController,

                  isScrollable: true,

                  indicatorColor: const Color(0xFF2563EB),

                  labelColor: const Color(0xFF2563EB),

                  unselectedLabelColor: const Color(0xFF64748B),

                  labelStyle: const TextStyle(fontWeight: FontWeight.w600),

                  tabs: const [
                    Tab(text: "Overview"),
                    Tab(text: "Site Measurement"),
                    Tab(text: "Modular Quotation"),
                    Tab(text: "Non Modular Quotation"),
                    Tab(text: "Site Images"),
                    Tab(text: "Concept Design / Idea"),
                    Tab(text: "Documents"),
                    Tab(text: "Checklist"),
                    Tab(text: "Activity Log"),
                  ],
                ),
              ),
            ),
          ];
        },

        body: TabBarView(
          controller: _tabController,

          children: List.generate(9, (index) => _buildOverviewContent()),
        ),
      ),
    );
  }

  Widget _buildOverviewContent() {
    final screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 700;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        children: [
          /// PROJECT PROGRESS
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Project Progress",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 20),

                if (isMobile) ...[
                  Center(child: _progressCircle()),

                  const SizedBox(height: 24),

                  _progressList(),
                ] else ...[
                  Row(
                    children: [
                      _progressCircle(),

                      const SizedBox(width: 30),

                      Expanded(child: _progressList()),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),

          /// PROJECT INFO
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Project Information",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 20),

                infoRow("Client Name",":", "Amit Kumar"),
                infoRow("Mobile Number",":",  "+91 9876543210"),
                infoRow("Email ID",":",  "amitkumar@gmail.com"),
                infoRow("Work Type",":",  "Modular + Civil"),
                infoRow("Property Type",":",  "Apartment"),
                infoRow("Project Type",":",  "Residential Interior"),
                infoRow("Area",":",  "1200 Sq. Ft."),
                infoRow("Address",":",  "Boring Road, Patna, Bihar-800001"),
                statusItem("Project Status     :",  "Enquiry / Measurement", true),
                infoRow("Expected Start date",":", "   20 Jul 2024"),
                infoRow("Estimated Budget",":", "₹12 - ₹15 Lakh"),
                infoRow("Lead Source", ":","Website"),
                infoRow("Assigned On",":", "20 May 2024"),
                infoRow("Assigned To", ":","Karan Singh"),
              ],
            ),
          ),
          SizedBox(height: 16),

          /// PROJECT TIMELINE
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Project Timeline",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 24),

                timelineItem(
                  title: "Lead Captured",
                  date: "20 May 2024",
                  isCompleted: true,
                  isActive: false,
                  isLast: false,
                ),

                timelineItem(
                  title: "Site Measurement",
                  date: "22 May 2024",
                  isCompleted: false,
                  isActive: true,
                  isLast: false,
                ),

                timelineItem(
                  title: "Modular Quotation",
                  date: "Pending",
                  isCompleted: false,
                  isActive: false,
                  isLast: false,
                ),

                timelineItem(
                  title: "Non Modular Quotation",
                  date: "Pending",
                  isCompleted: false,
                  isActive: false,
                  isLast: false,
                ),

                timelineItem(
                  title: "Concept Design / Idea",
                  date: "Pending",
                  isCompleted: false,
                  isActive: false,
                  isLast: false,
                ),

                timelineItem(
                  title: "Client Approval",
                  date: "Pending",
                  isCompleted: false,
                  isActive: false,
                  isLast: false,
                ),

                timelineItem(
                  title: "Project Won",
                  date: "Pending",
                  isCompleted: false,
                  isActive: false,
                  isLast: true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// QUICK ACTIONS
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Quick Actions",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 20),
                SizedBox(
                  height: 190,

                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    child: Row(
                      children: [

                        quickActionCard(
                          "Site Measurement",
                          "Capture site measurements",
                          Icons.straighten,
                          Colors.blue,
                        ),

                        const SizedBox(width: 14),

                        quickActionCard(
                          "Modular Quotation",
                          "Create modular quotation",
                          Icons.grid_view_outlined,
                          Colors.green,
                        ),

                        const SizedBox(width: 14),

                        quickActionCard(
                          "Non Modular",
                          "Create non modular quotation",
                          Icons.description_outlined,
                          Colors.deepPurple,
                        ),

                        const SizedBox(width: 14),

                        quickActionCard(
                          "Site Images",
                          "Upload site photos",
                          Icons.image_outlined,
                          Colors.orange,
                        ),

                        const SizedBox(width: 14),

                        quickActionCard(
                          "Concept Design",
                          "Add concept or ideas",
                          Icons.lightbulb_outline,
                          Colors.pink,
                        ),

                        const SizedBox(width: 14),

                        quickActionCard(
                          "Checklist",
                          "Upload checklist",
                          Icons.checklist,
                          Colors.teal,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// PROJECT TEAM
          /// PROJECT TEAM
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Project Team",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 22),

                projectTeamMember(
                  role: "Project Owner",
                  name: "Karan Singh",
                  image:
                  "https://i.pravatar.cc/150?img=11",
                ),

                projectTeamMember(
                  role: "Designer",
                  name: "Priya Sharma",
                  image:
                  "https://i.pravatar.cc/150?img=32",
                ),

                projectTeamMember(
                  role: "Sales Executive",
                  name: "Vikash Kumar",
                  image:
                  "https://i.pravatar.cc/150?img=15",
                ),

                projectTeamMember(
                  role: "Site Engineer",
                  name: "Rohit Verma",
                  image:
                  "https://i.pravatar.cc/150?img=18",
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 48,

                  child: OutlinedButton(
                    onPressed: () {},

                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),

                      side: BorderSide(
                        color: Colors.grey.shade300,
                      ),
                    ),

                    child: const Text(
                      "View All Team Members",
                      style: TextStyle(
                        color: Color(0xFF2563EB),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          /// RECENT ACTIVITY
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    const Text(
                      "Recent Activity",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    OutlinedButton(
                      onPressed: () {},
                      child: const Text("View All"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                activityRow(
                  Icons.straighten,
                  "Site measurement details added",
                  "Karan Singh",
                  "22 May 2024",
                ),

                activityRow(
                  Icons.image_outlined,
                  "Site images uploaded (5 photos)",
                  "Rohit Verma",
                  "22 May 2024",
                ),

                activityRow(
                  Icons.lightbulb_outline,
                  "Concept idea added",
                  "Priya Sharma",
                  "23 May 2024",
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          /// NOTES CARD
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF7ED),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: const Icon(
                        Icons.sticky_note_2_outlined,
                        size: 18,
                        color: Color(0xFFF59E0B),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Text(
                      "Notes",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                /// NOTE BOX
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),

                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),

                  child: const Text(
                    "Client is looking for modular kitchen, 2 wardrobes, TV unit and false ceiling for living & bedrooms.",

                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                /// BOTTOM SECTION
                LayoutBuilder(
                  builder: (context, constraints) {
                    bool isMobile = constraints.maxWidth < 600;

                    if (isMobile) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 18,
                                color: Color(0xFF6B7280),
                              ),

                              const SizedBox(width: 10),

                              const Text(
                                "Next Follow-up:",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF6B7280),
                                ),
                              ),

                              const SizedBox(width: 6),

                              const Expanded(
                                child: Text(
                                  "25 May 2024",
                                  overflow: TextOverflow.ellipsis,

                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          SizedBox(
                            width: double.infinity,

                            child: OutlinedButton(
                              onPressed: () {},

                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),

                              child: const Text("Add Note"),
                            ),
                          ),
                        ],
                      );
                    }

                    /// TABLET / DESKTOP
                    return Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                          color: Color(0xFF6B7280),
                        ),

                        const SizedBox(width: 10),

                        const Text(
                          "Next Follow-up:",
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
                          ),
                        ),

                        const SizedBox(width: 6),

                        const Text(
                          "25 May 2024",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),

                        const Spacer(),

                        OutlinedButton(
                          onPressed: () {},

                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: const Text("Add Note"),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: child,
    );
  }

  Widget _progressCircle() {
    return SizedBox(
      width: 110,
      height: 110,

      child: Stack(
        alignment: Alignment.center,

        children: [
          SizedBox(
            width: 110,
            height: 110,

            child: CircularProgressIndicator(
              value: 0.3,
              strokeWidth: 9,
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: const AlwaysStoppedAnimation(Color(0xFF2563EB)),
            ),
          ),

          const Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Text(
                "30%",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),

              SizedBox(height: 2),

              Text(
                "Completed",
                style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _progressList() {

    final items = [
      {
        "title": "Site Measurement",
        "done": true,
      },

      {
        "title": "Modular Quotation",
        "done": true,
      },

      {
        "title": "Non Modular Quotation",
        "done": false,
      },

      {
        "title": "Concept Design / Idea",
        "done": false,
      },

      {
        "title": "Documents & Checklist",
        "done": false,
      },

      {
        "title": "Client Approval",
        "done": false,
      },
    ];

    return Column(
      children: items.map((item) {

        final bool done = item["done"] as bool;

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // STATUS ICON
              Icon(
                done
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,

                color: done
                    ? Colors.green
                    : Colors.grey.shade400,

                size: 18,
              ),

              const SizedBox(width: 10),

              // TEXT
              Expanded(
                child: Text(
                  item["title"].toString(),

                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,

                    color: done
                        ? Colors.black87
                        : Colors.grey.shade700,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget quickActionCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    final screenWidth = MediaQuery.of(context).size.width;

    double width;

    if (screenWidth < 600) {
      width = (screenWidth / 2) - 24;
    } else if (screenWidth < 1000) {
      width = (screenWidth / 3) - 24;
    } else {
      width = 220;
    }

    return Container(
      width: width,

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: const Color(0xFFE5E7EB)),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        mainAxisSize: MainAxisSize.min,

        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: color.withOpacity(.12),
                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(icon, color: color, size: 22),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 11,
              height: 1.4,
              color: Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String title,String semiColumn, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),

      child: Row(
        children: [
          Expanded(
            flex: 2,

            child: Text(
              title,
              style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
          ),
          Expanded(
            flex: 2,

            child: Text(
              semiColumn,
              style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
          ),

          Expanded(
            flex: 3,

            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget timelineItem({
    required String title,
    required String date,
    required bool isCompleted,
    required bool isActive,
    required bool isLast,
  }) {

    Color dotColor;

    if (isCompleted) {
      dotColor = Colors.green;
    } else if (isActive) {
      dotColor = const Color(0xFF2563EB);
    } else {
      dotColor = Colors.white;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// LEFT TIMELINE
          Column(
            children: [

              // DOT
              Container(
                width: 20,
                height: 20,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  color: isCompleted
                      ? Colors.green.withOpacity(.12)
                      : isActive
                      ? const Color(0xFF2563EB).withOpacity(.12)
                      : Colors.white,

                  border: Border.all(
                    color: isCompleted
                        ? Colors.green
                        : isActive
                        ? const Color(0xFF2563EB)
                        : Colors.grey.shade400,

                    width: 2,
                  ),
                ),

                child: Center(
                  child: Container(
                    width: 8,
                    height: 8,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? Colors.green
                          : isActive
                          ? const Color(0xFF2563EB)
                          : Colors.transparent,
                    ),
                  ),
                ),
              ),

              // LINE
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: Colors.grey.shade300,
                  ),
                ),
            ],
          ),

          const SizedBox(width: 14),

          /// RIGHT CONTENT
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// TITLE
                  Expanded(
                    child: Text(
                      title,

                      style: TextStyle(
                        fontSize: 14,

                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.w500,

                        color: isActive
                            ? const Color(0xFF2563EB)
                            : const Color(0xFF111827),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// DATE / STATUS
                  Text(
                    date,

                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,

                      color: date == "Pending"
                          ? const Color(0xFF9CA3AF)
                          : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget projectTeamMember({
    required String role,
    required String name,
    required String image,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          /// ROLE
          Text(
            role,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 10),

          /// USER ROW
          Row(
            children: [

              CircleAvatar(
                radius: 22,
                backgroundImage: NetworkImage(image),
              ),

              const SizedBox(width: 14),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget activityRow(IconData icon, String title, String name, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(8),

            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              borderRadius: BorderRadius.circular(10),
            ),

            child: Icon(icon, size: 18, color: const Color(0xFF2563EB)),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                Wrap(
                  spacing: 8,

                  children: [
                    Text(
                      "by $name",
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),

                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget statusItem(String title, String value, bool badge) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
        ),

        const SizedBox(height: 9),

        if (badge)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(50),
            ),

            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF16A34A),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          )
        else
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
      ],
    );
  }
}

class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _StickyTabBarDelegate(this.tabBar);

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) {
    return false;
  }
}

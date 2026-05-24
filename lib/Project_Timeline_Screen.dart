import 'package:flutter/material.dart';

class ProjectTimelineScreen extends StatefulWidget {
  const ProjectTimelineScreen({super.key});

  @override
  State<ProjectTimelineScreen> createState() => _ProjectTimelineScreenState();
}

class _ProjectTimelineScreenState extends State<ProjectTimelineScreen>
    with TickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();

    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            /// APP BAR
            SliverAppBar(
              pinned: true,
              floating: false,
              elevation: 0,
              backgroundColor: Colors.white,
              expandedHeight: isMobile ? 560 : 340,

              leading: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Color(0xFF111827),
                ),
              ),

              actions: [
                if (isMobile)
                  Padding(
                    padding: const EdgeInsets.only(right: 12),

                    child: Row(
                      children: [
                        topActionButton(Icons.share_outlined),

                        const SizedBox(width: 8),

                        topActionButton(Icons.download_outlined),
                      ],
                    ),
                  ),
              ],

              flexibleSpace: FlexibleSpaceBar(
                background: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 80, 16, 12),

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
                                color: Color(0xFF6B7280),
                              ),
                            ),

                            SizedBox(width: 6),

                            Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: Color(0xFF9CA3AF),
                            ),

                            SizedBox(width: 6),

                            Text(
                              "ST-2024-1256",
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF2563EB),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        /// TITLE
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "Project Timeline (Gantt)",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(30),
                              ),

                              child: const Text(
                                "Live",
                                style: TextStyle(
                                  color: Color(0xFF16A34A),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// INFO CARD
                        Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),

                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(.04),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),

                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: infoTile(
                                      "Project ID",
                                      "ST-2024-1256",
                                    ),
                                  ),

                                  Expanded(
                                    child: infoTile("Client", "Amit Kumar"),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 14),

                              Row(
                                children: [
                                  Expanded(
                                    child: infoTile(
                                      "Work Type",
                                      "Modular + Civil",
                                    ),
                                  ),

                                  Expanded(
                                    child: infoTile(
                                      "Site Address",
                                      "Boring Road, Patna, Bihar ",
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 14),

                              Row(
                                children: [
                                  Expanded(
                                    child: infoTile("Area (Sq.Ft.)", "1200 "),
                                  ),
                                  Expanded(
                                    child: infoTile(
                                      "Project Value",
                                      "₹12,80,000",
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: infoTile(
                                      "Expected  Handover",
                                      "25 Jul 2024",
                                    ),
                                  ),
                                ],
                              ),

                              Row(
                                children: [
                                  Expanded(
                                    child: outlinedTopButton(
                                      Icons.share,
                                      "Share",
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  Expanded(
                                    child: outlinedTopButton(
                                      Icons.download,
                                      "Export",
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  Expanded(
                                    child: filledTopButton(
                                      Icons.add,
                                      "Add Activity",
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),

              /// STICKY TAB BAR
              bottom: PreferredSize(

                preferredSize: const Size.fromHeight(80),

                child: Container(
                  color: const Color(0xFFF5F7FB),

                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),

                  child: Container(
                    height: 52,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),

                    child: TabBar(
                      controller: tabController,

                      isScrollable: true,

                      tabAlignment: TabAlignment.start,

                      labelPadding: const EdgeInsets.symmetric(horizontal: 18),

                      splashFactory: NoSplash.splashFactory,

                      overlayColor: WidgetStateProperty.all(
                        Colors.transparent,
                      ),

                      indicator: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFF2563EB),
                            width: 2.5,
                          ),
                        ),
                      ),

                      indicatorSize: TabBarIndicatorSize.label,

                      dividerColor: Colors.transparent,

                      labelColor: const Color(0xFF2563EB),

                      unselectedLabelColor: const Color(0xFF6B7280),

                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),

                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),

                      tabs: const [
                        Tab(
                          height: 52,
                          child: Text("Timeline View"),
                        ),

                        Tab(
                          height: 52,
                          child: Text("Table View"),
                        ),

                        Tab(
                          height: 52,
                          child: Text("Calendar View"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ];
        },

        body: TabBarView(
          controller: tabController,

          children: [
            /// TIMELINE TAB
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  isMobile
                      ? Column(
                          children: [
                            ganttChartCard(),

                            const SizedBox(height: 16),
                            taskTableCard(isMobile),
                            SizedBox(height: 16,),
                            healthCard(),

                            const SizedBox(height: 16),

                            summaryCard(),

                            const SizedBox(height: 16),

                            activityStatusCard(),

                            const SizedBox(height: 16),

                            shareTimelineCard(),
                            SizedBox(height: 16,),
                            recentUpdatesCard()
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Expanded(flex: 4, child: ganttChartCard()),

                            const SizedBox(width: 16),

                            Expanded(
                              flex: 1,

                              child: Column(
                                children: [
                                  healthCard(),

                                  const SizedBox(height: 16),

                                  summaryCard(),

                                  const SizedBox(height: 16),

                                  activityStatusCard(),

                                  const SizedBox(height: 16),

                                  shareTimelineCard(),
                                ],
                              ),
                            ),
                          ],
                        ),
                ],
              ),
            ),

            /// TABLE TAB
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: taskTableCard(isMobile),
            ),

            /// CALENDAR TAB
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Container(
                height: 500,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                ),

                child: const Center(
                  child: Text(
                    "Calendar View",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// TOP SMALL BUTTON
  static Widget topActionButton(IconData icon) {
    return Container(
      height: 42,
      width: 42,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),

        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),

      child: Icon(icon, size: 20, color: const Color(0xFF374151)),
    );
  }

  static Widget outlinedTopButton(IconData icon, String text) {
    return OutlinedButton.icon(
      onPressed: () {},

      icon: Icon(icon, size: 18),

      label: Text(text),

      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF374151),

        side: const BorderSide(color: Color(0xFFE5E7EB)),

        padding: const EdgeInsets.symmetric(vertical: 14),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static Widget filledTopButton(IconData icon, String text) {
    return ElevatedButton.icon(
      onPressed: () {},

      icon: Icon(icon, size: 18),

      label: Text(text),

      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2563EB),

        foregroundColor: Colors.white,

        elevation: 0,

        padding: const EdgeInsets.symmetric(vertical: 14),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static Widget infoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
        ),

        const SizedBox(height: 6),

        Text(
          value,

          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
        ),
      ],
    );
  }

  /// ===============================
  /// BEAUTIFUL GANTT CHART (ANDROID)
  /// Replace ONLY ganttChartCard()
  /// ===============================

  static Widget ganttChartCard() {
    final tasks = [
      {
        "title": "Concept Design",
        "start": 1,
        "duration": 4,
        "color": const Color(0xFF4F7DF3),
        "date": "10 May - 22 May",
      },
      {
        "title": "Detailed Design",
        "start": 5,
        "duration": 5,
        "color": const Color(0xFF5B6CFF),
        "date": "23 May - 05 Jun",
      },
      {
        "title": "Pre Execution",
        "start": 10,
        "duration": 4,
        "color": const Color(0xFFB56DFF),
        "date": "06 Jun - 16 Jun",
      },
      {
        "title": "Site Marking",
        "start": 14,
        "duration": 3,
        "color": const Color(0xFFF5C044),
        "date": "17 Jun - 20 Jun",
      },
      {
        "title": "Production",
        "start": 17,
        "duration": 10,
        "color": const Color(0xFF4CD964),
        "date": "21 Jun - 20 Jul",
      },
      {
        "title": "Kitchen",
        "start": 27,
        "duration": 5,
        "color": const Color(0xFFFF5CA8),
        "date": "21 Jul - 30 Jul",
      },
      {
        "title": "Wardrobe",
        "start": 30,
        "duration": 6,
        "color": const Color(0xFFFF6FAE),
        "date": "01 Aug - 20 Aug",
      },
      {
        "title": "Hardware",
        "start": 34,
        "duration": 3,
        "color": const Color(0xFF16C6D9),
        "date": "21 Aug - 25 Aug",
      },
      {
        "title": "Cleaning",
        "start": 37,
        "duration": 2,
        "color": const Color(0xFFFF9A3E),
        "date": "26 Aug - 28 Aug",
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),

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
          /// TOP BAR
          Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chevron_left),
              ),

              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.chevron_right),
              ),

              const SizedBox(width: 6),

              OutlinedButton(onPressed: () {}, child: const Text("Today")),

              const Spacer(),

              const Text(
                "Month",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2563EB),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// HORIZONTAL SCROLL
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                /// MONTHS HEADER
                Row(
                  children: [
                    const SizedBox(width: 160),

                    monthHeader("May 2024", 220),
                    monthHeader("Jun 2024", 220),
                    monthHeader("Jul 2024", 220),
                    monthHeader("Aug 2024", 220),
                  ],
                ),

                const SizedBox(height: 12),

                /// DATE HEADER
                Row(
                  children: [
                    headerCell("Activity / Milestone", 160),

                    ...List.generate(
                      40,
                      (index) => dayCell("${(index * 2) + 1}"),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// TASKS
                Column(
                  children: List.generate(tasks.length, (index) {
                    final task = tasks[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 18),

                      child: Row(
                        children: [
                          /// LEFT TITLE
                          SizedBox(
                            width: 160,

                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 4,
                                  backgroundColor: task["color"] as Color,
                                ),

                                const SizedBox(width: 10),

                                Expanded(
                                  child: Text(
                                    task["title"].toString(),

                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// GRAPH AREA
                          SizedBox(
                            width: 800,
                            height: 28,

                            child: Stack(
                              children: [
                                /// GRID LINES
                                Row(
                                  children: List.generate(
                                    40,
                                    (i) => Container(
                                      width: 20,
                                      height: 28,

                                      decoration: BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: Colors.grey.shade200,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                /// TASK BAR
                                Positioned(
                                  left: (task["start"] as int) * 20,

                                  child: Container(
                                    width: (task["duration"] as int) * 20,

                                    height: 18,

                                    decoration: BoxDecoration(
                                      color: task["color"] as Color,
                                      borderRadius: BorderRadius.circular(30),

                                      boxShadow: [
                                        BoxShadow(
                                          color: (task["color"] as Color)
                                              .withOpacity(.35),

                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                /// DATE LABEL
                                Positioned(
                                  left:
                                      ((task["start"] as int) * 20) +
                                      ((task["duration"] as int) * 20) +
                                      8,

                                  top: 1,

                                  child: Text(
                                    task["date"].toString(),

                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF6B7280),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// MONTH HEADER
  /// ===============================

  static Widget monthHeader(String title, double width) {
    return Container(
      alignment: Alignment.center,
      width: width,

      child: Text(
        title,

        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: Color(0xFF374151),
        ),
      ),
    );
  }

  static Widget headerCell(String title, double width) {
    return Container(
      width: width,
      alignment: Alignment.centerLeft,

      child: Text(
        title,

        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }

  /// ===============================
  /// DAY CELL
  /// ===============================

  static Widget dayCell(String day) {
    return Container(
      width: 20,
      alignment: Alignment.center,

      child: Text(
        day,

        style: const TextStyle(fontSize: 10, color: Color(0xFF6B7280)),
      ),
    );
  }

  static Widget ganttItem(
    String title,
    Color color,
    String date,
    double width,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,

                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),

              Text(
                date,

                style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
              ),
            ],
          ),

          const SizedBox(height: 10),

          LayoutBuilder(
            builder: (context, constraints) {
              return Container(
                width: constraints.maxWidth * width,

                height: 18,

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(.7)],
                  ),

                  borderRadius: BorderRadius.circular(30),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// PROJECT HEALTH CARD
  /// FULL FINAL CODE
  /// ===============================

  static Widget healthCard() {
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
            "Project Health",

            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              /// =========================
              /// CIRCULAR PROGRESS
              /// =========================
              SizedBox(
                height: 120,
                width: 120,

                child: Stack(
                  alignment: Alignment.center,

                  children: [
                    /// BACKGROUND RING
                    SizedBox(
                      height: 120,
                      width: 120,

                      child: CircularProgressIndicator(
                        value: 1,
                        strokeWidth: 10,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation(
                          Colors.grey.shade200,
                        ),
                      ),
                    ),

                    /// GREEN PROGRESS
                    SizedBox(
                      height: 120,
                      width: 120,

                      child: CircularProgressIndicator(
                        value: 0.78,
                        strokeWidth: 10,

                        backgroundColor: Colors.transparent,

                        valueColor: const AlwaysStoppedAnimation(
                          Color(0xFF22C55E),
                        ),
                      ),
                    ),

                    /// CENTER TEXT
                    const Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Text(
                          "78%",

                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF111827),
                          ),
                        ),

                        SizedBox(height: 2),

                        Text(
                          "On Track",

                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF6B7280),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 24),

              /// =========================
              /// STATUS LEGEND
              /// =========================
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    healthLegend(
                      color: const Color(0xFF22C55E),
                      title: "On Track",
                    ),

                    const SizedBox(height: 14),

                    healthLegend(
                      color: const Color(0xFFF59E0B),
                      title: "At Risk",
                    ),

                    const SizedBox(height: 14),

                    healthLegend(
                      color: const Color(0xFFEF4444),
                      title: "Delayed",
                    ),

                    const SizedBox(height: 14),

                    healthLegend(
                      color: const Color(0xFFD1D5DB),
                      title: "Not Started",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// HEALTH LEGEND ITEM
  /// ===============================

  static Widget healthLegend({required Color color, required String title}) {
    return Row(
      children: [
        Container(
          height: 10,
          width: 10,

          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),

        const SizedBox(width: 12),

        Text(
          title,

          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
      ],
    );
  }

  static Widget summaryCard() {
    return sideCard(
      title: "Timeline Summary",

      child: Column(
        children: [
          summaryRow("Project Start", "10 May 2024"),

          summaryRow("Planned End", "30 Aug 2024"),

          summaryRow("Duration", "113 Days"),

          summaryRow("Elapsed", "39 Days"),

          summaryRow("Remaining", "74 Days"),
        ],
      ),
    );
  }

  static Widget activityStatusCard() {
    return sideCard(
      title: "Activity Status",

      child: Column(
        children: [
          statusRow("Completed", Colors.green, "4"),

          statusRow("In Progress", Colors.orange, "1"),

          statusRow("Not Started", Colors.grey, "5"),

          statusRow("Delayed", Colors.red, "0"),
        ],
      ),
    );
  }

  static Widget sideCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,

            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),

          const SizedBox(height: 18),

          child,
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

  static Widget statusRow(String title, Color color, String count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),

      child: Row(
        children: [
          CircleAvatar(radius: 5, backgroundColor: color),

          const SizedBox(width: 10),

          Expanded(child: Text(title)),

          Text(count, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }

  /// SHARE CARD
  static Widget shareTimelineCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Share This Timeline",

            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 8),

          const Text(
            "Share live project timeline with client or stakeholders.",

            style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),

              borderRadius: BorderRadius.circular(12),

              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),

            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    "https://sitetrain.gle/ST-2024-1256",

                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(
                      color: Color(0xFF2563EB),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(8),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: const Icon(Icons.copy_rounded, size: 18),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton.icon(
              onPressed: () {},

              icon: const Icon(Icons.open_in_new, color: Colors.white),

              label: const Text("View as Client"),

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2563EB),

                foregroundColor: Colors.white,

                padding: const EdgeInsets.symmetric(vertical: 14),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// =======================================================
  /// BEAUTIFUL TABLE CARD
  /// Android + Web Responsive
  /// =======================================================

  static Widget taskTableCard(bool isMobile) {
    final List<Map<String, dynamic>> tasks = [
      {
        "id": "1",
        "activity": "Concept Design",
        "plannedStart": "10 May 2024",
        "plannedFinish": "22 May 2024",
        "actualStart": "10 May 2024",
        "actualFinish": "22 May 2024",
        "progress": 1.0,
        "status": "Completed",
        "owner": "Priya Sharma",
        "health": Colors.green,
      },
      {
        "id": "2",
        "activity": "Detailed Design",
        "plannedStart": "23 May 2024",
        "plannedFinish": "05 Jun 2024",
        "actualStart": "24 May 2024",
        "actualFinish": "06 Jun 2024",
        "progress": 1.0,
        "status": "Completed",
        "owner": "Vikash Kumar",
        "health": Colors.green,
      },
      {
        "id": "3",
        "activity": "Pre Execution Document",
        "plannedStart": "06 Jun 2024",
        "plannedFinish": "16 Jun 2024",
        "actualStart": "06 Jun 2024",
        "actualFinish": "17 Jun 2024",
        "progress": 1.0,
        "status": "Completed",
        "owner": "Rohit Verma",
        "health": Colors.green,
      },
      {
        "id": "4",
        "activity": "Site Marking",
        "plannedStart": "17 Jun 2024",
        "plannedFinish": "20 Jun 2024",
        "actualStart": "18 Jun 2024",
        "actualFinish": "21 Jun 2024",
        "progress": 1.0,
        "status": "Completed",
        "owner": "Site Engineer",
        "health": Colors.green,
      },
      {
        "id": "5",
        "activity": "Production",
        "plannedStart": "21 Jun 2024",
        "plannedFinish": "20 Jul 2024",
        "actualStart": "21 Jun 2024",
        "actualFinish": "--",
        "progress": 0.65,
        "status": "In Progress",
        "owner": "Production Team",
        "health": Colors.orange,
      },
      {
        "id": "6",
        "activity": "Site Start",
        "plannedStart": "21 Jul 2024",
        "plannedFinish": "30 Jul 2024",
        "actualStart": "--",
        "actualFinish": "--",
        "progress": 0.0,
        "status": "Not Started",
        "owner": "Site Manager",
        "health": Colors.grey,
      },
      {
        "id": "6.1",
        "activity": "Kitchen",
        "plannedStart": "21 Jul 2024",
        "plannedFinish": "10 Aug 2024",
        "actualStart": "--",
        "actualFinish": "--",
        "progress": 0.0,
        "status": "Not Started",
        "owner": "Site Team",
        "health": Colors.grey,
      },
      {
        "id": "6.2",
        "activity": "Wardrobe",
        "plannedStart": "01 Aug 2024",
        "plannedFinish": "20 Aug 2024",
        "actualStart": "--",
        "actualFinish": "--",
        "progress": 0.0,
        "status": "Not Started",
        "owner": "Site Team",
        "health": Colors.grey,
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// HEADER
          Padding(
            padding: const EdgeInsets.all(20),

            child: Row(
              children: [
                const Text(
                  "Project Activities",

                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),

                const Spacer(),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: Text(
                    "${tasks.length} Tasks",

                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF374151),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          /// TABLE
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,

            child: DataTable(
              headingRowHeight: 58,
              dataRowMinHeight: 68,
              dataRowMaxHeight: 72,
              horizontalMargin: 20,
              columnSpacing: 28,

              headingTextStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: Color(0xFF111827),
              ),

              columns: const [
                DataColumn(label: Text("#")),

                DataColumn(
                  label: SizedBox(
                    width: 180,
                    child: Text("Activity / Milestone"),
                  ),
                ),

                DataColumn(label: Text("Planned Start")),

                DataColumn(label: Text("Planned Finish")),

                DataColumn(label: Text("Actual Start")),

                DataColumn(label: Text("Actual Finish")),

                DataColumn(label: Text("Progress")),

                DataColumn(label: Text("Status")),

                DataColumn(label: Text("Owner")),

                DataColumn(label: Text("Health")),
              ],

              rows: tasks.map((task) {
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        task["id"],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    DataCell(
                      SizedBox(
                        width: 180,

                        child: Text(
                          task["activity"],

                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ),
                    ),

                    DataCell(Text(task["plannedStart"])),

                    DataCell(Text(task["plannedFinish"])),

                    DataCell(Text(task["actualStart"])),

                    DataCell(Text(task["actualFinish"])),

                    /// PROGRESS
                    DataCell(
                      SizedBox(
                        width: 120,

                        child: Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),

                                child: LinearProgressIndicator(
                                  value: task["progress"],

                                  minHeight: 8,

                                  backgroundColor:
                                  Colors.grey.shade200,

                                  valueColor:
                                  AlwaysStoppedAnimation<Color>(
                                    task["progress"] == 1
                                        ? Colors.green
                                        : task["progress"] > 0
                                        ? Colors.orange
                                        : Colors.grey,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              "${(task["progress"] * 100).toInt()}%",

                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// STATUS
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),

                        decoration: BoxDecoration(
                          color: task["status"] == "Completed"
                              ? const Color(0xFFDCFCE7)
                              : task["status"] == "In Progress"
                              ? const Color(0xFFFEF3C7)
                              : const Color(0xFFF3F4F6),

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          task["status"],

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,

                            color: task["status"] == "Completed"
                                ? const Color(0xFF15803D)
                                : task["status"] == "In Progress"
                                ? const Color(0xFFD97706)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ),
                    ),

                    /// OWNER
                    DataCell(
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundColor: const Color(0xFFE5E7EB),

                            child: Text(
                              task["owner"][0],

                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF374151),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Text(
                            task["owner"],

                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// HEALTH
                    DataCell(
                      CircleAvatar(
                        radius: 6,
                        backgroundColor: task["health"],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );

  }

  /// =======================================================
  /// RECENT UPDATES CARD
  /// FULL BEAUTIFUL UI
  /// =======================================================

  static Widget recentUpdatesCard() {
    final List<Map<String, dynamic>> updates = [
      {
        "title": "Site marking completed",
        "date": "21 Jun 2024, 04:30 PM",
        "by": "Site Engineer",
        "icon": Icons.assignment_turned_in_outlined,
        "color": const Color(0xFF2563EB),
      },
      {
        "title": "Pre execution document approved",
        "date": "17 Jun 2024, 11:20 AM",
        "by": "Amit Kumar",
        "icon": Icons.edit_document,
        "color": const Color(0xFF6B7280),
      },
      {
        "title": "Production started",
        "date": "21 Jun 2024, 09:16 AM",
        "by": "Production Team",
        "icon": Icons.check_box_outlined,
        "color": const Color(0xFF22C55E),
      },
    ];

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
            "Recent Updates",

            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 20),

          /// UPDATE LIST
          ...updates.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// ICON BOX
                  Container(
                    height: 34,
                    width: 34,

                    decoration: BoxDecoration(
                      color: (item["color"] as Color).withOpacity(.10),

                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: Icon(
                      item["icon"],
                      size: 18,
                      color: item["color"],
                    ),
                  ),

                  const SizedBox(width: 14),

                  /// TEXT AREA
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        /// TITLE
                        Text(
                          item["title"],

                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF111827),
                          ),
                        ),

                        const SizedBox(height: 6),

                        /// DATE + BY
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,

                          children: [
                            Text(
                              item["date"],

                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF6B7280),
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const Text(
                              "by",

                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),

                            Text(
                              item["by"],

                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF374151),
                                fontWeight: FontWeight.w600,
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
          }).toList(),

          const SizedBox(height: 6),

          /// VIEW ALL BUTTON
          Center(
            child: TextButton(
              onPressed: () {},

              child: const Text(
                "View All Updates",

                style: TextStyle(
                  color: Color(0xFF2563EB),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


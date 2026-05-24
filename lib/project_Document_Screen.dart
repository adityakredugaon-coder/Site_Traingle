import 'package:flutter/material.dart';
import 'document_details_screen.dart';

class ProjectDocumentsScreen extends StatefulWidget {
  const ProjectDocumentsScreen({super.key});

  @override
  State<ProjectDocumentsScreen> createState() =>
      _ProjectDocumentsScreenState();
}

class _ProjectDocumentsScreenState
    extends State<ProjectDocumentsScreen>
    with TickerProviderStateMixin {
  int selectedFolder = 12;

  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> folders = [
    {"name": "01. Client Information", "count": 5},
    {"name": "02. Site Measurement", "count": 12},
    {"name": "03. Design", "count": 18},
    {"name": "04. Quotation", "count": 8},
    {"name": "05. Approvals", "count": 10},
    {"name": "06. Material Selection", "count": 15},
    {"name": "07. Project Planning", "count": 6},
    {"name": "08. Procurement", "count": 14},
    {"name": "09. Production", "count": 9},
    {"name": "10. Site Execution", "count": 21},
    {"name": "11. Quality Check", "count": 7},
    {"name": "12. Payments", "count": 11},
    {"name": "13. Project Documents", "count": 30},
    {"name": "14. Handover", "count": 8},
    {"name": "15. Post Handover", "count": 6},
    {"name": "16. Closure", "count": 5},
  ];

  final List<Map<String, dynamic>> documents = [
    {
      "name": "Agreements",
      "type": "Folder",
      "uploadedBy": "Karan Singh",
      "date": "15 May 2024",
      "size": "--",
      "tag": "Legal",
      "icon": Icons.folder_rounded,
      "color": Colors.amber,
    },
    {
      "name": "Warranties",
      "type": "Folder",
      "uploadedBy": "Amit Kumar",
      "date": "18 May 2024",
      "size": "--",
      "tag": "Warranty",
      "icon": Icons.folder_rounded,
      "color": Colors.amber,
    },
    {
      "name": "Compliance",
      "type": "Folder",
      "uploadedBy": "Site Engineer",
      "date": "20 May 2024",
      "size": "--",
      "tag": "Compliance",
      "icon": Icons.folder_rounded,
      "color": Colors.amber,
    },
    {
      "name": "Work Order.pdf",
      "type": "PDF",
      "uploadedBy": "Karan Singh",
      "date": "15 May 2024",
      "size": "1.25 MB",
      "tag": "Agreement",
      "icon": Icons.picture_as_pdf,
      "color": Colors.red,
    },
    {
      "name": "Project Signoff.pdf",
      "type": "PDF",
      "uploadedBy": "Amit Kumar",
      "date": "18 May 2024",
      "size": "1.02 MB",
      "tag": "Approval",
      "icon": Icons.picture_as_pdf,
      "color": Colors.red,
    },
    {
      "name": "Material Selection List.pdf",
      "type": "PDF",
      "uploadedBy": "Amit Kumar",
      "date": "20 May 2024",
      "size": "2.45 MB",
      "tag": "Client Doc",
      "icon": Icons.picture_as_pdf,
      "color": Colors.red,
    },
    {
      "name": "Site Image - Living Room.jpg",
      "type": "JPG",
      "uploadedBy": "Site Engineer",
      "date": "21 May 2024",
      "size": "3.35 MB",
      "tag": "Site Image",
      "icon": Icons.image,
      "color": Colors.green,
    },
    {
      "name": "Kitchen Layout.dwg",
      "type": "DWG",
      "uploadedBy": "Designer",
      "date": "22 May 2024",
      "size": "4.80 MB",
      "tag": "Drawing",
      "icon": Icons.architecture,
      "color": Colors.blue,
    },
    {
      "name": "Invoice - Advance.pdf",
      "type": "PDF",
      "uploadedBy": "Accounts",
      "date": "24 May 2024",
      "size": "650 KB",
      "tag": "Invoice",
      "icon": Icons.picture_as_pdf,
      "color": Colors.red,
    },
  ];

  // ✅ Navigation helper
  void _openDocumentDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const DocumentDetailsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: NestedScrollView(
          controller: _scrollController,

          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              /// APP BAR
              SliverAppBar(
                pinned: true,
                floating: false,
                elevation: 0,
                backgroundColor: Colors.white,
                toolbarHeight: 70,
                titleSpacing: 0,

                title: Row(
                  children: [
                    const SizedBox(width: 6),

                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Color(0xFF111827),
                      ),
                    ),

                    Expanded(
                      child: Container(
                        height: 46,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9FAFB),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE5E7EB)),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.folder_open_rounded, size: 18),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "STP-2024-1256",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: Color(0xFF111827),
                                ),
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down_rounded),
                          ],
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.notifications_none_rounded,
                        color: Color(0xFF111827),
                      ),
                    ),

                    const Padding(
                      padding: EdgeInsets.only(right: 14),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Color(0xFFE0E7FF),
                        child: Text(
                          "AK",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// HEADER
              SliverToBoxAdapter(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Expanded(
                            child: Text(
                              "Project Documents",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCFCE7),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Text(
                              "In Progress",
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

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            topInfoCard("Project ID", "STP-2024-1256"),
                            topInfoCard("Client Name", "Mr. Amit Kumar"),
                            topInfoCard("Site Address", "Boring Road, Patna"),
                            topInfoCard("Work Type", "Modular + Civil"),
                            topInfoCard("Area(Sq. Ft.)", "1200"),
                            topInfoCard("Start Date", "10 May 2024"),
                            topInfoCard("Expected Handover", "25 Jul 2024"),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            actionButton("Upload", Icons.upload_file_outlined),
                            const SizedBox(width: 12),
                            actionButton("New Folder", Icons.create_new_folder),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.share_outlined,
                                color: Colors.white,
                              ),
                              label: const Text(
                                "Share",
                                style: TextStyle(color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2563EB),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ];
          },

          /// BODY
          body: Row(
            children: [
              /// LEFT FOLDER PANEL
              Container(
                width: 280,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search folders...",
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: const Color(0xFFF9FAFB),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),

                    Expanded(
                      child: ListView.builder(
                        itemCount: folders.length,
                        itemBuilder: (context, index) {
                          final folder = folders[index];
                          final selected = selectedFolder == index;

                          return InkWell(
                            // ✅ Folder click → DocumentDetailsScreen
                            onTap: () {
                              setState(() => selectedFolder = index);
                              _openDocumentDetails(context);
                            },

                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: selected
                                    ? const Color(0xFFEEF2FF)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.folder_rounded,
                                    color: selected
                                        ? const Color(0xFF2563EB)
                                        : Colors.amber,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      folder["name"],
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: selected
                                            ? const Color(0xFF2563EB)
                                            : const Color(0xFF111827),
                                      ),
                                    ),
                                  ),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: const Color(0xFFF3F4F6),
                                    child: Text(
                                      folder["count"].toString(),
                                      style: const TextStyle(fontSize: 10),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  /// DOCUMENT TILE — ✅ context pass kiya aur GestureDetector add kiya
  Widget mobileDocumentTile(Map<String, dynamic> doc, BuildContext context) {
    return GestureDetector(
      onTap: () => _openDocumentDetails(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (doc["color"] as Color).withOpacity(.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    doc["icon"],
                    color: doc["color"],
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        doc["name"],
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "${doc["uploadedBy"]} • ${doc["date"]}",
                        style: const TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(child: Text("Download")),
                    const PopupMenuItem(child: Text("Share")),
                    const PopupMenuItem(child: Text("Delete")),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                miniChip(doc["type"]),
                const SizedBox(width: 10),
                miniChip(doc["size"]),
              ],
            ),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                doc["tag"],
                style: const TextStyle(
                  color: Color(0xFF2563EB),
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download_outlined),
                    label: const Text("Download"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _openDocumentDetails(context),
                    icon: const Icon(
                      Icons.remove_red_eye_outlined,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "View",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2563EB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget miniChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }

  static Widget topInfoCard(String title, String value) {
    return Container(
      width: 180,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
        ],
      ),
    );
  }

  static Widget actionButton(String title, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(icon),
      label: Text(title),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
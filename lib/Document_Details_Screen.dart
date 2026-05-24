import 'package:flutter/material.dart';

class DocumentDetailsScreen extends StatelessWidget {
  const DocumentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final documents = [
      {
        "name": "Agreements",
        "type": "-",
        "uploadedBy": "Karan Singh",
        "date": "15 May 2024 10:30 AM",
        "size": "-",
        "tag": "Legal",
        "tagColor": const Color(0xFF8B5CF6),
        "icon": Icons.folder_rounded,
        "iconColor": Colors.amber,
      },
      {
        "name": "Warranties",
        "type": "-",
        "uploadedBy": "Amit Kumar",
        "date": "18 May 2024 11:15 AM",
        "size": "-",
        "tag": "Warranty",
        "tagColor": const Color(0xFF3B82F6),
        "icon": Icons.folder_rounded,
        "iconColor": Colors.amber,
      },
      {
        "name": "Compliance",
        "type": "-",
        "uploadedBy": "Site Engineer",
        "date": "20 May 2024 09:40 AM",
        "size": "-",
        "tag": "Compliance",
        "tagColor": const Color(0xFF22C55E),
        "icon": Icons.folder_rounded,
        "iconColor": Colors.amber,
      },
      {
        "name": "Work Order.pdf",
        "type": "PDF",
        "uploadedBy": "Karan Singh",
        "date": "15 May 2024 10:30 AM",
        "size": "1.25 MB",
        "tag": "Agreement",
        "tagColor": const Color(0xFFF59E0B),
        "icon": Icons.picture_as_pdf_rounded,
        "iconColor": Colors.red,
      },
      {
        "name": "Project Signoff.pdf",
        "type": "PDF",
        "uploadedBy": "Amit Kumar",
        "date": "18 May 2024 11:20 AM",
        "size": "1.02 MB",
        "tag": "Approval",
        "tagColor": const Color(0xFF3B82F6),
        "icon": Icons.picture_as_pdf_rounded,
        "iconColor": Colors.red,
      },
      {
        "name": "Material Selection List.pdf",
        "type": "PDF",
        "uploadedBy": "Amit Kumar",
        "date": "20 May 2024 01:15 PM",
        "size": "2.45 MB",
        "tag": "Client Doc",
        "tagColor": const Color(0xFF22C55E),
        "icon": Icons.picture_as_pdf_rounded,
        "iconColor": Colors.red,
      },
      {
        "name": "Site Image - Living Room.jpg",
        "type": "JPG",
        "uploadedBy": "Site Engineer",
        "date": "21 May 2024 09:10 AM",
        "size": "3.35 MB",
        "tag": "Site Image",
        "tagColor": const Color(0xFFA855F7),
        "icon": Icons.image_rounded,
        "iconColor": Colors.green,
      },
      {
        "name": "Site Image - Kitchen.jpg",
        "type": "JPG",
        "uploadedBy": "Site Engineer",
        "date": "21 May 2024 09:12 AM",
        "size": "3.12 MB",
        "tag": "Site Image",
        "tagColor": const Color(0xFFA855F7),
        "icon": Icons.image_rounded,
        "iconColor": Colors.green,
      },
      {
        "name": "Kitchen Layout.dwg",
        "type": "DWG",
        "uploadedBy": "Designer",
        "date": "22 May 2024 02:45 PM",
        "size": "4.80 MB",
        "tag": "Drawing",
        "tagColor": const Color(0xFF2563EB),
        "icon": Icons.architecture_rounded,
        "iconColor": Colors.blue,
      },
      {
        "name": "Electrical Plan.pdf",
        "type": "PDF",
        "uploadedBy": "Designer",
        "date": "22 May 2024 03:00 PM",
        "size": "1.65 MB",
        "tag": "Drawing",
        "tagColor": const Color(0xFF2563EB),
        "icon": Icons.picture_as_pdf_rounded,
        "iconColor": Colors.red,
      },
      {
        "name": "BOQ - Final.xlsx",
        "type": "XLSX",
        "uploadedBy": "Karan Singh",
        "date": "23 May 2024 11:00 AM",
        "size": "950 KB",
        "tag": "BOQ",
        "tagColor": const Color(0xFFF59E0B),
        "icon": Icons.table_chart_rounded,
        "iconColor": Colors.green,
      },
      {
        "name": "Invoice - Advance.pdf",
        "type": "PDF",
        "uploadedBy": "Accounts",
        "date": "24 May 2024 04:20 PM",
        "size": "650 KB",
        "tag": "Invoice",
        "tagColor": const Color(0xFFF97316),
        "icon": Icons.picture_as_pdf_rounded,
        "iconColor": Colors.red,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF111827),
          ),
        ),

        title: const Text(
          "Project Documents",
          style: TextStyle(
            color: Color(0xFF111827),
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),

        actions: [
          IconButton(
            onPressed: () {},

            icon: const Icon(
              Icons.search_rounded,
              color: Color(0xFF111827),
            ),
          ),

          IconButton(
            onPressed: () {},

            icon: const Icon(
              Icons.filter_alt_outlined,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(width: 6),
        ],
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// HEADER CARD
            Container(
              width: double.infinity,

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
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: const Icon(
                          Icons.folder_copy_rounded,
                          color: Color(0xFF2563EB),
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "13. Project Documents",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            SizedBox(height: 4),

                            Text(
                              "All project files & folders",
                              style: TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: topActionButton(
                          Icons.grid_view_rounded,
                          "Grid",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: topActionButton(
                          Icons.list_alt_rounded,
                          "List",
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: topActionButton(
                          Icons.filter_alt_outlined,
                          "Filter",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// FILE LIST
            ListView.builder(
              itemCount: documents.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemBuilder: (context, index) {
                final item = documents[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      /// TOP ROW
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            height: 52,
                            width: 52,

                            decoration: BoxDecoration(
                              color: (item["iconColor"] as Color)
                                  .withOpacity(.12),

                              borderRadius: BorderRadius.circular(14),
                            ),

                            child: Icon(
                              item["icon"] as IconData,
                              color: item["iconColor"] as Color,
                              size: 28,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [
                                Text(
                                  item["name"].toString(),

                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF111827),
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  "Uploaded by ${item["uploadedBy"]}",

                                  style: const TextStyle(
                                    color: Color(0xFF6B7280),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          PopupMenuButton(
                            icon: const Icon(
                              Icons.more_vert_rounded,
                            ),

                            itemBuilder: (context) {
                              return [
                                const PopupMenuItem(
                                  value: "open",
                                  child: Text("Open"),
                                ),
                                const PopupMenuItem(
                                  value: "download",
                                  child: Text("Download"),
                                ),
                                const PopupMenuItem(
                                  value: "share",
                                  child: Text("Share"),
                                ),
                              ];
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      /// TAG
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: (item["tagColor"] as Color)
                              .withOpacity(.12),

                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          item["tag"].toString(),

                          style: TextStyle(
                            color: item["tagColor"] as Color,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// DETAILS
                      Row(
                        children: [
                          Expanded(
                            child: detailTile(
                              "Type",
                              item["type"].toString(),
                            ),
                          ),

                          Expanded(
                            child: detailTile(
                              "Size",
                              item["size"].toString(),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      detailTile(
                        "Uploaded On",
                        item["date"].toString(),
                      ),

                      const SizedBox(height: 20),

                      /// ACTION BUTTONS
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},

                              icon: const Icon(
                                Icons.download_rounded,
                                size: 18,
                              ),

                              label: const Text("Download"),

                              style: OutlinedButton.styleFrom(
                                foregroundColor:
                                const Color(0xFF2563EB),

                                side: const BorderSide(
                                  color: Color(0xFFE5E7EB),
                                ),

                                padding:
                                const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},

                              icon: const Icon(
                                Icons.remove_red_eye_rounded,
                                size: 18,
                                color: Colors.white,
                              ),

                              label: const Text(
                                "Open",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor:
                                const Color(0xFF2563EB),

                                padding:
                                const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(14),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  static Widget detailTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          title,

          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF94A3B8),
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          value,

          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13,
            color: Color(0xFF111827),
          ),
        ),
      ],
    );
  }

  static Widget topActionButton(
      IconData icon,
      String title,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF475569),
          ),

          const SizedBox(width: 8),

          Text(
            title,

            style: const TextStyle(
              color: Color(0xFF334155),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2563EB),
      ),
      home: const ProjectDashboardScreen(),
    );
  }
}

// ─────────────────────────────────────────────
//  CONSTANTS
// ─────────────────────────────────────────────
class _C {
  static const blue = Color(0xFF2563EB);
  static const blueSoft = Color(0xFFEFF6FF);
  static const bg = Color(0xFFF1F5F9);
  static const card = Colors.white;
  static const border = Color(0xFFE2E8F0);
  static const textPrimary = Color(0xFF0F172A);
  static const textSub = Color(0xFF64748B);
  static const green = Color(0xFF16A34A);
  static const orange = Color(0xFFF97316);
  static const red = Color(0xFFDC2626);
  static const purple = Color(0xFF7C3AED);
  static const cyan = Color(0xFF0891B2);
}

// ─────────────────────────────────────────────
//  MAIN SCREEN
// ─────────────────────────────────────────────
class ProjectDashboardScreen extends StatefulWidget {
  const ProjectDashboardScreen({super.key});

  @override
  State<ProjectDashboardScreen> createState() => _ProjectDashboardScreenState();
}

class _ProjectDashboardScreenState extends State<ProjectDashboardScreen>
    with SingleTickerProviderStateMixin {
  int _selectedTab = 0;

  final List<String> _tabs = [
    'Overview',
    'Timeline',
    'Tasks',
    "Site updates",
    "Financials",
    'Documents',
    'Team',
    'Activity Log',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBreadcrumb(),
            const SizedBox(height: 14),
            _buildTitleRow(),
            const SizedBox(height: 16),
            _buildActionButtons(),
            const SizedBox(height: 16),
            _buildProjectInfoCard(),
            const SizedBox(height: 18),
            _buildTabs(),
            const SizedBox(height: 18),
            _buildProgressCard(),
            const SizedBox(height: 16),
            _buildMilestoneProgressCard(),
            const SizedBox(height: 16),
            _buildMaterialCard(),
            const SizedBox(height: 16),
            _buildExpenseCard(),
            const SizedBox(height: 16),
            _buildExpenseSummaryCard(),
            const SizedBox(height: 16),
            _buildPaymentCard(),
            const SizedBox(height: 16),
            _buildDocumentsCard(),
            const SizedBox(height: 16),
            _buildHighlightsCard(),
            const SizedBox(height: 16),
            _buildQuickActionsCard(),
          ],
        ),
      ),
    );
  }

  // ── APP BAR ──────────────────────────────
  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(68),
      child: Container(
        color: Colors.white,
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: 68,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: _C.textPrimary,
                      size: 26,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: _C.border),
                      ),
                      child: TextField(
                        style: const TextStyle(fontSize: 13),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          hintText: 'Search projects, tasks...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            size: 20,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_none_rounded,
                          size: 26,
                          color: _C.textPrimary,
                        ),
                      ),
                      Positioned(
                        top: 6,
                        right: 8,
                        child: Container(
                          height: 17,
                          width: 17,
                          decoration: const BoxDecoration(
                            color: _C.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text(
                              '5',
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
                  const SizedBox(width: 4),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 18,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=3',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Karan Singh',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: _C.textPrimary,
                            ),
                          ),
                          Text(
                            'Admin',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── BREADCRUMB ───────────────────────────
  Widget _buildBreadcrumb() {
    return Row(
      children: [
        _crumb('Projects', true),
        _crumbArrow(),
        _crumb('ST-2024-1256', true),
        _crumbArrow(),
        _crumb('Dashboard', false),
      ],
    );
  }

  Widget _crumb(String text, bool isLink) => Text(
    text,
    style: TextStyle(
      color: isLink ? _C.blue : _C.textPrimary,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    ),
  );

  Widget _crumbArrow() => const Padding(
    padding: EdgeInsets.symmetric(horizontal: 6),
    child: Icon(Icons.chevron_right_rounded, size: 16, color: _C.textSub),
  );

  // ── TITLE ROW ────────────────────────────
  Widget _buildTitleRow() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Project Dashboard',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: _C.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: const Color(0xFFDCFCE7),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: _C.green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              const Text(
                'In Progress',
                style: TextStyle(
                  color: _C.green,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ── ACTION BUTTONS ───────────────────────
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: _outlineBtn(Icons.share_outlined, 'Share with Client', () {}),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _outlineBtn(Icons.edit_outlined, 'Edit Project', () {}),
        ),
      ],
    );
  }

  Widget _outlineBtn(IconData icon, String label, VoidCallback onTap) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        side: const BorderSide(color: _C.border, width: 1.5),
        foregroundColor: _C.textPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // ── PROJECT INFO CARD ────────────────────
  Widget _buildProjectInfoCard() {
    return _card(
      child: Column(
        children: [
          _infoRow('Project ID', 'ST-2024-1256', 'Client Name', 'Amit Kumar'),
          const SizedBox(height: 16),
          _infoRow(
            'Site Address',
            'Boring Road, Patna',
            'Work Type',
            'Modular + Civil',
          ),
          const SizedBox(height: 16),
          _infoRow('Area (Sq. Ft.)', '1200', 'Project Value', '₹12,80,000'),
          const SizedBox(height: 16),
          _infoRow(
            'Start Date',
            '10 May 2024',
            'Expected Handover',
            '20 Jul 2024',
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String t1, String v1, String t2, String v2) {
    return Row(
      children: [
        Expanded(child: _infoItem(t1, v1)),
        const SizedBox(width: 16),
        Expanded(child: _infoItem(t2, v2)),
      ],
    );
  }

  Widget _infoItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: _C.textSub, fontSize: 11)),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: _C.textPrimary,
          ),
        ),
      ],
    );
  }

  // ── TABS ──────────────────────────────────
  Widget _buildTabs() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (_, i) {
          final active = _selectedTab == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedTab = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: active ? _C.blue : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: active ? _C.blue : _C.border,
                  width: 1.5,
                ),
              ),
              child: Text(
                _tabs[i],
                style: TextStyle(
                  color: active ? Colors.white : _C.textSub,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── 1. PROGRESS CARD ─────────────────────
  Widget _buildProgressCard() {
    return _sectionCard(
      title: '1. Project Progress',
      icon: Icons.donut_large_rounded,
      iconColor: _C.green,
      child: Column(
        children: [
          Center(
            child: SizedBox(
              height: 160,
              width: 160,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 160,
                    width: 160,
                    child: CircularProgressIndicator(
                      value: 0.72,
                      strokeWidth: 14,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: const AlwaysStoppedAnimation(_C.green),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        '72%',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: _C.textPrimary,
                        ),
                      ),
                      Text(
                        'Completed',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _progressLegendRow(_C.green, 'Completed', '18 Tasks'),
          _progressLegendRow(_C.orange, 'In Progress', '3 Tasks'),
          _progressLegendRow(_C.textSub, 'Not Started', '2 Tasks'),
          _progressLegendRow(_C.red, 'Delayed', '0 Tasks'),
        ],
      ),
    );
  }

  Widget _progressLegendRow(Color color, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, color: _C.textPrimary),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ],
      ),
    );
  }

  // ── 2. MATERIAL PURCHASE ─────────────────
  Widget _buildMaterialCard() {
    return _sectionCard(
      title: '2. Material Purchase',
      icon: Icons.shopping_bag_outlined,
      iconColor: _C.blue,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _amountBox('Total PO Value', '₹6,95,430', _C.green),
              ),
              const SizedBox(width: 10),
              Expanded(child: _amountBox('Ordered', '₹4,95,430', _C.blue)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _amountBox('Received', '₹3,45,430', _C.green)),
              const SizedBox(width: 10),
              Expanded(child: _amountBox('Pending', '₹1,50,000', _C.orange)),
            ],
          ),
          SizedBox(height: 8),
          Divider(),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                "Recent Purchase Orders",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 60),
              Text(
                "View All",
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          _purchaseRow(
            'PO-2024-045',
            'Hafele India',
            'Received',
            _C.green,
            '₹1,25,430',
          ),
          _purchaseRow(
            'PO-2024-046',
            'Greenlam',
            'Partially Received',
            _C.orange,
            '₹2,10,000',
          ),
          _purchaseRow(
            'PO-2024-047',
            'Century Ply',
            'Ordered',
            _C.cyan,
            '₹2,10,000',
          ),
          _purchaseRow(
            'PO-2024-048',
            'Hettich India',
            'Pending',
            _C.red,
            '₹2,10,000',
          ),
        ],
      ),
    );
  }

  Widget _purchaseRow(
    String po,
    String vendor,
    String status,
    Color color,
    String amount,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  po,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: _C.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  vendor,
                  style: const TextStyle(color: _C.textSub, fontSize: 13),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _statusBadge(status, color),
              const SizedBox(height: 6),
              Text(
                amount,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── 3. PROJECT EXPENSE ───────────────────
  Widget _buildExpenseCard() {
    return _sectionCard(
      title: '3. Project Expense',
      icon: Icons.account_balance_wallet_outlined,
      iconColor: _C.purple,
      child: Column(
        children: [
          Center(
            child: SizedBox(
              height: 170,
              width: 170,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 170,
                    width: 170,
                    child: CircularProgressIndicator(
                      value: 0.84,
                      strokeWidth: 14,
                      backgroundColor: Colors.grey.shade100,
                      valueColor: const AlwaysStoppedAnimation(_C.blue),
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        '₹4,35,750',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 20,
                          color: _C.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Total Expense',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '84% of Budget',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          _progressLegendRow(_C.blue, 'Material Cost', '₹1,35,000'),
          _progressLegendRow(_C.green, 'Labor Cost', '₹45,000'),
          _progressLegendRow(_C.orange, 'Transport', '₹28,000'),
          _progressLegendRow(_C.purple, 'Other Expenses', '₹2,07,750'),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  EXPENSE SUMMARY CARD
  //  PROJECT EXPENSE ke niche ye add karo
  Widget _buildExpenseSummaryCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          /// TOP ROW
          Row(
            children: [

              const Text(
                'Expense Summary',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _C.textPrimary,
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {},

                child: const Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _C.blue,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          /// SUMMARY ITEMS
          Row(
            children: [
              Expanded(
                child: _expenseSummaryItem(
                  'Total Budget',
                  '₹12,80,000',
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _expenseSummaryItem(
                  'Total Expense',
                  '₹4,35,750',
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _expenseSummaryItem(
                  'Remaining Budget',
                  '₹8,44,250',
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _expenseSummaryItem(
                  'Expense %',
                  '34%',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ITEM UI
  Widget _expenseSummaryItem(
      String title,
      String value,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),

        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: const Color(0xFFE2E8F0),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            title,

            style: const TextStyle(
              fontSize: 12,
              color: _C.textSub,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,

            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _C.textPrimary,
            ),
          ),
        ],
      ),
    );
  }


  // ── 4. PAYMENT CARD ─────────────────────
  Widget _buildPaymentCard() {
    return _sectionCard(
      title: '4. Project Payment',
      icon: Icons.payments_outlined,
      iconColor: _C.green,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _amountBox('Project Value', '₹12,80,000', _C.blue),
              ),
              const SizedBox(width: 10),
              Expanded(child: _amountBox('Received', '₹5,85,000', _C.green)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _amountBox('Pending', '₹6,95,000', _C.orange)),
              const SizedBox(width: 10),
              Expanded(child: _amountBox('Overdue', '₹1,10,000', _C.red)),
            ],
          ),
          const SizedBox(height: 18),
          _paymentRow(
            'Advance Payment',
            '₹2,54,000',
            '10 May 2024',
            'Received',
            _C.green,
          ),
          _paymentRow(
            'Site Start',
            '₹2,54,000',
            '18 May 2024',
            'Received',
            _C.green,
          ),
          _paymentRow(
            'Production Start',
            '₹2,54,000',
            '25 Jun 2024',
            'Pending',
            _C.orange,
          ),
          _paymentRow(
            'Installation Start',
            '₹2,54,000',
            '10 Jul 2024',
            'Pending',
            _C.orange,
          ),
          _paymentRow(
            'Handover',
            '₹2,54,000',
            '20 Jul 2024',
            'Pending',
            _C.orange,
          ),
        ],
      ),
    );
  }

  Widget _paymentRow(
    String title,
    String amount,
    String date,
    String status,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.border),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: _C.textPrimary,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: _C.textSub,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      date,
                      style: const TextStyle(color: _C.textSub, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                  color: _C.textPrimary,
                ),
              ),
              const SizedBox(height: 5),
              _statusBadge(status, color),
            ],
          ),
        ],
      ),
    );
  }

  // ── 5. DOCUMENTS CARD ────────────────────
  Widget _buildDocumentsCard() {
    return _sectionCard(
      title: '5. Project Documents',
      icon: Icons.folder_outlined,
      iconColor: _C.orange,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stat cards — 2 per row, auto height, no overflow
          Row(
            children: [
              Expanded(
                child: _docStatCard(
                  Icons.description_outlined,
                  'All Documents',
                  '42',
                  _C.blue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _docStatCard(
                  Icons.share_outlined,
                  'Client Shared',
                  '18',
                  _C.purple,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _docStatCard(
                  Icons.groups_2_outlined,
                  'Team Shared',
                  '24',
                  _C.cyan,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _docStatCard(
                  Icons.pending_actions_outlined,
                  'Pending Review',
                  '5',
                  _C.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Text(
                'Recent Documents',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _C.textPrimary,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(fontWeight: FontWeight.w700, color: _C.blue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _docTableHeader(),
          const SizedBox(height: 8),
          _docRow('Work Order.pdf', 'Legal', 'Karan Singh', '15 May'),
          _docRow('Project Signoff.pdf', 'Approval', 'Amit Kumar', '18 May'),
          _docRow(
            'Material Selection.pdf',
            'Client Doc',
            'Amit Kumar',
            '20 May',
          ),
          _docRow(
            'Site Measurement.pdf',
            'Technical',
            'Site Engineer',
            '10 May',
          ),
          _docRow('PO-2024-045.pdf', 'Purchase Order', 'Karan', '20 May'),
        ],
      ),
    );
  }

  Widget _docStatCard(IconData icon, String title, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.14),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: _C.textSub,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            count,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: _C.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _docTableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'Document Name',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              'Category',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              'By',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              'Date',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
            ),
          ),
          SizedBox(width: 36, child: Icon(Icons.download_rounded, size: 16)),
        ],
      ),
    );
  }

  Widget _docRow(String name, String category, String by, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _C.border),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const Icon(
                  Icons.picture_as_pdf_outlined,
                  color: _C.red,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              category,
              style: const TextStyle(fontSize: 11, color: _C.textSub),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              by,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              date,
              style: const TextStyle(fontSize: 11, color: _C.textSub),
            ),
          ),
          SizedBox(
            width: 36,
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.download_rounded,
                size: 18,
                color: _C.blue,
              ),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  // ── PROJECT HIGHLIGHTS ───────────────────
  Widget _buildHighlightsCard() {
    return _sectionCard(
      title: 'Project Highlights',
      icon: Icons.insights_rounded,
      iconColor: _C.cyan,
      child: Column(
        children: [
          _highlightRow(
            Icons.person_outline_rounded,
            'Project Manager',
            'Karan Singh',
          ),
          _highlightRow(
            Icons.engineering_outlined,
            'Site Engineer',
            'Rohit Verma',
          ),
          _highlightRow(
            Icons.flag_outlined,
            'Project Status',
            'In Progress',
            valueColor: _C.green,
          ),
          _highlightRow(
            Icons.health_and_safety_outlined,
            'Health',
            'On Track',
            valueColor: _C.green,
          ),
          _highlightRow(Icons.timelapse_rounded, 'Days Elapsed', '75 Days'),
          _highlightRow(
            Icons.hourglass_bottom_rounded,
            'Days Remaining',
            '45 Days',
            valueColor: _C.orange,
          ),
          _highlightRow(
            Icons.calendar_today_outlined,
            'Exp. Handover',
            '25 Jul 2024',
          ),
        ],
      ),
    );
  }

  Widget _highlightRow(
    IconData icon,
    String title,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: _C.textSub),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: _C.textSub, fontSize: 13),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: valueColor ?? _C.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // ── QUICK ACTIONS ────────────────────────
  Widget _buildQuickActionsCard() {
    final width = MediaQuery.of(context).size.width;
    return _sectionCard(
      title: 'Quick Actions',
      icon: Icons.flash_on_rounded,
      iconColor: _C.orange,
      child: GridView.count(
        crossAxisCount: width < 600 ? 2 : 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.1,
        children: [
          _quickAction(Icons.add_chart_outlined, 'Add Expense', _C.blue),
          _quickAction(Icons.description_outlined, 'Add Document', _C.purple),
          _quickAction(Icons.shopping_cart_outlined, 'Create PO', _C.green),
          _quickAction(Icons.payments_outlined, 'Add Payment', _C.orange),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String title, Color color) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _C.border),
            color: color.withOpacity(0.04),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: _C.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  //  SHARED HELPERS
  // ─────────────────────────────────────────

  /// Plain white card with shadow
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  /// Section card with coloured header icon
  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 14,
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
                height: 34,
                width: 34,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _C.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _amountBox(String title, String amount, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.07),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: _C.textSub, fontSize: 11)),
          const SizedBox(height: 8),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  //  1A. MILESTONE PROGRESS CARD
  //  PROJECT PROGRESS ke niche ye code add karo
  // ─────────────────────────────────────────────

  Widget _buildMilestoneProgressCard() {
    final milestones = [
      {
        'title': 'Concept Design',
        'progress': 1.0,
        'color': _C.green,
        'percent': '100%',
      },
      {
        'title': 'Detailed Design',
        'progress': 1.0,
        'color': _C.green,
        'percent': '100%',
      },
      {
        'title': 'Pre Execution Document',
        'progress': 1.0,
        'color': _C.green,
        'percent': '100%',
      },
      {
        'title': 'Site Marking',
        'progress': 1.0,
        'color': _C.green,
        'percent': '100%',
      },
      {
        'title': 'Production',
        'progress': 0.65,
        'color': _C.orange,
        'percent': '65%',
      },
      {
        'title': 'Site Start',
        'progress': 0.20,
        'color': _C.blue,
        'percent': '20%',
      },
      {
        'title': 'Hardware Installation',
        'progress': 0.0,
        'color': Colors.grey,
        'percent': '0%',
      },
      {
        'title': 'Cleaning & Handover',
        'progress': 0.0,
        'color': Colors.grey,
        'percent': '0%',
      },
      {
        'title': 'Post Handover Documentation',
        'progress': 0.0,
        'color': Colors.grey,
        'percent': '0%',
      },
    ];

    return _sectionCard(
      title: 'Milestone Progress',
      icon: Icons.timeline_rounded,
      iconColor: _C.blue,
      child: Column(
        children: [
          Row(
            children: [
              const Spacer(),
              GestureDetector(
                onTap: () {},
                child: const Text(
                  'View Timeline',
                  style: TextStyle(
                    color: _C.blue,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          ...milestones.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  SizedBox(
                    width: 135,
                    child: Text(
                      item['title'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: _C.textPrimary,
                      ),
                    ),
                  ),

                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: item['progress'] as double,
                        minHeight: 7,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          item['color'] as Color,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  SizedBox(
                    width: 42,
                    child: Text(
                      item['percent'] as String,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _C.textPrimary,
                      ),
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
}

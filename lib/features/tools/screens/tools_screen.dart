import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit_internal.dart';
import 'package:cubit_template/config/color/app_color.dart';
import 'package:cubit_template/config/route/app_router.gr.dart';
import 'package:cubit_template/core/utils/bangla_formatter.dart';
import 'package:cubit_template/core/utils/qibla_calculator.dart';
import 'package:cubit_template/core/widgets/app_card.dart';
import 'package:cubit_template/core/widgets/section_header.dart';
import 'package:cubit_template/features/tools/widgets/tool_grid_card.dart';
import 'package:material_ui/material_ui.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final qibla = const QiblaCalculator().bearingFromNorth().round();
    return ListView(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
      children: [

        const SectionHeader(title: 'প্রয়োজনীয় টুলস ও সেটিংস'),

        14.height,

        Row(
          children: [
            Expanded(
              child: ToolGridCard(
                icon: Icons.explore_outlined,
                iconColor: colors.pRIMARY_brandClr,
                title: 'কিবলা কম্পাস',
                subtitle:
                    '${BanglaFormatter.digits(qibla)}° উত্তর থেকে · অফলাইন',
                onTap: () => context.router.push(const QiblaRoute()),
              ),
            ),
            10.width,
            Expanded(
              child: ToolGridCard(
                icon: Icons.menu_book_outlined,
                iconColor: colors.pRIMARY_brandClr,
                title: 'অফলাইন কুরআন',
                subtitle: 'বাংলা অনুবাদ ডাউনলোড',
                onTap: () => context.router.push(const QuranRoute()),
              ),
            ),
          ],
        ),
        10.height,
        Row(
          children: [
            Expanded(
              child: ToolGridCard(
                icon: Icons.auto_stories_outlined,
                iconColor: colors.sTATUS_warning,
                title: 'দৈনিক দোয়া',
                subtitle: 'সকাল-সন্ধ্যা জিকির',
                onTap: () => context.router.push(const DuaRoute()),
              ),
            ),
            10.width,
            Expanded(
              child: ToolGridCard(
                icon: Icons.calendar_month_outlined,
                iconColor: colors.sTATUS_warning,
                title: 'হিজরি ও রমজান',
                subtitle: 'সেহরি ও ইফতার সময়সূচি',
                onTap: () => context.router.push(const CalendarRoute()),
              ),
            ),
          ],
        ),
        10.height,
        ToolGridCard(
          icon: Icons.star_outline_rounded,
          iconColor: colors.pRIMARY_brandClr,
          title: 'আল্লাহর ৯৯ নাম',
          subtitle: 'অর্থসহ জিকির ও মুখস্থ',
          onTap: () => context.router.push(const AsmaRoute()),
        ),
        14.height,
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CkText(
                text: 'প্রাইভেসি ও পছন্দ',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                textColor: colors.tEXT_dark,
                textAlign: TextAlign.left,
              ),
              12.height,
              _SettingRow(
                title: 'ভাষা (Language)',
                subtitle: 'বাংলা · English',
                trailing: 'বাংলা',
              ),
              Divider(color: colors.border_divider),
              const _SettingRow(
                title: 'হিসাবপদ্ধতি ও জিরো-ট্র্যাকিং',
                subtitle: 'লোকেশন ডেটা কখনো শেয়ার করা হয় না',
                trailing: '✓',
              ),
              Divider(color: colors.border_divider),
              const _SettingRow(
                title: 'লোকাল ডেটা ব্যাকআপ',
                subtitle: 'অ্যাকাউন্ট ছাড়াই অফলাইনে সংরক্ষিত',
                trailing: 'সুরক্ষিত',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final String title;
  final String subtitle;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CkText(
                  text: title,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  textColor: colors.tEXT_dark,
                  textAlign: TextAlign.left,
                ),
                2.height,
                CkText(
                  text: subtitle,
                  fontSize: 12,
                  textColor: colors.tEXT_sub,
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
          CkText(
            text: trailing,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            textColor: colors.pRIMARY_brandClr,
          ),
        ],
      ),
    );
  }
}

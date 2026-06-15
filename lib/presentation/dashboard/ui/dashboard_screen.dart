library dashboard_ui;


import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:raiseit/core/extension/them_extension.dart';
import 'package:raiseit/core/utils/context_l10n.dart';
import 'package:raiseit/domain/entities/session_entity.dart';
import 'package:raiseit/presentation/commonUis/app_label.dart';
import 'package:raiseit/presentation/commonUis/avater_view.dart';
import 'package:raiseit/presentation/commonUis/details_list_item.dart';
import 'package:raiseit/presentation/commonUis/error_view.dart';
import 'package:raiseit/presentation/commonUis/live_badge_view.dart';
import 'package:raiseit/presentation/commonUis/loading_view.dart';
import 'package:raiseit/presentation/commonUis/outline_button.dart';
import 'package:raiseit/presentation/commonUis/primary_button.dart';
import 'package:raiseit/presentation/dashboard/dashboard_bloc.dart';
import 'package:raiseit/presentation/dashboard/dashboard_event.dart';
import 'package:raiseit/presentation/dashboard/dashboard_state.dart';
import 'package:raiseit/presentation/dashboard/ui/dashboard_new_session_button.dart';
import 'package:raiseit/presentation/onboarding/onboarding_page.dart';
import 'package:raiseit/presentation/user/user_bloc.dart';
import 'package:raiseit/presentation/user/user_state.dart';

part 'dashboard_body_view.dart';
part 'dashboard_success_view.dart';
part 'dashboard_tab_view.dart';
part 'dashboard_active_card.dart';
part 'dashboard_bottom_nav_bar.dart';


class DashboardScreen extends StatelessWidget {
  static const String routeName = '/dashboard';

  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DashboardView();

  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colorScheme.background,
      body: const SafeArea(child: _SuccessView()
          ),
      bottomNavigationBar: const _TutorBottomNavBar(),
    );
  }
}
class _FreeSessionBanner extends StatelessWidget {
  const _FreeSessionBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F8F2),
        border: Border.all(color: const Color(0xFF9FE1CB)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Free session used today',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F6E56),
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Next: LKR 500.00',
                style: TextStyle(fontSize: 11, color: Color(0xFF1D9E75)),
              ),
            ],
          ),
          Icon(Icons.credit_card_outlined,
              size: 18, color: Color(0xFF1D9E75)),
        ],
      ),
    );
  }
}






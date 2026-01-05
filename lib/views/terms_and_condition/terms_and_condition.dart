import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/privacy_policy/privacy_policy_view_model.dart';
import 'package:provider/provider.dart';

class TermsAndCondition extends StatefulWidget {
  const TermsAndCondition({super.key});

  @override
  State<TermsAndCondition> createState() => _TermsAndConditionState();
}

class _TermsAndConditionState extends State<TermsAndCondition> {

  PrivacyPolicyViewModel? privacyPolicyViewModel;
  
  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      privacyPolicyViewModel = Provider.of<PrivacyPolicyViewModel>(context,listen: false);
    });
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    privacyPolicyViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Privacy Policy'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Consumer<PrivacyPolicyViewModel>(
                  builder: (context, privacyPolicyViewModel, child) {
                    return HtmlWidget(privacyPolicyViewModel.privacyPolicy.first.policy!.termsCondition.toString());
                  },
                ),
              ),
            )
          ),
        ],
      )
    );
  }
}
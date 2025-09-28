
import 'package:clean_arachiture/features/upgrade_screen/persentaion/ui/confirm_page.dart';
import 'package:clean_arachiture/features/upgrade_screen/persentaion/ui/plan_card.dart';
import 'package:flutter/material.dart';

class UpgradePlanPage extends StatefulWidget {
  const UpgradePlanPage({super.key});
  static const String id = 'UpgradePlanPage';

  @override
  State<UpgradePlanPage> createState() => _UpgradePlanPageState();
}

enum PlanType { monthly, annually }

class _UpgradePlanPageState extends State<UpgradePlanPage> {
  PlanType? selectedPlan = PlanType.monthly;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF2EEFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Upgrade Plan',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        actions: const [SizedBox(width: 12)],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
          child: Column(
            children: [
              const SizedBox(height: 8),
         
              SizedBox(
                height: size.height * 0.18,
                child: Center(
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAE7FF),
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(image: AssetImage('assets/images/card.png'))
                    ),

                    // child: const Icon(Icons.rocket_launch, size: 68, color: Color(0xFF5B3DD8)),
                  ),
                ),
              ),

              const SizedBox(height: 18),
              const Text(
                'Seamless Anime\nExperience, Ad-Free.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF231A3A),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enjoy unlimited anime streaming without interruptions.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8A819F),
                ),
              ),

              const SizedBox(height: 28),
              PlanCard(
                title: 'Monthly',
                priceLine: '\$5 USD /Month',
                subtitle: 'Include Family Sharing',
                isSelected: selectedPlan == PlanType.monthly,
                onTap: () {
                  setState(() => selectedPlan = PlanType.monthly);
                },
                leadingIcon: Icons.play_circle_fill,
                cardColor: selectedPlan == PlanType.monthly ? const Color(0xFF1F114D) : Colors.white,
                titleColor: selectedPlan == PlanType.monthly ? Colors.white : const Color(0xFF241333),
                priceColor: selectedPlan == PlanType.monthly ? Colors.white : const Color(0xFF5B3DD8),
                subtitleColor: selectedPlan == PlanType.monthly ? Colors.white70 : const Color(0xFFB3AFC6),
              ),

              const SizedBox(height: 12),

              // Annually card
              PlanCard(
                title: 'Annually',
                priceLine: '\$50 USD /Year',
                subtitle: 'Include Family Sharing',
                isSelected: selectedPlan == PlanType.annually,
                onTap: () {
                  setState(() => selectedPlan = PlanType.annually);
                },
                leadingIcon: Icons.calendar_today,
                cardColor: selectedPlan == PlanType.annually ? const Color(0xFF1F114D) : Colors.white,
                titleColor: selectedPlan == PlanType.annually ? Colors.white : const Color(0xFF241333),
                priceColor: selectedPlan == PlanType.annually ? Colors.white : const Color(0xFF5B3DD8),
                subtitleColor: selectedPlan == PlanType.annually ? Colors.white70 : const Color(0xFFB3AFC6),
              ),

              const SizedBox(height: 26),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: selectedPlan == null
                      ? null
                      : () {
                          // proceed: show confirmation and navigate
                          final chosen = selectedPlan == PlanType.monthly ? 'Monthly' : 'Annually';
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ConfirmPage(chosenPlan: chosen),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6E3EFF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    elevation: 6,
                  ),
                  child: const Text('Continue'),
                ),
              ),
              const SizedBox(height: 18),

              // small footer text
              const Text(
                'You can cancel anytime. Payments handled securely.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF9A92B1)),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}



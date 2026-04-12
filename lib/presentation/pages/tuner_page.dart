import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tuner_app/presentation/controllers/tuner_controller.dart';
import 'package:tuner_app/presentation/widgets/tuner_gauge.dart';

class TunerPage extends StatelessWidget {
  const TunerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TunerController());

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.5,
              colors: [
                const Color(0xFF1E1E1E),
                const Color(0xFF121212),
              ],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
              const Text(
                'AFINADOR ACÚSTICO',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 60),
              Obx(() => Text(
                    controller.tuning.value.note,
                    style: TextStyle(
                      color: controller.tuning.value.inTune
                          ? Colors.greenAccent
                          : Colors.white,
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                    ),
                  )),
              Obx(() => Text(
                    '${controller.tuning.value.frequency.toStringAsFixed(1)} Hz',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 18,
                    ),
                  )),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Obx(() => TunerGauge(
                        cents: controller.tuning.value.cents,
                        inTune: controller.tuning.value.inTune,
                      )),
                ),
              ),
              const SizedBox(height: 60),
              Obx(() => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: 350,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                              onPressed: controller.toggle,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: controller.isListening.value
                                    ? Colors.redAccent
                                    : Colors.greenAccent,
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 20,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Text(
                                controller.isListening.value ? 'PARAR' : 'AFINAR AGORA',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ),
                      ),
                    ),
                  )),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

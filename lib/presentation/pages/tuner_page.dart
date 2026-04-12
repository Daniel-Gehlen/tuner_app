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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
                    controller.currentTuning.value.note,
                    style: TextStyle(
                      color: controller.currentTuning.value.inTune
                          ? Colors.greenAccent
                          : Colors.white,
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                    ),
                  )),
              Obx(() => Text(
                    '${controller.currentTuning.value.frequency.toStringAsFixed(1)} Hz',
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 18,
                    ),
                  )),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Obx(() => TunerGauge(
                      cents: controller.currentTuning.value.cents,
                      inTune: controller.currentTuning.value.inTune,
                    )),
              ),
              const SizedBox(height: 60),
              Obx(() => ElevatedButton(
                    onPressed: controller.toggleListening,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: controller.isListening.value
                          ? Colors.redAccent
                          : Colors.greenAccent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      controller.isListening.value ? 'PARAR' : 'AFINAR AGORA',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

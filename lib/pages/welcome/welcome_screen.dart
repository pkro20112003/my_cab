import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_cab/pages/welcome/welcome_controller.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          height: double.maxFinite,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 97, 177, 242),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Text(
                "MyCab...",
                textAlign: TextAlign.center,
                style: GoogleFonts.agbalumo(
                  color: Colors.amberAccent,
                  fontSize: 70,
                ),
              ),

              GetBuilder(
                init: WelcomeController(),
                builder: (controller) {
                  return PageView.builder(
                    controller: controller.page,
                    onPageChanged: (value) {
                      controller.pageCountChange(value);
                    },
                    itemCount: controller.image.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Image.asset(controller.image[index]);
                    },
                  );
                },
              ),
              GetBuilder(
                init: WelcomeController(),
                builder:
                    (controller) => Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: controller.isVisible,
                          child: Container(
                            padding: EdgeInsets.all(30),
                            decoration: BoxDecoration(
                              border: Border.all(width: 5, color: Colors.white),
                              borderRadius: BorderRadius.circular(24),
                              color: const Color.fromARGB(255, 255, 162, 105),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "Welcome to MyCab",
                                  style: GoogleFonts.abel(
                                    color: const Color.fromARGB(255, 23, 1, 1),
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 28),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: Text(
                                    "Get Started !",
                                    style: GoogleFonts.abel(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height / 4,
                        ),
                        Text(
                          controller.textHeader[controller.pageCount],
                          style: GoogleFonts.abel(
                            fontSize: 22,
                            color: const Color.fromARGB(255, 55, 29, 13),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            3,
                            (index) => Container(
                              margin: EdgeInsets.only(left: 20),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.white,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                color: const Color.fromARGB(255, 12, 245, 32),
                              ),
                              height: 8,
                              width: controller.pageCount == index ? 35 : 16,
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                      ],
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

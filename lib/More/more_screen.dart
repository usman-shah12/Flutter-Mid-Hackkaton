import 'package:e_wallet/Transfer/tarsnfer_screen.dart';
import 'package:e_wallet/home/home_screen.dart';
import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Stack(
                  children: [
                    // Purple Top Section
                    Container(
                      height: MediaQuery.of(context).size.height * 0.35,
                      color: Colors.purple,
                      child: Column(
                        children: [
                          // Top Bar
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.circle_notifications_outlined,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  "CashEase",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                                ),
                                const Spacer(),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    minimumSize: const Size(0, 30),
                                  ),
                                  child: Row(
                                    children: const [
                                      Icon(
                                        Icons.star_border_purple500_rounded,
                                        color: Colors.amber,
                                        size: 18,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        "19,722 Points",
                                        style: TextStyle(fontSize: 10),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Balance Section
                          Container(
                            margin: const EdgeInsets.only(
                              left: 20,
                              right: 20,
                              top: 20,
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "Your Balance",
                                  style: TextStyle(color: Colors.white),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Text(
                                      "Rp 24.321.900",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Icon(
                                      Icons.remove_red_eye_rounded,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // White Rounded Container
                    Positioned(
                      top: MediaQuery.of(context).size.height * 0.25,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 500,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),

                        child: Container(
                          margin: EdgeInsets.only(top: 20, right: 10, left: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  SizedBox(height: 10),
                                  Text(
                                    "Main Menu",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Spacer(),
                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Edit Menu",
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 40),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  customicon(
                                    onTap: () {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              TarsnferScreen(),
                                        ),
                                      );
                                    },
                                    Icons.transfer_within_a_station,
                                    "Transfer",
                                  ),
                                  customicon(Icons.browse_gallery, "Top Up"),
                                  customicon(Icons.money_off_csred, "Withdraw"),
                                  customicon(Icons.report, "Request"),
                                ],
                              ),
                              SizedBox(height: 40),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Payment List",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              SizedBox(height: 40),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  customicon(
                                    Icons.battery_0_bar,
                                    "Pulsa & Data",
                                  ),
                                  customicon(
                                    Icons.energy_savings_leaf,
                                    "Electricity",
                                  ),
                                  customicon(
                                    Icons.airplane_ticket_outlined,
                                    "Offline Ticket",
                                  ),
                                  customicon(
                                    Icons.cast_for_education,
                                    "Education",
                                  ),
                                ],
                              ),
                              SizedBox(height: 40),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  customicon(Icons.heart_broken, "Insurance"),
                                  customicon(Icons.auto_graph, "Invest"),
                                  customicon(Icons.wifi, "Internet & Cable"),
                                  customicon(Icons.games, "Games Voucher"),
                                ],
                              ),
                              SizedBox(height: 40),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  customicon(Icons.notes, "E-Money"),
                                  customicon(Icons.water, "Water"),
                                  customicon(
                                    Icons.leave_bags_at_home,
                                    "Shopping",
                                  ),
                                  customicon(Icons.stream, "Streaming"),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

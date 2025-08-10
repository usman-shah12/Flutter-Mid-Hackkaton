import 'package:e_wallet/More/more_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                                  child: Row(
                                    children: const [
                                      Icon(
                                        Icons.star_border_purple500_rounded,
                                        color: Colors.amber,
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

                    // White Bottom Section
                    Positioned(
                      top: MediaQuery.of(context).size.height * 0.25,
                      left: 0,
                      right: 0,
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 50),

                            // Send Again Section
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  const Text(
                                    "Send Again",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.arrow_right_alt_outlined,
                                    ),
                                    label: const Text("See all"),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 90,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    const SizedBox(width: 20),
                                    custom_icon_list(
                                      "Alexander",
                                      "https://cdn.pixabay.com/photo/2023/07/30/09/12/red-hair-girl-8158373_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                    custom_icon_list(
                                      "Armaan",
                                      "https://cdn.pixabay.com/photo/2023/01/28/20/23/ai-generated-7751688_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                    custom_icon_list(
                                      "Armaan",
                                      "https://cdn.pixabay.com/photo/2023/01/28/20/23/ai-generated-7751688_1280.jpg",
                                    ),
                                    custom_icon_list(
                                      "Alexander",
                                      "https://cdn.pixabay.com/photo/2023/07/30/09/12/red-hair-girl-8158373_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                    custom_icon_list(
                                      "Alexander",
                                      "https://cdn.pixabay.com/photo/2023/07/30/09/12/red-hair-girl-8158373_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                    custom_icon_list(
                                      "Alexander",
                                      "https://cdn.pixabay.com/photo/2023/07/30/09/12/red-hair-girl-8158373_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                    custom_icon_list(
                                      "Alexander",
                                      "https://cdn.pixabay.com/photo/2023/07/30/09/12/red-hair-girl-8158373_1280.jpg",
                                    ),
                                    const SizedBox(width: 10),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Latest Transactions Title
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                              child: Row(
                                children: [
                                  const Text(
                                    "Latest Transaction",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Spacer(),
                                  TextButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(
                                      Icons.arrow_right_alt_outlined,
                                    ),
                                    label: const Text("See all"),
                                  ),
                                ],
                              ),
                            ),

                            // Scrollable Transaction List
                            ListView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              itemCount: 12,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return custom_list_tile(
                                  Icons.transfer_within_a_station,
                                  "Transfer",
                                  "Yesterday 19:09",
                                  "-Rp 600,000",
                                  Colors.red,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Quick Actions Box
                    Positioned(
                      right: 10,
                      left: 10,
                      top: MediaQuery.of(context).size.height * 0.20,
                      child: Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 239, 242, 244),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            customicon(
                              Icons.transfer_within_a_station,
                              "Transfer",
                            ),
                            customicon(Icons.wallet, "Top Up"),
                            customicon(Icons.outbox_outlined, "Withdraw"),
                            customicon(
                              Icons.more_horiz,
                              "More",
                              onTap: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MoreScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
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
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.grey),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pause_presentation_outlined, color: Colors.grey),
            label: "Report",
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.purple,
              child: Icon(Icons.qr_code, color: Colors.white),
            ),
            label: "QR",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history, color: Colors.grey),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.grey),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// Reusable Widgets
customicon(icon, txt, {VoidCallback? onTap}) {
  return InkWell(
    onTap: onTap,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.purple),
        const SizedBox(height: 4),
        Text(txt),
      ],
    ),
  );
}

custom_icon_list(txt1, img) {
  return Column(
    children: [
      CircleAvatar(radius: 30, backgroundImage: NetworkImage(img)),
      const SizedBox(height: 4),
      Text(txt1),
    ],
  );
}

custom_list_tile(icons, txt, subtxt, price, color) {
  return ListTile(
    leading: Icon(icons),
    title: Text(txt),
    subtitle: Text(subtxt),
    trailing: Text(price, style: TextStyle(color: color)),
  );
}

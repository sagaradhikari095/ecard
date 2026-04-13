import 'dart:convert'; // JSON डाटालाई Dart को बुझ्ने ढाँचामा बदल्न प्रयोग गरिन्छ।

import 'package:ecard/model/user/user.dart'; // User डाटा मोडेल फाइल आयात गरिएको।
import 'package:ecard/screens/product_details_screen.dart'; // प्रोडक्ट डिटेल्स स्क्रिन आयात।
import 'package:ecard/widgets/row_text.dart'; // टेक्स्ट देखाउने विजेट।
import 'package:flutter/material.dart'; // फ्लटरको मुख्य मेसिनरी (UI डिजाइनका लागि)।
import 'package:http/http.dart' as http; // इन्टरनेटबाट डाटा तान्न प्रयोग गरिने प्याकेज।

class HomeScreen extends StatefulWidget { // अवस्था (State) परिवर्तन हुने खालको स्क्रिन।
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var totalValue = 0; // संख्या स्टोर गर्न बनाइएको भ्यालिएबल।
  bool isLoading = true; // डाटा लोड हुँदैछ कि छैन भनेर चेक गर्न (सुरुमा true)।

  void increment() { // थिच्दा संख्या बढाउने फङ्सन।
    totalValue++;
    setState(() {}); // स्क्रिनलाई पुन: ताजा (Refresh) पार्न।
    print('Value is $totalValue');
  }

  final List categories = ["All", "Men", "Women", "Girls"]; // क्याटेगरीको लिस्ट।
  List<User> user = []; // API बाट आउने प्रयोगकर्ताहरूको लिस्ट राख्न बनाइएको खाली लिस्ट।

  @override
  void initState() {
    // एपको यो स्क्रिन खुल्ने बित्तिकै पहिलो पटक यो भाग चल्छ।
    super.initState();
    fetchApiData(); // स्क्रिन खुल्ने बित्तिकै डाटा तान्न यो फङ्सन बोलाइएको।
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // एपको मुख्य फ्रेम वा आधार।
      body: SafeArea( // मोबाइलको क्यामेरा वा माथिको भागमा कोड नपरुस् भनेर सुरक्षित राख्छ।
        child: SingleChildScrollView( // सामग्री धेरै भयो भने स्क्रोल (माथि-मुनि) गर्न मिल्ने बनाउँछ।
          padding: EdgeInsets.all(16), // चारैतिर १६ पिक्सेलको खाली ठाउँ छोड्छ।
          child: Column( // चिजहरूलाई एउटाको मुनि अर्को गरेर राख्छ।
            spacing: 20, // कोलम भित्रका विजेटहरू बीच २० पिक्सेलको दुरी राख्छ।
            crossAxisAlignment: CrossAxisAlignment.start, // सामग्रीलाई बायाँ तर्फबाट सुरु गर्छ।
            mainAxisAlignment: MainAxisAlignment.center, // सामग्रीलाई बीचमा राख्न खोज्छ।
            children: [
              Row( // प्रोफाइल फोटो र नामलाई दायाँ-बायाँ राख्न।
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // दुई छेउमा पुर्‍याउँछ।
                children: [
                  Row( // फोटो र टेक्स्टलाई सँगै राख्न।
                    children: [
                      CircleAvatar( // गोलो घेरा भित्र फोटो देखाउन।
                        radius: 30,
                        backgroundImage: NetworkImage(
                          'https://images.pexels.com/photos/1516680/pexels-photo-1516680.jpeg',
                        ),
                      ),
                      SizedBox(width: 10), // फोटो र अक्षर बीच १० पिक्सेल खाली ठाउँ।
                      Column( // 'Hello Alex' र 'Good Morning' लाई माथि-मुनि राख्न।
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello Sagar',
                            style: TextStyle(color: Colors.grey), // खरानी रङको अक्षर।
                          ),
                          Text(
                            'Good Morning',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold, // अक्षरलाई मोटो बनाउँछ।
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row( // दायाँ पट्टिका दुईवटा आइकनहरू राख्न।
                    children: [
                      AppBarIcon(
                        iconData: Icons.local_mall, // सपिङ मलको आइकन।
                        onTap: () async {}, // थिच्दा केही काम गर्न (अहिले खाली छ)।
                      ),
                      SizedBox(width: 5), // दुई आइकन बीच ५ पिक्सेलको ग्याप।
                      AppBarIcon(
                        iconData: Icons.badge, // ब्याज आइकन।
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(
                height: 500, // लिस्ट देखिने ठाउँ ५०० पिक्सेलको उचाईमा फिक्स गरिएको।
                child: isLoading 
                    ? Center(child: CircularProgressIndicator()) // लोड हुँदैछ भने घुम्ने संकेत देखाउने।
                    : ListView.builder( // डाटा अनुसार लिस्ट बनाउने मेसिन।
                        scrollDirection: Axis.vertical, // ठाडो गरी स्क्रोल हुने।
                        shrinkWrap: true, // लिस्टलाई आवश्यक ठाउँ मात्र लिन दिने।
                        itemCount: user.length, // कतिवटा आइटम बनाउने (User लिस्टको साइज जति छ)।
                        itemBuilder: (context, index) {
                          var finalUser = user[index]; // अहिलेको पालोमा भएको प्रयोगकर्ताको डाटा।
                          return ListTile( // एउटा चिटिक्क परेको लिस्टको लाइन।
                            leading: CircleAvatar( // बायाँ पट्टि ID देखाउन।
                              child: Text(finalUser.id.toString()),
                            ),
                            title: Text(finalUser.name ?? 'n/a'), // नाम (छैन भने n/a)।
                            trailing: Text(finalUser.company!.name.toString()), // दायाँ पट्टि कम्पनीको नाम।
                            subtitle: Text(
                              finalUser.address!.geo!.lat.toString(), // मुनि पट्टि लोकेसनको अक्षांश।
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // इन्टरनेटबाट डाटा तान्ने फङ्सन
  Future<void> fetchApiData() async {
    var customHeaders = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    var url = Uri.parse('https://jsonplaceholder.typicode.com/users'); // API को लिङ्क।
    var response = await http.get(url, headers: customHeaders); // लिङ्कबाट रेस्पोन्स लिने।

    if (response.statusCode == 200) { // यदि इन्टरनेटबाट डाटा सफलतापूर्वक आयो भने।
      List data = jsonDecode(response.body); // अक्षरलाई लिस्ट (List) मा बदल्ने।

      // सबै डाटालाई 'User Model' मा ढालेर लिस्टमा राख्ने।
      user = data.map((e) => User.fromMap(e)).toList(); 
      isLoading = false; // लोड गर्ने काम सकियो।
      setState(() {}); // स्क्रिनलाई नयाँ डाटा सहित 'Update' गर्ने।
      
      print('Object Length: ${user.length}');
    }
  }
}

// माथि प्रयोग गरिएको आइकनको छुट्टै विजेट (Custom Widget)
class AppBarIcon extends StatelessWidget {
  const AppBarIcon({
    super.key,
    required this.iconData,
    required this.onTap,
    this.bgColor,
    this.iconColor,
  });

  final IconData iconData; // कुन आइकन देखाउने।
  final VoidCallback onTap; // थिच्दा के हुने।
  final Color? bgColor; // पछाडिको रङ।
  final Color? iconColor; // आइकनको रङ।

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[200], // हल्का खरानी रङको गोलो ब्याकग्राउन्ड।
        shape: BoxShape.circle,
      ),
      child: IconButton(onPressed: onTap, icon: Icon(iconData)), // थिच्न मिल्ने आइकन।
    );
  }
}
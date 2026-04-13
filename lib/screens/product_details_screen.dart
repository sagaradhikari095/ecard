import 'package:ecard/screens/home_screen.dart';
// एपमा प्रयोग हुने 'home_screen' र अन्य विजेटहरू आयात गरिएको।
import 'package:flutter/material.dart';
// फ्लटरको मुख्य UI डिजाइन टुलकिट आयात गरिएको।

class ProductDetailsScreen extends StatelessWidget {
// 'ProductDetailsScreen' नामको एउटा स्थिर (Stateless) स्क्रीन बनाइएको।
  ProductDetailsScreen({super.key});
  // कन्स्ट्रक्टर जसले यो क्लासलाई एउटा युनिक पहिचान (Key) दिन्छ।

  List size = ['S', 'M', 'L', 'Xl'];
  // सामानको उपलब्ध साइजहरूको एउटा सूची (List) तयार पारिएको।

  @override
  Widget build(BuildContext context) {
  // यो फङ्सनले स्क्रीनमा देखिने सबै UI बुन्न वा बनाउन मद्दत गर्छ।
    return Scaffold(
    // यो एउका मुख्य ढाँचा हो जसले एप बार, बडी र अन्य भागहरू मिलाउँछ।
      appBar: AppBar(
      // स्क्रीनको माथिल्लो पट्टी (Header भाग)।
        leading: AppBarIcon(
        // बाँया पट्टि रहने आइकन (पछाडि जानको लागि)।
          iconData: Icons.arrow_back,
          // आइकनको रूप 'वाण' (Arrow) जस्तो छानिएको।
          onTap: () {
          // जब यो आइकन थिचिन्छ...
            Navigator.pop(context);
            // यसले प्रयोगकर्तालाई अघिल्लो स्क्रीनमा फिर्ता लैजान्छ।
          },
        ),
        title: Text('Details'),
        // एप बारको बीचमा 'Details' लेखिएको शीर्षक।
        actions: [AppBarIcon(iconData: Icons.share, onTap: () {})],
        // दायाँ पट्टि सामान सेयर गर्ने आइकन राखिएको।
      ),
      body: SingleChildScrollView(
      // यदि सामानको जानकारी लामो भयो भने स्क्रोल गर्न मिल्ने बनाइएको।
        padding: EdgeInsets.all(12),
        // चारैतिर १२ पिक्सेलको खाली ठाउँ (Padding) छोडिएको।
        child: Column(
        // सबै कुराहरूलाई एक माथि अर्को (Vertical) गरी मिलाएर राख्न।
          crossAxisAlignment: CrossAxisAlignment.start,
          // भित्रका सबै कुराहरूलाई बाँया किनाराबाट सुरु गर्न।
          spacing: 12,
          // प्रत्येक बक्स वा टेक्स्टको बीचमा १२ पिक्सेलको दुरी राख्न।
          children: [
            Container(
            // सामानको फोटो राख्ने बाहिरी ठूलो बक्स।
              width: double.infinity,
              // बक्सको चौडाई पूरै स्क्रीन बराबर हुने।
              height: 150,
              // बक्सको उचाई १५० पिक्सेल तोकिएको।
              decoration: BoxDecoration(
                color: Colors.grey[200],
                // हल्का खैरो रङको पृष्ठभूमि।
                borderRadius: BorderRadius.circular(12),
                // कुनाहरूलाई गोलो बनाइएको।
              ),
              child: Container(
              // फोटोलाई अझ राम्रो देखाउन भित्र अर्को सेतो बक्स।
                margin: EdgeInsets.all(12),
                // बाहिरी बक्सबाट १२ पिक्सेल छोडेर भित्र बस्ने।
                decoration: BoxDecoration(
                  color: Colors.white,
                  // शुद्ध सेतो रङको पृष्ठभूमि।
                  borderRadius: BorderRadius.circular(12),
                  // यसको कुना पनि गोलो पारिएको।
                ),
                child: Row(
                // फोटो र मनपर्ने आइकनलाई दायाँ-बाँया राख्न।
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                    // फोटोले बाँकी रहेको सबै ठाउँ ओगट्ने।
                      child: Image.network(
                        'https://pngimg.com/uploads/tshirt/tshirt_PNG5449.png',
                        // इन्टरनेटबाट टिसर्टको फोटो लोड गरिएको।
                      ),
                    ),
                    AppBarIcon(iconData: Icons.favorite_border, onTap: () {}),
                    // फोटोको कुनामा 'Heart' आइकन राखिएको।
                  ],
                ),
              ),
            ),
            Row(
            // सामानको नाम र मूल्यलाई एउटै लाइनमा राख्न।
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // नाम बाँया र मूल्य दायाँ किनारामा पुर्‍याउन।
              children: [
                Column(
                // नाम र क्याटेगोरीलाई एक माथि अर्को राख्न।
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cotton T-Shirt',
                      // सामानको नाम।
                      style: Theme.of(context).textTheme.bodyLarge,
                      // ठूलो अक्षरको स्टाइल।
                    ),
                    Text(
                      'Outerwear Men',
                      // सामानको प्रकार।
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        // अक्षरलाई अलि पातलो बनाइएको।
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                Text('\$86.00', style: Theme.of(context).textTheme.bodyLarge),
                // सामानको मूल्य '$86.00' देखाइएको।
              ],
            ),
            Text('Select Size', style: Theme.of(context).textTheme.bodyLarge),
            // 'साइज छान्नुहोस्' भन्ने शीर्षक।

            SizedBox(
              height: 55,
              // साइज बक्सहरूको लागि निश्चित उचाई।
              child: Row(
              // साइजको सूची र संख्या बढाउने बटनलाई एउटै लाइनमा राख्न।
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ListView.separated(
                  // साइजहरू (S, M, L, XL) पालैपालो देखाउन।
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 6);
                      // दुईवटा साइज बक्सको बीचमा ६ पिक्सेल खाली ठाउँ।
                    },
                    scrollDirection: Axis.horizontal,
                    // साइजहरू तेर्सो (Horizontal) रूपमा बस्ने।
                    itemCount: size.length,
                    // साइजको सूचीमा जतिवटा छन् त्यति नै देखाउने।
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Container(
                      // प्रत्येक साइज (S, M, आदि) लेखिने सानो बक्स।
                        alignment: Alignment.center,
                        width: 55,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: index == 2
                              ? Colors.deepOrange
                              // यदि तेस्रो आइटम (L) हो भने सुन्तला रङ।
                              : Colors.grey[200],
                              // अन्यमा हल्का खैरो रङ।
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          size[index],
                          // सूचीबाट साइजको अक्षर (S, M, L, XL) देखाउने।
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: index == 2 ? Colors.white : Colors.black,
                            // सुन्तला रङमा सेतो अक्षर, अरुमा कालो।
                          ),
                        ),
                      );
                    },
                  ),

                  Container(
                  // सामानको संख्या (Quantity) छान्ने बक्स।
                    width: 100,
                    height: 55,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildQtyBtn('-'), // घटाउने बटन।
                        Text('1'),        // कतिवटा किन्ने भन्ने संख्या।
                        _buildQtyBtn('+'), // बढाउने बटन।
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Description',
              // 'विवरण' भन्ने शीर्षक।
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              overflow: TextOverflow.ellipsis,
              // यदि टेक्स्ट धेरै लामो भयो भने '...' देखाउने।
              maxLines: 4,
              // बढीमा ४ लाइन मात्र देखाउने।
              strutStyle: StrutStyle(fontSize: 18),
              'HEllo is more than just a tool - its a gateway to a transformed workday. With its advanced capabilities, youll breeze through tasks, crush deadlines, and reclaim your time. Whether youre an entrepreneur, student, or professional, HEllo empowers you to conquer the day and achieve your goals with ease.',
              // सामानको बारेमा वर्णन गरिएको टेक्स्ट।
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.1),
            // स्क्रीनको तलपट्टि १०% खाली ठाउँ छोडिएको।

            Row(
            // दुईवटा मुख्य बटनहरू (Add to Cart र Buy Now) को लागि।
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                  // 'Add To Cart' बटन।
                    height: 60,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black, width: 2),
                      // कालो रङको किनारा (Border) भएको।
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Icons.card_travel), // झोलाको आइकन।
                        Text(
                          'Add To Cart',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                  // 'Buy Now' बटन।
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.deepOrange,
                      // सुन्तला रङको मुख्य बटन।
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Icons.badge, color: Colors.white), // ब्याच आइकन।
                        Text(
                          'Buy Now',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // सामानको संख्या बढाउन/घटाउन प्रयोग गरिने सानो बटनको डिजाइन।
  Widget _buildQtyBtn(String label) {
    return Container(
      margin: EdgeInsets.all(4),
      alignment: Alignment.center,
      height: 30,
      width: 30,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Text(label),
    );
  }
}
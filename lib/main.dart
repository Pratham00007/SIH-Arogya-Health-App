import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(NabhaHealthcareApp());
}

class NabhaHealthcareApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nabha Healthcare',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        primaryColor: Color(0xFF00695C),
        fontFamily: 'Roboto',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF00695C),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF00695C),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.local_hospital,
                size: 80,
                color: Color(0xFF00695C),
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Nabha Healthcare',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'सबके लिए स्वास्थ्य सेवा',
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 50),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
        
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  TextEditingController _messageController = TextEditingController();
  List<ChatMessage> messages = [];
  String selectedLanguage = 'हिंदी';

  List<String> languages = ['हिंदी', 'English', 'ਪੰਜਾਬੀ'];

  @override
  void initState() {
    super.initState();
    // Add initial bot message
    messages.add(ChatMessage(
      text: 'नमस्ते! मैं आपकी स्वास्थ्य सहायता के लिए यहाँ हूँ। अपनी समस्या बताएं।',
      isBot: true,
      timestamp: DateTime.now(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('डॉक्टर से चैट'),
        backgroundColor: Color(0xFF4CAF50),
        actions: [
          PopupMenuButton<String>(
            onSelected: (String value) {
              setState(() {
                selectedLanguage = value;
              });
            },
            itemBuilder: (BuildContext context) {
              return languages.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(selectedLanguage),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Health condition selector
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.green.shade50,
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.green),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'अपनी बीमारी का प्रकार चुनें: लंबी अवधि (मधुमेह) या अस्थायी (बुखार)',
                    style: TextStyle(color: Colors.green.shade700),
                  ),
                ),
              ],
            ),
          ),

          // Chat messages
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return ChatMessageWidget(message: messages[index]);
              },
            ),
          ),

          // Input area
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    _startVoiceInput();
                  },
                  icon: Icon(Icons.mic, color: Color(0xFF4CAF50)),
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'अपना संदेश लिखें...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                FloatingActionButton(
                  onPressed: _sendMessage,
                  backgroundColor: Color(0xFF4CAF50),
                  mini: true,
                  child: Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _startVoiceInput() {
    // Simulate voice input
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('आवाज सुन रहे हैं...'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic, size: 60, color: Color(0xFF4CAF50)),
            SizedBox(height: 20),
            Text('बोलें...'),
            LinearProgressIndicator(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('रोकें'),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    setState(() {
      messages.add(ChatMessage(
        text: _messageController.text,
        isBot: false,
        timestamp: DateTime.now(),
      ));
    });

    String userMessage = _messageController.text;
    _messageController.clear();

    // Simulate bot response
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        messages.add(ChatMessage(
          text: _generateBotResponse(userMessage),
          isBot: true,
          timestamp: DateTime.now(),
        ));
      });
    });
  }

  String _generateBotResponse(String userMessage) {
    String message = userMessage.toLowerCase();
    
    if (message.contains('बुखार') || message.contains('fever')) {
      return 'बुखार के लिए: पानी अधिक पिएं, आराम करें। यदि 102°F से अधिक है तो पैरासिटामोल लें। नजदीकी फार्मेसी में उपलब्ध है।';
    } else if (message.contains('मधुमेह') || message.contains('diabetes')) {
      return 'मधुमेह के लिए नियमित जांच जरूरी है। अपनी दवाई समय पर लें। मैं आपके लिए एक विशेषज्ञ डॉक्टर की अपॉइंटमेंट बुक कर देता हूँ।';
    } else if (message.contains('सिरदर्द') || message.contains('headache')) {
      return 'सिरदर्द के लिए: पानी पिएं, आराम करें। गंभीर हो तो डिस्प्रिन ले सकते हैं। लक्षण बने रहें तो डॉक्टर से मिलें।';
    } else {
      return 'आपकी समस्या को समझने के लिए कृपया और विस्तार से बताएं। यदि गंभीर है तो तुरंत डॉक्टर से मिलना चाहिए।';
    }
  }
}

class ChatMessage {
  final String text;
  final bool isBot;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isBot,
    required this.timestamp,
  });
}

class ChatMessageWidget extends StatelessWidget {
  final ChatMessage message;

  ChatMessageWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: message.isBot ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.isBot)
            CircleAvatar(
              backgroundColor: Color(0xFF4CAF50),
              child: Icon(Icons.smart_toy, color: Colors.white, size: 20),
              radius: 16,
            ),
          if (message.isBot) SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: message.isBot ? Colors.grey.shade100 : Color(0xFF4CAF50),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.text,
                    style: TextStyle(
                      color: message.isBot ? Colors.black87 : Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      fontSize: 10,
                      color: message.isBot ? Colors.grey : Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!message.isBot) SizedBox(width: 8),
          if (!message.isBot)
            CircleAvatar(
              backgroundColor: Colors.blue,
              child: Icon(Icons.person, color: Colors.white, size: 20),
              radius: 16,
            ),
        ],
      ),
    );
  }
}

class PharmacyPage extends StatelessWidget {
  final List<Pharmacy> pharmacies = [
    Pharmacy(
      name: 'राम मेडिकल स्टोर',
      address: 'मुख्य बाजार, नाभा',
      distance: '0.5 किमी',
      phone: '+91 98765-43210',
      isOpen: true,
      rating: 4.5,
    ),
    Pharmacy(
      name: 'गुरु नानक फार्मेसी',
      address: 'बस स्टैंड के पास, नाभा',
      distance: '1.2 किमी',
      phone: '+91 98765-43211',
      isOpen: true,
      rating: 4.3,
    ),
    Pharmacy(
      name: 'शिव मेडिकल हॉल',
      address: 'सिविल अस्पताल के सामने',
      distance: '2.1 किमी',
      phone: '+91 98765-43212',
      isOpen: false,
      rating: 4.7,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('नजदीकी फार्मेसी'),
        backgroundColor: Color(0xFFFF9800),
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'दवाई का नाम खोजें...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),

          // Medicine availability banner
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.info, color: Colors.blue),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'वास्तविक समय में दवाई की उपलब्धता देखें',
                    style: TextStyle(color: Colors.blue.shade700),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // Pharmacy list
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: pharmacies.length,
              itemBuilder: (context, index) {
                return PharmacyCard(pharmacy: pharmacies[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Pharmacy {
  final String name;
  final String address;
  final String distance;
  final String phone;
  final bool isOpen;
  final double rating;

  Pharmacy({
    required this.name,
    required this.address,
    required this.distance,
    required this.phone,
    required this.isOpen,
    required this.rating,
  });
}

class PharmacyCard extends StatelessWidget {
  final Pharmacy pharmacy;

  PharmacyCard({required this.pharmacy});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  pharmacy.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: pharmacy.isOpen ? Colors.green : Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  pharmacy.isOpen ? 'खुला' : 'बंद',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: Colors.grey),
              SizedBox(width: 4),
              Expanded(
                child: Text(
                  pharmacy.address,
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ),
              Text(
                pharmacy.distance,
                style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.star, size: 16, color: Colors.amber),
              SizedBox(width: 4),
              Text(
                pharmacy.rating.toString(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Row(
                children: [
                  IconButton(
                    onPressed: () => _makeCall(context, pharmacy.phone),
                    icon: Icon(Icons.call, color: Colors.green),
                  ),
                  ElevatedButton(
                    onPressed: () => _orderMedicine(context, pharmacy),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF9800),
                      foregroundColor: Colors.white,
                    ),
                    child: Text('होम डिलीवरी'),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _makeCall(BuildContext context, String phone) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('फोन करें'),
        content: Text('$phone पर कॉल करना चाहते हैं?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('रद्द करें'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Here you would integrate with phone calling functionality
            },
            child: Text('कॉल करें'),
          ),
        ],
      ),
    );
  }

  void _orderMedicine(BuildContext context, Pharmacy pharmacy) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('होम डिलीवरी'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('फार्मेसी: ${pharmacy.name}'),
            Text('डिलीवरी समय: 30-45 मिनट'),
            Text('डिलीवरी चार्ज: ₹20'),
            SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                hintText: 'दवाई का नाम लिखें...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('रद्द करें'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showOrderConfirmation(context);
            },
            child: Text('ऑर्डर करें'),
          ),
        ],
      ),
    );
  }

  void _showOrderConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('ऑर्डर सफल'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, size: 60, color: Colors.green),
            SizedBox(height: 20),
            Text('आपका ऑर्डर बुक हो गया है!'),
            Text('ट्रैकिंग ID: #NH${DateTime.now().millisecondsSinceEpoch}'),
            SizedBox(height: 10),
            Text('SMS के द्वारा अपडेट मिलेगा'),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text('ठीक है'),
          ),
        ],
      ),
    );
  }
}

class VideoCallPage extends StatefulWidget {
  @override
  _VideoCallPageState createState() => _VideoCallPageState();
}

class _VideoCallPageState extends State<VideoCallPage> {
  bool isMicOn = true;
  bool isVideoOn = true;
  bool isCallConnected = false;

  @override
  void initState() {
    super.initState();
    // Simulate call connection after 3 seconds
    Future.delayed(Duration(seconds: 3), () {
      setState(() {
        isCallConnected = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Doctor info header
            Container(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.green,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'डॉ. राज कुमार',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        isCallConnected ? 'कनेक्टेड' : 'कनेक्ट हो रहे हैं...',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  if (!isCallConnected)
                    SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                ],
              ),
            ),

            // Video area
            Expanded(
              child: Container(
                margin: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade800,
                ),
                child: Stack(
                  children: [
                    // Doctor's video (simulated)
                    Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: [Colors.blue.shade400, Colors.purple.shade400],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.person,
                                size: 60,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              isCallConnected ? 'डॉ. राज कुमार' : 'कनेक्ट हो रहे हैं...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // User's video (small preview)
                    Positioned(
                      top: 20,
                      right: 20,
                      child: Container(
                        width: 120,
                        height: 160,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: isVideoOn ? Colors.green.shade300 : Colors.grey.shade600,
                        ),
                        child: Center(
                          child: Icon(
                            isVideoOn ? Icons.person : Icons.videocam_off,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Control buttons
            Container(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Mic button
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        isMicOn = !isMicOn;
                      });
                    },
                    backgroundColor: isMicOn ? Colors.grey.shade700 : Colors.red,
                    child: Icon(
                      isMicOn ? Icons.mic : Icons.mic_off,
                      color: Colors.white,
                    ),
                  ),

                  // End call button
                  FloatingActionButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    backgroundColor: Colors.red,
                    child: Icon(
                      Icons.call_end,
                      color: Colors.white,
                    ),
                  ),

                  // Video button
                  FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        isVideoOn = !isVideoOn;
                      });
                    },
                    backgroundColor: isVideoOn ? Colors.grey.shade700 : Colors.red,
                    child: Icon(
                      isVideoOn ? Icons.videocam : Icons.videocam_off,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF00695C), Color(0xFF4CAF50)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'नमस्ते! 🙏',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'आपका स्वास्थ्य हमारी प्राथमिकता',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        CircleAvatar(
                          radius: 25,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            color: Color(0xFF00695C),
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'डॉक्टर या सेवा खोजें...',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Emergency Banner
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.warning, color: Colors.red, size: 30),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'आपातकाल?',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                          Text(
                            'तुरंत मदद के लिए यहाँ क्लिक करें',
                            style: TextStyle(color: Colors.red.shade600),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => EmergencyPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: Text('SOS'),
                    ),
                  ],
                ),
              ),

              // Main Services
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'हमारी सेवाएं',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Service Cards
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 20),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.85,
                children: [
                  ServiceCard(
                    title: 'डॉक्टर से अपॉइंटमेंट',
                    subtitle: 'विशेषज्ञों से मिलें',
                    icon: Icons.calendar_today,
                    color: Color(0xFF2196F3),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => AppointmentPage()),
                      );
                    },
                  ),
                  ServiceCard(
                    title: 'आपातकालीन सहायता',
                    subtitle: '24/7 उपलब्ध',
                    icon: Icons.emergency,
                    color: Color(0xFFE91E63),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => EmergencyPage()),
                      );
                    },
                  ),
                  ServiceCard(
                    title: 'डॉक्टर से चैट',
                    subtitle: 'तुरंत सलाह लें',
                    icon: Icons.chat,
                    color: Color(0xFF4CAF50),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChatPage()),
                      );
                    },
                  ),
                  ServiceCard(
                    title: 'दवाई उपलब्धता',
                    subtitle: 'नजदीकी फार्मेसी',
                    icon: Icons.local_pharmacy,
                    color: Color(0xFFFF9800),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PharmacyPage()),
                      );
                    },
                  ),
                ],
              ),

              // Health Tips Section
              SizedBox(height: 30),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'स्वास्थ्य सुझाव',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    HealthTipCard(
                      title: 'पानी पिएं',
                      description: 'दिन में कम से कम 8 गिलास पानी पिएं',
                      icon: Icons.water_drop,
                      color: Color(0xFF03DAC6),
                    ),
                    HealthTipCard(
                      title: 'व्यायाम करें',
                      description: 'रोज़ाना 30 मिनट टहलें',
                      icon: Icons.fitness_center,
                      color: Color(0xFFFF6B6B),
                    ),
                    HealthTipCard(
                      title: 'संतुलित आहार',
                      description: 'फल और सब्जियां खाएं',
                      icon: Icons.restaurant,
                      color: Color(0xFF4ECDC4),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF00695C),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'होम'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'अपॉइंटमेंट'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'चैट'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'प्रोफाइल'),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  ServiceCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 40,
                color: color,
              ),
            ),
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class HealthTipCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  HealthTipCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 15),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[700],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class AppointmentPage extends StatefulWidget {
  @override
  _AppointmentPageState createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  String selectedSpecialty = 'सामान्य चिकित्सक';
  DateTime selectedDate = DateTime.now();
  String selectedTime = '10:00 AM';

  List<String> specialties = [
    'सामान्य चिकित्सक',
    'हृदय रोग विशेषज्ञ',
    'त्वचा रोग विशेषज्ञ',
    'बाल रोग विशेषज्ञ',
    'महिला रोग विशेषज्ञ',
  ];

  List<String> timeSlots = [
    '9:00 AM', '10:00 AM', '11:00 AM', '2:00 PM', '3:00 PM', '4:00 PM'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('अपॉइंटमेंट बुक करें'),
        backgroundColor: Color(0xFF00695C),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'विशेषज्ञता चुनें',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedSpecialty,
                  isExpanded: true,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedSpecialty = newValue!;
                    });
                  },
                  items: specialties.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),

            SizedBox(height: 30),
            Text(
              'तारीख चुनें',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 7,
                itemBuilder: (context, index) {
                  DateTime date = DateTime.now().add(Duration(days: index));
                  bool isSelected = date.day == selectedDate.day;
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDate = date;
                      });
                    },
                    child: Container(
                      width: 80,
                      margin: EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Color(0xFF00695C) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${date.day}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                          Text(
                            _getMonthName(date.month),
                            style: TextStyle(
                              fontSize: 12,
                              color: isSelected ? Colors.white70 : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),
            Text(
              'समय चुनें',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: timeSlots.map((time) {
                bool isSelected = time == selectedTime;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTime = time;
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? Color(0xFF00695C) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      time,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _showAppointmentConfirmation(context);
                },
                child: Text(
                  'अपॉइंटमेंट बुक करें',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    List<String> months = [
      '', 'जन', 'फर', 'मार', 'अप्र', 'मई', 'जून',
      'जुल', 'अग', 'सित', 'अक्त', 'नव', 'दिस'
    ];
    return months[month];
  }

  void _showAppointmentConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('अपॉइंटमेंट बुक हो गई'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('विशेषज्ञता: $selectedSpecialty'),
              Text('तारीख: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
              Text('समय: $selectedTime'),
              SizedBox(height: 10),
              Text(
                'आपको SMS और कॉल के द्वारा अपडेट मिलेगा।',
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: Text('ठीक है'),
            ),
          ],
        );
      },
    );
  }
}

class EmergencyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('आपातकालीन सहायता'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Column(
                children: [
                  Icon(Icons.emergency, size: 60, color: Colors.red),
                  SizedBox(height: 15),
                  Text(
                    'आपातकाल की स्थिति में',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'अपनी समस्या बताएं - आप बोल सकते हैं या लिख सकते हैं',
                    style: TextStyle(color: Colors.red.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            
            // Voice Input Button
            Container(
              width: double.infinity,
              height: 80,
              child: ElevatedButton(
                onPressed: () {
                  _showVoiceInput(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mic, size: 30),
                    SizedBox(width: 15),
                    Text(
                      'बोलकर बताएं',
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Text Input Button
            Container(
              width: double.infinity,
              height: 80,
              child: ElevatedButton(
                onPressed: () {
                  _showTextInput(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.keyboard, size: 30),
                    SizedBox(width: 15),
                    Text(
                      'लिखकर बताएं',
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 30),
            
            // Direct Call Button
            Container(
              width: double.infinity,
              height: 80,
              child: ElevatedButton(
                onPressed: () {
                  _makeEmergencyCall(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.call, size: 30),
                    SizedBox(width: 15),
                    Text(
                      'डॉक्टर को कॉल करें',
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showVoiceInput(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('आवाज रिकॉर्ड कर रहे हैं...'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic, size: 60, color: Colors.red),
            SizedBox(height: 20),
            Text('अपनी समस्या बोलें'),
            SizedBox(height: 20),
            LinearProgressIndicator(),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _showFirstAid(context);
            },
            child: Text('रोकें'),
          ),
        ],
      ),
    );
  }

  void _showTextInput(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('अपनी समस्या लिखें'),
        content: TextField(
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'यहाँ अपनी समस्या विस्तार से लिखें...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('रद्द करें'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showFirstAid(context);
            },
            child: Text('भेजें'),
          ),
        ],
      ),
    );
  }

  void _showFirstAid(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('प्राथमिक चिकित्सा'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.healing, size: 60, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'तुरंत ये कदम उठाएं:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('• गहरी सांस लें और शांत रहें'),
            Text('• आरामदायक स्थिति में बैठें'),
            Text('• पानी पिएं'),
            SizedBox(height: 15),
            Text(
              'डॉक्टर से कनेक्ट हो रहे हैं...',
              style: TextStyle(color: Colors.green),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _makeEmergencyCall(context);
            },
            child: Text('डॉक्टर से बात करें'),
          ),
        ],
      ),
    );
  }


void _makeEmergencyCall(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('डॉक्टर से कनेक्ट हो रहे हैं'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('कृपया प्रतीक्षा करें...'),
            SizedBox(height: 10),
            Text('एम्बुलेंस भी भेजी जा रही है'),
          ]
        )
      )
    );
}
}
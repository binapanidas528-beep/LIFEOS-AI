import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() {
  runApp(const LifeOSApp());
}

class LifeOSApp extends StatelessWidget {
  const LifeOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LIFEOS AI',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF101126),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

final Map<String, Map<String, String>> translations = {
  'English': {
    'welcome': 'Welcome to LIFEOS AI',
    'subtitle': 'Your personal AI life assistant',
    'ready': 'Your future starts here!',
    'description': 'Learn, create, grow and manage your life with AI.',
    'chat': 'Chat with AI',
    'tools': 'Explore Your Tools',
    'earn': 'Earn Money',
    'creator': 'Creator Studio',
    'teacher': 'AI Teacher',
    'money': 'Smart Money',
    'mission': 'Daily Missions',
    'business': 'Business Ideas',
    'chatTitle': 'LIFEOS AI Chat',
    'hint': 'Type your message...',
    'send': 'Send',
    'reply': 'Hello! I am LIFEOS AI.',
  },
  'Hindi': {
    'welcome': 'LIFEOS AI में आपका स्वागत है',
    'subtitle': 'आपका व्यक्तिगत AI जीवन सहायक',
    'ready': 'आपका भविष्य यहाँ से शुरू होता है!',
    'description': 'AI के साथ सीखें, बनाएँ और आगे बढ़ें।',
    'chat': 'AI से बात करें',
    'tools': 'अपने टूल्स देखें',
    'earn': 'पैसे कमाएँ',
    'creator': 'क्रिएटर स्टूडियो',
    'teacher': 'AI शिक्षक',
    'money': 'स्मार्ट मनी',
    'mission': 'दैनिक मिशन',
    'business': 'बिजनेस आइडिया',
    'chatTitle': 'LIFEOS AI चैट',
    'hint': 'अपना संदेश लिखें...',
    'send': 'भेजें',
    'reply': 'नमस्ते! मैं LIFEOS AI हूँ।',
  },
  'Odia': {
    'welcome': 'LIFEOS AI କୁ ସ୍ୱାଗତ',
    'subtitle': 'ଆପଣଙ୍କ ବ୍ୟକ୍ତିଗତ AI ସହାୟକ',
    'ready': 'ଆପଣଙ୍କ ଭବିଷ୍ୟତ ଏଠାରୁ ଆରମ୍ଭ!',
    'description': 'AI ସହିତ ଶିଖନ୍ତୁ, ତିଆରି କରନ୍ତୁ ଓ ଆଗକୁ ବଢ଼ନ୍ତୁ।',
    'chat': 'AI ସହିତ କଥା ହୁଅନ୍ତୁ',
    'tools': 'ଆପଣଙ୍କ ଟୁଲ୍ସ',
    'earn': 'ଟଙ୍କା ରୋଜଗାର',
    'creator': 'କ୍ରିଏଟର ଷ୍ଟୁଡିଓ',
    'teacher': 'AI ଶିକ୍ଷକ',
    'money': 'ସ୍ମାର୍ଟ ମନି',
    'mission': 'ଦୈନିକ ମିଶନ',
    'business': 'ବ୍ୟବସାୟ ଧାରଣା',
    'chatTitle': 'LIFEOS AI ଚାଟ୍',
    'hint': 'ଆପଣଙ୍କ ମେସେଜ୍ ଲେଖନ୍ତୁ...',
    'send': 'ପଠାନ୍ତୁ',
    'reply': 'ନମସ୍କାର! ମୁଁ LIFEOS AI।',
  },
  'Bengali': {
    'welcome': 'LIFEOS AI-তে স্বাগতম',
    'subtitle': 'আপনার ব্যক্তিগত AI সহকারী',
    'ready': 'আপনার ভবিষ্যৎ এখান থেকেই শুরু!',
    'description': 'AI দিয়ে শিখুন, তৈরি করুন এবং এগিয়ে যান।',
    'chat': 'AI-এর সাথে কথা বলুন',
    'tools': 'আপনার টুলস',
    'earn': 'অর্থ উপার্জন',
    'creator': 'ক্রিয়েটর স্টুডিও',
    'teacher': 'AI শিক্ষক',
    'money': 'স্মার্ট মানি',
    'mission': 'দৈনিক মিশন',
    'business': 'ব্যবসার ধারণা',
    'chatTitle': 'LIFEOS AI চ্যাট',
    'hint': 'আপনার বার্তা লিখুন...',
    'send': 'পাঠান',
    'reply': 'নমস্কার! আমি LIFEOS AI।',
  },
};

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLanguage = 'Hindi';

  String t(String key) {
    return translations[selectedLanguage]?[key] ??
        translations['English']![key]!;
  }

  void openFeature(String title, String prompt) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ChatScreen(language: selectedLanguage, featurePrompt: prompt),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'LIFEOS AI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF292C65),
        actions: [
          DropdownButton<String>(
            value: selectedLanguage,
            dropdownColor: const Color(0xFF292C65),
            underline: const SizedBox(),
            style: const TextStyle(color: Colors.white),
            icon: const Icon(Icons.language, color: Colors.white),
            items: const [
              DropdownMenuItem(value: 'Hindi', child: Text('हिंदी')),
              DropdownMenuItem(value: 'Odia', child: Text('ଓଡ଼ିଆ')),
              DropdownMenuItem(value: 'English', child: Text('English')),
              DropdownMenuItem(value: 'Bengali', child: Text('বাংলা')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedLanguage = value;
                });
              }
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t('welcome'),
              style: const TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(t('subtitle')),
            const SizedBox(height: 25),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7659F5), Color(0xFF292C65)],
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.auto_awesome, size: 40),
                  const SizedBox(height: 15),
                  Text(
                    t('ready'),
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(t('description')),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ChatScreen(language: selectedLanguage),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat),
                        label: Text(t('chat')),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChatScreen(
                                language: selectedLanguage,
                                startInLiveVoice: true,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.record_voice_over),
                        label: const Text('Live Voice Chat'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
                          SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MagicModeScreen(
                          language: selectedLanguage,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('LIFEOS Magic Mode'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7659F5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            const SizedBox(height: 30),
            Text(
              t('tools'),
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 1.15,
              children: [
                FeatureCard(
                  icon: Icons.lightbulb,
                  title: t('earn'),
                  onTap: () => openFeature(
                    t('earn'),
                    'Act as an earning and career guide. Suggest realistic and legal online and offline earning methods, useful skills, and step-by-step ways to start. Never promise guaranteed income.',
                  ),
                ),
                FeatureCard(
                  icon: Icons.palette,
                  title: t('creator'),
                  onTap: () => openFeature(
                    t('creator'),
                    'Act as a professional Creator Studio assistant. Help create social media posts, video scripts, content ideas, captions, and creative plans.',
                  ),
                ),
                FeatureCard(
                  icon: Icons.school,
                  title: t('teacher'),
                  onTap: () => openFeature(
                    t('teacher'),
                    'Act as a friendly AI teacher. Explain topics simply, answer study questions, create quizzes, and prepare learning plans.',
                  ),
                ),
                FeatureCard(
                  icon: Icons.account_balance_wallet,
                  title: t('money'),
                  onTap: () => openFeature(
                    t('money'),
                    'Act as a personal budgeting assistant. Help plan budgets, track expenses, and suggest practical savings methods. Do not promise investment returns.',
                  ),
                ),
                FeatureCard(
                  icon: Icons.flag,
                  title: t('mission'),
                  onTap: () => openFeature(
                    t('mission'),
                    'Act as a daily productivity coach. Create achievable daily goals, tasks, routines, and progress plans.',
                  ),
                ),
                FeatureCard(
                  icon: Icons.business,
                  title: t('business'),
                  onTap: () => openFeature(
                    t('business'),
                    'Act as a practical business planning assistant. Suggest business ideas, estimated startup costs, possible profits with uncertainty, and step-by-step starting plans.',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF222447),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: const Color(0xFFAA98FF)),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MagicModeScreen extends StatefulWidget {
  final String language;

  const MagicModeScreen({
    super.key,
    required this.language,
  });

  @override
  State<MagicModeScreen> createState() => _MagicModeScreenState();
}

class _MagicModeScreenState extends State<MagicModeScreen> {
  final TextEditingController goalController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  final List<Map<String, String>> conversation = [];
  List<Map<String, dynamic>> missions = [];

  String aiReply = '';
  bool isLoading = false;
  final Set<int> completedMissions = {};
  static const String magicProgressKey = 'magic_completed_missions';
  static const String magicGoalKey = 'magic_saved_goal';
  static const String magicMissionsKey = 'magic_saved_missions';
    @override
  void initState() {
    super.initState();
    loadMagicProgress();
  }

  Future<void> saveMagicProgress() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(magicGoalKey, goalController.text);
    await prefs.setString(magicMissionsKey, jsonEncode(missions));
    await prefs.setStringList(
      magicProgressKey,
      completedMissions.map((index) => index.toString()).toList(),
    );
  }

  Future<void> loadMagicProgress() async {
    final prefs = await SharedPreferences.getInstance();

    final savedGoal = prefs.getString(magicGoalKey);
    final savedMissions = prefs.getString(magicMissionsKey);
    final savedProgress = prefs.getStringList(magicProgressKey) ?? [];

    if (!mounted) return;

    setState(() {
      goalController.text = savedGoal ?? '';

      if (savedMissions != null) {
        missions = List<Map<String, dynamic>>.from(
          jsonDecode(savedMissions),
        );
      }

      completedMissions
        ..clear()
        ..addAll(savedProgress.map((value) => int.parse(value)));
    });
  }
  Future<void> sendToMagicMode({bool isFirstRequest = false}) async {
    final userMessage = isFirstRequest
        ? goalController.text.trim()
        : messageController.text.trim();

    if (userMessage.isEmpty || isLoading) return;

    if (isFirstRequest) {
      conversation.clear();
      completedMissions.clear();
      missions.clear();
    }

    setState(() {
      isLoading = true;
      conversation.add({
        'role': 'user',
        'content': userMessage,
      });
    });

    messageController.clear();

    try {
      final response = await http.post(
        Uri.parse('https://lifeos-ai-gekn.onrender.com/magic/plan'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'goal': goalController.text.trim(),
          'language': widget.language,
          'conversation': conversation,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;

        final reply = data['reply']?.toString() ?? '';

        setState(() {
          aiReply = reply;
          conversation.add({
            'role': 'assistant',
            'content': reply,
          });

          final result = data['missions'];
          if (result is List) {
            missions = result
                .whereType<Map>()
                .map((item) => Map<String, dynamic>.from(item))
                .toList();
          }
        });
        await saveMagicProgress();
      } else {
        setState(() {
          aiReply = 'Server Error: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        aiReply = 'Connection Error: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
  Future<void> askSmartCoach(int index) async {
    if (index < 0 ||
        index >= missions.length ||
        completedMissions.contains(index) ||
        isLoading) {
      return;
    }

    final reasonController = TextEditingController();

    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('LIFEOS Smart Coach'),
        content: TextField(
          controller: reasonController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'यह Mission पूरा करने में क्या परेशानी आई?',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = reasonController.text.trim();
              if (value.isNotEmpty) {
                Navigator.pop(dialogContext, value);
              }
            },
            child: const Text('Ask Coach'),
          ),
        ],
      ),
    );

    reasonController.dispose();

    if (reason == null || !mounted) return;

    final mission = missions[index];

    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('https://lifeos-ai-gekn.onrender.com/magic/coach'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'goal': goalController.text.trim(),
          'mission_title': mission['title']?.toString() ?? '',
          'mission_description':
              mission['description']?.toString() ?? '',
          'difficulty_reason': reason,
          'language': widget.language,
          'completed_missions': completedMissions
              .map((i) => missions[i]['title']?.toString() ?? '')
              .toList(),
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final newMission = data['new_mission'];

        if (data['needs_clarification'] == true ||
            newMission is! Map) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(data['reply']?.toString() ??
                    'Coach को थोड़ी और जानकारी चाहिए।'),
              ),
            );
          }
        } else {
          setState(() {
            missions[index] = {
              ...mission,
              'title': newMission['title']?.toString() ??
                  mission['title'],
              'description':
                  newMission['description']?.toString() ??
                      mission['description'],
            };
          });

          await saveMagicProgress();

         if (mounted) {
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('LIFEOS Smart Coach'),
      content: Text(
        data['reply']?.toString() ??
            'आपका Mission आसान कर दिया गया है!',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
        }
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Smart Coach Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }
  @override
  void dispose() {
    goalController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = missions.isEmpty
        ? 0.0
        : completedMissions.length / missions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('LIFEOS Magic Mode'),
        backgroundColor: const Color(0xFF292C65),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 45,
              color: Color(0xFFAA98FF),
            ),
            const SizedBox(height: 12),
            const Text(
              'Turn Your Goals Into Action!',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),

            TextField(
              controller: goalController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'अपना Goal लिखें...',
                filled: true,
                fillColor: const Color(0xFF222447),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading
                    ? null
                    : () => sendToMagicMode(isFirstRequest: true),
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Create My Magic Plan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7659F5),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),
              ),
            ),

            if (isLoading) ...[
              const SizedBox(height: 15),
              const Center(child: CircularProgressIndicator()),
            ],

            if (aiReply.isNotEmpty) ...[
              const SizedBox(height: 25),
              const Text(
                'Magic AI Coach',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF222447),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(aiReply),
              ),
            ],

            if (conversation.isNotEmpty) ...[
              const SizedBox(height: 15),
              TextField(
                controller: messageController,
                decoration: InputDecoration(
                  hintText: 'AI Coach को जवाब दें...',
                  filled: true,
                  fillColor: const Color(0xFF222447),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: isLoading
                        ? null
                        : () => sendToMagicMode(),
                  ),
                ),
                onSubmitted: (_) => sendToMagicMode(),
              ),
            ],

            if (missions.isNotEmpty) ...[
              const SizedBox(height: 28),
              const Text(
                'Your Daily Missions',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${completedMissions.length} / ${missions.length} Missions Completed',
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(value: progress),
              const SizedBox(height: 12),

              ...List.generate(missions.length, (index) {
                final mission = missions[index];

                return Card(
  color: const Color(0xFF222447),
  child: Column(
    children: [
      CheckboxListTile(
        value: completedMissions.contains(index),
        activeColor: const Color(0xFF7659F5),
        title: Text(
          'Day ${mission['day'] ?? index + 1}: ${mission['title'] ?? 'Mission'}',
        ),
        subtitle: Text(
          mission['description']?.toString() ?? '',
        ),
        onChanged: (value) {
          setState(() {
            if (value == true) {
              completedMissions.add(index);
            } else {
              completedMissions.remove(index);
            }
          });
          saveMagicProgress();
        },
      ),

      if (!completedMissions.contains(index))
        Padding(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 12,
          ),
          child: Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: isLoading
                  ? null
                  : () => askSmartCoach(index),
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Need Help?'),
            ),
          ),
        ),
    ],
  ),
);
                }),
              ],
            ],
          ),
        ),
      );
    }
  }
class ChatScreen extends StatefulWidget {
  final String language;
  final bool startInLiveVoice;
  final String? featurePrompt;

  const ChatScreen({
    super.key,
    required this.language,
    this.startInLiveVoice = false,
    this.featurePrompt,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();

  final List<Map<String, String>> messages = [];

  bool isLoading = false;
  late stt.SpeechToText speech;
  final FlutterTts flutterTts = FlutterTts();
  bool isListening = false;
  bool isLiveVoiceChat = false;
  bool isLiveListening = false;
  bool isSpeaking = false;
  bool showLiveVoiceScreen = false;
  String get chatText {
    return translations[widget.language]?['chatTitle'] ?? 'LIFEOS AI Chat';
  }

  @override
  void initState() {
    super.initState();
    speech = stt.SpeechToText();
    initializeVoice();

    if (widget.startInLiveVoice) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        setState(() {
          showLiveVoiceScreen = true;
        });

        startLiveVoiceChat();
      });
    }
  }

  Future<void> startListening() async {
    if (!speech.isAvailable || isLoading) return;

    setState(() {
      isListening = true;
    });

    await speech.listen(
      onResult: (result) {
        if (!mounted) return;

        setState(() {
          messageController.text = result.recognizedWords;
        });
      },
    );
  }

  Future<void> stopListening() async {
    await speech.stop();

    if (!mounted) return;

    setState(() {
      isListening = false;
    });
  }

  Future<void> initializeVoice() async {
    final available = await speech.initialize(
      onError: (error) {
        debugPrint('LIFEOS Speech Error: ${error.errorMsg}');
      },
      onStatus: (status) {
        debugPrint('LIFEOS Speech Status: $status');
      },
    );

    debugPrint('LIFEOS Speech Available: $available');

    await flutterTts.awaitSpeakCompletion(true);
    await flutterTts.setSpeechRate(0.60);
    await flutterTts.setVolume(1.0);
    await flutterTts.setPitch(1.0);
    final voices = await flutterTts.getVoices;
    debugPrint('LIFEOS AVAILABLE VOICES: $voices');
  }

  Future<String?> sendMessage() async {
    final message = messageController.text.trim();

    if (message.isEmpty || isLoading) return null;

    setState(() {
      messages.add({'text': message, 'type': 'user'});
      isLoading = true;
    });

    messageController.clear();

    String? reply;

    try {
      final response = await http.post(
        Uri.parse('https://lifeos-ai-gekn.onrender.com/chat'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': widget.featurePrompt == null
              ? message
              : '${widget.featurePrompt}\n\nUser Question: $message',
          'language': widget.language,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        reply = data['reply']?.toString() ?? 'कोई जवाब नहीं मिला।';
      } else {
        reply = 'Server Error: ${data['detail'] ?? response.statusCode}';
      }

      if (!mounted) return reply;

      setState(() {
        messages.add({'text': reply!, 'type': 'ai'});
      });

      return reply;
    } catch (e) {
      reply = 'कनेक्शन में समस्या: $e';

      if (!mounted) return reply;

      setState(() {
        messages.add({'text': reply!, 'type': 'ai'});
      });

      return reply;
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Future<void> speakAIReply(String text) async {
    text = text
        .replaceAll(RegExp(r'[*#_`]+'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (text.isEmpty || !mounted) return;

    String voiceLanguage = 'hi-IN';

    switch (widget.language) {
      case 'English':
        voiceLanguage = 'en-IN';
        break;
      case 'Hindi':
        voiceLanguage = 'hi-IN';
        break;
      case 'Odia':
        voiceLanguage = 'or-IN';
        break;
      case 'Bengali':
        voiceLanguage = 'bn-IN';
        break;
    }

    setState(() {
      isSpeaking = true;
    });

    try {
      await flutterTts.stop();
      await flutterTts.setLanguage(voiceLanguage);
      await flutterTts.setSpeechRate(0.60);
      await flutterTts.setVolume(1.0);

      await flutterTts.speak(text);
    } catch (e) {
      debugPrint('LIFEOS TTS Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isSpeaking = false;
        });
      }
    }
  }

  Future<void> startLiveVoiceChat() async {
    try {
      await speech.stop();
      await flutterTts.stop();

      if (!mounted) return;

      // Speech Recognition ko dobara initialize karo
      final available = await speech.initialize();

      if (!available) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Speech Recognition उपलब्ध नहीं है।')),
        );
        return;
      }

      setState(() {
        isLiveVoiceChat = true;
        isLiveListening = true;
      });

      await speech.listen(
        localeId: widget.language == 'Hindi'
            ? 'hi_IN'
            : widget.language == 'English'
            ? 'en_IN'
            : widget.language == 'Odia'
            ? 'or_IN'
            : 'bn_IN',
        onResult: (result) async {
          if (!result.finalResult || !mounted) return;

          messageController.text = result.recognizedWords;

          await speech.stop();

          if (!mounted) return;

          setState(() {
            isLiveListening = false;
          });

            final reply = await sendMessage();

            if (mounted && isLiveVoiceChat) {
              if (reply != null && reply.isNotEmpty) {
                await speakAIReply(reply);
              }

              if (mounted && isLiveVoiceChat) {
                await startLiveVoiceChat();
              }
            }
        },
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLiveVoiceChat = false;
        isLiveListening = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Voice Error: $e')));
    }
  }

  Future<void> stopLiveVoiceChat() async {
    isLiveVoiceChat = false;
    await speech.stop();
    await flutterTts.stop();

    if (!mounted) return;

    setState(() {
      isLiveListening = false;
    });
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (showLiveVoiceScreen) {
      return Scaffold(
        backgroundColor: const Color(0xFF101126),
        appBar: AppBar(
          backgroundColor: const Color(0xFF101126),
          elevation: 0,
          title: const Text('LIFEOS AI Voice'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              await stopLiveVoiceChat();
              if (mounted) {
                setState(() {
                  showLiveVoiceScreen = false;
                });
              }
            },
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: isSpeaking ? 190 : 160,
                height: isSpeaking ? 190 : 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFFAA98FF),
                      Color(0xFF7659F5),
                      Color(0xFF292C65),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7659F5).withOpacity(0.5),
                      blurRadius: isSpeaking ? 45 : 20,
                      spreadRadius: isSpeaking ? 12 : 4,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.graphic_eq,
                  color: Colors.white,
                  size: 75,
                ),
              ),
              const SizedBox(height: 45),
              Text(
                isSpeaking
                    ? 'LIFEOS AI बोल रहा है...'
                    : isLiveListening
                    ? 'मैं सुन रहा हूँ...'
                    : 'Voice Chat बंद है',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 50),
              IconButton(
                onPressed: () async {
                  if (isLiveVoiceChat) {
                    await stopLiveVoiceChat();
                  } else {
                    await startLiveVoiceChat();
                  }
                },
                iconSize: 65,
                icon: Icon(
                  isLiveVoiceChat ? Icons.stop_circle : Icons.mic,
                  color: isLiveVoiceChat
                      ? Colors.redAccent
                      : const Color(0xFFAA98FF),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'बातचीत खत्म करने के लिए बटन दबाएँ',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(chatText),
        backgroundColor: const Color(0xFF292C65),
        actions: [
          IconButton(
            tooltip: "Live Voice Chat",
            onPressed: () {
              setState(() {
                showLiveVoiceScreen = true;
              });
              startLiveVoiceChat();
            },
            icon: Icon(
              isLiveListening ? Icons.mic : Icons.record_voice_over,
              color: const Color(0xFFAA98FF),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'LIFEOS AI is ready to chat!',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(15),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final item = messages[index];
                      final isUser = item['type'] == 'user';

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(13),
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.8,
                          ),
                          decoration: BoxDecoration(
                            color: isUser
                                ? const Color(0xFF7659F5)
                                : const Color(0xFF292C65),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(item['text'] ?? ''),
                        ),
                      );
                    },
                  ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(12),
              child: CircularProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: messageController,
                    decoration: InputDecoration(
                      hintText:
                          translations[widget.language]?['hint'] ??
                          'Type your message...',
                      filled: true,
                      fillColor: const Color(0xFF222447),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onSubmitted: (_) => sendMessage(),
                  ),
                ),
                IconButton(
                  onPressed: isLoading
                      ? null
                      : (isListening ? stopListening : startListening),
                  icon: Icon(
                    isListening ? Icons.mic : Icons.mic_none,
                    color: isListening
                        ? Colors.redAccent
                        : const Color(0xFFAA98FF),
                  ),
                ),
                const SizedBox(width: 4),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: isLoading ? null : sendMessage,
                  icon: const Icon(Icons.send, color: Color(0xFFAA98FF)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

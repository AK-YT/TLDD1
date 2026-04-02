// import 'package:flutter/material.dart';

// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});

//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }

// class _ChatScreenState extends State<ChatScreen> {
//   final TextEditingController _controller = TextEditingController();
//   final ScrollController _scrollController = ScrollController();

//   final List<Map<String, dynamic>> _messages = [
//     {
//       'role': 'assistant',
//       'text':
//           'Hello! 🌿 I\'m your AI tomato specialist. Ask me about watering schedules, nutrient deficiencies, or diseases.',
//       'time': '9:00 AM',
//     },
//     {
//       'role': 'user',
//       'text':
//           'My tomato leaves have small yellow spots with dark centers. Is this early blight?',
//       'time': '9:01 AM',
//     },
//     {
//       'role': 'assistant',
//       'text':
//           'Based on your description, it sounds more like Bacterial Spot. Early blight usually shows concentric rings like a bullseye pattern.',
//       'time': '9:01 AM',
//     },
//     {
//       'role': 'assistant',
//       'text':
//           'Try pruning affected leaves and avoid watering from above. Would you like a full treatment plan?',
//       'time': '9:02 AM',
//     },
//   ];

//   final List<String> _suggestions = [
//     '🌱 How to water tomatoes?',
//     '🍅 Signs of early blight?',
//     '💊 Treatment for fungal disease?',
//     '🌿 Healthy leaf tips',
//   ];

//   void _sendMessage() {
//     final text = _controller.text.trim();
//     if (text.isEmpty) return;

//     setState(() {
//       _messages.add({'role': 'user', 'text': text, 'time': _currentTime()});
//       _controller.clear();
//     });

//     /// Simulate assistant reply
//     Future.delayed(const Duration(milliseconds: 800), () {
//       if (!mounted) return;
//       setState(() {
//         _messages.add({
//           'role': 'assistant',
//           'text':
//               'Thanks for your question! Let me analyze that for you. For best results, please also try uploading a leaf image using the Scan feature.',
//           'time': _currentTime(),
//         });
//       });
//       _scrollToBottom();
//     });

//     _scrollToBottom();
//   }

//   String _currentTime() {
//     final now = DateTime.now();
//     final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
//     final min = now.minute.toString().padLeft(2, '0');
//     final period = now.hour >= 12 ? 'PM' : 'AM';
//     return '$hour:$min $period';
//   }

//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F7F2),
//       body: Column(
//         children: [
//           /// 🔝 HEADER
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(20, 48, 20, 20),
//             decoration: const BoxDecoration(
//               color: Color(0xFF0E3B2E),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(28),
//                 bottomRight: Radius.circular(28),
//               ),
//             ),
//             child: Row(
//               children: [
//                 /// AI Avatar
//                 Container(
//                   width: 44,
//                   height: 44,
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.15),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.eco, color: Colors.white, size: 24),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         'AI ASSISTANT',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w800,
//                           fontSize: 16,
//                           letterSpacing: 1,
//                         ),
//                       ),
//                       const SizedBox(height: 3),
//                       Row(
//                         children: [
//                           Container(
//                             width: 7,
//                             height: 7,
//                             decoration: const BoxDecoration(
//                               color: Color(0xFF4CAF50),
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           const SizedBox(width: 5),
//                           const Text(
//                             'Online · Tomato Specialist',
//                             style: TextStyle(
//                               color: Colors.white60,
//                               fontSize: 11,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 /// Info button
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.white.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Icon(
//                     Icons.info_outline,
//                     color: Colors.white70,
//                     size: 18,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           /// 💬 MESSAGES
//           Expanded(
//             child: ListView.builder(
//               controller: _scrollController,
//               padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 final msg = _messages[index];
//                 final isUser = msg['role'] == 'user';
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: isUser
//                       ? _UserBubble(text: msg['text'], time: msg['time'])
//                       : _AssistantBubble(text: msg['text'], time: msg['time']),
//                 );
//               },
//             ),
//           ),

//           /// 💡 SUGGESTIONS (quick prompts)
//           SizedBox(
//             height: 42,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               itemCount: _suggestions.length,
//               separatorBuilder: (_, __) => const SizedBox(width: 8),
//               itemBuilder: (context, index) {
//                 return GestureDetector(
//                   onTap: () {
//                     _controller.text = _suggestions[index].substring(2).trim();
//                   },
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                       border: Border.all(
//                         color: const Color(0xFF2E8B84).withOpacity(0.4),
//                       ),
//                     ),
//                     child: Text(
//                       _suggestions[index],
//                       style: const TextStyle(
//                         fontSize: 12,
//                         color: Color(0xFF0E3B2E),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           const SizedBox(height: 10),

//           /// ✏️ INPUT BAR
//           Container(
//             margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(28),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.06),
//                   blurRadius: 10,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             child: Row(
//               children: [
//                 /// Attach icon
//                 Icon(Icons.attach_file, color: Colors.grey.shade400, size: 20),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     style: const TextStyle(fontSize: 14),
//                     decoration: const InputDecoration(
//                       hintText: 'Ask about tomato diseases...',
//                       hintStyle: TextStyle(color: Colors.black26, fontSize: 13),
//                       border: InputBorder.none,
//                       isDense: true,
//                       contentPadding: EdgeInsets.symmetric(vertical: 10),
//                     ),
//                     onSubmitted: (_) => _sendMessage(),
//                   ),
//                 ),
//                 const SizedBox(width: 8),

//                 /// Send button
//                 GestureDetector(
//                   onTap: _sendMessage,
//                   child: Container(
//                     width: 38,
//                     height: 38,
//                     decoration: const BoxDecoration(
//                       color: Color(0xFF0E3B2E),
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.send,
//                       color: Colors.white,
//                       size: 16,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// 🤖 ASSISTANT BUBBLE
// class _AssistantBubble extends StatelessWidget {
//   final String text;
//   final String time;

//   const _AssistantBubble({required this.text, required this.time});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       children: [
//         /// Avatar
//         Container(
//           width: 32,
//           height: 32,
//           margin: const EdgeInsets.only(right: 8),
//           decoration: const BoxDecoration(
//             color: Color(0xFF0E3B2E),
//             shape: BoxShape.circle,
//           ),
//           child: const Icon(Icons.eco, color: Colors.white, size: 16),
//         ),
//         Flexible(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(18),
//                     topRight: Radius.circular(18),
//                     bottomRight: Radius.circular(18),
//                     bottomLeft: Radius.circular(4),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.04),
//                       blurRadius: 6,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   text,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     height: 1.5,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 time,
//                 style: const TextStyle(fontSize: 10, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 40),
//       ],
//     );
//   }
// }

// /// 👤 USER BUBBLE
// class _UserBubble extends StatelessWidget {
//   final String text;
//   final String time;

//   const _UserBubble({required this.text, required this.time});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: [
//         const SizedBox(width: 40),
//         Flexible(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(14),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2E8B84),
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(18),
//                     topRight: Radius.circular(18),
//                     bottomLeft: Radius.circular(18),
//                     bottomRight: Radius.circular(4),
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: const Color(0xFF2E8B84).withOpacity(0.3),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   text,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     height: 1.5,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     time,
//                     style: const TextStyle(fontSize: 10, color: Colors.grey),
//                   ),
//                   const SizedBox(width: 4),
//                   const Icon(
//                     Icons.done_all,
//                     size: 12,
//                     color: Color(0xFF2E8B84),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),

//         /// User avatar
//         Container(
//           width: 32,
//           height: 32,
//           margin: const EdgeInsets.only(left: 8),
//           decoration: const BoxDecoration(
//             color: Color(0xFF2E8B84),
//             shape: BoxShape.circle,
//           ),
//           child: const Icon(Icons.person, color: Colors.white, size: 16),
//         ),
//       ],
//     );
//   }
// }
































import 'package:flutter/material.dart';
import 'package:project/services/chat_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _messages = [
    {
      'role': 'assistant',
      'text':
          'Hello! 🌿 I\'m your AI tomato specialist. Ask me about watering schedules, nutrient deficiencies, or diseases.',
      'time': '9:00 AM',
    },
  ];

  final List<String> _suggestions = [
    '🌱 How to water tomatoes?',
    '🍅 Signs of early blight?',
    '💊 Treatment for fungal disease?',
    '🌿 Healthy leaf tips',
  ];

  bool _sending = false;

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty || _sending) return;

    setState(() {
      _sending = true;
      _messages.add({'role': 'user', 'text': text, 'time': _currentTime()});
      _controller.clear();

      // typing indicator bubble
      _messages.add({'role': 'assistant_typing', 'text': 'typing', 'time': _currentTime()});
    });

    _scrollToBottom();

    try {
      final reply = await ChatService.sendMessage(message: text);

      if (!mounted) return;
      setState(() {
        // remove typing indicator
        _messages.removeWhere((m) => m['role'] == 'assistant_typing');

        _messages.add({
          'role': 'assistant',
          'text': reply,
          'time': _currentTime(),
        });
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _messages.removeWhere((m) => m['role'] == 'assistant_typing');
        _messages.add({
          'role': 'assistant',
          'text': '⚠️ ${e.toString().replaceFirst('Exception: ', '')}',
          'time': _currentTime(),
        });
      });
    } finally {
      if (mounted) setState(() => _sending = false);
      _scrollToBottom();
    }
  }

  String _currentTime() {
    final now = DateTime.now();
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final min = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$min $period';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 80), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      body: Column(
        children: [
          /// 🔝 HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 20),
            decoration: const BoxDecoration(
              color: Color(0xFF0E3B2E),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.eco, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI ASSISTANT',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            _sending ? 'Thinking…' : 'Online · Tomato Specialist',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.info_outline,
                    color: Colors.white70,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),

          /// 💬 MESSAGES
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final role = msg['role'];
                final isUser = role == 'user';

                if (role == 'assistant_typing') {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: _TypingBubble(),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: isUser
                      ? _UserBubble(text: msg['text'], time: msg['time'])
                      : _AssistantBubble(text: msg['text'], time: msg['time']),
                );
              },
            ),
          ),

          /// 💡 SUGGESTIONS
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _suggestions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    _controller.text = _suggestions[index].substring(2).trim();
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF2E8B84).withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      _suggestions[index],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF0E3B2E),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          /// ✏️ INPUT BAR
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(Icons.attach_file, color: Colors.grey.shade400, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    enabled: !_sending,
                    style: const TextStyle(fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Ask about tomato diseases...',
                      hintStyle: TextStyle(color: Colors.black26, fontSize: 13),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),

                GestureDetector(
                  onTap: _sending ? null : _sendMessage,
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: _sending ? Colors.grey.shade400 : const Color(0xFF0E3B2E),
                      shape: BoxShape.circle,
                    ),
                    child: _sending
                        ? const Padding(
                            padding: EdgeInsets.all(10),
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.send, color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Typing bubble (keeps UI consistent)
class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(right: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF0E3B2E),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.eco, color: Colors.white, size: 16),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
              bottomRight: Radius.circular(18),
              bottomLeft: Radius.circular(4),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dot(),
              const SizedBox(width: 4),
              _dot(),
              const SizedBox(width: 4),
              _dot(),
            ],
          ),
        ),
        const SizedBox(width: 40),
      ],
    );
  }

  Widget _dot() => Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: Colors.grey.shade400,
          shape: BoxShape.circle,
        ),
      );
}

/// 🤖 ASSISTANT BUBBLE
class _AssistantBubble extends StatelessWidget {
  final String text;
  final String time;

  const _AssistantBubble({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(right: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF0E3B2E),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.eco, color: Colors.white, size: 16),
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                    bottomLeft: Radius.circular(4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ),
        const SizedBox(width: 40),
      ],
    );
  }
}

/// 👤 USER BUBBLE
class _UserBubble extends StatelessWidget {
  final String text;
  final String time;

  const _UserBubble({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox(width: 40),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E8B84),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(4),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2E8B84).withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  text,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  const SizedBox(width: 4),
                  const Icon(Icons.done_all, size: 12, color: Color(0xFF2E8B84)),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 32,
          height: 32,
          margin: const EdgeInsets.only(left: 8),
          decoration: const BoxDecoration(
            color: Color(0xFF2E8B84),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person, color: Colors.white, size: 16),
        ),
      ],
    );
  }
}
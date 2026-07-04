import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'meet_state.dart';

class MeetRecordingPage extends StatefulWidget {
  const MeetRecordingPage({super.key});

  @override
  State<MeetRecordingPage> createState() => _MeetRecordingPageState();
}

class _MeetRecordingPageState extends State<MeetRecordingPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _msgController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text('Recording & Chats', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 20)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF2563EB),
          unselectedLabelColor: const Color(0xFF6B7280),
          indicatorColor: const Color(0xFF2563EB),
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          tabs: const [
            Tab(text: 'Team Chat'),
            Tab(text: 'Recent Recordings'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChatSection(context),
          _buildRecordingsSection(context),
        ],
      ),
    );
  }

  Widget _buildChatSection(BuildContext context) {
    final chatHistory = Provider.of<MeetProvider>(context).chatHistory;

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chatHistory.length,
            itemBuilder: (context, index) {
              final msg = chatHistory[index];
              return Align(
                alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: msg.isMe ? const Color(0xFF2563EB) : const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(msg.isMe ? 16 : 0),
                      bottomRight: Radius.circular(msg.isMe ? 0 : 16),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        msg.text,
                        style: TextStyle(color: msg.isMe ? Colors.white : const Color(0xFF111827), fontSize: 15),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${msg.timestamp.hour}:${msg.timestamp.minute.toString().padLeft(2, '0')}',
                        style: TextStyle(color: msg.isMe ? Colors.white70 : const Color(0xFF9CA3AF), fontSize: 10),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFF3F4F6), width: 1.5)),
          ),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.attach_file, color: Color(0xFF9CA3AF)), onPressed: () {}),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: TextField(
                    controller: _msgController,
                    decoration: const InputDecoration(
                      hintText: 'Type a message...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  if (_msgController.text.trim().isNotEmpty) {
                    Provider.of<MeetProvider>(context, listen: false).sendMessage(_msgController.text.trim());
                    _msgController.clear();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(color: Color(0xFF2563EB), shape: BoxShape.circle),
                  child: const Icon(Icons.send, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecordingsSection(BuildContext context) {
    final recordings = Provider.of<MeetProvider>(context).recentRecordings;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: recordings.length,
      itemBuilder: (context, index) {
        final rec = recordings[index];
        // Mock progress values
        final double progress = index == 0 ? 0.4 : (index == 1 ? 0.8 : 0.0);
        
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFF3F4F6), width: 1.5),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: const Color(0xFFF97316).withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.videocam_rounded, color: Color(0xFFF97316), size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rec.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF111827))),
                        const SizedBox(height: 4),
                        Text('${rec.date.day}/${rec.date.month}/${rec.date.year}', style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Color(0xFF9CA3AF)),
                    onPressed: () {},
                  )
                ],
              ),
              const SizedBox(height: 16),
              
              // Progress Bar UI
              Row(
                children: [
                  Text('12:45', style: TextStyle(color: Colors.grey[600], fontSize: 11, fontWeight: FontWeight.w600)),
                  Expanded(
                    child: SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 4,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                        overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                        activeTrackColor: const Color(0xFF2563EB),
                        inactiveTrackColor: const Color(0xFFE5E7EB),
                        thumbColor: const Color(0xFF2563EB),
                      ),
                      child: Slider(
                        value: progress,
                        onChanged: (val) {},
                      ),
                    ),
                  ),
                  Text(rec.duration, style: TextStyle(color: Colors.grey[600], fontSize: 11, fontWeight: FontWeight.w600)),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Playback Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(icon: Icon(Icons.replay_10_rounded, color: Colors.grey[600], size: 26), onPressed: () {}),
                  const SizedBox(width: 16),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF2563EB),
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Color(0x402563EB), blurRadius: 8, offset: Offset(0, 4))],
                    ),
                    child: IconButton(
                      icon: Icon(index == 0 ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 28),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton(icon: Icon(Icons.forward_10_rounded, color: Colors.grey[600], size: 26), onPressed: () {}),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

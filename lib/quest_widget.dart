import 'package:flutter/material.dart';
import 'package:myapps/data/quest_data.dart';
import 'package:myapps/pages/detail_quest_page.dart';

class QuestWidget extends StatefulWidget {
  final Quest quest;

  const QuestWidget({super.key, required this.quest});

  @override
  State<QuestWidget> createState() => _QuestWidgetState();
}

class _QuestWidgetState extends State<QuestWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailQuestPage(
                quest: widget.quest,
                onTake: () {
                  setState(() {
                    widget.quest.isTaken = true;
                  });
                },
              ),
            ),
          );
          setState(() {});
        },
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.black.withAlpha(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(10),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Status icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: widget.quest.isTaken
                      ? const Color(0xFF1A7A7A).withAlpha(20)
                      : Colors.blueGrey.withAlpha(20),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.quest.isTaken ? Icons.check_circle_outline : Icons.radio_button_unchecked,
                  color: widget.quest.isTaken ? const Color(0xFF1A7A7A) : Colors.blueGrey,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.quest.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 2),
                    Text('Rank: ${widget.quest.rank}',
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}
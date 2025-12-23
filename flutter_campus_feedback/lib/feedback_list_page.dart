import 'package:flutter/material.dart';
import 'feedback_detail_page.dart';
import 'model/feedback_item.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> feedbackList;
  final Function(int) onFeedbackDeleted;

  const FeedbackListPage({
    super.key,
    required this.feedbackList,
    required this.onFeedbackDeleted,
  });

  IconData _getFeedbackIcon(String type) {
    switch (type) {
      case 'Apresiasi':
        return Icons.thumb_up;
      case 'Keluhan':
        return Icons.thumb_down;
      case 'Saran':
      default:
        return Icons.lightbulb;
    }
  }

  Color _getFeedbackColor(String type) {
    switch (type) {
      case 'Apresiasi':
        return Colors.green;
      case 'Keluhan':
        return Colors.red;
      case 'Saran':
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Feedback'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: feedbackList.isEmpty
          ? const Center(
              child: Text('Belum ada feedback'),
            )
          : ListView.builder(
              itemCount: feedbackList.length,
              itemBuilder: (context, index) {
                final feedback = feedbackList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: Icon(
                      _getFeedbackIcon(feedback.feedbackType),
                      color: _getFeedbackColor(feedback.feedbackType),
                    ),
                    title: Text(feedback.name),
                    subtitle: Text('${feedback.faculty} - ${feedback.feedbackType}'),
                    trailing: Chip(
                      label: Text(
                        feedback.satisfaction.toStringAsFixed(1),
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.yellow[700],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FeedbackDetailPage(
                            feedback: feedback,
                            index: index,
                            onDelete: onFeedbackDeleted,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'advhome.dart';

void main(){
  runApp(AdvFeedbackApp());
}

class AdvFeedbackApp extends StatelessWidget {
  const AdvFeedbackApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AdvFeedbackPage(),
      theme: ThemeData(
        fontFamily: 'Inter',
      ),
    );
  }
}

class AdvFeedbackPage extends StatefulWidget {
  const AdvFeedbackPage({Key? key}) : super(key: key);

  @override
  State<AdvFeedbackPage> createState() => _AdvFeedbackPageState();
}

class _AdvFeedbackPageState extends State<AdvFeedbackPage> {
  List<FeedbackItem> _feedbacks = [];
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _loadFeedbacks();
  }

  Future<List<FeedbackItem>> _getFeedbacks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? ip = prefs.getString("ip");
    String? advId = prefs.getString("aid");

    if (ip == null || advId == null) {
      throw Exception("IP address or Advocate ID not set in SharedPreferences");
    }

    try {
      var response = await http.post(
          Uri.parse("$ip/advview_feedback"),
          body: {'adv_id': advId}
      );

      print("API URL: $ip/advview_feedback");
      print("Advocate ID: $advId");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        print("Response data: $jsonData");

        if (jsonData['status'] == 'ok' && jsonData['data'] is List) {
          List<FeedbackItem> feedbacks = [];
          for (var feedbackData in jsonData["data"]) {
            FeedbackItem feedback = FeedbackItem(
              id: feedbackData["id"]?.toString() ?? '',
              message: feedbackData["message"]?.toString() ?? '',
              rating: _parseRating(feedbackData["rating"]),
              date: feedbackData["date"]?.toString() ?? '',
              userName: feedbackData["user"]?.toString() ?? 'Unknown User',
              userEmail: feedbackData["email"]?.toString() ?? '',
            );
            feedbacks.add(feedback);
          }
          return feedbacks;
        } else {
          throw Exception("Invalid data format from server");
        }
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error fetching data: $e");
      throw e;
    }
  }

  double _parseRating(dynamic rating) {
    if (rating == null) return 0.0;
    if (rating is int) return rating.toDouble();
    if (rating is double) return rating;
    if (rating is String) return double.tryParse(rating) ?? 0.0;
    return 0.0;
  }

  Future<void> _loadFeedbacks() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      List<FeedbackItem> loadedFeedbacks = await _getFeedbacks();
      setState(() {
        _feedbacks = loadedFeedbacks;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade700, Colors.purple.shade700],
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => advhome())
                          );
                        },
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Client Feedback',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.feedback, color: Colors.white, size: 24),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Reviews and feedback from your clients',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Container(
              color: Colors.grey.shade50,
              child: _isLoading
                  ? _buildLoadingState()
                  : _hasError
                  ? _buildErrorState()
                  : _feedbacks.isEmpty
                  ? _buildEmptyState()
                  : _buildFeedbackList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade600),
          ),
          const SizedBox(height: 16),
          Text(
            "Loading feedback...",
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade400),
            const SizedBox(height: 16),
            Text(
              "Unable to load feedback",
              style: TextStyle(
                fontSize: 18,
                color: Colors.red.shade600,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadFeedbacks,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                foregroundColor: Colors.white,
              ),
              child: const Text("Try Again"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.feedback_outlined,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            "No Feedback Yet",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Client feedback will appear here",
            style: TextStyle(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _feedbacks.length,
      itemBuilder: (BuildContext context, int index) {
        return _buildFeedbackCard(_feedbacks[index]);
      },
    );
  }

  Widget _buildFeedbackCard(FeedbackItem feedback) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with user info and date
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: _getRandomColor(),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          feedback.userName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          feedback.userEmail,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          feedback.date.isNotEmpty
                              ? _formatDate(feedback.date)
                              : "Date not available",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Rating badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getRatingColor(feedback.rating),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          feedback.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 16),

              // Feedback Message
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.message, size: 16, color: Colors.grey.shade600),
                        const SizedBox(width: 8),
                        Text(
                          "Client Feedback",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      feedback.message.isNotEmpty
                          ? feedback.message
                          : "No feedback message provided",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade800,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Star Rating Visualization
              if (feedback.rating > 0) ...[
                Row(
                  children: [
                    Text(
                      "Rating: ",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildStarRating(feedback.rating),
                    const SizedBox(width: 8),
                    Text(
                      "(${feedback.rating.toStringAsFixed(1)})",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],

              // Feedback ID (small at bottom)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "ID: ${feedback.id}",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStarRating(double rating) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating.floor() ? Icons.star :
          (index < rating.ceil() ? Icons.star_half : Icons.star_border),
          color: Colors.amber,
          size: 20,
        );
      }),
    );
  }

  Color _getRatingColor(double rating) {
    if (rating >= 4.0) return Colors.green.shade600;
    if (rating >= 3.0) return Colors.blue.shade600;
    if (rating >= 2.0) return Colors.orange.shade600;
    return Colors.red.shade600;
  }

  Color _getRandomColor() {
    List<Color> colors = [
      Colors.blue.shade600,
      Colors.purple.shade600,
      Colors.green.shade600,
      Colors.orange.shade600,
      Colors.red.shade600,
      Colors.teal.shade600,
    ];
    return colors[_random.nextInt(colors.length)];
  }

  String _formatDate(String dateString) {
    try {
      // Handle different date formats from backend
      if (dateString.contains('-')) {
        DateTime date = DateTime.parse(dateString);
        return "${date.day}/${date.month}/${date.year}";
      } else if (dateString.contains('/')) {
        return dateString; // Return as is if already formatted
      } else {
        return dateString; // Return original if format is unknown
      }
    } catch (e) {
      return dateString; // Return original if parsing fails
    }
  }
}

class FeedbackItem {
  final String id;
  final String message;
  final double rating;
  final String date;
  final String userName;
  final String userEmail;

  FeedbackItem({
    required this.id,
    required this.message,
    required this.rating,
    required this.date,
    required this.userName,
    required this.userEmail,
  });
}
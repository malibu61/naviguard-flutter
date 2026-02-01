import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../models/analysis_result.dart';
import '../../utils/constants.dart';

class AnalysisDialog extends StatefulWidget {
  final AnalysisResult result;
  
  const AnalysisDialog({
    super.key,
    required this.result,
  });
  
  @override
  State<AnalysisDialog> createState() => _AnalysisDialogState();
}

class _AnalysisDialogState extends State<AnalysisDialog> {
  bool _isMinimized = false;
  
  @override
  Widget build(BuildContext context) {
    if (_isMinimized) {
      return Positioned(
        right: 16,
        bottom: 16,
        child: FloatingActionButton.extended(
          onPressed: () {
            setState(() {
              _isMinimized = false;
            });
          },
          backgroundColor: AppConstants.primaryBlue,
          icon: const Icon(Icons.smart_toy),
          label: const Text('AI Analizi'),
        ),
      );
    }
    
    return Dialog(
      backgroundColor: AppConstants.darkBackground,
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppConstants.secondaryDark,
                border: Border(
                  bottom: BorderSide(color: Colors.white24),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.analytics, color: AppConstants.primaryBlue),
                  const SizedBox(width: 12),
                  const Text(
                    'Rota Analiz Sonuçları',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.minimize, color: Colors.white70),
                    onPressed: () {
                      setState(() {
                        _isMinimized = true;
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white70),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Markdown(
                  data: widget.result.response,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  styleSheet: MarkdownStyleSheet(
                    p: const TextStyle(color: Colors.white, fontSize: 14, height: 1.6),
                    h1: const TextStyle(
                      color: AppConstants.primaryBlue,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    h2: const TextStyle(
                      color: AppConstants.primaryBlue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    h3: const TextStyle(
                      color: AppConstants.primaryBlue,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    strong: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    listBullet: const TextStyle(color: AppConstants.primaryBlue),
                    code: const TextStyle(
                      backgroundColor: Colors.black26,
                      color: AppConstants.primaryBlue,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

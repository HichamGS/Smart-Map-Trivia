import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:canadian_road_trip/models/trivia_question.dart';
import 'package:canadian_road_trip/services/game_provider.dart';

class TriviaPopup extends StatefulWidget {
  final TriviaQuestion question;

  const TriviaPopup({super.key, required this.question});

  @override
  State<TriviaPopup> createState() => _TriviaPopupState();
}

class _TriviaPopupState extends State<TriviaPopup> with SingleTickerProviderStateMixin {
  int? _selectedOption;
  bool _hasAnswered = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        color: Colors.black54,
        child: Center(
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              margin: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header with location
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[700],
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.white, size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Trivia Time!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                widget.question.locationName,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: () => context.read<GameProvider>().dismissActiveQuestion(),
                        ),
                      ],
                    ),
                  ),
                  
                  // Question and options
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Question text
                        Text(
                          widget.question.question,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Answer options
                        ...List.generate(
                          widget.question.options.length,
                          (index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _buildOptionButton(index),
                          ),
                        ),
                        
                        // Show result if answered
                        if (_hasAnswered) ...[
                          const SizedBox(height: 16),
                          _buildResultWidget(),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () => context.read<GameProvider>().dismissActiveQuestion(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue[700],
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Continue Journey'),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index) {
    final isSelected = _selectedOption == index;
    final isCorrect = index == widget.question.correctAnswerIndex;
    
    Color buttonColor;
    Color textColor;
    
    if (_hasAnswered) {
      if (isCorrect) {
        buttonColor = Colors.green;
        textColor = Colors.white;
      } else if (isSelected && !isCorrect) {
        buttonColor = Colors.red;
        textColor = Colors.white;
      } else {
        buttonColor = Colors.grey[300]!;
        textColor = Colors.grey[600]!;
      }
    } else {
      buttonColor = isSelected ? Colors.blue[100]! : Colors.grey[200]!;
      textColor = Colors.black87;
    }

    return InkWell(
      onTap: _hasAnswered ? null : () => _selectOption(index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue[700]! : Colors.grey[400]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: textColor == Colors.white ? Colors.white.withOpacity(0.3) : Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '${String.fromCharCode(65 + index)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.question.options[index],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            if (_hasAnswered && isCorrect)
              const Icon(Icons.check_circle, color: Colors.white, size: 24),
            if (_hasAnswered && isSelected && !isCorrect)
              const Icon(Icons.cancel, color: Colors.white, size: 24),
          ],
        ),
      ),
    );
  }

  void _selectOption(int index) {
    setState(() {
      _selectedOption = index;
      _hasAnswered = true;
    });
    
    final gameProvider = context.read<GameProvider>();
    Future.delayed(const Duration(milliseconds: 500), () {
      gameProvider.answerQuestion(index);
    });
  }

  Widget _buildResultWidget() {
    final isCorrect = _selectedOption == widget.question.correctAnswerIndex;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCorrect ? Colors.green[50] : Colors.red[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCorrect ? Colors.green : Colors.red,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isCorrect ? Icons.star : Icons.info_outline,
                color: isCorrect ? Colors.green[700] : Colors.red[700],
                size: 28,
              ),
              const SizedBox(width: 8),
              Text(
                isCorrect ? 'Correct! +${widget.question.gasMilesReward} Gas Miles' : 'Great try!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isCorrect ? Colors.green[700] : Colors.red[700],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.question.funFact,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

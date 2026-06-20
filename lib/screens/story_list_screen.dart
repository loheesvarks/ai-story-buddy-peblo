import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import 'story_screen.dart';

class StoryListScreen extends StatelessWidget {
  const StoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = _getStories();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF8E7),
              Color(0xFFFFE8F5),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                '📚 Story Library 📚',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6B4CE6),
                ),
              ),
              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Text(
                  'Choose your adventure!',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFF6B4CE6),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: stories.length,
                  itemBuilder: (context, index) {
                    final story = stories[index];
                    return _StoryCard(
                      story: story,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StoryScreen(story: story),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<StoryModel> _getStories() {
    return [
      StoryModel(
        id: '1',
        title: "Pip's Lost Gear",
        emoji: '🤖',
        story: "Once upon a time, in a magical land filled with glowing trees and singing birds, there lived a clever little robot named Pip. Pip was special because he had a shiny blue gear that helped him think faster and solve puzzles. One sunny morning, Pip woke up to discover his precious gear was missing! He searched under his charging station, behind the battery boxes, and even asked his friend Buzzy the drone for help. Finally, deep in the Whispering Woods, beneath a rainbow mushroom, Pip found his blue gear sparkling in the sunlight. He learned that keeping important things safe is always a good idea!",
        quiz: QuizModel(
          question: "What colour was Pip the Robot's lost gear?",
          options: ["Red", "Green", "Blue", "Yellow"],
          answer: "Blue",
        ),
      ),
      StoryModel(
        id: '2',
        title: 'Luna the Space Explorer',
        emoji: '🚀',
        story: "High above the clouds, beyond the twinkling stars, lived a brave young astronaut named Luna. Luna loved exploring new planets and making friends with alien creatures. One day, while flying her silver spaceship through the Milky Way, she discovered a mysterious purple planet covered in fluffy cotton candy clouds. Landing softly, Luna met three friendly aliens with six eyes each! They were called the Gigglers because they laughed at everything. The Gigglers showed Luna their secret crystal caves that glowed in rainbow colours. Luna taught them how to make paper airplanes, and they taught her how to bounce on clouds. When it was time to go home, Luna promised to visit again and bring them chocolate cookies next time!",
        quiz: QuizModel(
          question: "What colour was the mysterious planet Luna discovered?",
          options: ["Purple", "Green", "Orange", "Blue"],
          answer: "Purple",
        ),
      ),
      StoryModel(
        id: '3',
        title: 'The Magical Bakery',
        emoji: '🧁',
        story: "In the cozy village of Sweetville, there was a special bakery run by Grandma Maple. This wasn't just any bakery - it was magical! Every morning, when Grandma Maple said the magic words 'Rise and Shine,' her cupcakes would grow tiny wings and do little dances. The chocolate chip cookies could sing songs, and the donuts told funny jokes! One rainy Tuesday, a sad little girl named Emma came into the shop. She had lost her teddy bear. Grandma Maple baked a special golden cupcake that could grant one wish. Emma made her wish, and suddenly, her teddy bear appeared at the door, dry and happy! From that day on, Emma visited the bakery every week to help Grandma Maple spread joy through magical treats.",
        quiz: QuizModel(
          question: "What colour was the special wish-granting cupcake?",
          options: ["Pink", "Golden", "Brown", "White"],
          answer: "Golden",
        ),
      ),
      StoryModel(
        id: '4',
        title: 'Captain Finn the Pirate',
        emoji: '🏴‍☠️',
        story: "Ahoy, mateys! Let me tell you about Captain Finn, the kindest pirate who ever sailed the seven seas. Unlike other pirates who searched for gold and jewels, Captain Finn searched for lost toys to return to children. His ship, The Friendly Whale, had bright red sails that could be seen from miles away. One stormy night, Captain Finn's parrot, Squawky, spotted a message in a bottle floating in the ocean. The message was from a boy named Oliver who had accidentally dropped his favorite toy submarine into the sea. Captain Finn and his crew searched for three days and three nights. Finally, using their special underwater telescope, they found the submarine resting on a coral reef surrounded by friendly dolphins. They returned it to Oliver, who was so happy he cried tears of joy!",
        quiz: QuizModel(
          question: "What colour were Captain Finn's ship sails?",
          options: ["Blue", "Red", "Black", "White"],
          answer: "Red",
        ),
      ),
      StoryModel(
        id: '5',
        title: 'Bella the Butterfly Artist',
        emoji: '🦋',
        story: "In the heart of Blossom Meadow lived Bella, a beautiful butterfly with the most amazing gift - she could paint pictures in the sky using rainbow dust from her wings. Every sunrise, Bella would flutter high above the meadow and paint stunning scenes for all the animals to enjoy. She painted sunflowers dancing, rabbits playing, and even a portrait of old wise owl. One autumn day, the meadow was sad because all the flowers were falling asleep for winter. Bella had a wonderful idea! She gathered all her friends - bees, ladybugs, and dragonflies - and together they painted the most magnificent mural across the sunset sky. It showed the meadow in full spring bloom with every color imaginable: pink roses, orange marigolds, and vibrant green grass. The animals cheered, and even though winter was coming, they felt warm and happy inside knowing that spring would return.",
        quiz: QuizModel(
          question: "What did Bella paint the mural with?",
          options: ["Paint brushes", "Rainbow dust", "Flower petals", "Watercolors"],
          answer: "Rainbow dust",
        ),
      ),
    ];
  }
}

class _StoryCard extends StatelessWidget {
  final StoryModel story;
  final VoidCallback onTap;

  const _StoryCard({
    required this.story,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6B4CE6).withOpacity(0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF6B4CE6).withOpacity(0.1),
                  ),
                  child: Center(
                    child: Text(
                      story.emoji,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        story.title,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6B4CE6),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${story.story.split(' ').length} words • ~${(story.story.split(' ').length / 100).ceil()} min read',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF6B4CE6),
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

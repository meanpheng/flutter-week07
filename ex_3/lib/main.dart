import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      // Hides the little "DEBUG" banner in the top-right corner.
      debugShowCheckedModeBanner: false,
      home: ImageGallery(),
    );
  }
}

// Stateful widget: wraps the Scaffold because both the AppBar buttons
// and the body Image depend on (or change) the current image index.
class ImageGallery extends StatefulWidget {
  const ImageGallery({super.key});

  @override
  State<ImageGallery> createState() => _ImageGalleryState();
}

class _ImageGalleryState extends State<ImageGallery> {
  final List<String> images = [
    'assets/bird.jpg',
    'assets/bird2.jpg',
    'assets/insect.jpg',
    'assets/girl.jpg',
    'assets/man.jpg',
  ];

  // The state: index of the image currently displayed.
  int currentIndex = 0;

  void _previous() {
    setState(() {
      // Circular: previous of the first image is the last one.
      currentIndex = (currentIndex - 1 + images.length) % images.length;
    });
  }

  void _next() {
    setState(() {
      // Circular: next of the last image is the first one.
      currentIndex = (currentIndex + 1) % images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        backgroundColor: Colors.green[400],
        title: const Text('Image viewer'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.navigate_before),
            tooltip: 'Go to the previous image',
            onPressed: _previous,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
            child: IconButton(
              icon: const Icon(Icons.navigate_next),
              tooltip: 'Go to the next image',
              onPressed: _next,
            ),
          ),
        ],
      ),
      body: Image.asset(images[currentIndex]),
    );
  }
}
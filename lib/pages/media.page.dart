import 'package:audioplayers/audioplayers.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

class Media extends StatefulWidget {
  const Media({super.key});

  @override
  State<Media> createState() => _MediaState();
}

class _MediaState extends State<Media> {
  late VideoPlayerController _video;
  final AudioPlayer _audio = AudioPlayer();
  final ImagePicker _picker = ImagePicker();
  Uint8List? _galleryImage;

  // Open the gallery and show the chosen picture
  Future<void> _pickFromGallery() async {
    final XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return; // user cancelled
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() => _galleryImage = bytes);
  }

  // Play from the start, or continue if it was paused
  Future<void> _playAudio() async {
    if (_audio.state == PlayerState.paused) {
      await _audio.resume();
    } else {
      await _audio.play(AssetSource('chat.mp3'), volume: 1.0);
    }
  }

  @override
  void initState() {
    super.initState();
    _video = VideoPlayerController.asset('assets/video.mp4')
      ..initialize().then((_) => setState(() {}));
  }

  @override
  void dispose() {
    _video.dispose();
    _audio.dispose();
    super.dispose();
  }

  // Play if paused, pause if playing
  void _toggle(VideoPlayerController c) {
    setState(() {
      c.value.isPlaying ? c.pause() : c.play();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Media'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Home',
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(
              'https://docs.flutter.dev/assets/images/dash/dash-fainting.gif',
              width: 300,
              height: 150,
            ),
            const Image(
              image: AssetImage('assets/gog_pic.jfif'),
              width: 300,
              height: 200,
            ),
            const SizedBox(height: 20),

            // ----- Picture from gallery -----
            _galleryImage != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      _galleryImage!,
                      width: 300,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  )
                : Container(
                    width: 300,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(child: Text('No picture selected')),
                  ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.photo_library),
              label: const Text('Pick from gallery'),
              onPressed: _pickFromGallery,
            ),
            const SizedBox(height: 20),

            // ----- Video -----
            _video.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _video.value.aspectRatio,
                    child: VideoPlayer(_video),
                  )
                : const CircularProgressIndicator(),
            IconButton(
              iconSize: 40,
              icon: Icon(
                _video.value.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              onPressed: () => _toggle(_video),
            ),
            const SizedBox(height: 20),

            // ----- Audio -----
            const Text('Audio: chat.mp3'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Play'),
                  onPressed: _playAudio,
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.pause),
                  label: const Text('Pause'),
                  onPressed: () => _audio.pause(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

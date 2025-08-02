import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../../api/api_url.dart';

class FullScreenImagePage extends StatefulWidget {
  final List<dynamic> images;
  final int initialIndex;

  const FullScreenImagePage({
    Key? key,
    required this.images,
    required this.initialIndex,
  }) : super(key: key);

  @override
  _FullScreenImagePageState createState() => _FullScreenImagePageState();
}

class _FullScreenImagePageState extends State<FullScreenImagePage> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          final image = widget.images[index];
          return Center(
            child: CachedNetworkImage(
              imageUrl: '${ApiUrl.googleMapImageUrl}${image.photoReference!}&key=${ApiUrl.googleApiKey}',
              fit: BoxFit.contain,
              placeholder: (_, __) => CircularProgressIndicator(),
              errorWidget: (_, __, ___) => const Icon(Icons.error, color: Colors.white, size: 50),
            ),
          );
        },
      ),
    );
  }
}

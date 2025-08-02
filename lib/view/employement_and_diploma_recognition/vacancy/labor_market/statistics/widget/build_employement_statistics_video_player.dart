import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import '../../../../../../component_library/assets_names/images_names.dart';
import '../../../../../../component_library/colors/app_colors.dart';
import 'full_screen_video_player_screen.dart';

// Riverpod provider for managing video player state
final videoPlayerProvider = StateNotifierProvider<VideoPlayerNotifier, VideoPlayerController?>((ref) {
  return VideoPlayerNotifier();
});

class VideoPlayerNotifier extends StateNotifier<VideoPlayerController?> {
  VideoPlayerNotifier() : super(null) {
    _initializeController();
  }

  Future<void> _initializeController() async {
    final controller = VideoPlayerController.network(
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    );
    await controller.initialize();
    state = controller;
  }

  void playPause() {
    if (state != null) {
      state!.value.isPlaying ? state!.pause() : state!.play();
      state = state;
    }
  }

  void seekForward() {
    if (state != null) {
      state!.seekTo(state!.value.position + const Duration(seconds: 15));
    }
  }

  void seekBackward() {
    if (state != null) {
      state!.seekTo(state!.value.position - const Duration(seconds: 15));
    }
  }

  @override
  void dispose() {
    state?.dispose();
    super.dispose();
  }
}

class BuildEmploymentStatisticsVideoPlayer extends ConsumerWidget {
  const BuildEmploymentStatisticsVideoPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoController = ref.watch(videoPlayerProvider);
    final videoNotifier = ref.read(videoPlayerProvider.notifier);

    return SizedBox(
      height: 270.h,
      child: Stack(
        children: [
          // Video Player
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child: videoController != null && videoController.value.isInitialized
                  ? AspectRatio(
                aspectRatio: videoController.value.aspectRatio,
                child: VideoPlayer(videoController),
              )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ),

          // Play/Pause Button
          Center(
            child: GestureDetector(
              onTap: videoNotifier.playPause,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(15.sp),
                child: videoController != null && videoController.value.isPlaying
                    ? Icon(Icons.pause, size: 40.sp, color: Colors.brown)
                    : CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  child: Image.asset(Images.videoPush),
                ),
              ),
            ),
          ),

          // Rewind Button
          Positioned(
            left: 60.w,
            bottom: 120.h,
            child: GestureDetector(
              onTap: videoNotifier.seekBackward,
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: Image.asset(Images.videoReplay),
              ),
            ),
          ),

          // Forward Button
          Positioned(
            right: 60.w,
            bottom: 120.h,
            child: GestureDetector(
              onTap: videoNotifier.seekForward,
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: Image.asset(Images.videoForward),
              ),
            ),
          ),

          // Fullscreen Button
          Positioned(
            top: 20.h,
            right: 20.w,
            child: GestureDetector(
              onTap: () {
                if (videoController != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FullScreenVideoPlayer(videoController),
                    ),
                  );
                }
              },
              child: CircleAvatar(
                backgroundColor: Colors.black.withOpacity(0.5),
                child: Image.asset(Images.fullScreen),
              ),
            ),
          ),

          // YouTube Overlay Icon
          Positioned(
            top: 20.h,
            left: 20.w,
            child: Image.asset(
              Images.youtube,
              width: 50.w,
              height: 46.h,
            ),
          ),

          // Video Title & Channel Name
          Positioned(
            bottom: 20.h,
            left: 20.h,
            right: 20.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Discover Sherbrooke',
                  style: TextStyle(color: AppColors.white, fontSize: 20.sp, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Stride YouTube',
                  style: TextStyle(color: AppColors.white, fontSize: 14.sp, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),

          // Video Progress Bar
          if (videoController != null)
            Positioned(
              bottom: 10.w,
              left: 20.w,
              right: 20.w,
              child: VideoProgressIndicator(
                videoController,
                allowScrubbing: true,
                colors: VideoProgressColors(
                  playedColor: Colors.white,
                  backgroundColor: Colors.grey.withOpacity(0.5),
                  bufferedColor: Colors.grey,
                ),
              ),
            ),

          // Video Duration & Timestamp
          if (videoController != null)
            Positioned(
              bottom: 20.h,
              right: 20.w,
              child: Text(
                "${videoController.value.position.inMinutes}:${videoController.value.position.inSeconds.remainder(60).toString().padLeft(2, '0')} / "
                    "${videoController.value.duration.inMinutes}:${videoController.value.duration.inSeconds.remainder(60).toString().padLeft(2, '0')}",
                style: TextStyle(color: Colors.white, fontSize: 14.sp),
              ),
            ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/historical_events/historical_events_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/historical_figures/historical_figures_view.dart';
import 'package:ir_mobile_app/view/quebec_information/views/history/history_of_qubec/history_of_quebec_view.dart';
import 'package:ir_mobile_app/view/quebec_information/widgets/quebec_basic_tile.dart';

class HistoryTilesList extends StatefulWidget {
  const HistoryTilesList({super.key});

  @override
  State<HistoryTilesList> createState() => _HistoryTilesListState();
}

class _HistoryTilesListState extends State<HistoryTilesList> {
  List<VideoModel> videoList = [
    VideoModel(
        title: 'Episode 1',
        subTitle: 'The new world',
        videoImg: Images.videos1Img),
    VideoModel(
        title: 'Episode 2',
        subTitle: 'Jacques Cartier',
        videoImg: Images.videos2Img),
    VideoModel(
        title: 'Episode 3',
        subTitle: 'Samuel Champlain',
        videoImg: Images.videos3Img),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        QuebecBasicTile(
          title: 'History of Quebec',
          image: Images.historyOfQuebecPng,
          description:
              "Discover the rich history and culture of Quebec's First Nations.",
          onTap: () {
            Navigator.pushNamed(context, QuebecHistoryView.route);
          },
        ),
        12.hb,
        QuebecBasicTile(
          title: 'Major Historical Events in Quebec',
          image: Images.historicalEventPng,
          description: "Discover the Quebec’s evolutions.",
          onTap: () {
            Navigator.pushNamed(context, HistoricalEventsView.route);
          },
        ),
        12.hb,
        QuebecBasicTile(
          title: 'Quebec Important historical figures',
          image: Images.historicalFiguresPng,
          description: "Discover the heroes of Quebec's past.",
          onTap: () {
            Navigator.pushNamed(context, HistoricalFiguresView.route);
          },
        ),
      ],
    );
  }
}

class VideoModel {
  final String? title;
  final String? subTitle;
  final String? videoImg;

  VideoModel({this.title, this.subTitle, this.videoImg});
}

import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../controllers/stokvel_controller.dart';
import '../../models/converter.dart';
import '../../models/stokvels/reward.dart';
import '../utils/globals.dart';
import '/screens/groups/activation_request_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../main.dart';

import 'dart:developer' as debug;
import 'dart:math';

// Branch : group_resources_crud ->  create_group_resources_front_end
class SingleRewardWidget extends StatefulWidget {
  Reward reward;
  SingleRewardWidget({required this.reward});

  @override
  State createState() => SingleRewardWidgetState();
}

class SingleRewardWidgetState extends State<SingleRewardWidget> {
  StokvelController stokvelController = StokvelController.stokvelController;
  VideoPlayerController? testimonyVideoController;
  late VisibilityDetectorController visibilityDetectorController;

  SingleRewardWidgetState();

  @override
  void initState() {
    super.initState();

    visibilityDetectorController = VisibilityDetectorController();
  }

  @override
  void dispose() {
    super.dispose();

    // VisibilityDetectorController.instance.updateInterval = Duration.zero;

    if (testimonyVideoController != null) {
      testimonyVideoController!.dispose();
    }
  }

  Widget winnerAndDemands() => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Container(
          margin: const EdgeInsets.only(left: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              FutureBuilder(
                future: findFullURL(widget.reward.winnerImageURL),
                builder: ((context, snapshot) {
                  if (snapshot.hasData) {
                    /*return CircleAvatar(
                            radius: MediaQuery.of(context).size.width * 0.09,
                            backgroundColor: backgroundResourcesColor,
                            backgroundImage:
                                NetworkImage(snapshot.data as String),
                          ); */
                    return CachedNetworkImage(
                      key: UniqueKey(),
                      fit: BoxFit.cover,
                      imageUrl: snapshot.data as String,
                      fadeOutCurve: Curves.easeOutExpo,
                      imageBuilder: (c, provider) {
                        return CircleAvatar(
                          radius: MediaQuery.of(context).size.width * 0.09,
                          backgroundColor: backgroundResourcesColor,
                          backgroundImage: provider,
                        );
                      },
                      placeholder: (c, s) {
                        return getCircularProgressBar();
                      },
                      errorWidget: (c, s, d) {
                        return getCircularProgressBar();
                      },
                    );
                  } else if (snapshot.hasError) {
                    // debug.log(snapshot.error.toString());
                    return getCircularProgressBar();
                  } else {
                    return getCircularProgressBar();
                  }
                }),
              ),
              Column(
                children: [
                  Text(
                    '@${widget.reward.winnerUsername}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: MyApplication.logoColor2,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(
                      '${widget.reward.amounthWorth}',
                      style: TextStyle(
                        fontSize: 12,
                        color: MyApplication.logoColor1,
                        decoration: TextDecoration.none,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      Expanded(
        flex: 4,
        child: Card(
          color: Colors.black.withBlue(30),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Text(
                  Converter.asString(
                    widget.reward.winnerSupportedArea!.sectionName,
                  ),
                  // textAlign: TextAlign.center,
                  style: TextStyle(
                    decoration: TextDecoration.none,
                    color: MyApplication.logoColor2,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  widget.reward.winnerDemandDescription == null
                      ? ''
                      : widget.reward.winnerDemandDescription!,
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 16,
                    color: MyApplication.storesTextColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );

  // Widget ready for close testing.
  Widget buildVideoDisplay() {
    Widget? widget;
    String videoURL = this.widget.reward.testimony1VideoURL == null
        ? ''
        : this.widget.reward.testimony1VideoURL!;
    if (testimonyVideoController == null) {
      widget = FutureBuilder(
        future: findFullURL(videoURL),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            String path = (snapshot as AsyncSnapshot<String>).data!;

            testimonyVideoController = VideoPlayerController.network(path);
            testimonyVideoController!.initialize();
            testimonyVideoController!.setVolume(10);
            testimonyVideoController!.setLooping(false);

            // debug.log('Where Were You Video Controller Initialized.');

            return VisibilityDetector(
              key: UniqueKey(),
              child: GestureDetector(
                onTap: () {
                  testimonyVideoController!.seekTo(Duration.zero);
                  testimonyVideoController!.play();
                },
                child: VideoPlayer(testimonyVideoController!),
              ),
              onVisibilityChanged: (visibilityInfo) {
                if (visibilityInfo.visibleFraction == 1) {
                  testimonyVideoController!.play();
                } else {
                  testimonyVideoController!.pause();
                }
              },
            );
          } else if (snapshot.hasError) {
            /*debug.log(
                  'Error Fetching Where Were You Post Video - ${snapshot.error}',
                ); */
            return getCircularProgressBar();
          } else {
            return getCircularProgressBar();
          }
        },
      );
    }

    if (widget == null) return const SizedBox.shrink();

    return Builder(
      builder: (context) {
        return SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height / 1.8,
          child: Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: widget,
          ),
        );
      },
    );
  }

  Widget testimonyImageOrVideo(int testimonyNo) {
    String imageURL;

    if (testimonyNo == 1) {
      if (widget.reward.testimony1VideoURL == null) {
        imageURL = widget.reward.testimony1VideoURL!;
      }
      return SizedBox.shrink();
    } else if (testimonyNo == 2) {
      if (widget.reward.testimony2ImageURL == null) {
        imageURL = widget.reward.testimony2ImageURL!;
        return Card(
          color: Colors.black.withBlue(30),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: displayImage(imageURL),
          ),
        );
      }
      return SizedBox.shrink();
    } else if (testimonyNo == 3) {
      if (widget.reward.testimony3ImageURL == null) {
        imageURL = widget.reward.testimony3ImageURL!;
        return Card(
          color: Colors.black.withBlue(30),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: displayImage(imageURL),
          ),
        );
      }
      return SizedBox.shrink();
    } else if (testimonyNo == 4) {
      if (widget.reward.testimony4ImageURL == null) {
        imageURL = widget.reward.testimony4ImageURL!;
        return Card(
          color: Colors.black.withBlue(30),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: displayImage(imageURL),
          ),
        );
      }
      return SizedBox.shrink();
    }
    return SizedBox.shrink();
  }

  Widget testimonies() => Padding(
    padding: const EdgeInsets.all(10),
    child: Column(
      children: [
        Card(
          color: Colors.black.withBlue(30),
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: SizedBox(
            height: 300,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: ((context, testimonyNo) {
                return testimonyImageOrVideo(testimonyNo + 1);
              }),
            ),
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          winnerAndDemands(),
          const SizedBox(height: 5),
          testimonies(),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}

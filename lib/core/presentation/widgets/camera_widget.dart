import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/presentation/routing/routes.gr.dart';
import 'package:image_picker/image_picker.dart';

class CameraWidget extends StatefulWidget {
  const CameraWidget({super.key});

  @override
  State<CameraWidget> createState() => _CameraWidgetState();
}

class _CameraWidgetState extends State<CameraWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ColoredBox(
        color: Colors.white,
        child: CameraAwesomeBuilder.awesome(
                topActionsBuilder: (state) {
            return Padding(
              padding: const EdgeInsets.only(left: 30, right: 30, top: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [AwesomeFlashButton(state: state), const SizedBox()],
              ),
            );
          },
          bottomActionsBuilder: (state) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(left: 30, right: 30, top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Center(child: Builder(builder: (context) {
                        final theme = AwesomeThemeProvider.of(context).theme;
                        final buttonTheme = theme
                            .copyWith(
                              buttonTheme: theme.buttonTheme.copyWith(
                                backgroundColor: Colors.white12,
                                iconSize: 30,
                              ),
                            )
                            .buttonTheme;
                        return GestureDetector(
                          onTap: () async {
                            final router = context.router;
                            final file = await ImagePicker()
                                .pickImage(source: ImageSource.gallery);

                            if (file != null) {
                              unawaited(router.popAndPush(
                                  FindAiRoute(imagePath: file.path),),);
                            }
                          },
                          child: Material(
                            shape: buttonTheme.shape,
                            color: buttonTheme.backgroundColor,
                            child: Padding(
                              padding: buttonTheme.padding,
                              child: Icon(
                                Icons.photo,
                                color: buttonTheme.foregroundColor,
                                size: buttonTheme.iconSize,
                              ),
                            ),
                          ),
                        );
                      },),),
                    ),
                    AwesomeCaptureButton(
                      state: state,
                    ),
                    Expanded(
                      child: Center(child: Builder(builder: (context) {
                        final theme = AwesomeThemeProvider.of(context).theme;
                        return AwesomeCameraSwitchButton(
                          state: state,
                          theme: theme.copyWith(
                            buttonTheme: theme.buttonTheme.copyWith(
                              backgroundColor: Colors.white12,
                            ),
                          ),
                        );
                      },),),
                    ),
                  ],
                ),
              ),
            );
          },
          onMediaCaptureEvent: (event) {
            switch ((event.status, event.isPicture, event.isVideo)) {
              case (MediaCaptureStatus.capturing, true, false):
                debugPrint('Capturing picture...');
              case (MediaCaptureStatus.success, true, false):
                event.captureRequest.when(
                  single: (single) {
                    debugPrint('Picture saved: ${single.file?.path}');
                    if (single.file != null) {
                      Navigator.pop(context);
                      context.router
                          .push(FindAiRoute(imagePath: single.file!.path));
                    }
                  },
                  multiple: (multiple) {
                    multiple.fileBySensor.forEach((key, value) {
                      debugPrint('multiple image taken: $key ${value?.path}');
                    });
                  },
                );
              case (MediaCaptureStatus.failure, true, false):
                debugPrint('Failed to capture picture: ${event.exception}');

              default:
                debugPrint('Unknown event: $event');
            }
          },
          saveConfig: SaveConfig.photo(
              // pathBuilder: (sensors) async {
              //   final extDir = await getTemporaryDirectory();
              //   final testDir = await Directory(
              //     '${extDir.path}/finds',
              //   ).create(recursive: true);

              //   final filePath =
              //       '${testDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
              //   return SingleCaptureRequest(filePath, sensors.first);
              // },
              // exifPreferences: ExifPreferences(saveGPSLocation: false),
              ),
          sensorConfig: SensorConfig.single(
              sensor: Sensor.position(SensorPosition.back),
              flashMode: FlashMode.auto,
              aspectRatio: CameraAspectRatios.ratio_16_9,),
          enablePhysicalButton: true,
          // onMediaTap: (mediaCapture) {
          //   mediaCapture.captureRequest.when(
          //     single: (single) {
          //       debugPrint('single: ${single.file?.path}');
          //       if (single.file != null) {
          //         context.pushRoute(FindAiRoute(imagePath: single.file!.path));
          //       }
          //     },
          //     multiple: (multiple) {
          //       multiple.fileBySensor.forEach((key, value) {
          //         debugPrint('multiple file taken: $key ${value?.path}');
          //       });
          //     },
          //   );
          // },
          availableFilters: const [],
        ),
      ),
    );
  }
}

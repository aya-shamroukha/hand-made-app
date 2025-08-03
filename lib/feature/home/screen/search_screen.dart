import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hand_made_app/core/resources/app_string.dart';

import 'package:hand_made_app/feature/home/bloc/search_ai_bloc/search_ai_bloc.dart';
import 'package:hand_made_app/feature/home/bloc/search_ai_bloc/search_ai_event.dart';
import 'package:hand_made_app/feature/home/bloc/search_ai_bloc/search_ai_state.dart';
import 'package:hand_made_app/feature/home/widget/my_row_imagepiker.dart';
import 'package:hand_made_app/feature/share/custom_button.dart';
import 'package:hand_made_app/feature/share/my_loading.dart';
import 'package:hand_made_app/feature/share/sized_box.dart';
import 'package:hand_made_app/feature/share/toast.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/resources/app_color.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchAiBloc(),
      child: const SearchScreenBody(),
    );
  }
}

class SearchScreenBody extends StatefulWidget {
  const SearchScreenBody({super.key});

  @override
  State<SearchScreenBody> createState() => _SearchScreenBodyState();
}

class _SearchScreenBodyState extends State<SearchScreenBody> {
  File? image;
  final imagepicker = ImagePicker();

  uploadimagegallery() async {
    var pickedimage2 = await imagepicker.pickImage(source: ImageSource.gallery);
    Navigator.of(context).pop();

    if (pickedimage2 != null) {
      setState(() {
        image = File(pickedimage2.path);
      });
    }
  }

  uploadimagegallerycam() async {
    var pickedimage = await imagepicker.pickImage(source: ImageSource.camera);
    Navigator.of(context).pop();
    if (pickedimage != null) {
      setState(() {
        image = File(pickedimage.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var screenHeight = MediaQuery.of(context).size.height;
    var screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        body: BlocConsumer<SearchAiBloc, SearchAiState>(
          listener: (context, state) {
            if (state is SearchAiErrorState) {
              showTost(
                  message: AppStrings.somethingwentwrong.tr(),
                  state: ToastState.error);
            }
          },
          builder: (context, state) {
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
              child: Column(
                children: [
                  SizedBox_Height(height: 15.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/camera.png',
                        width: screenWidth * 0.12,
                      ),
                      SizedBox_width(width: 7.w),
                      Text(
                        'بحث عن طريق الصورة',
                        style: Theme.of(context).textTheme.displayLarge,
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Divider(
                      color: AppColor.lightbrownText,
                    ),
                  ),
                  CoustomRow(
                      icon: Icons.photo,
                      string: AppStrings.fromGallery.tr(),
                      ontap: uploadimagegallery),
                  SizedBox_Height(
                    height: 10.w,
                  ),
                  CoustomRow(
                      icon: Icons.camera_alt,
                      string: AppStrings.fromcamera.tr(),
                      ontap: uploadimagegallerycam),
                  SizedBox_Height(height: 20.h),
                  if (image != null)
                    Image.file(
                      image!,
                      height: 200,
                      width: 200,
                      fit: BoxFit.cover,
                    ),
                  SizedBox_Height(height: 20.h),
                  if (state is SearchAiLoadingState)
                    const Loading()
                  else
                    CustomButton(
                      onPressed: () {
                        if (image != null) {
                          context
                              .read<SearchAiBloc>()
                              .add(SearchByImageRequested(image: image!));
                        } else {
                          showTost(
                              message: 'Please select an image first',
                              state: ToastState.error);
                        }
                      },
                      text: 'Search',
                    ),
                  SizedBox_Height(height: 20.h),
                  if (state is SearchAiSuccessState)
                    Column(
                      children: [
                        Text(
                          'نتائج البحث:',
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                        Expanded(
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            itemCount: state.searchModel.length,
                            itemBuilder: (context, index) {
                              Uint8List bytes = base64Decode(state
                                  .searchModel[index].imageBase64
                                  .split(',')
                                  .last);
                              return Image.memory(bytes, fit: BoxFit.cover);
                            },
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

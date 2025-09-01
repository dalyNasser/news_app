import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/language_controller/language_cubit.dart';
import 'package:news_app/controller/theme_controller/theme_cubit.dart';
import 'package:news_app/controller/theme_controller/theme_state.dart';
import 'package:news_app/core/app_color.dart';
import 'package:news_app/core/app_route.dart';
import 'package:news_app/core/app_string.dart';

class DrawerWidget extends StatelessWidget {
  DrawerWidget({super.key});
  final List<String> _theme = ['light', 'dark'];
  final List<String> _language = ['English', 'Arabic'];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context).textTheme;
    return SafeArea(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            alignment: Alignment.center,
            height: 166,
            color: AppColors.lightBackground,
            child: Text(
              AppString.news_app,
              style: theme.headlineMedium,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              color: AppColors.darkBackground,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12),
                child: Column(
                  children: [
                    InkWell(
                      onTap: ()=>Navigator.pushReplacementNamed(context,AppRoute.home),
                      child: Row(
                        children: [
                          Icon(
                            Icons.home_outlined,
                            color: AppColors.darkFontColor,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            AppString.go_home,
                            style: theme.headlineSmall!
                                .copyWith(color: AppColors.darkFontColor),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      color: AppColors.darkFontColor,
                      height: 50,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.format_paint_outlined,
                          color: AppColors.darkFontColor,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          AppString.theme,
                          style: theme.headlineSmall!
                              .copyWith(color: AppColors.darkFontColor),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),


                         Padding(
                          padding:  EdgeInsets.symmetric(vertical: 20.0),
                          child: CustomDropdown(
                            items: _theme,
                            initialItem:context.read<ThemeCubit>().isDark()?'dark':'light' ,
                            onChanged: (value) {
                              context.read<ThemeCubit>().changeThemeMode(value=='light'?ThemeMode.light:ThemeMode.dark);

                            },
                            decoration: CustomDropdownDecoration(
                                expandedFillColor: AppColors.darkBackground,
                                expandedBorder: Border.all(color: AppColors.lightBackground),


                                listItemStyle: theme.headlineSmall!.copyWith(fontWeight: FontWeight.w500,color:AppColors.darkFontColor),
                                headerStyle: theme.headlineSmall!.copyWith(color: AppColors.darkFontColor,),


                                closedFillColor: AppColors.darkBackground,
                                closedBorderRadius: BorderRadius.circular(16),
                                closedBorder:
                                Border.all(color: AppColors.lightBackground),
                                closedSuffixIcon: Icon(
                                  Icons.arrow_drop_down_rounded,
                                  color: AppColors.lightBackground,
                                )),
                          ),


                    ),



                    Divider(
                      color: AppColors.darkFontColor,
                      height: 30,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.public,
                          color: AppColors.darkFontColor,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          AppString.language,
                          style: theme.headlineSmall!
                              .copyWith(color: AppColors.darkFontColor),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: CustomDropdown(
                        items: _language,
                        initialItem: _language[0],
                        onChanged: (value) {
                          context.read<LanguageCubit>().changeLanguage(value=='English'?'en':'ar');
                        },
                        decoration: CustomDropdownDecoration(
                          expandedFillColor: AppColors.darkBackground,
                          expandedBorder: Border.all(color: AppColors.lightBackground),


                          listItemStyle: theme.headlineSmall!.copyWith(fontWeight: FontWeight.w500,color:AppColors.darkFontColor),
                         // hintStyle: theme.headlineSmall!.copyWith(color: AppColors.darkFontColor,fontWeight: FontWeight.w500),
                          headerStyle: theme.headlineSmall!.copyWith(color: AppColors.darkFontColor,),


                            closedFillColor: AppColors.darkBackground,
                            closedBorderRadius: BorderRadius.circular(16),
                            closedBorder:
                                Border.all(color: AppColors.lightBackground),
                            closedSuffixIcon: Icon(
                              Icons.arrow_drop_down_rounded,
                              color: AppColors.lightBackground,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

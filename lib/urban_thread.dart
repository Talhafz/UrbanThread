import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:urban_thread/core/cubits/banner_carousel_slider_cubit_cubit/banner_carousel_slider_cubit.dart';
import 'package:urban_thread/core/dependency_injection/service_locator.dart';
import 'package:urban_thread/core/utils/constants/text_strings.dart';
import 'package:urban_thread/core/utils/theme/theme.dart';
import 'package:urban_thread/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:urban_thread/features/auth/presentation/logic/on_boarding/on_boarding_cubit.dart';
import 'package:urban_thread/features/auth/presentation/views/on_boarding/on_boarding_view.dart';
import 'package:urban_thread/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:urban_thread/features/shop/presentation/cubit/banners_cubit.dart';
import 'package:urban_thread/features/shop/presentation/cubit/brands_cubit.dart';
import 'package:urban_thread/features/shop/presentation/cubit/categories_cubit.dart';
import 'package:urban_thread/features/shop/presentation/cubit/products_cubit.dart';
import 'package:urban_thread/features/shop/presentation/controller/shop_cubit.dart';
import 'package:urban_thread/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:urban_thread/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:urban_thread/features/personalization/presentation/cubit/addresses_cubit.dart';
import 'package:urban_thread/features/reviews/presentation/cubit/reviews_cubit.dart';
import 'package:urban_thread/features/personalization/presentation/cubit/profile_cubit.dart';
import 'package:urban_thread/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:urban_thread/features/notifications/presentation/cubit/notifications_cubit.dart';

class UrbanThread extends StatelessWidget {
  const UrbanThread({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Auth
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),

        // Shop
        BlocProvider<ProductsCubit>(create: (_) => sl<ProductsCubit>()),
        BlocProvider<ShopCubit>(create: (_) => sl<ShopCubit>()),
        BlocProvider<CategoriesCubit>(create: (_) => sl<CategoriesCubit>()),
        BlocProvider<BrandsCubit>(create: (_) => sl<BrandsCubit>()),
        BlocProvider<BannersCubit>(create: (_) => sl<BannersCubit>()),

        // Cart & Wishlist
        BlocProvider<CartCubit>(create: (_) => sl<CartCubit>()),
        BlocProvider<WishlistCubit>(create: (_) => sl<WishlistCubit>()),

        // Orders, Addresses, Profile
        BlocProvider<OrdersCubit>(create: (_) => sl<OrdersCubit>()),
        BlocProvider<AddressesCubit>(create: (_) => sl<AddressesCubit>()),
        BlocProvider<ProfileCubit>(create: (_) => sl<ProfileCubit>()),

        // Reviews, Chat, Notifications
        BlocProvider<ReviewsCubit>(create: (_) => sl<ReviewsCubit>()),
        BlocProvider<ChatCubit>(create: (_) => sl<ChatCubit>()),
        BlocProvider<NotificationsCubit>(create: (_) => sl<NotificationsCubit>()),

        // OnBoarding
        BlocProvider<OnBoardingCubit>(create: (_) => OnBoardingCubit()),

        // UI State
        BlocProvider<BannerCarouselSliderCubit>(
            create: (_) => BannerCarouselSliderCubit()),
      ],
      child: MaterialApp(
        title: TTexts.appName,
        themeMode: ThemeMode.system,
        theme: TAppTheme.lightTheme,
        darkTheme: TAppTheme.darkTheme,
        debugShowCheckedModeBanner: false,
        home: const OnBoardingView(),
      ),
    );
  }
}

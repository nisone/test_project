// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:naija_impact/core/di/register_module.dart' as _i10;
import 'package:naija_impact/core/router/router.dart' as _i759;
import 'package:naija_impact/core/services/foreground_task/forground_task_service.dart'
    as _i466;
import 'package:naija_impact/core/services/media_service.dart' as _i321;
import 'package:naija_impact/core/services/notification_navigation_service.dart'
    as _i270;
import 'package:naija_impact/core/services/stream_chat_service.dart' as _i264;
import 'package:naija_impact/features/auth/auth_repo/auth_repo.dart' as _i825;
import 'package:naija_impact/features/auth/view_model/auth_bloc/auth_bloc.dart'
    as _i561;
import 'package:naija_impact/features/auth/view_model/auth_check_bloc/auth_check_bloc.dart'
    as _i566;
import 'package:naija_impact/features/foreground_task/bloc/foreground_task_banner_bloc.dart'
    as _i2;
import 'package:naija_impact/features/funding/model_view/funding_bloc.dart'
    as _i922;
import 'package:naija_impact/features/funding/repo/funding_repo.dart' as _i632;
import 'package:naija_impact/features/funding/view/pagination/funding_campaigns_pagination.dart'
    as _i616;
import 'package:naija_impact/features/funding/view/pagination/funding_projects_pagination.dart'
    as _i510;
import 'package:naija_impact/features/learn/repo/lms_course_repo.dart'
    as _i1050;
import 'package:naija_impact/features/learn/view/pagination/courses_pagination.dart'
    as _i253;
import 'package:naija_impact/features/learn/view_model/course_bloc/course_bloc.dart'
    as _i885;
import 'package:naija_impact/features/learn/view_model/create_course_bloc/create_course_bloc.dart'
    as _i872;
import 'package:naija_impact/features/notification/repo/notification_repo.dart'
    as _i786;
import 'package:naija_impact/features/notification/view_model/notification_bloc/notification_bloc.dart'
    as _i711;
import 'package:naija_impact/features/notification/view_model/notification_pagination.dart'
    as _i65;
import 'package:naija_impact/features/post/repo/post_comment_repo.dart'
    as _i109;
import 'package:naija_impact/features/post/repo/post_repo.dart' as _i937;
import 'package:naija_impact/features/post/view/pagination/feed_posts_pagination.dart'
    as _i908;
import 'package:naija_impact/features/post/view/pagination/post_comments_pagination.dart'
    as _i86;
import 'package:naija_impact/features/post/view/pagination/user_posts_pagination.dart'
    as _i663;
import 'package:naija_impact/features/post/view_model/comment_bloc/post_comment_bloc.dart'
    as _i615;
import 'package:naija_impact/features/post/view_model/create_post_bloc/create_post_bloc.dart'
    as _i935;
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart'
    as _i1069;
import 'package:naija_impact/features/profile/repo/profile_repo.dart' as _i694;
import 'package:naija_impact/features/profile/view/pagination/followed_profiles_pagination.dart'
    as _i159;
import 'package:naija_impact/features/profile/view/pagination/following_profiles_pagination.dart'
    as _i833;
import 'package:naija_impact/features/profile/view/pagination/profiles_by_name_pagination.dart'
    as _i385;
import 'package:naija_impact/features/profile/view/pagination/search_profiles_pagination.dart'
    as _i538;
import 'package:naija_impact/features/profile/view/pagination/user_post_media_pagination.dart'
    as _i652;
import 'package:naija_impact/features/profile/view/pagination/verified_profiles_pagination.dart'
    as _i110;
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart'
    as _i833;
import 'package:naija_impact/features/search/repo/search_repo.dart' as _i819;
import 'package:naija_impact/features/search/view/pagination/filter_lms_pagination.dart'
    as _i950;
import 'package:naija_impact/features/search/view/pagination/filter_post_pagination.dart'
    as _i746;
import 'package:naija_impact/features/search/view/pagination/filtered_profile_pagination.dart'
    as _i30;
import 'package:naija_impact/features/search/view_model/search_cubit.dart'
    as _i937;
import 'package:naija_impact/features/service/repo/service_repo.dart' as _i1019;
import 'package:naija_impact/features/service/view/pagination/services_pagination.dart'
    as _i462;
import 'package:naija_impact/features/service/view/pagination/user_services_pagination.dart'
    as _i1045;
import 'package:naija_impact/features/service/view_model/service_bloc/service_bloc.dart'
    as _i793;
import 'package:naija_impact/features/wallet/repository/wallet_repository.dart'
    as _i322;
import 'package:naija_impact/features/wallet/view/pagination/transactions_pagination.dart'
    as _i23;
import 'package:naija_impact/features/wallet/view_model/bloc/wallet_bloc.dart'
    as _i321;
import 'package:stream_chat_flutter/stream_chat_flutter.dart' as _i981;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i454.SupabaseClient>(() => registerModule.supabase);
    gh.lazySingleton<_i759.AppRouter>(() => registerModule.appRouter);
    gh.lazySingleton<_i981.StreamChatClient>(
      () => registerModule.streamChatClient,
    );
    gh.lazySingleton<_i466.ForegroundTaskService>(
      () => _i466.ForegroundTaskService(),
    );
    gh.lazySingleton<_i321.MediaService>(() => _i321.MediaService());
    gh.lazySingleton<_i270.NotificationNavigationService>(
      () => _i270.NotificationNavigationService(),
    );
    gh.factory<_i694.ProfileRepo>(
      () => _i694.ProfileRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i1050.LmsCourseRepo>(
      () => _i1050.LmsCourseRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i109.PostCommentRepo>(
      () => _i109.PostCommentRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i825.AuthRepo>(
      () => _i825.AuthRepoImpl(gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i632.FundingRepo>(
      () => _i632.FundingRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i937.PostRepo>(
      () => _i937.PostRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i819.SearchRepo>(
      () => _i819.SearchRepoImpl(gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i1019.ServiceRepo>(
      () => _i1019.ServiceRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i786.NotificationRepo>(
      () => _i786.NotificationRepoImpl(client: gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i65.NotificationPagination>(
      () => _i65.NotificationPagination(gh<_i786.NotificationRepo>()),
    );
    gh.factory<_i322.WalletRepo>(
      () => _i322.WalletRepository(gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i253.CoursesPagination>(
      () => _i253.CoursesPagination(gh<_i1050.LmsCourseRepo>()),
    );
    gh.factory<_i253.UserCoursesPagination>(
      () => _i253.UserCoursesPagination(gh<_i1050.LmsCourseRepo>()),
    );
    gh.factory<_i253.EnrolledCoursesPagination>(
      () => _i253.EnrolledCoursesPagination(gh<_i1050.LmsCourseRepo>()),
    );
    gh.factory<_i253.CoursesByNamePagination>(
      () => _i253.CoursesByNamePagination(gh<_i1050.LmsCourseRepo>()),
    );
    gh.factory<_i885.CourseBloc>(
      () => _i885.CourseBloc(
        gh<_i253.CoursesPagination>(),
        gh<_i253.UserCoursesPagination>(),
        gh<_i253.EnrolledCoursesPagination>(),
        gh<_i253.CoursesByNamePagination>(),
        gh<_i1050.LmsCourseRepo>(),
        gh<_i322.WalletRepo>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.factory<_i566.AuthCheckBloc>(
      () => _i566.AuthCheckBloc(gh<_i454.SupabaseClient>()),
    );
    gh.factory<_i86.PostCommentsPagination>(
      () => _i86.PostCommentsPagination(gh<_i109.PostCommentRepo>()),
    );
    gh.factory<_i23.TransactionsPagination>(
      () => _i23.TransactionsPagination(gh<_i322.WalletRepo>()),
    );
    gh.factory<_i872.CreateCourseBloc>(
      () => _i872.CreateCourseBloc(
        gh<_i466.ForegroundTaskService>(),
        gh<_i1050.LmsCourseRepo>(),
      ),
    );
    gh.factory<_i616.FundingCampaignsPagination>(
      () => _i616.FundingCampaignsPagination(gh<_i632.FundingRepo>()),
    );
    gh.factory<_i510.FundingProjectsPagination>(
      () => _i510.FundingProjectsPagination(gh<_i632.FundingRepo>()),
    );
    gh.factory<_i159.FollowedProfilesPagination>(
      () => _i159.FollowedProfilesPagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i833.FollowingProfilesPagination>(
      () => _i833.FollowingProfilesPagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i385.ProfilesByNamePagination>(
      () => _i385.ProfilesByNamePagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i538.SearchProfilesPagination>(
      () => _i538.SearchProfilesPagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i652.UserPostMediaPagination>(
      () => _i652.UserPostMediaPagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i110.VerifiedProfilesPagination>(
      () => _i110.VerifiedProfilesPagination(gh<_i694.ProfileRepo>()),
    );
    gh.factory<_i561.AuthBloc>(() => _i561.AuthBloc(gh<_i825.AuthRepo>()));
    gh.lazySingleton<_i264.StreamChatService>(
      () => _i264.StreamChatService(
        gh<_i981.StreamChatClient>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.factory<_i908.FeedPostsPagination>(
      () => _i908.FeedPostsPagination(gh<_i937.PostRepo>()),
    );
    gh.factory<_i663.UserPostsPagination>(
      () => _i663.UserPostsPagination(gh<_i937.PostRepo>()),
    );
    gh.factory<_i2.ForegroundTaskBannerBloc>(
      () => _i2.ForegroundTaskBannerBloc(gh<_i466.ForegroundTaskService>()),
    );
    gh.factory<_i935.CreatePostBloc>(
      () => _i935.CreatePostBloc(gh<_i466.ForegroundTaskService>()),
    );
    gh.factory<_i950.FilterLmsPagination>(
      () => _i950.FilterLmsPagination(gh<_i819.SearchRepo>()),
    );
    gh.factory<_i746.FilterPostPagination>(
      () => _i746.FilterPostPagination(gh<_i819.SearchRepo>()),
    );
    gh.factory<_i30.FilterProfilePagination>(
      () => _i30.FilterProfilePagination(gh<_i819.SearchRepo>()),
    );
    gh.factory<_i1069.PostBloc>(
      () => _i1069.PostBloc(
        gh<_i908.FeedPostsPagination>(),
        gh<_i663.UserPostsPagination>(),
        gh<_i937.PostRepo>(),
      ),
    );
    gh.factory<_i615.PostCommentBloc>(
      () => _i615.PostCommentBloc(
        gh<_i109.PostCommentRepo>(),
        postCommentsPagination: gh<_i86.PostCommentsPagination>(),
      ),
    );
    gh.factory<_i462.ServicesPagination>(
      () => _i462.ServicesPagination(gh<_i1019.ServiceRepo>()),
    );
    gh.factory<_i1045.UserServicesPagination>(
      () => _i1045.UserServicesPagination(gh<_i1019.ServiceRepo>()),
    );
    gh.factory<_i711.NotificationBloc>(
      () => _i711.NotificationBloc(
        gh<_i786.NotificationRepo>(),
        gh<_i65.NotificationPagination>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.factory<_i922.FundingBloc>(
      () => _i922.FundingBloc(
        gh<_i632.FundingRepo>(),
        gh<_i616.FundingCampaignsPagination>(),
        gh<_i510.FundingProjectsPagination>(),
      ),
    );
    gh.factory<_i321.WalletBloc>(
      () => _i321.WalletBloc(
        gh<_i322.WalletRepo>(),
        transactionsPagination: gh<_i23.TransactionsPagination>(),
      ),
    );
    gh.factory<_i833.ProfileBloc>(
      () => _i833.ProfileBloc(
        gh<_i694.ProfileRepo>(),
        gh<_i652.UserPostMediaPagination>(),
        gh<_i385.ProfilesByNamePagination>(),
        followedProfilesPagination: gh<_i159.FollowedProfilesPagination>(),
        followingProfilesPagination: gh<_i833.FollowingProfilesPagination>(),
      ),
    );
    gh.factory<_i793.ServiceBloc>(
      () => _i793.ServiceBloc(
        gh<_i462.ServicesPagination>(),
        gh<_i1045.UserServicesPagination>(),
        gh<_i1019.ServiceRepo>(),
      ),
    );
    gh.factory<_i937.SearchCubit>(
      () => _i937.SearchCubit(
        gh<_i819.SearchRepo>(),
        gh<_i746.FilterPostPagination>(),
        gh<_i30.FilterProfilePagination>(),
        gh<_i950.FilterLmsPagination>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i10.RegisterModule {}

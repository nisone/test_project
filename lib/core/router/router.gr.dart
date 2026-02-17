// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i42;
import 'package:collection/collection.dart' as _i46;
import 'package:flutter/cupertino.dart' as _i43;
import 'package:flutter/material.dart' as _i51;
import 'package:naija_impact/features/auth/view/pages/forget_password_page.dart'
    as _i14;
import 'package:naija_impact/features/auth/view/pages/input_code_page.dart'
    as _i19;
import 'package:naija_impact/features/auth/view/pages/login_page.dart' as _i21;
import 'package:naija_impact/features/auth/view/pages/new_password_page.dart'
    as _i25;
import 'package:naija_impact/features/auth/view/pages/onboarding_page.dart'
    as _i27;
import 'package:naija_impact/features/auth/view/pages/profile_picture_page.dart'
    as _i31;
import 'package:naija_impact/features/auth/view/pages/signup_init_page.dart'
    as _i36;
import 'package:naija_impact/features/auth/view/pages/signup_page.dart' as _i37;
import 'package:naija_impact/features/auth/view/pages/success_page.dart'
    as _i39;
import 'package:naija_impact/features/auth/view/pages/user_detail_page.dart'
    as _i40;
import 'package:naija_impact/features/chat/view/pages/chats_page.dart' as _i1;
import 'package:naija_impact/features/chat/view/pages/create_group_page.dart'
    as _i6;
import 'package:naija_impact/features/chat/view/pages/group_chat_settings_page.dart'
    as _i17;
import 'package:naija_impact/features/chat/view/pages/manage_group_members_page.dart'
    as _i22;
import 'package:naija_impact/features/chat/view/pages/message_page.dart'
    as _i24;
import 'package:naija_impact/features/chat/view/pages/select_group_members_page.dart'
    as _i33;
import 'package:naija_impact/features/funding/model/funding_model.dart' as _i48;
import 'package:naija_impact/features/funding/view/pages/create_campaign_page.dart'
    as _i4;
import 'package:naija_impact/features/funding/view/pages/create_project_page.dart'
    as _i8;
import 'package:naija_impact/features/funding/view/pages/edit_campaign_page.dart'
    as _i10;
import 'package:naija_impact/features/funding/view/pages/edit_project_page.dart'
    as _i12;
import 'package:naija_impact/features/funding/view/pages/funding_detail_page.dart'
    as _i15;
import 'package:naija_impact/features/funding/view/pages/funding_page.dart'
    as _i16;
import 'package:naija_impact/features/learn/model/lms_course_model.dart'
    as _i44;
import 'package:naija_impact/features/learn/view/pages/course_content_page.dart'
    as _i2;
import 'package:naija_impact/features/learn/view/pages/course_details_page.dart'
    as _i3;
import 'package:naija_impact/features/learn/view/pages/create_course_page.dart'
    as _i5;
import 'package:naija_impact/features/learn/view/pages/learn_page.dart' as _i20;
import 'package:naija_impact/features/notification/view/pages/notification_page.dart'
    as _i26;
import 'package:naija_impact/features/post/model/post_model.dart' as _i47;
import 'package:naija_impact/features/post/view/pages/create_post_page.dart'
    as _i7;
import 'package:naija_impact/features/post/view/pages/post_details_page.dart'
    as _i28;
import 'package:naija_impact/features/post/view/pages/post_page.dart' as _i29;
import 'package:naija_impact/features/post/view_model/comment_bloc/post_comment_bloc.dart'
    as _i53;
import 'package:naija_impact/features/post/view_model/post_bloc/post_bloc.dart'
    as _i52;
import 'package:naija_impact/features/profile/model/profile_model.dart' as _i49;
import 'package:naija_impact/features/profile/view/pages/edit_profile_route.dart'
    as _i11;
import 'package:naija_impact/features/profile/view/pages/follow_unfollow_page.dart'
    as _i13;
import 'package:naija_impact/features/profile/view/pages/menu_page.dart'
    as _i23;
import 'package:naija_impact/features/profile/view/pages/profile_page.dart'
    as _i30;
import 'package:naija_impact/features/profile/view_model/bloc/profile_bloc.dart'
    as _i50;
import 'package:naija_impact/features/search/view/pages/search_page.dart'
    as _i32;
import 'package:naija_impact/features/service/model/service_model.dart' as _i54;
import 'package:naija_impact/features/service/view/pages/create_service_page.dart'
    as _i9;
import 'package:naija_impact/features/service/view/pages/service_detail_page.dart'
    as _i34;
import 'package:naija_impact/features/service/view/pages/service_page.dart'
    as _i35;
import 'package:naija_impact/features/wallet/view/pages/wallet_page.dart'
    as _i41;
import 'package:naija_impact/home_page.dart' as _i18;
import 'package:naija_impact/splash_page.dart' as _i38;
import 'package:stream_chat_flutter/stream_chat_flutter.dart' as _i45;

/// generated route for
/// [_i1.ChatsPage]
class ChatsRoute extends _i42.PageRouteInfo<void> {
  const ChatsRoute({List<_i42.PageRouteInfo>? children})
    : super(ChatsRoute.name, initialChildren: children);

  static const String name = 'ChatsRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i1.ChatsPage();
    },
  );
}

/// generated route for
/// [_i2.CourseContentPage]
class CourseContentRoute extends _i42.PageRouteInfo<CourseContentRouteArgs> {
  CourseContentRoute({
    _i43.Key? key,
    _i44.LmsCourseModel? course,
    String? courseId,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         CourseContentRoute.name,
         args: CourseContentRouteArgs(
           key: key,
           course: course,
           courseId: courseId,
         ),
         initialChildren: children,
       );

  static const String name = 'CourseContentRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CourseContentRouteArgs>(
        orElse: () => const CourseContentRouteArgs(),
      );
      return _i2.CourseContentPage(
        key: args.key,
        course: args.course,
        courseId: args.courseId,
      );
    },
  );
}

class CourseContentRouteArgs {
  const CourseContentRouteArgs({this.key, this.course, this.courseId});

  final _i43.Key? key;

  final _i44.LmsCourseModel? course;

  final String? courseId;

  @override
  String toString() {
    return 'CourseContentRouteArgs{key: $key, course: $course, courseId: $courseId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CourseContentRouteArgs) return false;
    return key == other.key &&
        course == other.course &&
        courseId == other.courseId;
  }

  @override
  int get hashCode => key.hashCode ^ course.hashCode ^ courseId.hashCode;
}

/// generated route for
/// [_i3.CourseDetailsPage]
class CourseDetailsRoute extends _i42.PageRouteInfo<CourseDetailsRouteArgs> {
  CourseDetailsRoute({
    _i43.Key? key,
    _i44.LmsCourseModel? course,
    String? courseId,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         CourseDetailsRoute.name,
         args: CourseDetailsRouteArgs(
           key: key,
           course: course,
           courseId: courseId,
         ),
         initialChildren: children,
       );

  static const String name = 'CourseDetailsRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CourseDetailsRouteArgs>(
        orElse: () => const CourseDetailsRouteArgs(),
      );
      return _i3.CourseDetailsPage(
        key: args.key,
        course: args.course,
        courseId: args.courseId,
      );
    },
  );
}

class CourseDetailsRouteArgs {
  const CourseDetailsRouteArgs({this.key, this.course, this.courseId});

  final _i43.Key? key;

  final _i44.LmsCourseModel? course;

  final String? courseId;

  @override
  String toString() {
    return 'CourseDetailsRouteArgs{key: $key, course: $course, courseId: $courseId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CourseDetailsRouteArgs) return false;
    return key == other.key &&
        course == other.course &&
        courseId == other.courseId;
  }

  @override
  int get hashCode => key.hashCode ^ course.hashCode ^ courseId.hashCode;
}

/// generated route for
/// [_i4.CreateCampaignPage]
class CreateCampaignRoute extends _i42.PageRouteInfo<void> {
  const CreateCampaignRoute({List<_i42.PageRouteInfo>? children})
    : super(CreateCampaignRoute.name, initialChildren: children);

  static const String name = 'CreateCampaignRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i4.CreateCampaignPage();
    },
  );
}

/// generated route for
/// [_i5.CreateCoursePage]
class CreateCourseRoute extends _i42.PageRouteInfo<CreateCourseRouteArgs> {
  CreateCourseRoute({
    _i43.Key? key,
    _i44.LmsCourseModel? course,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         CreateCourseRoute.name,
         args: CreateCourseRouteArgs(key: key, course: course),
         initialChildren: children,
       );

  static const String name = 'CreateCourseRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateCourseRouteArgs>(
        orElse: () => const CreateCourseRouteArgs(),
      );
      return _i5.CreateCoursePage(key: args.key, course: args.course);
    },
  );
}

class CreateCourseRouteArgs {
  const CreateCourseRouteArgs({this.key, this.course});

  final _i43.Key? key;

  final _i44.LmsCourseModel? course;

  @override
  String toString() {
    return 'CreateCourseRouteArgs{key: $key, course: $course}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateCourseRouteArgs) return false;
    return key == other.key && course == other.course;
  }

  @override
  int get hashCode => key.hashCode ^ course.hashCode;
}

/// generated route for
/// [_i6.CreateGroupPage]
class CreateGroupRoute extends _i42.PageRouteInfo<CreateGroupRouteArgs> {
  CreateGroupRoute({
    required List<_i45.User> selectedUsers,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         CreateGroupRoute.name,
         args: CreateGroupRouteArgs(selectedUsers: selectedUsers, key: key),
         initialChildren: children,
       );

  static const String name = 'CreateGroupRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreateGroupRouteArgs>();
      return _i6.CreateGroupPage(
        selectedUsers: args.selectedUsers,
        key: args.key,
      );
    },
  );
}

class CreateGroupRouteArgs {
  const CreateGroupRouteArgs({required this.selectedUsers, this.key});

  final List<_i45.User> selectedUsers;

  final _i43.Key? key;

  @override
  String toString() {
    return 'CreateGroupRouteArgs{selectedUsers: $selectedUsers, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreateGroupRouteArgs) return false;
    return const _i46.ListEquality<_i45.User>().equals(
          selectedUsers,
          other.selectedUsers,
        ) &&
        key == other.key;
  }

  @override
  int get hashCode =>
      const _i46.ListEquality<_i45.User>().hash(selectedUsers) ^ key.hashCode;
}

/// generated route for
/// [_i7.CreatePostPage]
class CreatePostRoute extends _i42.PageRouteInfo<CreatePostRouteArgs> {
  CreatePostRoute({
    _i43.Key? key,
    _i47.PostModel? post,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         CreatePostRoute.name,
         args: CreatePostRouteArgs(key: key, post: post),
         initialChildren: children,
       );

  static const String name = 'CreatePostRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CreatePostRouteArgs>(
        orElse: () => const CreatePostRouteArgs(),
      );
      return _i7.CreatePostPage(key: args.key, post: args.post);
    },
  );
}

class CreatePostRouteArgs {
  const CreatePostRouteArgs({this.key, this.post});

  final _i43.Key? key;

  final _i47.PostModel? post;

  @override
  String toString() {
    return 'CreatePostRouteArgs{key: $key, post: $post}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! CreatePostRouteArgs) return false;
    return key == other.key && post == other.post;
  }

  @override
  int get hashCode => key.hashCode ^ post.hashCode;
}

/// generated route for
/// [_i8.CreateProjectPage]
class CreateProjectRoute extends _i42.PageRouteInfo<void> {
  const CreateProjectRoute({List<_i42.PageRouteInfo>? children})
    : super(CreateProjectRoute.name, initialChildren: children);

  static const String name = 'CreateProjectRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i8.CreateProjectPage();
    },
  );
}

/// generated route for
/// [_i9.CreateServicePage]
class CreateServiceRoute extends _i42.PageRouteInfo<void> {
  const CreateServiceRoute({List<_i42.PageRouteInfo>? children})
    : super(CreateServiceRoute.name, initialChildren: children);

  static const String name = 'CreateServiceRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i9.CreateServicePage();
    },
  );
}

/// generated route for
/// [_i10.EditCampaignPage]
class EditCampaignRoute extends _i42.PageRouteInfo<EditCampaignRouteArgs> {
  EditCampaignRoute({
    _i43.Key? key,
    _i48.FundingModel? funding,
    String? fundingId,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         EditCampaignRoute.name,
         args: EditCampaignRouteArgs(
           key: key,
           funding: funding,
           fundingId: fundingId,
         ),
         initialChildren: children,
       );

  static const String name = 'EditCampaignRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditCampaignRouteArgs>(
        orElse: () => const EditCampaignRouteArgs(),
      );
      return _i10.EditCampaignPage(
        key: args.key,
        funding: args.funding,
        fundingId: args.fundingId,
      );
    },
  );
}

class EditCampaignRouteArgs {
  const EditCampaignRouteArgs({this.key, this.funding, this.fundingId});

  final _i43.Key? key;

  final _i48.FundingModel? funding;

  final String? fundingId;

  @override
  String toString() {
    return 'EditCampaignRouteArgs{key: $key, funding: $funding, fundingId: $fundingId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditCampaignRouteArgs) return false;
    return key == other.key &&
        funding == other.funding &&
        fundingId == other.fundingId;
  }

  @override
  int get hashCode => key.hashCode ^ funding.hashCode ^ fundingId.hashCode;
}

/// generated route for
/// [_i11.EditProfilePage]
class EditProfileRoute extends _i42.PageRouteInfo<EditProfileRouteArgs> {
  EditProfileRoute({
    required _i49.ProfileModel profileModel,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         EditProfileRoute.name,
         args: EditProfileRouteArgs(profileModel: profileModel, key: key),
         initialChildren: children,
       );

  static const String name = 'EditProfileRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditProfileRouteArgs>();
      return _i11.EditProfilePage(
        profileModel: args.profileModel,
        key: args.key,
      );
    },
  );
}

class EditProfileRouteArgs {
  const EditProfileRouteArgs({required this.profileModel, this.key});

  final _i49.ProfileModel profileModel;

  final _i43.Key? key;

  @override
  String toString() {
    return 'EditProfileRouteArgs{profileModel: $profileModel, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditProfileRouteArgs) return false;
    return profileModel == other.profileModel && key == other.key;
  }

  @override
  int get hashCode => profileModel.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i12.EditProjectPage]
class EditProjectRoute extends _i42.PageRouteInfo<EditProjectRouteArgs> {
  EditProjectRoute({
    _i43.Key? key,
    _i48.FundingModel? funding,
    String? fundingId,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         EditProjectRoute.name,
         args: EditProjectRouteArgs(
           key: key,
           funding: funding,
           fundingId: fundingId,
         ),
         initialChildren: children,
       );

  static const String name = 'EditProjectRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EditProjectRouteArgs>(
        orElse: () => const EditProjectRouteArgs(),
      );
      return _i12.EditProjectPage(
        key: args.key,
        funding: args.funding,
        fundingId: args.fundingId,
      );
    },
  );
}

class EditProjectRouteArgs {
  const EditProjectRouteArgs({this.key, this.funding, this.fundingId});

  final _i43.Key? key;

  final _i48.FundingModel? funding;

  final String? fundingId;

  @override
  String toString() {
    return 'EditProjectRouteArgs{key: $key, funding: $funding, fundingId: $fundingId}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EditProjectRouteArgs) return false;
    return key == other.key &&
        funding == other.funding &&
        fundingId == other.fundingId;
  }

  @override
  int get hashCode => key.hashCode ^ funding.hashCode ^ fundingId.hashCode;
}

/// generated route for
/// [_i13.FollowUnFollowPage]
class FollowUnFollowRoute extends _i42.PageRouteInfo<FollowUnFollowRouteArgs> {
  FollowUnFollowRoute({
    required int count,
    required bool isFollowing,
    required String userId,
    required _i50.ProfileBloc profileBloc,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         FollowUnFollowRoute.name,
         args: FollowUnFollowRouteArgs(
           count: count,
           isFollowing: isFollowing,
           userId: userId,
           profileBloc: profileBloc,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'FollowUnFollowRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FollowUnFollowRouteArgs>();
      return _i13.FollowUnFollowPage(
        count: args.count,
        isFollowing: args.isFollowing,
        userId: args.userId,
        profileBloc: args.profileBloc,
        key: args.key,
      );
    },
  );
}

class FollowUnFollowRouteArgs {
  const FollowUnFollowRouteArgs({
    required this.count,
    required this.isFollowing,
    required this.userId,
    required this.profileBloc,
    this.key,
  });

  final int count;

  final bool isFollowing;

  final String userId;

  final _i50.ProfileBloc profileBloc;

  final _i43.Key? key;

  @override
  String toString() {
    return 'FollowUnFollowRouteArgs{count: $count, isFollowing: $isFollowing, userId: $userId, profileBloc: $profileBloc, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FollowUnFollowRouteArgs) return false;
    return count == other.count &&
        isFollowing == other.isFollowing &&
        userId == other.userId &&
        profileBloc == other.profileBloc &&
        key == other.key;
  }

  @override
  int get hashCode =>
      count.hashCode ^
      isFollowing.hashCode ^
      userId.hashCode ^
      profileBloc.hashCode ^
      key.hashCode;
}

/// generated route for
/// [_i14.ForgetPasswordPage]
class ForgetPasswordRoute extends _i42.PageRouteInfo<void> {
  const ForgetPasswordRoute({List<_i42.PageRouteInfo>? children})
    : super(ForgetPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgetPasswordRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i14.ForgetPasswordPage();
    },
  );
}

/// generated route for
/// [_i15.FundingDetailPage]
class FundingDetailRoute extends _i42.PageRouteInfo<FundingDetailRouteArgs> {
  FundingDetailRoute({
    _i43.Key? key,
    String? id,
    _i48.FundingModel? funding,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         FundingDetailRoute.name,
         args: FundingDetailRouteArgs(key: key, id: id, funding: funding),
         initialChildren: children,
       );

  static const String name = 'FundingDetailRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FundingDetailRouteArgs>(
        orElse: () => const FundingDetailRouteArgs(),
      );
      return _i15.FundingDetailPage(
        key: args.key,
        id: args.id,
        funding: args.funding,
      );
    },
  );
}

class FundingDetailRouteArgs {
  const FundingDetailRouteArgs({this.key, this.id, this.funding});

  final _i43.Key? key;

  final String? id;

  final _i48.FundingModel? funding;

  @override
  String toString() {
    return 'FundingDetailRouteArgs{key: $key, id: $id, funding: $funding}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! FundingDetailRouteArgs) return false;
    return key == other.key && id == other.id && funding == other.funding;
  }

  @override
  int get hashCode => key.hashCode ^ id.hashCode ^ funding.hashCode;
}

/// generated route for
/// [_i16.FundingPage]
class FundingRoute extends _i42.PageRouteInfo<void> {
  const FundingRoute({List<_i42.PageRouteInfo>? children})
    : super(FundingRoute.name, initialChildren: children);

  static const String name = 'FundingRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i16.FundingPage();
    },
  );
}

/// generated route for
/// [_i17.GroupChatSettingsPage]
class GroupChatSettingsRoute
    extends _i42.PageRouteInfo<GroupChatSettingsRouteArgs> {
  GroupChatSettingsRoute({
    required _i45.Channel channel,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         GroupChatSettingsRoute.name,
         args: GroupChatSettingsRouteArgs(channel: channel, key: key),
         initialChildren: children,
       );

  static const String name = 'GroupChatSettingsRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GroupChatSettingsRouteArgs>();
      return _i17.GroupChatSettingsPage(channel: args.channel, key: args.key);
    },
  );
}

class GroupChatSettingsRouteArgs {
  const GroupChatSettingsRouteArgs({required this.channel, this.key});

  final _i45.Channel channel;

  final _i43.Key? key;

  @override
  String toString() {
    return 'GroupChatSettingsRouteArgs{channel: $channel, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GroupChatSettingsRouteArgs) return false;
    return channel == other.channel && key == other.key;
  }

  @override
  int get hashCode => channel.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i18.HomePage]
class HomeRoute extends _i42.PageRouteInfo<HomeRouteArgs> {
  HomeRoute({
    String? sessionId,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         HomeRoute.name,
         args: HomeRouteArgs(sessionId: sessionId, key: key),
         rawPathParams: {'sessionId': sessionId},
         initialChildren: children,
       );

  static const String name = 'HomeRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<HomeRouteArgs>(
        orElse: () =>
            HomeRouteArgs(sessionId: pathParams.optString('sessionId')),
      );
      return _i18.HomePage(sessionId: args.sessionId, key: args.key);
    },
  );
}

class HomeRouteArgs {
  const HomeRouteArgs({this.sessionId, this.key});

  final String? sessionId;

  final _i43.Key? key;

  @override
  String toString() {
    return 'HomeRouteArgs{sessionId: $sessionId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! HomeRouteArgs) return false;
    return sessionId == other.sessionId && key == other.key;
  }

  @override
  int get hashCode => sessionId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i19.InputCodePage]
class InputCodeRoute extends _i42.PageRouteInfo<InputCodeRouteArgs> {
  InputCodeRoute({
    required String email,
    bool isPasswordRecovery = false,
    _i51.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         InputCodeRoute.name,
         args: InputCodeRouteArgs(
           email: email,
           isPasswordRecovery: isPasswordRecovery,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'InputCodeRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<InputCodeRouteArgs>();
      return _i19.InputCodePage(
        email: args.email,
        isPasswordRecovery: args.isPasswordRecovery,
        key: args.key,
      );
    },
  );
}

class InputCodeRouteArgs {
  const InputCodeRouteArgs({
    required this.email,
    this.isPasswordRecovery = false,
    this.key,
  });

  final String email;

  final bool isPasswordRecovery;

  final _i51.Key? key;

  @override
  String toString() {
    return 'InputCodeRouteArgs{email: $email, isPasswordRecovery: $isPasswordRecovery, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! InputCodeRouteArgs) return false;
    return email == other.email &&
        isPasswordRecovery == other.isPasswordRecovery &&
        key == other.key;
  }

  @override
  int get hashCode =>
      email.hashCode ^ isPasswordRecovery.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i20.LearnPage]
class LearnRoute extends _i42.PageRouteInfo<void> {
  const LearnRoute({List<_i42.PageRouteInfo>? children})
    : super(LearnRoute.name, initialChildren: children);

  static const String name = 'LearnRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i20.LearnPage();
    },
  );
}

/// generated route for
/// [_i21.LoginPage]
class LoginRoute extends _i42.PageRouteInfo<void> {
  const LoginRoute({List<_i42.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i21.LoginPage();
    },
  );
}

/// generated route for
/// [_i22.ManageGroupMembersPage]
class ManageGroupMembersRoute
    extends _i42.PageRouteInfo<ManageGroupMembersRouteArgs> {
  ManageGroupMembersRoute({
    required _i45.Channel channel,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         ManageGroupMembersRoute.name,
         args: ManageGroupMembersRouteArgs(channel: channel, key: key),
         initialChildren: children,
       );

  static const String name = 'ManageGroupMembersRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ManageGroupMembersRouteArgs>();
      return _i22.ManageGroupMembersPage(channel: args.channel, key: args.key);
    },
  );
}

class ManageGroupMembersRouteArgs {
  const ManageGroupMembersRouteArgs({required this.channel, this.key});

  final _i45.Channel channel;

  final _i43.Key? key;

  @override
  String toString() {
    return 'ManageGroupMembersRouteArgs{channel: $channel, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ManageGroupMembersRouteArgs) return false;
    return channel == other.channel && key == other.key;
  }

  @override
  int get hashCode => channel.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i23.MenuPage]
class MenuRoute extends _i42.PageRouteInfo<void> {
  const MenuRoute({List<_i42.PageRouteInfo>? children})
    : super(MenuRoute.name, initialChildren: children);

  static const String name = 'MenuRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i23.MenuPage();
    },
  );
}

/// generated route for
/// [_i24.MessagePage]
class MessageRoute extends _i42.PageRouteInfo<MessageRouteArgs> {
  MessageRoute({
    _i43.Key? key,
    _i45.Channel? channel,
    String? groupId,
    String? userId,
    required String userName,
    required String imageUrl,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         MessageRoute.name,
         args: MessageRouteArgs(
           key: key,
           channel: channel,
           groupId: groupId,
           userId: userId,
           userName: userName,
           imageUrl: imageUrl,
         ),
         initialChildren: children,
       );

  static const String name = 'MessageRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<MessageRouteArgs>();
      return _i24.MessagePage(
        key: args.key,
        channel: args.channel,
        groupId: args.groupId,
        userId: args.userId,
        userName: args.userName,
        imageUrl: args.imageUrl,
      );
    },
  );
}

class MessageRouteArgs {
  const MessageRouteArgs({
    this.key,
    this.channel,
    this.groupId,
    this.userId,
    required this.userName,
    required this.imageUrl,
  });

  final _i43.Key? key;

  final _i45.Channel? channel;

  final String? groupId;

  final String? userId;

  final String userName;

  final String imageUrl;

  @override
  String toString() {
    return 'MessageRouteArgs{key: $key, channel: $channel, groupId: $groupId, userId: $userId, userName: $userName, imageUrl: $imageUrl}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! MessageRouteArgs) return false;
    return key == other.key &&
        channel == other.channel &&
        groupId == other.groupId &&
        userId == other.userId &&
        userName == other.userName &&
        imageUrl == other.imageUrl;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      channel.hashCode ^
      groupId.hashCode ^
      userId.hashCode ^
      userName.hashCode ^
      imageUrl.hashCode;
}

/// generated route for
/// [_i25.NewPasswordPage]
class NewPasswordRoute extends _i42.PageRouteInfo<void> {
  const NewPasswordRoute({List<_i42.PageRouteInfo>? children})
    : super(NewPasswordRoute.name, initialChildren: children);

  static const String name = 'NewPasswordRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i25.NewPasswordPage();
    },
  );
}

/// generated route for
/// [_i26.NotificationPage]
class NotificationRoute extends _i42.PageRouteInfo<void> {
  const NotificationRoute({List<_i42.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i26.NotificationPage();
    },
  );
}

/// generated route for
/// [_i27.OnboardingPage]
class OnboardingRoute extends _i42.PageRouteInfo<void> {
  const OnboardingRoute({List<_i42.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i27.OnboardingPage();
    },
  );
}

/// generated route for
/// [_i28.PostDetailsPage]
class PostDetailsRoute extends _i42.PageRouteInfo<PostDetailsRouteArgs> {
  PostDetailsRoute({
    _i43.Key? key,
    _i47.PostModel? post,
    required String postId,
    _i52.PostBloc? postBloc,
    _i53.PostCommentBloc? postCommentBloc,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         PostDetailsRoute.name,
         args: PostDetailsRouteArgs(
           key: key,
           post: post,
           postId: postId,
           postBloc: postBloc,
           postCommentBloc: postCommentBloc,
         ),
         initialChildren: children,
       );

  static const String name = 'PostDetailsRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PostDetailsRouteArgs>();
      return _i28.PostDetailsPage(
        key: args.key,
        post: args.post,
        postId: args.postId,
        postBloc: args.postBloc,
        postCommentBloc: args.postCommentBloc,
      );
    },
  );
}

class PostDetailsRouteArgs {
  const PostDetailsRouteArgs({
    this.key,
    this.post,
    required this.postId,
    this.postBloc,
    this.postCommentBloc,
  });

  final _i43.Key? key;

  final _i47.PostModel? post;

  final String postId;

  final _i52.PostBloc? postBloc;

  final _i53.PostCommentBloc? postCommentBloc;

  @override
  String toString() {
    return 'PostDetailsRouteArgs{key: $key, post: $post, postId: $postId, postBloc: $postBloc, postCommentBloc: $postCommentBloc}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PostDetailsRouteArgs) return false;
    return key == other.key &&
        post == other.post &&
        postId == other.postId &&
        postBloc == other.postBloc &&
        postCommentBloc == other.postCommentBloc;
  }

  @override
  int get hashCode =>
      key.hashCode ^
      post.hashCode ^
      postId.hashCode ^
      postBloc.hashCode ^
      postCommentBloc.hashCode;
}

/// generated route for
/// [_i29.PostPage]
class PostRoute extends _i42.PageRouteInfo<void> {
  const PostRoute({List<_i42.PageRouteInfo>? children})
    : super(PostRoute.name, initialChildren: children);

  static const String name = 'PostRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i29.PostPage();
    },
  );
}

/// generated route for
/// [_i30.ProfilePage]
class ProfileRoute extends _i42.PageRouteInfo<ProfileRouteArgs> {
  ProfileRoute({
    required String userNameOrUserId,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         ProfileRoute.name,
         args: ProfileRouteArgs(userNameOrUserId: userNameOrUserId, key: key),
         initialChildren: children,
       );

  static const String name = 'ProfileRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProfileRouteArgs>();
      return _i30.ProfilePage(
        userNameOrUserId: args.userNameOrUserId,
        key: args.key,
      );
    },
  );
}

class ProfileRouteArgs {
  const ProfileRouteArgs({required this.userNameOrUserId, this.key});

  final String userNameOrUserId;

  final _i43.Key? key;

  @override
  String toString() {
    return 'ProfileRouteArgs{userNameOrUserId: $userNameOrUserId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProfileRouteArgs) return false;
    return userNameOrUserId == other.userNameOrUserId && key == other.key;
  }

  @override
  int get hashCode => userNameOrUserId.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i31.ProfilePicturePage]
class ProfilePictureRoute extends _i42.PageRouteInfo<void> {
  const ProfilePictureRoute({List<_i42.PageRouteInfo>? children})
    : super(ProfilePictureRoute.name, initialChildren: children);

  static const String name = 'ProfilePictureRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i31.ProfilePicturePage();
    },
  );
}

/// generated route for
/// [_i32.SearchPage]
class SearchRoute extends _i42.PageRouteInfo<SearchRouteArgs> {
  SearchRoute({
    required String query,
    required int initialTab,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         SearchRoute.name,
         args: SearchRouteArgs(query: query, initialTab: initialTab, key: key),
         initialChildren: children,
       );

  static const String name = 'SearchRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SearchRouteArgs>();
      return _i32.SearchPage(
        query: args.query,
        initialTab: args.initialTab,
        key: args.key,
      );
    },
  );
}

class SearchRouteArgs {
  const SearchRouteArgs({
    required this.query,
    required this.initialTab,
    this.key,
  });

  final String query;

  final int initialTab;

  final _i43.Key? key;

  @override
  String toString() {
    return 'SearchRouteArgs{query: $query, initialTab: $initialTab, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SearchRouteArgs) return false;
    return query == other.query &&
        initialTab == other.initialTab &&
        key == other.key;
  }

  @override
  int get hashCode => query.hashCode ^ initialTab.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i33.SelectGroupMembersPage]
class SelectGroupMembersRoute
    extends _i42.PageRouteInfo<SelectGroupMembersRouteArgs> {
  SelectGroupMembersRoute({
    _i43.Key? key,
    _i45.Channel? channel,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         SelectGroupMembersRoute.name,
         args: SelectGroupMembersRouteArgs(key: key, channel: channel),
         initialChildren: children,
       );

  static const String name = 'SelectGroupMembersRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SelectGroupMembersRouteArgs>(
        orElse: () => const SelectGroupMembersRouteArgs(),
      );
      return _i33.SelectGroupMembersPage(key: args.key, channel: args.channel);
    },
  );
}

class SelectGroupMembersRouteArgs {
  const SelectGroupMembersRouteArgs({this.key, this.channel});

  final _i43.Key? key;

  final _i45.Channel? channel;

  @override
  String toString() {
    return 'SelectGroupMembersRouteArgs{key: $key, channel: $channel}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SelectGroupMembersRouteArgs) return false;
    return key == other.key && channel == other.channel;
  }

  @override
  int get hashCode => key.hashCode ^ channel.hashCode;
}

/// generated route for
/// [_i34.ServiceDetailPage]
class ServiceDetailRoute extends _i42.PageRouteInfo<ServiceDetailRouteArgs> {
  ServiceDetailRoute({
    String? serviceId,
    _i54.ServiceModel? service,
    _i43.Key? key,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         ServiceDetailRoute.name,
         args: ServiceDetailRouteArgs(
           serviceId: serviceId,
           service: service,
           key: key,
         ),
         initialChildren: children,
       );

  static const String name = 'ServiceDetailRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ServiceDetailRouteArgs>(
        orElse: () => const ServiceDetailRouteArgs(),
      );
      return _i34.ServiceDetailPage(
        serviceId: args.serviceId,
        service: args.service,
        key: args.key,
      );
    },
  );
}

class ServiceDetailRouteArgs {
  const ServiceDetailRouteArgs({this.serviceId, this.service, this.key});

  final String? serviceId;

  final _i54.ServiceModel? service;

  final _i43.Key? key;

  @override
  String toString() {
    return 'ServiceDetailRouteArgs{serviceId: $serviceId, service: $service, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ServiceDetailRouteArgs) return false;
    return serviceId == other.serviceId &&
        service == other.service &&
        key == other.key;
  }

  @override
  int get hashCode => serviceId.hashCode ^ service.hashCode ^ key.hashCode;
}

/// generated route for
/// [_i35.ServicePage]
class ServiceRoute extends _i42.PageRouteInfo<void> {
  const ServiceRoute({List<_i42.PageRouteInfo>? children})
    : super(ServiceRoute.name, initialChildren: children);

  static const String name = 'ServiceRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i35.ServicePage();
    },
  );
}

/// generated route for
/// [_i36.SignupInitPage]
class SignupInitRoute extends _i42.PageRouteInfo<void> {
  const SignupInitRoute({List<_i42.PageRouteInfo>? children})
    : super(SignupInitRoute.name, initialChildren: children);

  static const String name = 'SignupInitRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i36.SignupInitPage();
    },
  );
}

/// generated route for
/// [_i37.SignupPage]
class SignupRoute extends _i42.PageRouteInfo<void> {
  const SignupRoute({List<_i42.PageRouteInfo>? children})
    : super(SignupRoute.name, initialChildren: children);

  static const String name = 'SignupRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i37.SignupPage();
    },
  );
}

/// generated route for
/// [_i38.SplashPage]
class SplashRoute extends _i42.PageRouteInfo<void> {
  const SplashRoute({List<_i42.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i38.SplashPage();
    },
  );
}

/// generated route for
/// [_i39.SuccessPage]
class SuccessRoute extends _i42.PageRouteInfo<void> {
  const SuccessRoute({List<_i42.PageRouteInfo>? children})
    : super(SuccessRoute.name, initialChildren: children);

  static const String name = 'SuccessRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i39.SuccessPage();
    },
  );
}

/// generated route for
/// [_i40.UserDetailPage]
class UserDetailRoute extends _i42.PageRouteInfo<UserDetailRouteArgs> {
  UserDetailRoute({
    _i43.Key? key,
    String? fullName,
    String? email,
    List<_i42.PageRouteInfo>? children,
  }) : super(
         UserDetailRoute.name,
         args: UserDetailRouteArgs(key: key, fullName: fullName, email: email),
         initialChildren: children,
       );

  static const String name = 'UserDetailRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UserDetailRouteArgs>(
        orElse: () => const UserDetailRouteArgs(),
      );
      return _i40.UserDetailPage(
        key: args.key,
        fullName: args.fullName,
        email: args.email,
      );
    },
  );
}

class UserDetailRouteArgs {
  const UserDetailRouteArgs({this.key, this.fullName, this.email});

  final _i43.Key? key;

  final String? fullName;

  final String? email;

  @override
  String toString() {
    return 'UserDetailRouteArgs{key: $key, fullName: $fullName, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! UserDetailRouteArgs) return false;
    return key == other.key &&
        fullName == other.fullName &&
        email == other.email;
  }

  @override
  int get hashCode => key.hashCode ^ fullName.hashCode ^ email.hashCode;
}

/// generated route for
/// [_i41.WalletPage]
class WalletRoute extends _i42.PageRouteInfo<void> {
  const WalletRoute({List<_i42.PageRouteInfo>? children})
    : super(WalletRoute.name, initialChildren: children);

  static const String name = 'WalletRoute';

  static _i42.PageInfo page = _i42.PageInfo(
    name,
    builder: (data) {
      return const _i41.WalletPage();
    },
  );
}

import 'package:auto_route/auto_route.dart';
import 'package:naija_impact/core/router/router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.adaptive();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, path: '/', initial: true),
    AutoRoute(page: CreateServiceRoute.page, path: '/create-service'),
    AutoRoute(page: ServiceDetailRoute.page, path: '/service-detail'),

    // Auth pages
    AutoRoute(page: OnboardingRoute.page, path: '/onboarding'),
    AutoRoute(page: SignupInitRoute.page, path: '/signup-init'),
    AutoRoute(page: SignupRoute.page, path: '/signup'),
    AutoRoute(page: LoginRoute.page, path: '/login'),
    AutoRoute(page: ForgetPasswordRoute.page, path: '/forget-password'),
    AutoRoute(page: NewPasswordRoute.page, path: '/new-password'),
    AutoRoute(page: InputCodeRoute.page, path: '/input-code'),
    AutoRoute(page: ProfilePictureRoute.page, path: '/profile-picture'),
    AutoRoute(page: UserDetailRoute.page, path: '/user-details'),
    AutoRoute(page: SuccessRoute.page, path: '/success'),
    AutoRoute(page: SearchRoute.page, path: '/search'),
    AutoRoute(page: PostDetailsRoute.page, path: '/post-details'),

    AutoRoute(page: WalletRoute.page, path: '/wallet'),
    //.............................................
    AutoRoute(
      page: HomeRoute.page,
      path: '/home/:sessionId',
      children: [
        AutoRoute(page: PostRoute.page, path: 'post'),
        AutoRoute(page: LearnRoute.page, path: 'learn'),
        AutoRoute(page: FundingRoute.page, path: 'funding'),
        AutoRoute(page: ServiceRoute.page, path: 'service'),
        AutoRoute(page: ChatsRoute.page, path: 'chats'),
      ],
    ),
    AutoRoute(page: ProfileRoute.page, path: '/profile'),
    AutoRoute(page: MenuRoute.page, path: '/menu'),
    AutoRoute(page: CreatePostRoute.page, path: '/create-post'),
    AutoRoute(page: FollowUnFollowRoute.page, path: '/follow-unfollow'),
    AutoRoute(page: CreateCourseRoute.page, path: '/create-course'),
    AutoRoute(page: CourseDetailsRoute.page, path: '/course-details'),
    AutoRoute(page: CourseContentRoute.page, path: '/course-content'),
    AutoRoute(page: CreateProjectRoute.page, path: '/create-project'),
    AutoRoute(page: CreateCampaignRoute.page, path: '/create-campaign'),
    AutoRoute(page: FundingDetailRoute.page, path: '/funding-detail'),
    AutoRoute(page: NotificationRoute.page, path: '/notification'),
    AutoRoute(page: EditProfileRoute.page, path: '/edit_profile'),
    AutoRoute(page: EditProjectRoute.page, path: '/edit_project'),
    AutoRoute(page: EditCampaignRoute.page, path: '/edit_campaign'),

    // Chat pages
    AutoRoute(page: MessageRoute.page, path: '/message'),
    AutoRoute(
      page: SelectGroupMembersRoute.page,
      path: '/select-group-members',
    ),
    AutoRoute(page: CreateGroupRoute.page, path: '/create-group'),
    AutoRoute(page: GroupChatSettingsRoute.page, path: '/group-chat-settings'),
    AutoRoute(
      page: ManageGroupMembersRoute.page,
      path: '/manage-group-members',
    ),
  ];
}

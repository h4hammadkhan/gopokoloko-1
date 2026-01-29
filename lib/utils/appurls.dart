class AppUrl {
  static const String baseurl =
      // "https://41fpf1pp-8071.inc1.devtunnels.ms/api";
      // "https://gopokolokooo.thesuitchstaging2.com:8071/api";
      "https://api.gopokoloko.com/api";
  static const String socketurl =
      // "https://gopokolokooo.thesuitchstaging2.com:8071/gopoccoloko";
      "https://api.gopokoloko.com/gopoccoloko";
  static const String imageUrl =
      // "https://gopokolokooo.thesuitchstaging2.com:8071/";
      "https://api.gopokoloko.com/";

  //AUTH
  static const String register = "$baseurl/users/sign-up";
  static const String checkuser = "$baseurl/users/verify-email";
  static const String login = "$baseurl/auth/login";
  static const String otp = "$baseurl/auth/approve-otp";
  static const String cp = "$baseurl/auth/profile-details";
  static const String forgotPassword = "$baseurl/users/send-otp";
  static const String changePassword = "$baseurl/users/change-password";
  static const String autLogin = "$baseurl/auth/verifytoken";
  static const String logoutUrl = "$baseurl/auth/logout";
  static const String editProfile = "$baseurl/users/edit-user";
  static const String socialLogin = "$baseurl/users/social-login";

  //vendor
  static const String createEvent = "$baseurl/events/create-event";
  static const String editEvent = "$baseurl/events/edit-event";
  static const String getVendorEvent = "$baseurl/events/get-user-events";
  static const String getCreateCategory =
      "$baseurl/event-category/get-all-event-categories?perPage=20&page=1";
  static const String getVendorUpcomingEvent =
      "$baseurl/events/get-upcoming-events";
  static const String getVendorCategoriesEvent =
      "$baseurl/events/get-events-by-category";
  static const String getVendorProfile = "$baseurl/users/get-user-profile";
  static const String getTicketVendor =
      "$baseurl/tickets/get-events-by-ticket-for-vendor";
  static const String vendorticketdetailed =
      "$baseurl/tickets/get-user-tickets-by-event-id";
  static const String participantticketdetailed =
      "$baseurl/tickets/get-event-participant-tickets";

  static const String getEventsCategoriesByName =
      "$baseurl/event-category/get-event-category-by-name";
  //ServiceProvider
  static const String createService = "$baseurl/services/create-service";
  static const String editService = "$baseurl/services/update-service";
  static const String getServiceOwnUrl = "$baseurl/services/get-user-services";
  static const String getAllServiceUrl =
      "$baseurl/services/get-home-screen-servies";
  static const String getServiceProfile = "$baseurl/users/get-user-profile";
  static const String searchForServices = "$baseurl/users/search";
  static const String notificationToggle = "$baseurl/users/notification-toggle";

  //UserFlow

  static const String getVendorCategoriesEventOfUser =
      "$baseurl/events/get-events-by-category";
  static const String getUpcomingEventUser =
      "$baseurl/events/get-upcoming-events";
  static const String getUserOthersEvents = "$baseurl/events/get-other-event";
  static const String getUserProfile = "$baseurl/users/get-user-profile";
  static const String getMemoriesList =
      "$baseurl/memories/get-user-memories?perPage=15&page=1";
  static const String deleteMemoriesList =
      "$baseurl/memories/remove-user-memory";
  static const String createMemory = "$baseurl/memories/create-memory";
  static const String purchaseTicket = "$baseurl/tickets/create-booking";
  static const String holdTicket = "$baseurl/tickets/create-ticket-booking";
  static const String getPurchaseTicket = "$baseurl/tickets/get-bought-events";
  static const String getPurchaseTicketById =
      "$baseurl/tickets/get-ticket-by-id";
  static const String createFavouriteEvent =
      "$baseurl/favorites/create-favourite-event";
  static const String removeFavouriteEvent =
      "$baseurl/favorites/remove-favourite-event";
  static const String getfvouriteEvent =
      "$baseurl/favorites/get-all-favourite-events?page=1&perPage=12";
  static const String searchForuser = "$baseurl/users/search";
  static const String searchFilterUser = "$baseurl/events/get-events-by-filter";
  static const String deleteaccountuservendor = "$baseurl/users/delete-account";
  static const String getEventById = "$baseurl/events/get-event-by-id";

  //chatModule for both user and vendor
  static const String getChatList = "$baseurl/chat/get-inbox-list";
  static const String getMessegeList = "$baseurl/chat/user-desired-chats";
  static const String sendMessege = "$baseurl/chat/send-message";
  static const String blockuser = "$baseurl/friends/block-user";

  static const String checkAccountStatus =
      "$baseurl/auth/connect-stripe-account";

  //Report
  static const String reportUserOrEvent =
      "$baseurl/report/report-user-or-event";
  static const String getAllRepotedEvent =
      "$baseurl/report/get-all-reported-events";
  static const String getAllRepotedUsers =
      "$baseurl/report/get-all-reported-users";
  static const String getAllRepotedVendors =
      "$baseurl/report/get-all-reported-vendors";
  static const String searchReportVendor =
      "$baseurl/report/search-reported-vendor-or-user";

  //Block
  static const String getAllBlockedVendors =
      "$baseurl/block/get-all-blocked-vendors";
  static const String blockVendor = "$baseurl/block/block-vendor";
  static const String unblockVendor = "$baseurl/block/unblock-vendor";
  static const String searchBlockedVendor =
      "$baseurl/block/search-blocked-vendor";

  // Notification
  static const String getNotification = "$baseurl/notifications/paginated";

  // Help & Support
  static const String createTicket = "$baseurl/help/create-ticket";

  static const String aboutApp = "$baseurl/app-info/about-us";
  static const String termsAndService = "$baseurl/app-info/terms-and-services";
  static const String privacyPolicy = "$baseurl/app-info/privacy-policy";
}

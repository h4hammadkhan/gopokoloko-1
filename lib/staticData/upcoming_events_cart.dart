class UpcomingEventCartModel {
  final String imgae;
  final String dateTime;
  final String event;
  final String location;

  UpcomingEventCartModel(this.imgae, this.dateTime, this.event, this.location);
}

List<UpcomingEventCartModel> upComingList = [
  UpcomingEventCartModel("assets/images/Rectangle 1457-1.png", "5th June, 2023 - 09:30 PM", "Music Event", "Abc, England, 12345"),
  UpcomingEventCartModel("assets/images/Rectangle 1457-2.png", "5th June, 2023 - 09:30 PM", "Music Event", "Abc, England, 12345"),
  UpcomingEventCartModel("assets/images/Rectangle 1457.png", "5th June, 2023 - 09:30 PM", "Music Event", "Abc, England, 12345"),
];

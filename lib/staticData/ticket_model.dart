class TicketDetailedModel {
  final String address, date, title, ticket, sold;

  TicketDetailedModel(this.address, this.date, this.title, this.ticket, this.sold);
}

List<TicketDetailedModel> ticketdetails = [
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "2k", "Sold"),
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "2k", "Sold"),
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "1k", "Sold"),
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "3k", "Sold"),
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "2k", "Sold"),
  TicketDetailedModel("Abc  England ", "5th June, 2023 - 09:30 PM", "Dancing Competition", "2k", "Sold"),
];

class NewTicketModel {
  final String ticketCount;
  final String ticketType;
  final String ticketTitle;
  final String ticketTime;
  final String ticketTimePeriod;
  final String ticketLastColumTime;
  final String ticketAddress;
  final String ticketStreet;

  NewTicketModel({
    required this.ticketCount,
    required this.ticketType,
    required this.ticketTitle,
    required this.ticketTime,
    required this.ticketTimePeriod,
    required this.ticketLastColumTime,
    required this.ticketAddress,
    required this.ticketStreet,
  });
}

List<NewTicketModel> newTicketDetail = [
  NewTicketModel(
    ticketCount: "2k",
    ticketType: "Sold",
    ticketTitle: "Dancing Competition",
    ticketTime: "5th june,2023",
    ticketTimePeriod: "IN THE AFTERNOON",
    ticketLastColumTime: "AT 09:30",
    ticketAddress: "ABC ENGLAND",
    ticketStreet: "234 Street",
  ),
  NewTicketModel(
    ticketCount: "5k",
    ticketType: "Sold",
    ticketTitle: "Cooking Competition",
    ticketTime: "15th July,2033",
    ticketTimePeriod: "IN THE MORNING",
    ticketLastColumTime: "AT 09:30",
    ticketAddress: "ABC LARKANA",
    ticketStreet: "234 Street",
  ),
  NewTicketModel(
    ticketCount: "2k",
    ticketType: "Sold",
    ticketTitle: "Dancing Competition",
    ticketTime: "5th june,2023",
    ticketTimePeriod: "IN THE AFTERNOON",
    ticketLastColumTime: "AT 09:30",
    ticketAddress: "ABC ENGLAND",
    ticketStreet: "234 Street",
  ),
];

class SubscriptionModel {
  final String identifier;
  final String title;
  final String description;
  final dynamic package;
  final String paymentType;
  final String currencyCode;
  final String priceInString;
  final double price;
  final String subscriptionPeriod;
  final IntroductoryPriceModel? introductoryPrice;
  bool isPurchased;

  SubscriptionModel({
    required this.title,
    required this.priceInString,
    required this.currencyCode,
    required this.identifier,
    required this.price,
    required this.description,
    required this.paymentType,
    required this.package,
    required this.introductoryPrice,
    required this.subscriptionPeriod,
    required this.isPurchased,
  });
}

class IntroductoryPriceModel {
  final String priceString;
  final String period;
  final int periodNumberOfUnits;
  final int cycles;

  IntroductoryPriceModel({
    required this.priceString,
    required this.period,
    required this.periodNumberOfUnits,
    required this.cycles,
  });
}

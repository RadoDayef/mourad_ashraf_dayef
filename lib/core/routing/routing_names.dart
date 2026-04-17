enum RoutingNames {
  home("/"),
  about("/about"),
  failure("/failure");

  final String route;

  const RoutingNames(this.route);

  static RoutingNames? fromRoute(String? route) {
    return RoutingNames.values.firstWhere((e) => e.route == route, orElse: () => RoutingNames.failure);
  }
}

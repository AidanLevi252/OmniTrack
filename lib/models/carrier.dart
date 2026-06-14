enum Carrier { usps, fedex, ups }

extension CarrierSlug on Carrier {
  String get slug {
    switch (this) {
      case Carrier.usps:
        return "usps";
      case Carrier.fedex:
        return "fedex";
      case Carrier.ups:
        return "ups";
    }
  }

  String get displayName {
    switch (this) {
      case Carrier.usps:
        return "USPS";
      case Carrier.fedex:
        return "FedEx";
      case Carrier.ups:
        return "UPS";
    }
  }
}

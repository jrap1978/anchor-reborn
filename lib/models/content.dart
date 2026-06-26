enum ContentTier {
  free,
  premium,
}

class ContentAccess {
  final ContentTier requiredTier;
  final bool isPremiumOnly;

  ContentAccess({
    this.requiredTier = ContentTier.free,
  }) : isPremiumOnly = requiredTier == ContentTier.premium;

  bool canAccess(bool isPremium) {
    if (!isPremiumOnly) return true;
    return isPremium;
  }
}

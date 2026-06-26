# Deployment & Store Configuration Guide

## 🚀 Pre-Launch Checklist

### 1. **Build Assets**
- [ ] App Icon (512x512px)
- [ ] 2-5 Screenshots per store
- [ ] Feature graphic (1024x500px for Google Play)
- [ ] App preview video (optional but recommended)

### 2. **Store Accounts Setup**
- [ ] Google Play Developer Account ($25 one-time)
- [ ] Apple Developer Account ($99/year)
- [ ] Privacy Policy & Terms of Service URLs

### 3. **In-App Purchase Configuration**

#### Google Play (Android)
1. Go to Google Play Console
2. Create new app "Anchor Reborn"
3. Navigate to: **Monetization > Products > Subscriptions**
4. Create subscription:
   - **Product ID**: `anchor_reborn_premium_annual`
   - **Name**: Anchor Reborn Premium
   - **Price**: $44.44/year
   - **Billing period**: Annual
   - **Auto-renewal**: Enabled

#### App Store (iOS)
1. Go to App Store Connect
2. Create new app "Anchor Reborn"
3. Navigate to: **In-App Purchases > Subscriptions**
4. Create subscription:
   - **Product ID**: `anchor_reborn_premium_annual`
   - **Name**: Anchor Reborn Premium
   - **Price**: $44.44/year
   - **Subscription Group**: Premium
   - **Auto-renewal**: Enabled

### 4. **Android Setup** (build.gradle)
```gradle
android {
    compileSdk 34
    defaultConfig {
        minSdk 21 // For better compatibility
    }
}

dependencies {
    implementation 'com.android.billingclient:billing:6.0.0'
}
```

### 5. **iOS Setup** (Info.plist)
Add to ios/Runner/Info.plist:
```xml
<key>SKAdNetworkItems</key>
<array>
    <!-- Add your SKAdNetwork IDs here -->
</array>
```

### 6. **Permissions Required**

**Android (AndroidManifest.xml):**
```xml
<uses-permission android:name="com.android.vending.BILLING" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM" />
```

**iOS (Info.plist):**
```xml
<key>NSUserNotificationUsageDescription</key>
<string>Anchor Reborn needs to send you mindfulness reminders</string>
```

## 📱 Build Commands

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle (recommended for Play Store)
```bash
flutter build appbundle --release
```

### iOS App
```bash
flutter build ipa --release
```

## 📝 Store Listing Content

### Title
"Anchor Reborn - Recovery Meditation"

### Short Description (80 chars max)
"Meditation & recovery app for freedom from pornography addiction."

### Full Description
```
Anchor Reborn combines the wisdom of three transformative teachings:

🧘 ECKHART TOLLE - The Power of Now
Master presence and dissolve the pain-body that drives addiction.

✨ JOE DISPENZA - Manifestation & Visualization  
Rewire your consciousness and create the life you're meant to live.

🙏 BUDDHISM - Detachment & Non-Judgment
Release attachments and observe urges with compassion, not shame.

FEATURES:
✓ 50+ guided meditations (free + premium)
✓ Daily feelings check-in tracker
✓ Mood & urge monitoring
✓ Advanced analytics (premium)
✓ Weekly reflection prompts
✓ Exclusive bonus materials
✓ Customizable reminders
✓ No ads, completely private

FREE TIER: Limited meditations, basic tracking
PREMIUM: Full library, advanced features ($44.44/year)

Recovery starts with awareness. Anchor Reborn is your companion.
```

### Keywords
- Meditation app
- Recovery app
- Addiction support
- Mental health
- Mindfulness
- Joe Dispenza
- Eckhart Tolle
- Buddhist meditation

## 🎯 Monetization Strategy

### Free Users
- 3 core meditations (Dispenza, Tolle, Buddhism)
- Basic feelings tracking
- 1 daily reminder
- Read-only education

### Premium Users ($44.44/year)
- 50+ meditations including exclusive sessions
- Advanced analytics
- Multiple daily reminders
- Weekly guided prompts
- E-books & video resources
- Affirmations library
- Early access to new content
- Email support

## 📊 Analytics & Tracking

Add Firebase for:
- Free vs Premium conversion rates
- Feature usage tracking
- Retention metrics
- Crash reporting

## 🔐 Privacy & Legal

### Privacy Policy (required)
- No data collection beyond local device
- In-app purchase info handled by Google/Apple
- GDPR compliant

### Terms of Service
- Auto-renewal details
- Cancellation instructions
- Content disclaimer (not a replacement for professional help)

## 🚀 Launch Timeline

1. **Week 1**: Prepare assets & write store listings
2. **Week 2**: Configure in-app purchases on both stores
3. **Week 3**: Submit to Google Play (5-24 hours review)
4. **Week 4**: Submit to App Store (24-48 hours review)
5. **Week 5**: Both apps live!

## 📞 Support Channels

Consider adding:
- In-app "Help" section
- Email support (support@anchorreborn.com)
- Privacy policy link in app settings
- Recovery resource links (SAMHSA, therapy referrals)

## ⚠️ Important Notes

1. **Test subscriptions** thoroughly before launch
2. **Recovery disclaimer**: "This app is not a replacement for professional help"
3. **Crisis resources**: Link to SAMHSA hotline (1-800-662-4357)
4. **COPPA compliance**: If targeting users under 13, follow COPPA rules
5. **Content rating**: Likely PG or 12+ depending on your market

---

**Next Steps:**
1. Gather assets & screenshots
2. Open developer accounts
3. Configure IAP products
4. Build release APK/IPA
5. Submit for review
6. Monitor for app store feedback

Good luck with your launch! 🚀

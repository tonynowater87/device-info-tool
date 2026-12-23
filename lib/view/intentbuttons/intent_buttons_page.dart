import 'package:device_info_tool/data/intent_order_provider.dart';
import 'package:device_info_tool/l10n/app_localizations.dart';
import 'package:device_info_tool/theme.dart';
import 'package:device_info_tool/view/intentbuttons/action_buttons_view.dart';
import 'package:device_info_tool/view/intentbuttons/intent_action_model.dart';
import 'package:flutter/material.dart';

class IntentButtonsPage extends StatefulWidget {
  const IntentButtonsPage({Key? key}) : super(key: key);

  @override
  State<IntentButtonsPage> createState() => IntentButtonsPageState();
}

class IntentButtonsPageState extends State<IntentButtonsPage> {
  final IntentOrderProvider _orderProvider = IntentOrderProvider();
  List<IntentActionModel> _actions = [];
  bool _isLoading = true;

  @visibleForTesting
  List<IntentActionModel> get actions => List.unmodifiable(_actions);

  // Default actions with expanded developer-useful options
  @visibleForTesting
  List<IntentActionModel> defaultActions(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return [
      IntentActionModel(
          id: 'settings',
          buttonText: l10n.intentSettings, 
          action: 'android.settings.SETTINGS'),
      IntentActionModel(
          id: 'developer_options',
          buttonText: l10n.intentDeveloperOptions,
          action: 'android.settings.APPLICATION_DEVELOPMENT_SETTINGS'),
      IntentActionModel(
          id: 'app_info',
          buttonText: l10n.intentAppInfo,
          action: 'android.settings.APPLICATION_DETAILS_SETTINGS'),
      IntentActionModel(
          id: 'usage_access',
          buttonText: l10n.intentUsageAccess,
          action: 'android.settings.USAGE_ACCESS_SETTINGS'),
      IntentActionModel(
          id: 'overlay_settings',
          buttonText: l10n.intentDisplayOverApps,
          action: 'android.settings.action.MANAGE_OVERLAY_PERMISSION'),
      IntentActionModel(
          id: 'write_settings',
          buttonText: l10n.intentModifySystem,
          action: 'android.settings.action.MANAGE_WRITE_SETTINGS'),
      IntentActionModel(
          id: 'unknown_sources',
          buttonText: l10n.intentInstallUnknown,
          action: 'android.settings.MANAGE_UNKNOWN_APP_SOURCES'),
      IntentActionModel(
          id: 'notification_policy',
          buttonText: l10n.intentDoNotDisturb,
          action: 'android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS'),
      IntentActionModel(
          id: 'locale',
          buttonText: l10n.intentLocale, 
          action: 'android.settings.LOCALE_SETTINGS'),
      IntentActionModel(
          id: 'all_apps',
          buttonText: l10n.intentAllApps,
          action: 'android.settings.MANAGE_ALL_APPLICATIONS_SETTINGS'),
      IntentActionModel(
          id: 'wifi',
          buttonText: l10n.intentWifi, 
          action: 'android.settings.WIFI_SETTINGS'),
      IntentActionModel(
          id: 'bluetooth',
          buttonText: l10n.intentBluetooth,
          action: 'android.settings.BLUETOOTH_SETTINGS'),
      IntentActionModel(
          id: 'date_time',
          buttonText: l10n.intentDateTime, 
          action: 'android.settings.DATE_SETTINGS'),
      IntentActionModel(
          id: 'display',
          buttonText: l10n.intentDisplay,
          action: 'android.settings.DISPLAY_SETTINGS'),
      IntentActionModel(
          id: 'accessibility',
          buttonText: l10n.intentAccessibility,
          action: 'android.settings.ACCESSIBILITY_SETTINGS'),
      IntentActionModel(
          id: 'device_info',
          buttonText: l10n.intentAboutDevice,
          action: 'android.settings.DEVICE_INFO_SETTINGS'),
      IntentActionModel(
          id: 'notifications',
          buttonText: l10n.intentNotifications,
          action: 'android.settings.NOTIFICATION_SETTINGS'),
      IntentActionModel(
          id: 'default_apps',
          buttonText: l10n.intentDefaultApps,
          action: 'android.settings.MANAGE_DEFAULT_APPS_SETTINGS'),
      IntentActionModel(
          id: 'sound',
          buttonText: l10n.intentSound, 
          action: 'android.settings.SOUND_SETTINGS'),
      IntentActionModel(
          id: 'storage',
          buttonText: l10n.intentStorage,
          action: 'android.settings.INTERNAL_STORAGE_SETTINGS'),
      IntentActionModel(
          id: 'battery',
          buttonText: l10n.intentBattery,
          action: 'android.settings.BATTERY_SAVER_SETTINGS'),
      IntentActionModel(
          id: 'location',
          buttonText: l10n.intentLocation,
          action: 'android.settings.LOCATION_SOURCE_SETTINGS'),
      IntentActionModel(
          id: 'security',
          buttonText: l10n.intentSecurity,
          action: 'android.settings.SECURITY_SETTINGS'),
      IntentActionModel(
          id: 'privacy',
          buttonText: l10n.intentPrivacy,
          action: 'android.settings.PRIVACY_SETTINGS'),
      IntentActionModel(
          id: 'nfc',
          buttonText: l10n.intentNfc, 
          action: 'android.settings.NFC_SETTINGS'),
      IntentActionModel(
          id: 'accounts',
          buttonText: l10n.intentAccounts, 
          action: 'android.settings.SYNC_SETTINGS'),
      IntentActionModel(
          id: 'search',
          buttonText: l10n.intentSearch,
          action: 'android.search.action.SEARCH_SETTINGS'),
      IntentActionModel(
          id: 'system_update',
          buttonText: l10n.intentSystemUpdate,
          action: 'android.settings.SYSTEM_UPDATE_SETTINGS'),
      IntentActionModel(
          id: 'biometric',
          buttonText: l10n.intentBiometric,
          action: 'android.settings.BIOMETRIC_ENROLL'),
      IntentActionModel(
          id: 'cast',
          buttonText: l10n.intentCast, 
          action: 'android.settings.CAST_SETTINGS'),
      IntentActionModel(
          id: 'webview',
          buttonText: l10n.intentWebview,
          action: 'android.settings.WEBVIEW_SETTINGS'),
      IntentActionModel(
          id: 'navigation_mode',
          buttonText: l10n.intentNavigationMode,
          action: 'com.android.settings.NAVIGATION_MODE_SETTINGS'),
      IntentActionModel(
          id: 'gesture_navigation',
          buttonText: l10n.intentGestureNavigation,
          action: 'com.android.settings.GESTURE_NAVIGATION_SETTINGS'),
      IntentActionModel(
          id: 'dark_theme',
          buttonText: l10n.intentDarkTheme,
          action: 'android.settings.DARK_THEME_SETTINGS'),
      IntentActionModel(
          id: 'screen_timeout',
          buttonText: l10n.intentScreenTimeout,
          action: 'android.settings.SCREEN_TIMEOUT_SETTINGS'),
      IntentActionModel(
          id: 'auto_rotate',
          buttonText: l10n.intentAutoRotate,
          action: 'android.settings.AUTO_ROTATE_SETTINGS'),
      IntentActionModel(
          id: 'night_light',
          buttonText: l10n.intentNightLight,
          action: 'android.settings.NIGHT_DISPLAY_SETTINGS'),
      IntentActionModel(
          id: 'text_reading',
          buttonText: l10n.intentTextReading,
          action: 'android.settings.TEXT_READING_SETTINGS'),
      IntentActionModel(
          id: 'lock_screen',
          buttonText: l10n.intentLockScreen,
          action: 'android.settings.LOCK_SCREEN_SETTINGS'),
      IntentActionModel(
          id: 'network_internet',
          buttonText: l10n.intentNetworkInternet,
          action: 'android.settings.WIRELESS_SETTINGS'),
      IntentActionModel(
          id: 'airplane_mode',
          buttonText: l10n.intentAirplaneMode,
          action: 'android.settings.AIRPLANE_MODE_SETTINGS'),
      IntentActionModel(
          id: 'data_usage',
          buttonText: l10n.intentDataUsage,
          action: 'android.settings.DATA_USAGE_SETTINGS'),
      IntentActionModel(
          id: 'data_saver',
          buttonText: l10n.intentDataSaver,
          action: 'android.settings.DATA_SAVER_SETTINGS'),
      IntentActionModel(
          id: 'mobile_network',
          buttonText: l10n.intentMobileNetwork,
          action: 'android.settings.DATA_ROAMING_SETTINGS'),
      IntentActionModel(
          id: 'apn',
          buttonText: l10n.intentApn,
          action: 'android.settings.APN_SETTINGS'),
      IntentActionModel(
          id: 'vpn',
          buttonText: l10n.intentVpn,
          action: 'android.settings.VPN_SETTINGS'),
      IntentActionModel(
          id: 'hotspot_tethering',
          buttonText: l10n.intentHotspotTethering,
          action: 'android.settings.TETHER_SETTINGS'),
      IntentActionModel(
          id: 'wifi_preferences',
          buttonText: l10n.intentWifiPreferences,
          action: 'android.settings.WIFI_IP_SETTINGS'),
      IntentActionModel(
          id: 'saved_networks',
          buttonText: l10n.intentSavedNetworks,
          action: 'android.settings.WIFI_SAVED_NETWORK_SETTINGS'),
      IntentActionModel(
          id: 'battery_usage',
          buttonText: l10n.intentBatteryUsage,
          action: 'android.intent.action.POWER_USAGE_SUMMARY'),
      IntentActionModel(
          id: 'battery_optimization',
          buttonText: l10n.intentBatteryOptimization,
          action: 'android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS'),
      IntentActionModel(
          id: 'all_files_access',
          buttonText: l10n.intentAllFilesAccess,
          action: 'android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION'),
      IntentActionModel(
          id: 'notification_access',
          buttonText: l10n.intentNotificationAccess,
          action: 'android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS'),
      IntentActionModel(
          id: 'notification_history',
          buttonText: l10n.intentNotificationHistory,
          action: 'android.settings.NOTIFICATION_HISTORY'),
      IntentActionModel(
          id: 'app_notifications',
          buttonText: l10n.intentAppNotifications,
          action: 'android.settings.ALL_APPS_NOTIFICATION_SETTINGS'),
      IntentActionModel(
          id: 'picture_in_picture',
          buttonText: l10n.intentPictureInPicture,
          action: 'android.settings.PICTURE_IN_PICTURE_SETTINGS'),
      IntentActionModel(
          id: 'opening_links',
          buttonText: l10n.intentOpeningLinks,
          action: 'android.settings.MANAGE_DOMAIN_URLS'),
      IntentActionModel(
          id: 'zen_mode',
          buttonText: l10n.intentZenMode,
          action: 'android.settings.ZEN_MODE_PRIORITY_SETTINGS'),
      IntentActionModel(
          id: 'keyboard',
          buttonText: l10n.intentKeyboard,
          action: 'android.settings.INPUT_METHOD_SETTINGS'),
      IntentActionModel(
          id: 'text_to_speech',
          buttonText: l10n.intentTextToSpeech,
          action: 'com.android.settings.TTS_SETTINGS'),
      IntentActionModel(
          id: 'regional_preferences',
          buttonText: l10n.intentRegionalPreferences,
          action: 'android.settings.REGIONAL_PREFERENCES_SETTINGS'),
      IntentActionModel(
          id: 'multiple_users',
          buttonText: l10n.intentMultipleUsers,
          action: 'android.settings.USER_SETTINGS'),
      IntentActionModel(
          id: 'trusted_credentials',
          buttonText: l10n.intentTrustedCredentials,
          action: 'com.android.settings.TRUSTED_CREDENTIALS'),
    ];
  }

  @override
  void initState() {
    super.initState();
    _loadActions();
  }

  Future<void> _loadActions() async {
    final savedActions = await _orderProvider.getIntentOrder();
    setState(() {
      if (savedActions != null && savedActions.isNotEmpty) {
        // Merge saved order with new default actions
        _actions = _mergeActionsWithDefaults(savedActions);
      } else {
        _actions = List.from(defaultActions(context));
      }
      _isLoading = false;
    });
  }

  List<IntentActionModel> _mergeActionsWithDefaults(List<IntentActionModel> savedActions) {
    final defaults = defaultActions(context);
    final defaultActionMap = {for (var action in defaults) action.id: action};
    final savedActionIds = savedActions.map((action) => action.id).toSet();
    
    // Start with saved actions that still exist in defaults
    final mergedActions = <IntentActionModel>[];
    for (var savedAction in savedActions) {
      if (defaultActionMap.containsKey(savedAction.id)) {
        mergedActions.add(defaultActionMap[savedAction.id]!);
      }
    }
    
    // Add any new default actions that weren't in saved list
    for (var defaultAction in defaults) {
      if (!savedActionIds.contains(defaultAction.id)) {
        mergedActions.add(defaultAction);
      }
    }
    
    return mergedActions;
  }

  Future<void> _saveOrder() async {
    await _orderProvider.saveIntentOrder(_actions);
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final item = _actions.removeAt(oldIndex);
      _actions.insert(newIndex, item);
    });
    _saveOrder();
  }

  Future<void> resetOrder() async {
    setState(() {
      _actions = List.from(defaultActions(context));
    });
    await _saveOrder();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
        padding: const EdgeInsets.only(left: 8.0, top: 8.0, right: 8.0),
        child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(8)),
              border: Border.all(
                  width: 1.5, color: Theme.of(context).containerBorderColor()),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ActionButtonsView(
                actions: _actions,
                onReorder: _onReorder,
              ),
            )));
  }
}

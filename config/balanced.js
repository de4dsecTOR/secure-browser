// =====================================================
// Secure Browser Privacy Configuration
// Version 2.1
// =====================================================

// Disable telemetry
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.archive.enabled", false);

// Disable experiments
user_pref("app.shield.optoutstudies.enabled", false);

// Disable Pocket
user_pref("extensions.pocket.enabled", false);

// Disable sponsored content
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.system.showSponsored", false);

// HTTPS Only Mode
user_pref("dom.security.https_only_mode", true);

// Tracking Protection
user_pref("privacy.trackingprotection.enabled", true);

// Resist Fingerprinting
user_pref("privacy.resistFingerprinting", true);

// First Party Isolation
user_pref("privacy.firstparty.isolate", true);

// Disable link prefetch
user_pref("network.prefetch-next", false);

// Disable speculative connections
user_pref("network.http.speculative-parallel-limit", 0);

// Disable Normandy
user_pref("app.normandy.enabled", false);
user_pref("app.normandy.api_url", "");

// Disable Firefox Sync
user_pref("identity.fxaccounts.enabled", false);

// Ask before downloading
user_pref("browser.download.useDownloadDir", false);

// Disable form history
user_pref("browser.formfill.enable", false);

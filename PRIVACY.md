# Privacy Policy

Effective date: 2026-09-05

This Privacy Policy describes how the 21drive app ("the App") handles data.

## Summary

- The App does not collect or transmit personal data to the developer.
- All file transfers happen directly between your device and the SMB servers you configure.
- The current App is free and does not include in-app purchases.

## Data We Collect

We do not collect, store, or transmit personal data to any developer-owned servers.

## Data You Provide

When you use the App, you may enter:

- SMB host information (IP/hostname)
- SMB credentials (username/password)
- Target folders and sync settings

This data, transfer history, and queued transfer information are stored locally. The Android DataStore settings file is encrypted with AES-GCM using a key held by Android Keystore. Existing settings are migrated when first accessed. The key does not require biometric authentication, so background transfers can run. App backups and device-to-device transfer of this data are disabled.

## Temporary upload copies

When a shared file has no persistent Android read permission, the App first stores a working copy in its private storage so an accepted upload can survive a restart. This uses additional device storage. The copy is deleted when the queued upload is completed or removed. Unqueued copies left by interrupted preparation are cleaned up after 24 hours when another upload is prepared. Working copies are protected by Android app-private storage; the AES-GCM encryption described above applies to the settings file.

## Network Communication

The App connects directly to the SMB servers you configure. This is required to upload files and perform optional diagnostics. The App does not route this traffic through any developer servers.

## Diagnostics and Logs

If you enable diagnostics or logging, the App may write diagnostic information to the device log (Logcat). Logs may contain server addresses, folder paths, file names and technical error details. Some operational logs are written even when extended diagnostics are off. Logs stay on your device unless you choose to share them.

## Payments

The current App has no paid features and does not process purchases or payment information. Optional cloud storage is planned for a future release; this policy will be updated before that service becomes available.

## Permissions

The App may request the following permissions:

- Location (to read Wi‑Fi SSID on Android)
- Notifications (to show upload progress)
- Foreground service (to run uploads in the background)
- Network access (to connect to SMB servers)
- Exact alarms (to start user-configured scheduled transfers)
- Wake lock (to keep transfers running)
- Access to files and folders you explicitly select through Android

The App uses these permissions only for the features described.

## Data Retention and Deletion

All configuration data is stored locally on your device. You can remove it by clearing the App's data or uninstalling the App. Files already uploaded to your own server are not removed by uninstalling the App; you manage them on that server.

## Children's Privacy

The App does not knowingly collect personal data from children.

## Changes to This Policy

We may update this policy from time to time. The latest version will always be available at the same URL.

## Contact

If you have questions, contact:

Email: fabio.gstoehl@gmail.com

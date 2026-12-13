## ViPER4Android FX RE (AIDL)

Built-in ViPER4Android for devices with an AIDL audio effect HAL (Android 15+).

- App: [ViPER4Android](https://github.com/likelikeslike/ViPER4Android) 2.1.2, installed as a privileged app
- Driver: `libv4a_aidl.so` from [ViPERFX_RE](https://github.com/likelikeslike/ViPERFX_RE) 2.1.2 (AIDL), arm64

Because the driver ships in `/vendor`, the audio HAL loads it on its first start.
Nothing has to restart the audio HAL after boot, unlike the Magisk/KernelSU module.

As a privileged app with `MODIFY_AUDIO_ROUTING`, both Global and Per-app mode
work without root.

### Integration

1. **Build system:** inherit the config in your `device.mk`:

    ```makefile
    $(call inherit-product, packages/apps/ViPER4AndroidFX/config.mk)
    ```

    This adds the app, the driver and the vendor SELinux policy.

2. **Audio effects:** register the driver in the device's
   `audio_effects_config.xml`:

    ```xml
    <libraries>
        <library name="v4a_aidl" path="libv4a_aidl.so"/>
    </libraries>

    <effects>
        <effect name="v4a_standard_aidl" library="v4a_aidl" uuid="90380da3-8536-4744-a6a3-5731970e640f" type="7261676f-6d75-7369-6364-28e2fd3ac39e"/>
    </effects>
    ```

The driver runs in the audio HAL's `hal_audio_default` domain. If your HAL runs
in a different domain, adjust `sepolicy/vendor/hal_audio_default.te` and
`sepolicy/vendor/priv_app.te`.

#pragma once

#include "configobject.hpp"

#include <qstring.h>

namespace caelestia::config {

class DesktopClockBackground : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(qreal, opacity, 0.7)
    CONFIG_PROPERTY(bool, blur, true)

public:
    explicit DesktopClockBackground(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopClockShadow : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.7)
    CONFIG_PROPERTY(qreal, blur, 0.4)

public:
    explicit DesktopClockShadow(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopClock : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(qreal, scale, 1.0)
    CONFIG_PROPERTY(QString, position, QStringLiteral("bottom-right"))
    CONFIG_PROPERTY(bool, invertColors, false)
    CONFIG_SUBOBJECT(DesktopClockBackground, background)
    CONFIG_SUBOBJECT(DesktopClockShadow, shadow)

public:
    explicit DesktopClock(QObject* parent = nullptr)
        : ConfigObject(parent)
        , m_background(new DesktopClockBackground(this))
        , m_shadow(new DesktopClockShadow(this)) {}
};

class BackgroundVisualiser : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(bool, autoHide, true)
    CONFIG_PROPERTY(bool, blur, false)
    CONFIG_PROPERTY(qreal, rounding, 1)
    CONFIG_PROPERTY(qreal, spacing, 1)

public:
    explicit BackgroundVisualiser(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopLyricsBackground : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(qreal, opacity, 0.7)
    CONFIG_PROPERTY(bool, blur, true)

public:
    explicit DesktopLyricsBackground(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopLyricsShadow : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.7)
    CONFIG_PROPERTY(qreal, blur, 0.4)

public:
    explicit DesktopLyricsShadow(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopLyrics : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(bool, overlay, false)
    CONFIG_PROPERTY(bool, autoHideFullscreen, true)
    CONFIG_PROPERTY(bool, autoHideTiled, true)
    CONFIG_PROPERTY(qreal, scale, 1.0)
    CONFIG_PROPERTY(QString, position, QStringLiteral("bottom-center"))
    CONFIG_PROPERTY(int, alignment, 1)
    CONFIG_PROPERTY(bool, invertColors, false)
    CONFIG_SUBOBJECT(DesktopLyricsBackground, background)
    CONFIG_SUBOBJECT(DesktopLyricsShadow, shadow)

public:
    explicit DesktopLyrics(QObject* parent = nullptr)
        : ConfigObject(parent)
        , m_background(new DesktopLyricsBackground(this))
        , m_shadow(new DesktopLyricsShadow(this)) {}
};

class DesktopMediaBackground : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.78)
    CONFIG_PROPERTY(bool, blur, true)

public:
    explicit DesktopMediaBackground(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopMediaShadow : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.55)
    CONFIG_PROPERTY(qreal, blur, 0.35)

public:
    explicit DesktopMediaShadow(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopMedia : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(qreal, scale, 1.0)
    CONFIG_PROPERTY(QString, position, QStringLiteral("bottom-left"))
    CONFIG_SUBOBJECT(DesktopMediaBackground, background)
    CONFIG_SUBOBJECT(DesktopMediaShadow, shadow)

public:
    explicit DesktopMedia(QObject* parent = nullptr)
        : ConfigObject(parent)
        , m_background(new DesktopMediaBackground(this))
        , m_shadow(new DesktopMediaShadow(this)) {}
};

class DesktopWeatherBackground : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.78)
    CONFIG_PROPERTY(bool, blur, true)

public:
    explicit DesktopWeatherBackground(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopWeatherShadow : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(qreal, opacity, 0.55)
    CONFIG_PROPERTY(qreal, blur, 0.35)

public:
    explicit DesktopWeatherShadow(QObject* parent = nullptr)
        : ConfigObject(parent) {}
};

class DesktopWeather : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, false)
    CONFIG_PROPERTY(qreal, scale, 1.0)
    CONFIG_PROPERTY(QString, position, QStringLiteral("top-left"))
    CONFIG_PROPERTY(bool, showDetails, false)
    CONFIG_PROPERTY(bool, showForecast, false)
    CONFIG_SUBOBJECT(DesktopWeatherBackground, background)
    CONFIG_SUBOBJECT(DesktopWeatherShadow, shadow)

public:
    explicit DesktopWeather(QObject* parent = nullptr)
        : ConfigObject(parent)
        , m_background(new DesktopWeatherBackground(this))
        , m_shadow(new DesktopWeatherShadow(this)) {}
};

class BackgroundConfig : public ConfigObject {
    Q_OBJECT
    QML_ANONYMOUS

    CONFIG_PROPERTY(bool, enabled, true)
    CONFIG_PROPERTY(bool, wallpaperEnabled, true)
    CONFIG_PROPERTY(bool, wallpaperRecolor, false)
    CONFIG_PROPERTY(qreal, wallpaperRecolorStrength, 0.5)
    CONFIG_PROPERTY(bool, videoWallpaperPaused, false)
    CONFIG_PROPERTY(bool, videoWallpaperSoundEnabled, false)
    CONFIG_PROPERTY(bool, videoWallpaperPauseOnFullscreen, false)
    CONFIG_PROPERTY(bool, videoWallpaperPauseOnTiled, false)
    CONFIG_PROPERTY(bool, videoWallpaperPauseOnAllDisplays, false)
    CONFIG_PROPERTY(bool, videoWallpaperMuteOnMedia, false)
    CONFIG_SUBOBJECT(DesktopClock, desktopClock)
    CONFIG_SUBOBJECT(DesktopLyrics, desktopLyrics)
    CONFIG_SUBOBJECT(DesktopMedia, desktopMedia)
    CONFIG_SUBOBJECT(DesktopWeather, desktopWeather)
    CONFIG_SUBOBJECT(BackgroundVisualiser, visualiser)

public:
    explicit BackgroundConfig(QObject* parent = nullptr)
        : ConfigObject(parent)
        , m_desktopClock(new DesktopClock(this))
        , m_desktopLyrics(new DesktopLyrics(this))
        , m_desktopMedia(new DesktopMedia(this))
        , m_desktopWeather(new DesktopWeather(this))
        , m_visualiser(new BackgroundVisualiser(this)) {}
};

} // namespace caelestia::config

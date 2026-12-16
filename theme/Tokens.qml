pragma Singleton
import QtQuick

// Design tokens: the only place that reads SDDM's `config` (theme.conf with
// theme.conf.user on top). Components use these and the sizes derived below,
// with the same formulas as the lyne-dots lock screen
QtObject {
    id: root

    // ========================================================================
    // PALETTE
    // ========================================================================
    readonly property color backgroundColor: _color("background")
    readonly property color surface0Color: _color("surface0")
    readonly property color surface1Color: _color("surface1")
    readonly property color surface2Color: _color("surface2")
    readonly property color surface3Color: _color("surface3")
    readonly property color textColor: _color("text")
    readonly property color textReverseColor: _color("textReverse")
    readonly property color subtextColor: _color("subtext")
    readonly property color accentColor: _color("accent")
    readonly property color successColor: _color("success")
    readonly property color warningColor: _color("warning")
    readonly property color errorColor: _color("error")
    readonly property color mutedColor: _color("muted")

    readonly property real backgroundOpacity: _real("backgroundOpacity")
    readonly property color cardColor: Qt.alpha(surface0Color, backgroundOpacity)
    readonly property color cardHoverColor: Qt.alpha(surface1Color, backgroundOpacity)
    readonly property color cardBorderColor: Qt.alpha(surface2Color, 0.6)
    // The background color at the same opacity (the wallpaper layout's bar)
    readonly property color barColor: Qt.alpha(backgroundColor, backgroundOpacity)

    // ========================================================================
    // SYNCED DATA
    // ========================================================================
    readonly property string dataDir: _string("dataDir")

    // ========================================================================
    // LAYOUT
    // ========================================================================
    // A layout id is its file name in layouts/ in lowercase: one word, so
    // capitalizing it gives the file back. Anything else falls back to center
    readonly property string layout: {
        const id = _string("layout").trim().toLowerCase();
        return /^[a-z]+$/.test(id) ? id : "center";
    }
    readonly property url layoutSource: layoutUrl(layout)

    function layoutUrl(id: string): url {
        return Qt.resolvedUrl("layouts/" + id.charAt(0).toUpperCase() + id.slice(1) + ".qml");
    }

    // ========================================================================
    // WALLPAPER
    // ========================================================================
    readonly property url wallpaper: path(_string("wallpaper"))
    readonly property real blur: _real("blur")
    readonly property int blurMax: _int("blurMax")
    readonly property real dim: _real("dim")
    readonly property real dimSharp: _real("dimSharp")
    readonly property real clockShadow: _real("clockShadow")

    // ========================================================================
    // GEOMETRY
    // ========================================================================
    readonly property int radiusSmall: _int("radiusSmall")
    readonly property int radius: _int("radius")
    readonly property int radiusLarge: _int("radiusLarge")
    readonly property int spacing: _int("spacing")
    readonly property int padding: _int("padding")

    // ========================================================================
    // TYPOGRAPHY
    // ========================================================================
    readonly property string font: _string("font")
    readonly property int fontSizeSmall: _int("fontSizeSmall")
    readonly property int fontSizeNormal: _int("fontSizeNormal")
    readonly property int fontSizeLarge: _int("fontSizeLarge")
    readonly property int fontSizeIconSmall: _int("fontSizeIconSmall")
    readonly property int fontSizeIcon: _int("fontSizeIcon")
    readonly property int fontSizeIconLarge: _int("fontSizeIconLarge")

    // ========================================================================
    // ANIMATIONS
    // ========================================================================
    readonly property int animDurationShort: _int("animDurationShort")
    readonly property int animDuration: _int("animDuration")
    readonly property int animDurationLong: _int("animDurationLong")
    readonly property real animPopupFromScale: _real("animPopupFromScale")
    readonly property int animPopupEasing: Easing.OutExpo

    // ========================================================================
    // CLOCK, POWER, TEST
    // ========================================================================
    readonly property string clockFormat: _string("clockFormat")
    readonly property string dateFormat: _string("dateFormat")
    readonly property var locale: Qt.locale(_string("locale"))
    readonly property int powerCountdown: _int("powerCountdown")
    readonly property bool testMode: _string("testMode") === "true"
    // The "Log in with Howdy" pill: only when the sddm PAM stack runs
    // pam_howdy.so (see README)
    readonly property bool howdy: _string("howdy") === "true"

    // ========================================================================
    // DERIVED SIZES (lyne-dots lock screen; "center" unless noted)
    // ========================================================================
    readonly property real clockSize: fontSizeIconLarge * 4
    readonly property real avatarSize: fontSizeIconLarge * 3
    readonly property real fieldWidth: fontSizeNormal * 22
    readonly property real fieldHeight: fontSizeNormal * 3.4
    readonly property real dotSize: fontSizeSmall * 0.8
    readonly property real pillHeight: fontSizeNormal * 2.4
    readonly property real powerBoxSize: fontSizeIcon * 2.6
    readonly property real powerRowBoxSize: fontSizeIcon * 1.8
    readonly property real edgeMargin: spacing * 4
    readonly property real keyboardWidth: fontSizeNormal * 64

    // "cards" template: three glass cards side by side
    readonly property real cardsClockSize: fontSizeIconLarge * 3.5
    readonly property real cardsAvatarSize: fontSizeIconLarge * 2.6
    readonly property real cardsFieldWidth: fontSizeNormal * 20
    readonly property real cardsSideWidth: fontSizeNormal * 16
    readonly property real cardsRadius: radiusLarge * 1.5
    readonly property real cardsPadding: padding * 4
    readonly property real listAvatarSize: fontSizeIcon * 1.4

    // "wallpaper" template: clock in a corner, password bar from below
    readonly property real wallpaperClockSize: fontSizeIconLarge * 4.5
    readonly property real wallpaperMargin: spacing * 6
    readonly property real barAvatarSize: fieldHeight

    // "split": a side panel, at least this wide, else this share of the screen
    readonly property real splitPanelWidth: fieldWidth + edgeMargin * 2
    readonly property real splitPanelShare: 0.3
    readonly property real splitClockSize: fontSizeIconLarge * 3.5
    readonly property real splitAvatarSize: fontSizeIconLarge * 2

    // "focus": a big clock that shrinks once you type
    readonly property real focusClockSize: fontSizeIconLarge * 6
    readonly property real focusAvatarSize: fontSizeIconLarge * 2.4

    // "corner": clock top right, login card bottom left
    readonly property real cornerClockSize: fontSizeIconLarge * 5
    readonly property real cornerAvatarSize: fontSizeIconLarge * 1.8
    readonly property real cornerMargin: spacing * 6

    // "stacked": hours over minutes, overlapping a little
    readonly property real stackedDigitSize: fontSizeIconLarge * 9
    readonly property real stackedOverlap: fontSizeIconLarge * 1.6
    readonly property real stackedAvatarSize: fontSizeIconLarge * 2

    // "panel": a top bar and a big avatar
    readonly property real panelBarHeight: powerBoxSize + padding * 3
    readonly property real panelAvatarSize: fontSizeIconLarge * 4

    // A theme file (relative to the theme dir) or an absolute path as a url
    function path(value: string): url {
        if (value === "")
            return "";
        return value.startsWith("/") ? "file://" + value : Qt.resolvedUrl(value);
    }

    function _string(key: string): string {
        const value = config[key];
        if (value === undefined) {
            console.warn("lyne-sddm: missing token", key);
            return "";
        }
        // An unquoted comma turns the value into a list
        return typeof value === "object" ? Array.from(value).join(", ") : String(value);
    }

    function _color(key: string): color {
        return _string(key);
    }

    function _real(key: string): real {
        return Number(_string(key));
    }

    function _int(key: string): int {
        return Math.round(_real(key));
    }
}

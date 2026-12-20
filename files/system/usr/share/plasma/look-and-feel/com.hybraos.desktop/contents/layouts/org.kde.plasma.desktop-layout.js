// Hybra OS default desktop: a slim top bar (menu, app menu, tray, clock, search)
// and a floating, centred dock at the bottom (macOS-style).

// ---------- top bar ----------
var top = new Panel;
top.location = "top";
top.height = 2 * Math.floor(gridUnit * 1.6 / 2);

// macOS-style app launcher, opened by the Win key: Tahoe Launcher (Eliver Lara, GPL);
// falls back to KDE's full-screen Application Dashboard if it is missing.
var tahoe = knownWidgetTypes.indexOf("TahoeLauncher") !== -1;
var kickoff = top.addWidget(tahoe ? "TahoeLauncher" : "org.kde.plasma.kickerdash");
kickoff.currentConfigGroup = ["General"];
kickoff.writeConfig("icon", "/usr/share/pixmaps/hybra-os-logo.png");
kickoff.writeConfig("useCustomButtonImage", true);
kickoff.writeConfig("customButtonImage", "file:///usr/share/pixmaps/hybra-os-logo.png");
kickoff.writeConfig("favorites", "preferred://browser,org.kde.dolphin.desktop,org.kde.konsole.desktop,systemsettings.desktop,io.github.kolunmi.Bazaar.desktop,hybra-welcome.desktop,hybra-assistant.desktop");
kickoff.writeConfig("favoritesPortedToKAstats", false);
kickoff.currentConfigGroup = ["Shortcuts"];
kickoff.writeConfig("global", "Alt+F1");

top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
// macOS-style Control Center (KDE Control Station by Eliver Lara, GPL-3.0)
if (knownWidgetTypes.indexOf("KdeControlStation") !== -1) top.addWidget("KdeControlStation");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.marginsseparator");
// clock like "Tue 15 Dec 9:52 PM"
var topClock = top.addWidget("org.kde.plasma.digitalclock");
topClock.currentConfigGroup = ["Appearance"];
topClock.writeConfig("showDate", true);
topClock.writeConfig("dateDisplayFormat", 1);          // beside the time
topClock.writeConfig("dateFormat", "custom");
topClock.writeConfig("customDateFormat", "ddd d MMM");
top.addWidget("org.kde.milou");

// ---------- floating dock ----------
// The wave dock (Crystal Dock) is started by /usr/libexec/hybra/dock. If it is missing,
// fall back to a normal Plasma dock so there is always a dock.
if (!applicationExists("crystal-dock")) {
    var dock = new Panel;
    dock.location = "bottom";
    dock.lengthMode = "fit";
    dock.alignment = "center";
    dock.hiding = "dodgewindows";
    dock.floating = true;
    dock.height = 2 * Math.floor(gridUnit * 5 / 2);   // big, friendly icons

    var tasks = dock.addWidget("org.kde.plasma.icontasks");
    tasks.currentConfigGroup = ["General"];
    tasks.writeConfig("launchers", [
        "preferred://filemanager",
        "preferred://browser",
        "applications:org.kde.konsole.desktop",
        "applications:steam.desktop",
        "applications:io.github.kolunmi.Bazaar.desktop",
        "applications:systemsettings.desktop",
        "applications:code.desktop"
    ]);
    tasks.writeConfig("iconSpacing", 2);

    // Launchpad button at the end of the dock (the Hybra logo), like the top-left one
    var pad = dock.addWidget("org.kde.plasma.kickerdash");
    pad.currentConfigGroup = ["General"];
    pad.writeConfig("icon", "/usr/share/pixmaps/hybra-os-logo.png");
}

// ---------- macOS-style desktop widgets (top-left) ----------
// Liquid Glass widgets (Jack Faith, GPL-3.0): clock + weather tiles, wide music player below.
// Falls back to the plain KDE widgets if they are missing.
var desks = desktopsForActivity(currentActivity());
if (desks.length > 0) {
    var home = desks[0];
    var g = gridUnit, x = 2 * g, y = 3 * g, t = 9 * g, gap = g;
    var has = function (id) { return knownWidgetTypes.indexOf(id) !== -1; };
    var lg = "com.jaxparrow07.macoswidgets.";
    home.addWidget(has(lg + "clock-square") ? lg + "clock-square" : "org.kde.plasma.digitalclock", x, y, t, t);
    home.addWidget(has(lg + "weather") ? lg + "weather" : "org.kde.plasma.weather", x + t + gap, y, t, t);
    home.addWidget(has(lg + "music") ? lg + "music" : "org.kde.plasma.mediacontroller", x, y + t + gap, 2 * t + gap, t);
}

// ---------- wallpaper on every desktop ----------
desktopsForActivity(currentActivity()).forEach(function (d) {
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/wallpapers/HybraOS-Glass/");
});

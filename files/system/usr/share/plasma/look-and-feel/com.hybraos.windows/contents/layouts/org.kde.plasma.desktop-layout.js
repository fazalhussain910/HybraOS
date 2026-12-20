// Hybra OS, Windows layout: one taskbar at the bottom with the start menu,
// pinned apps in the middle, tray and clock on the right.

var bar = new Panel;
bar.location = "bottom";
bar.height = 2 * Math.floor(gridUnit * 2.6 / 2);

var start = bar.addWidget("org.kde.plasma.kickoff");
start.currentConfigGroup = ["General"];
start.writeConfig("icon", "/usr/share/pixmaps/hybra-os-logo.png");
start.writeConfig("favorites", "preferred://browser,org.kde.dolphin.desktop,org.kde.konsole.desktop,systemsettings.desktop,io.github.kolunmi.Bazaar.desktop,hybra-welcome.desktop,hybra-assistant.desktop");
start.writeConfig("favoritesPortedToKAstats", false);
start.currentConfigGroup = ["Shortcuts"];
start.writeConfig("global", "Alt+F1");

bar.addWidget("org.kde.milou");
var tasks = bar.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "preferred://filemanager",
    "preferred://browser",
    "applications:org.kde.konsole.desktop",
    "applications:steam.desktop",
    "applications:io.github.kolunmi.Bazaar.desktop",
    "applications:systemsettings.desktop"
]);
bar.addWidget("org.kde.plasma.marginsseparator");
bar.addWidget("org.kde.plasma.systemtray");
bar.addWidget("org.kde.plasma.digitalclock");
bar.addWidget("org.kde.plasma.showdesktop");

desktopsForActivity(currentActivity()).forEach(function (d) {
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/wallpapers/HybraOS-Glass/");
});

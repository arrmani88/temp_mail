{{flutter_js}}
{{flutter_build_config}}

// Start the app directly. Flutter's service worker is deprecated, and waiting
// for it only delays the first frame.
// The app renders into #app, which index.html places inside the phone frame.
_flutter.loader.load({
  config: {
    hostElement: document.getElementById('app'),
  },
});

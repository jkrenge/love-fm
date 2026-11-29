# Love.fm

An iPhone app from February 2011. It shows the track you are currently scrobbling on Last.fm and lets you "love" it with one tap.

<p>
  <img src="docs/now-playing.png" width="250" alt="Main screen: artist, title and album above a CD case, with Love and Refresh buttons">
  <img src="docs/loved.png" width="250" alt="Alert confirming the track was loved">
  <img src="docs/login.png" width="250" alt="Login screen on the flip side">
</p>

Screenshots are from the web rebuild, which uses the app's original images and layout.

## Try it

**[Open the web rebuild](https://claude.ai/artifact/YcAKp24JAsGqvVZgeL7aCC)**

Last.fm is simulated there: nothing leaves the page and any username logs in. Tap the *i* to log in, then refresh and love.

## What is in this repository

| Branch | Contents |
|---|---|
| [`main`](https://github.com/jkrenge/love-fm/tree/main) | The original Objective-C source, as it was in March 2011. |
| [`web-rebuild`](https://github.com/jkrenge/love-fm/tree/web-rebuild/web) | The same app as a single HTML page in `web/`. This is what the link above hosts. |

### The original app

Written for iOS 4 with Xcode 3: manual `retain`/`release`, `.xib` files, `UIAlertView`. It is kept as an archive and is not expected to build with current tools.

The Last.fm API keys and shared secret are replaced with the placeholders `YOUR_LASTFM_API_KEY` and `YOUR_LASTFM_SHARED_SECRET`.

Bundled third-party code, each under its own license: [ASIHTTPRequest](https://github.com/pokeb/asi-http-request), [EGOImageLoading](https://github.com/enormego/EGOImageLoading), [MBProgressHUD](https://github.com/jdg/MBProgressHUD) and Apple's Reachability sample.

### The web rebuild

- Positions and sizes come straight from the original `.xib` files; the images are the original PNGs.
- Messages match the original, including the German "Der Song wurde erfolgreich geliebt." after a successful love.
- A "2011 screen" switch renders one blocky pixel per point, like the non-Retina 320×480 display.
- Cover art is generated. Real album covers are not included.

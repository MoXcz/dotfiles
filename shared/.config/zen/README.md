# Zen: browser styling

`solitude.css` colors Zen's browser controls and follows the system light or
dark mode. It links to the file `theme-apps` writes for the active theme. `user.js` makes Zen and websites follow
it too. `userChrome.css` imports the colors, centers the
inactive address display and reproduces unloaded tabs become grayscale at 50% opacity.

## Install

Stowing `shared` exposes this directory at `~/.config/zen`, but Zen loads CSS
from its active profile's `chrome` directory.

1. Keep the default Zen theme, which follows the system.
2. Open `about:support` and use **Profile Directory → Open Directory** to find
   the active profile. Use this path rather than guessing from `profiles.ini`;
   multiple profiles can coexist.
3. Set `profile` below to the actual path. Quit Zen before installing.

```sh
profile="$HOME/.zen/REPLACE_WITH_ACTIVE_PROFILE"
mkdir -p "$profile/chrome"
ln -s "$HOME/.local/state/theme/zen.css" "$profile/chrome/solitude.css"
ln -s "$HOME/dotfiles/shared/.config/zen/user.js" "$profile/user.js"
```

If the profile has no `userChrome.css`, link the dotfiles version:

```sh
ln -s "$HOME/dotfiles/shared/.config/zen/userChrome.css" \
  "$profile/chrome/userChrome.css"
```

If you already have a `userChrome.css`, add this import at the top of the existing `userChrome.css`, before style
rules (after any `@charset` declaration):

```css
@import url("solitude.css");
```

Existing rules later in that file can override imported styles. Adjust the
source path above if the dotfiles repository lives elsewhere.

4. Restart Zen. Future edits through the symlink take effect after restarting.

Reference: [Zen's userChrome guide](https://docs.zen-browser.app/guides/live-editing).

# ad220's Monkey Helper

Generic code I use in most of my ConnectIQ projects, featuring:
- sort function compatible with older devices
- timer controller class to workaround the 3 timer per app limit
- UI helpers and screen size 
- `buttons` and `touchscreen` annotations depending on the main user input for the device

I'm not using a Monkey Barrel to wrap this because they don't work with exclude annotations and that sucks.


## Install

1. Add this repository as a submodule in your project. For example:
   ```bash
   git submodule add https://github.com/ad220/ad220-monkey-helper libs/ad220-helper
   ```

2. Add `ad220-helper.jungle` in your compiler configuration's list of Jungle files. If you are using the VSCode extension, type `Ctrl+Shift+P` > "Open Workspace Settings" > search for "Monkey C: Jungle Files" > add the relative path (e.g. `monkey.jungle;libs/ad220-helper/ad220-helper.jungle`)

3. In your project `monkey.jungle` file, set up the helper module. You can select which module from the helper you want to use or not in your project with excludeAnnotations. 
    - exclude `:sort` to remove the compatSort function
    - exclude `:ui` to remove the UI helpers
    - exclude `:screen` to remove the screen size macros
    - exclude `:timer` to remove the timer controller, **IF YOU DON'T :**
        * exclude `:timer_df` in a standard app with Toybox.Timer support
        * exclude `:timer_app` in a datafield where you will use the compute method to trigger callbacks.
    
    For example, to use only screen macros and timer controller in a standard app, add the following in your `monkey.jungle` file:
    ```
    base.excludeAnnotations = $(base.excludeAnnotations); ui; sort; timer_df
    ```

# SDDM Frieren Theme

A beautiful SDDM login screen theme inspired by **Frieren: Beyond Journey's End**.

![Theme Preview](Backgrounds/frieren.jpg)

## Copyright & License

**Copyright (c) 2026 moau-prog**  
Licensed under [GPL-3.0-or-later](LICENSE)

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:c1b39394ae905dcaa942eafcdc80ab26e764a79798fe49048c5df52b124b8c0b -->

See [COPYRIGHT_NOTICE.txt](COPYRIGHT_NOTICE.txt) for author and upstream attribution.

<!-- /coderabbit-ai-generated:v1 -->

---

## Features

- Frieren anime-themed login screen
- Customized color scheme matching the Frieren aesthetic
- Blur effects for enhanced visual appeal
- Clean and modern interface
- Easy installation script
- Fully customizable configuration

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:54dc5b8aaaab558ab7bdb99eeeaa7ba9c40b3f55d51295a7c55b35b6e40c76d4 -->

## Requirements

- SDDM 0.21 or later with the Qt 6 greeter (`sddm-greeter-qt6`).
- Qt 6.5 or later with the Qt Quick Controls, Qt Quick Layouts, Qt Quick Effects, and Qt Multimedia QML modules.
- The Qt SVG image plugin for icons (packaged as `qt6-svg-plugins` on Ubuntu 26.04).
- Qt Quick Virtual Keyboard to use the on-screen keyboard.

Package names and default greeter builds vary by distribution. To preview your checkout before activating the theme, run `./preview.sh` from a graphical session.

<!-- /coderabbit-ai-generated:v1 -->

## Installation

### Method 1: Automatic Installation (Recommended)

1. Clone this repository:
```bash
git clone https://github.com/moau-prog/sddm-frieren-theme.git
cd sddm-frieren-theme
```

2. Run the installation script:
```bash
sudo ./install.sh
```

3. The theme will be installed and configured automatically!

### Method 2: Manual Installation

1. Clone the repository:
```bash
git clone https://github.com/moau-prog/sddm-frieren-theme.git
```

2. Copy the theme to SDDM themes directory:
```bash
sudo cp -r sddm-frieren-theme /usr/share/sddm/themes/
```

3. Edit SDDM configuration:
```bash
sudo nano /etc/sddm.conf.d/sddm.conf
```

4. Add or modify the following:
```ini
[Theme]
Current=sddm-frieren-theme
```

5. Save and restart SDDM:
```bash
sudo systemctl restart sddm
```
**WARNING**: This will log you out!

## Customization

You can customize various aspects of the theme by editing the configuration file:

```bash
sudo nano /usr/share/sddm/themes/sddm-frieren-theme/Themes/theme.conf
```

### What You Can Customize:

- **Colors**: Text colors, background colors, button colors
- **Background**: Change the background image or use videos/GIFs
- **Layout**: Form position (left, center, right)
- **Blur Effects**: Adjust blur intensity and style
- **Text**: Header text, date/time format
- **Fonts**: Font family and size
- **Interface**: Hide/show elements like virtual keyboard, system buttons

### Example Customizations:

**Change Header Text:**
```ini
HeaderText="Welcome Back!"
```

**Change Background Image:**
```ini
Background="Backgrounds/your-image.jpg"
```

**Adjust Colors:**
```ini
LoginButtonTextColor="#ffffff"
LoginButtonBackgroundColor="#5533ff"
```

## Screenshots

The theme features:
- Frieren-themed background
- Smooth blur effects
- Clean login form
- Responsive design

## Credits

**Created by**: [moau-prog](https://github.com/moau-prog)  
**Based on**: [sddm-astronaut-theme](https://github.com/Keyitdev/sddm-astronaut-theme) by Keyitdev

This theme is a customized derivative work based on the excellent sddm-astronaut-theme framework.

## Troubleshooting

### Theme not showing up?
```bash
sudo systemctl restart sddm
```

### SDDM not starting?
Check logs:
```bash
journalctl -u sddm -b
```

### Want to revert to default theme?
```bash
sudo nano /etc/sddm.conf.d/sddm.conf
```
Change `Current=` to your previous theme name.

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:fcf306d0e6c8661c4f49ed4769af22733a8db6ddc2fe17e41981e9b0a1068275 -->

## License

The theme source is licensed under **GNU General Public License v3.0 or later**. See [LICENSE](LICENSE) for the complete GPLv3 text and [COPYRIGHT_NOTICE.txt](COPYRIGHT_NOTICE.txt) for attribution. Preserve applicable notices when redistributing the theme and identify any changes as described in the license.

<!-- /coderabbit-ai-generated:v1 -->

---

## Support

If you encounter any issues or have questions:
- Open an issue on GitHub
- Check the [SDDM documentation](https://github.com/sddm/sddm)

---

## Star This Repository ⭐

If you like this theme, please give it a star on GitHub!

---

**Made with ❤️ by [moau-prog](https://github.com/moau-prog)**  
**Copyright © 2026 moau-prog. All rights reserved.**

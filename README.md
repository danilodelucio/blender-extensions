# Danilo de Lucio's Blender Extensions

A Blender extensions repository with my add-ons that aren't on the official [Blender Extensions](https://extensions.blender.org/) platform. Add it once and they show up in **Get Extensions**, right next to the official ones: install only what you want, and Blender lets you know when an update is out.

# 🧩 Add the repository to Blender
_Blender 4.2 or newer._

- Go to _Edit → Preferences → Get Extensions_;
- Open the **Repositories** menu (top right) and click **+ → Add Remote Repository**;
- Paste this URL:
  ```
  https://danilodelucio.github.io/blender-extensions/index.json
  ```
- Tick **Check for Updates on Startup** and click **Create**;
- Search for the add-on you want and click **Install**.

Adding the repository installs nothing by itself: it only makes these add-ons available to search and install.

# 📦 Extensions

| Add-on | What it does |
|---|---|
| [**Active Camera Settings**](https://github.com/danilodelucio/Blender_Active_Camera_Settings) | Resolution, frame rate, frame range and Output settings stored per camera |

Each add-on is also available as a zip on its own GitHub page.

# 🛠️ Maintenance
`extensions.txt` lists each extension's GitHub release; `bash update-index.sh` rebuilds `index.json` from those release zips with Blender's own `extension server-generate`. The zips stay on each add-on's GitHub Releases page, so installs from here count as downloads there. `index.html` is the GitHub Pages site: it reads `index.json`, so it never needs editing when an extension is added or updated.

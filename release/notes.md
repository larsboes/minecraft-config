Minecraft Java 26.4.1 on the Horizon build named in `manifest.json`. Back up an existing world first. Do not open it in an older version afterwards.

| File | Use |
| --- | --- |
| `forever-datapacks-*.zip` | Extract into the world's `datapacks/` folder. |
| `Forever-Nature.zip` | Resource pack, for `resourcepacks/`. |
| `forever_woods.hshader` | Shader, for `shaderpacks/`. |
| `sack_ui.hmod`, `village_ui.hmod` | Mods, for `horizon-mods/` on client and server. |
| `forever_ui.hmod`, `steady_scroll.hmod` | Optional mods for the client only, for `horizon-mods/`. |
| `Forever-guest-*.zip` | Everything a player needs to join. Drag it onto the Horizon launcher. |
| `manifest.json`, `SHA256SUMS` | Source commit and checksums. Check with `shasum -a 256 -c SHA256SUMS`. |

[Install a release](https://github.com/larsboes/minecraft-config/blob/main/docs/releases.md#install-a-release) has the commands. You need no source checkout.

GitHub built these files from the tagged commit. They are free of charge.

**Licences:** our own work is under the MIT License (`LICENSE`). The shader is a fork of Softlight, based on Mellow by TheCMK, MIT OR Apache-2.0.
The guest ZIP contains Guard Villagers (MIT) and Jade for Horizon, which is **CC BY-NC-SA 4.0: non-commercial use only**.
All mods link Horizon (LGPL-3.0-or-later). `THIRD_PARTY_LICENSES.txt` holds the texts, the source link and the rebuild guide.
See [CREDITS](https://github.com/larsboes/minecraft-config/blob/main/CREDITS.md).

NOT AN OFFICIAL MINECRAFT PRODUCT. NOT APPROVED BY OR ASSOCIATED WITH MOJANG OR MICROSOFT.

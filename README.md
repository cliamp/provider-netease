# NetEase Cloud Music for cliamp

Install this standalone WebAssembly provider with a cliamp build that supports external Wasm providers. The repository includes `netease.wasm`.

You install plugins at your own risk. Review the source and permissions before you approve a plugin.

```sh
cliamp plugins install cliamp/provider-netease
cliamp setup netease
cliamp --provider netease
```

Install `yt-dlp` on the player host. Enter a numeric `user_id` for public playlists or leave it empty for charts. Search uses NetEase Cloud Music. This build does not import private library data from a browser.

## Configuration

Open `cliamp setup` and select **NetEase Cloud Music** under **Provider Plugins**. Press `Ctrl+S` to save. Press `p` to open the provider or `d` to make it your startup source.

Use `[plugins.netease]` in `config.toml` for ordinary settings. `cliamp setup netease` puts secret values in the plugin credential store. Restart cliamp after setup.

| Key | Storage |
|---|---|
| `user_id` | Plugin config |
| `cookies_from` | Plugin config |

The module requests these permissions: `provider`, `http`, `catalog`. Inspect `plugin.json` for all features.

## Build and test

Use Go 1.26.11 and the cliamp CLI. `plugin.json` declares settings and permissions. The build embeds `setup.json` with the form hints and rules. The SDK and service code are in this repository. The build does not need a cliamp checkout.

```sh
make check
cliamp plugins install ./netease.wasm
```

The unit tests use local fixtures and no personal account. To update an installation from GitHub, run `cliamp plugins update netease`.

## License

The source derives from the cliamp provider. See [LICENSE](LICENSE).

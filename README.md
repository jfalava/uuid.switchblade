# UUID Generator for Switchblade

A [Switchblade](https://anoma.ly/switchblade/) plugin, written in [Blood](https://blood-lang.org), that generates and converts UUIDs, ULIDs, and TypeIDs. Results go to the clipboard.

This is an experiment: Blood is pre-alpha, and so is this.

## Install

```sh
switchblade ext install github:jfalava/uuid.switchblade
```

## Usage

Search for `uuid` in Switchblade to see every command. Press Tab on a command to type an argument; without a count, generators return one.

| Command | Argument | Result |
| --- | --- | --- |
| Generate UUIDs | how many (optional, up to 300) | random v4 UUIDs |
| Generate V7 UUIDs | how many (optional, up to 300) | time-ordered v7 UUIDs |
| Generate ULIDs | how many (optional, up to 300) | time-ordered ULIDs |
| Generate TypeIDs | `user` or `user 5` | `user_01h455vb4pex5vsknk084sn02q` |
| Generate V5 UUIDs | a name and a namespace, in a form | the v5 UUID of that name |
| Format UUID | `550e8400e29b41d4a716446655440000` | `550e8400-e29b-41d4-a716-446655440000` |
| Pack TypeID | `user 550e8400-e29b-41d4-a716-446655440000` | `user_2n1t201rmv87aae5j4csam8000` |
| Parse TypeIDs | a TypeID | the UUID inside it |
| View History | | generated ids: copy, paste, delete, or clear |

A v5 namespace is `dns`, `url`, `oid`, `x500`, or any UUID; the plugin remembers the last one.

A batch is at most 300 ids, and the history keeps the latest 50. Switchblade limits how much work a plugin can do at once, and these limits stay inside that budget.

## Build

You need git, the pinned [Blood](https://blood-lang.org) toolchain (see `scripts/plugin.sh`), Clang 16 or later, and `wasm-ld` (from LLD). Native tests on non-Windows AArch64 hosts need Clang 18 or later (Apple Clang 17 or later on macOS).

```sh
scripts/plugin.sh test
scripts/plugin.sh build
switchblade ext install .
```

The script downloads a pinned Switchblade checkout into `.build/` for its plugin library and build script, and defaults to the Blood toolchain pinned in `scripts/plugin.sh` under `~/.blood/toolchains/` unless `SWITCHBLADE_BLOOD` is set.

## License

[MIT](LICENSE).

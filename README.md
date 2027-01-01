# UUID Generator for Switchblade

A [Switchblade](https://anoma.ly/switchblade/) plugin, written in [Blood](https://blood-lang.org/), that generates and converts UUIDs, ULIDs and TypeIDs. Search for `uuid` to see every command. Results go to the clipboard.

| Command | Type | Result |
| --- | --- | --- |
| Generate UUIDs | how many (optional) | random v4 UUIDs |
| Generate V7 UUIDs | how many (optional) | time-ordered v7 UUIDs |
| Generate ULIDs | how many (optional) | time-ordered ULIDs |
| Generate TypeIDs | `user` or `user 5` | `user_01h455vb4pex5vsknk084sn02q` |
| Generate V5 UUIDs | a name and a namespace, in a form | the v5 UUID of that name |
| Format UUID | `550e8400e29b41d4a716446655440000` | `550e8400-e29b-41d4-a716-446655440000` |
| Pack TypeID | `user 550e8400-e29b-41d4-a716-446655440000` | `user_2n1t201rmv87aae5j4csam8000` |
| Parse TypeIDs | a TypeID | the UUID inside it |
| View History | | generated ids: copy, paste, delete or clear |

Press Tab on a command to type an optional argument. A v5 namespace is `dns`, `url`, `oid`, `x500` or any UUID; the plugin remembers the last one.

A batch is at most 300 ids, and the history keeps the latest 50. Switchblade limits how much work a plugin can do at once, and these limits stay inside that budget.

## Install

```sh
switchblade ext install github:jfalava/uuid.switchblade
```

## Build from source

You need git, Clang 16 or later, `wasm-ld` (from LLD) and [Blood](https://github.com/anomalyco/blood#get-started) 0.0.30. Blood requires Clang 18+ (or Apple Clang 17+) for non-Windows AArch64 targets, such as native tests on arm64 hosts; the wasm32 plugin build keeps the Clang 16 floor.

```sh
scripts/plugin.sh test
scripts/plugin.sh build
switchblade ext install .
```

The script downloads a pinned Switchblade checkout into `.build/` for its plugin library and build script.

## License

[MIT](LICENSE)

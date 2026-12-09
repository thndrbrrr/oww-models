# oww-models

Wake-word models for [openWakeWord](https://github.com/dscripka/openWakeWord), as used by
[Pincer](https://github.com/thndrbrrr/pincer).

| Model | Wake word | File | Model card |
|-------|-----------|------|------------|
| `zelda` | "Zelda" | [models/zelda_v5.onnx](https://github.com/thndrbrrr/oww-models/raw/main/models/zelda_v5.onnx) | [zelda_v5.md](models/zelda_v5.md) |
| `zelda` | "Zelda" | [models/zelda_v4.onnx](https://github.com/thndrbrrr/oww-models/raw/main/models/zelda_v4.onnx) | [zelda_v4.md](models/zelda_v4.md) |

`models/SHA256SUMS` lists each file's SHA-256; check a download with
`sha256sum -c SHA256SUMS` (on macOS, `shasum -a 256 -c SHA256SUMS`).

## Adding a model or version

A published file never changes: a new version gets a new name, `NAME_vN.onnx`. Put it in
`models/` with its model card, `NAME_vN.md`, run `./checksums.sh`, and commit them. Then give
Pincer the file's name, URL and SHA-256 in `src/earwig_pincer/models.py`.

## License

The models are licensed under
[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (see `LICENSE`). You
may use, share and adapt them, but:

- **Attribution:** credit this repository and link to the license.
- **NonCommercial:** not for commercial use.
- **ShareAlike:** a model derived from them, e.g. fine-tuned, must be under the same license.

They're trained with a variation of openWakeWord's training pipeline, on data some of which is licensed for
non-commercial use only, as openWakeWord's own models are. The license covers the models only;
Pincer, which runs them, is GPL-3.0-or-later, and the GPL doesn't cover them.

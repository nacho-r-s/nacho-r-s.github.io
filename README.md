# nacho-r-s.github.io

Personal portfolio: one static page (`index.html`) with no build step and no dependencies.

## Publish on GitHub Pages

1. Create a public repository named **`nacho-r-s.github.io`**.
2. Put every file from this folder in the root of that repository and push it.
3. In the repository, open **Settings → Pages** and set **Source** to "Deploy from a branch", branch `main`, folder `/ (root)`.
4. After a minute or so the site is live at `https://nacho-r-s.github.io`.

## Add the project clips

Each project card plays a short silent loop while it is on screen. Until you add a clip, the card shows its title, or its poster image if you add one.

Make a clip from any of your project videos (needs ffmpeg):

```bash
./make-clips.sh atlas-engine ~/Videos/atlas_demo.mp4 12 8   # start at 0:12, 8 seconds
```

That writes `assets/clips/atlas-engine.mp4` and `assets/posters/atlas-engine.webp`. Commit both.

| Card | Slug |
|---|---|
| Atlas Engine | `atlas-engine` |
| Twin Stones: The Journey of Bukka | `twin-stones` |
| Ray Casted Tunnel | `ray-casted-tunnel` |
| Project Manhattan | `project-manhattan` |
| Procedural Cave Generator | `cave-generator` |
| Sound Project | `sound-project` |
| Global Game Jam 2021 | `game-jam-2021` |
| Space Heroes | `space-heroes` |
| Puzzle Game | `puzzle-game` |
| Materials & Landscape | `materials-landscape` |
| Joysticks Game | `joysticks-game` |
| Streets of Rage | `streets-of-rage` |
| Super Crate Box Clone | `super-crate-box-clone` |
| Structur | `structur` |
| Agilex | `agilex` |

For a project that has screenshots but no video, just save a 16:9 image as `assets/posters/<slug>.webp` (or convert it: `ffmpeg -i shot.png -vf scale=640:-2 assets/posters/<slug>.webp`).

Tips: 6–10 seconds that loop cleanly work best. Keep each clip under about 2 MB.

## Still to fill in (search `index.html` for `[`)

- One line each on your work at Binkies3D and Abstraction Games
- Your university name and the years for both qualifications

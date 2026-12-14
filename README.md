# Snowlogging

A Minecraft Java Edition datapack (26.3+) that lets snow sit on blocks that normally can't hold it:

- **Fences, walls and fence gates**: snow at the base
- **Bottom slabs and bottom stairs**: snow on top

## How snow gets there

- Place one of those blocks into a 1-layer snow patch: the snow stays.
- Right-click the block with snow layers (within 3 blocks).
- Snowfall: in snowy biomes, while it snows, exposed blocks collect snow over time.
  Turn this off with `/scoreboard players set #snowfall snowlog.cfg 0`.

## Removing snow

- Hit it, like normal snow. Using a shovel drops a snowball.
- Or sneak while holding a shovel and looking at it.

## Install

1. Download the zip from the [latest release](../../releases/latest).
2. Put it in your world's `datapacks` folder.
3. Run `/reload` in the world.

## Notes

- The snow is drawn with block display entities, because datapacks can't add real block states.
- Shader packs light entities differently from blocks, so the snow can stand out with shaders on.

## Releasing

Publish a GitHub release; the workflow zips `datapack/` and attaches `snowlogging-<tag>.zip` to it.

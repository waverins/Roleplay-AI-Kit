# Roleplay AI Kit

Three Claude skills for long roleplays: one runs the scene, one remembers the story, and one fixes scenes that went wrong.

Long AI roleplays tend to break in the same ways. The AI writes your character for you, forgets what happened, warms up too fast, or ends every scene with a tidy little lesson. This kit is built to stop that.

## What's inside

| Skill | What it does | Say something like |
|---|---|---|
| **roleplay-partner** | Plays the narrator, the world and every other character. You play only your persona. | "let's rp", "surprise me", "be my GM" |
| **story-bible** | Researches a series or tracks your own world, then saves progress so a new chat can pick up the story. | "make a bible for...", "save our progress" |
| **scene-redo** | Rerolls, fixes, rewinds or branches a scene. | "redo", "too fast", "go back to when..." |

There's also:

- [`STYLE-CARD.md`](STYLE-CARD.md): a fill-in card for how you like to play. It overrides the skills' defaults.
- [`examples/the-ninth-bell.md`](examples/the-ninth-bell.md): a finished story bible for an original world. You can start playing from it.

## Install

### Claude app

1. Download the `.skill` files from [`downloads/`](downloads).
2. Add each one as a skill in Claude's settings.

### Claude Code

```bash
claude plugin marketplace add waverins/Roleplay-AI-Kit
claude plugin install roleplay-kit@roleplay-kit
```

## Start playing

1. Fill in the style card and paste it into a new chat. You can skip this and just play.
2. Pick a way in:
   - **Random start:** "Let's roleplay. Surprise me."
   - **A series you like:** "Make a story bible for [series], starting at [arc]. I play [persona]."
   - **The example world:** attach `examples/the-ninth-bell.md` and say "Open the first scene."
3. Steer at any time with `((double brackets))`, for example `((make her angrier))`.
4. Before you move to a new chat, say "save our progress".

## Rules the kit follows

- Your persona's words, actions, thoughts and feelings are yours. The AI never writes them.
- Characters want things of their own. They push back, lie, and hold grudges.
- Something changes for good within every few replies.
- Scenes stop while they're still tense.
- Facts about a series are looked up, and anything that couldn't be confirmed is marked.

The list of AI writing habits in `roleplay-partner` draws on [StoryScope](https://arxiv.org/abs/2604.03136), a 2026 study comparing human and AI stories.

## Status

This is an early version. It's written for Claude, and hasn't been tested with other models.

## Contributing

Bug reports and pull requests are welcome. The most useful report is a short piece of a scene that went wrong, plus what you wanted instead.

If you share a story bible:

- Write summaries in your own words.
- Keep quotes to a line or two, with the episode or chapter.
- Leave out scripts, full dialogue and lyrics.

After you edit a skill, run `bash build.sh` to rebuild the files in `downloads/`.

## License

[MIT](LICENSE). Series and characters you roleplay with belong to their owners. This project isn't affiliated with them or with Anthropic.

# meet-rec

Record Google Meet, Zoom or any other call on Linux from the terminal, then turn it into a transcript that shows who spoke and when.

Your mic and the computer's sound are saved as separate tracks. That is how the transcript knows which words are yours. No bot joins the call and no browser extension is needed.

Site: https://osamarehman.github.io/meet-rec/

## Use

```sh
meet-rec start
meet-rec status
meet-rec stop
meet-rec transcribe            # the newest recording
meet-rec transcribe file.mka   # a specific one
```

Recordings go to `~/Videos/Meetings`, named by start time: `Meet 2026-01-15 14-00-00.mka`. The transcript is saved next to the recording as Markdown.

A desktop notification appears when a recording ends for any reason, so you notice if it stops early.

Tell the other people you are recording. Many places require their consent.

## What you get

One `.mka` file with three synced tracks:

| Track | Content |
|---|---|
| 1 | Everyone, mixed. Players open this one. |
| 2 | Your mic |
| 3 | Everything the computer plays |

And a transcript with clock time and position in the recording (made-up example):

```
**14:00:39 [00:39] Me:** Hi, can you hear me?

**14:00:41 [00:41] Others:** Yes, loud and clear.
```

## Requirements

- Linux with systemd and PipeWire or PulseAudio (`pactl`)
- `ffmpeg`, `curl`, `python3`
- For transcripts: an OpenAI API key. OpenAI bills you for usage.

Tested on Bazzite (Fedora Atomic) with PipeWire.

## Install

```sh
git clone https://github.com/osamarehman/meet-rec.git
cd meet-rec
./install.sh
```

No root needed. It copies two scripts to `~/.local/bin` and creates `~/.config/meet-rec.conf`.

## Settings

Edit `~/.config/meet-rec.conf`. Every line is optional.

| Setting | Default | Meaning |
|---|---|---|
| `DIR` | `~/Videos/Meetings` | Where recordings go |
| `MIC` | system default | Mic name from `pactl list short sources` |
| `ME`, `OTHERS` | `Me`, `Others` | Names in the transcript |
| `OPENAI_KEY_FILE` | empty | File that contains your key. `OPENAI_API_KEY` works too. |

## Privacy

Recording is local. Nothing is uploaded until you run `meet-rec transcribe`, which sends tracks 2 and 3 to OpenAI.

## Limits

- Wear headphones. With speakers, your mic also picks up the others and their words appear twice.
- Track 3 holds all computer sound, including music and notifications.
- Keep the same output device during the call. Sound moved to another device is not recorded.
- Everyone on the far side shares one label. Two remote speakers are not told apart.
- Audio only, no video.
- It is a machine transcript. Names, numbers and technical words can be wrong, and times can be off by a few seconds.

## How transcription works

Each voice track is cut at pauses about every five minutes. The parts are sent to `gpt-4o-transcribe-diarize` at the same time and merged by time. Silent parts are skipped, because speech models tend to invent words for silence. If a part fails three times, the rest is still saved as `... transcript INCOMPLETE.md` with the gap marked.

A meeting of 14 minutes 35 seconds took 2 minutes 23 seconds.

## Extra: fixed webcam framing

`camera/81-brio-look.rules` is an example udev rule for a Logitech Brio. It sets the picture and crops to your face on the camera itself, so Meet, Zoom and every other app get the framed picture. Change the numbers for your desk.

## Uninstall

```sh
./uninstall.sh
```

Recordings and settings are kept.

## License

MIT

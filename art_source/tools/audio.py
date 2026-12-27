"""Turns the unpacked OfficeWars_Audio_Pack into game sounds. Needs ffmpeg.
python art_source/tools/audio.py <unpacked pack folder>      (run from the project folder)
"""
import re, subprocess, sys
from pathlib import Path

LOUDNESS = -15  # LUFS, the same for every announcer line
OUT = Path("assets/audio")

# game sound: file in the pack. The first four files hold each other's lines (checked with speech recognition).
VOICES = {"fight": "quarter_one", "quarter_1": "quarter_two", "quarter_2": "final_quarter", "final_quarter": "fight",
          "ko": "ko", "time_up": "time_up", "perfect": "perfect", "you_win": "you_win", "you_lose": "you_lose"}
MUSIC = {"title": "opening_title", "arena_corner_office": "corner_office_stage_loop",
         "victory": "victory_jingle", "defeat": "loss_jingle"}


def ffmpeg(*args):
    return subprocess.run(["ffmpeg", "-hide_banner", "-nostats", "-y", *map(str, args)], check=True, capture_output=True, text=True).stderr


pack = Path(sys.argv[1])
for name, source in VOICES.items():
    file = pack / "announcer" / (source + ".wav")
    loudness = float(re.findall(r"I:\s+(-?[\d.]+) LUFS", ffmpeg("-i", file, "-af", "ebur128", "-f", "null", "-"))[-1])
    # Trim endings more gently than beginnings, or the "t" of "Fight!" is lost.
    trim = "silenceremove=start_periods=1:start_threshold=%ddB:start_silence=0.02,areverse"
    ffmpeg("-i", file, "-af", f"volume={LOUDNESS - loudness}dB,alimiter=limit=0.8:level=0,{trim % -38},{trim % -52},afade=t=in:d=0.01",
           "-ac", 1, "-ar", 44100, OUT / "announcer" / (name + ".wav"))
for name, source in MUSIC.items():
    # Tiny fades remove the click where a loop joins; the length must stay exact.
    fade = "afade=t=in:d=0.002,areverse,afade=t=in:d=0.005,areverse"
    ffmpeg("-i", pack / "music" / (source + ".wav"), "-af", fade, "-c:a", "libvorbis", "-q:a", 4, OUT / "music" / (name + ".ogg"))

# Take over Oxi Controller

1. Read `momentaryupdates.md` (his words), then `RESEARCH.md`, then MANTRA_MANIFEST `modules/oxi-e16.md`.
2. The E16 is on USB with three CoreMIDI ports: SysEx and Remote Mode on **USB1** ("OXI E16 Port 1"); ring values as
   plain CC on **USB2/USB3** on the knob's own channel.
3. The Pixel 7 camera (Mantra Manual Camera) looks at the E16: `adb -s 41241FDH2S10SJ exec-out screencap -p` shows the
   device's rings and screen. Use it instead of asking Marko to look.
4. Always end a Remote Mode test with `build/e16looks exit`, or the E16 stays blank and Live loses it.
5. Open: why the ACK (`06 53`) is not recognised (the device does enter) — see LESSONS 1.

## v18 (26.10.2026): prompt, chat, Settings

The note field is now the knob's **prompt**. A chat per knob (app/Chat.swift) asks Claude whether the app can do
what the prompt says, against the catalogue of TURN/PUSH roles. Settings (app/Keys.swift) holds the Anthropic key by
file picker, using the Keyring parser of MANTRA_MANIFEST, and the model family (newest model resolved from
/v1/models). How it works and why Opus is the default: README, "The Anthropic key and the chat". Tested from the
Terminal with `--import` and `--ask` on Haiku, Sonnet and Opus. The window itself has not yet been tried by Marko.

## v19–v24 (26.10.2026): verdicts, ZOOM, fixed numbers, own screen, pages, profiles

- **v19:** the chat has four verdicts (possible / partly / buildable / impossible). The system prompt lists the routes the app can be extended through.
- **v20:** ZOOM is a turn role. It is sent straight to AbletonOSC on 11000, because the A1 router on 11002 is missing when a1_ears.py holds 11001 (see LESSONS). The handler is in AbletonOSC view.py, and a copy is in tools/AbletonOSC-view.py.
- **v21:** knob i on page p sends CC/note (p·16+i) mod 112 + 1 on channel (p·16+i)/112 + 1, giving 112 pages. The TURN/PUSH columns carry ✎ for Marko's own words. Each ring has a colour and an intensity.
- **v22:** app/Screen.swift draws the 128×64 framebuffer: two 5-letter lines a knob, and Live's answer shown big for 2 s.
- **v23:** tap Shift twice for the page turner (Marko's name, 26.10.2026; v25 makes knob 16 red). Knob 16 turns the pages, pushes 1–15 jump to a page, Shift twice exits.
- **v24:** PROFILES… → PLACE puts a profile on a page. Page names are kept in layout.json, loaded at start.
- **Test door** (UDP 11012): `turn N STEP`, `push N`, `release N`, `shift 0|1`, `present`, `role N ROLE`, `nav`, `place NAME PAGE`.
- **Open for Marko's hand:** the picker and PLACE on the E16, a real MIDI Map in Live with the new numbers, and the ring colours.

## v27 (29.10.2026): E16 FOR DAVINCI RESOLVE

app/Resolve.swift: ResolveMixer (Python through the DaVinci Resolve Actions router, POST 127.0.0.1:8940/run, its
`result`) and the Engine extension (resolveTurn, resolvePress, resolveCells, resolveRings, resolveRefresh). Engine hooks
when `resolveMode`: heard() (turns/pushes; Shift and the page turner kept), drawLabels, flushRings, goTo (refresh).
App.swift: --resolve or a bundle identifier with "resolve" turns it on, refresh every 2 s. build.sh copies the app as
"E16 for DaVinci Resolve (Mantra).app". Resolve facts (measured on his timeline): SetTrackEnable / SetClipEnabled answer
False for audio, so MUTE/SOLO turn the clips down to −100 dB and give back their own levels (kept in the mixer);
AudioVolume is dB, AudioPan −100…100. No Mackie Control in Resolve 21.1; no level meters in its scripting.
Test door: knob numbers are 1-based for turn and push (push 9 = knob 9 = SOLO of the third track).

## v31, 31.10.2026: the first row ON OFF … name … TOP PERMISSIONS ✕

`TopRow` in app/App.swift above both views; TOP in UserDefaults "onTop" (each bundle its own); PERMISSIONS moved there
from the button row; ✕ closes the window only (the app no longer quits with its last window; OFF quits). Accessibility
identifiers `off`, `top`, `permissions`, `close`: a build can quit a running copy through `off`.

## v32, 31.10.2026: press = note, turn = CC
Resolve.swift resolveTurn: a turn never calls setSolo/setMute (only resolvePress does); knob 1 turned = scrollTimeline
(12 frames a click, 1 with Shift; pending turns added up while Resolve answers; ResolveMixer.movePlayhead). Tested via the
test door (UDP 11012 "turn 1 3"): +36 frames. Found: Ableton Live Actions' MIDI to key stroke row 1 (CC 1 on "Port 1" =
System volume) also hears knob 1 and moves the Mac's volume: two apps on one E16 port.

## v34, 31.10.2026: MIDI to keyboard
app/ResolveHotkeys.swift: Marko's keyboard profile (keyboard.preset.xml, a Qt data stream, re-read on change) + the knob map
~/.config/e16-resolve-map.json (knob -> press/right/left action id; first layout written on first use) -> the key posted to
Resolve's pid; the screen "(Play/Stop) SPACE" or "(Solo Tracks) NO KEY"; missing ones in ~/.config/e16-resolve-missing.json.
Unmapped knobs/directions keep the mixer (volume, pan, knob 1's playhead). tools/resolve_keys.py = the same reader in Python.


## From the former README (9.11.2026)

# DJ Mantra Ableton Remote for OXI E16

**The OXI E16 as the Mac's own controller for Ableton Live.** (Marko, 26.10.2026: "can you name this project DJ Mantra
Ableton Remote for Oxi E16?") The app holds the E16 in Remote Mode and is its brain: every knob has a setup (name,
colour, what a turn sends: CC, channel, range, speed; what a push does: toggle or momentary, a note or a CC), the
rings and the screen are drawn from the values, and the result goes to Live through the app's own MIDI port
**"DJ Mantra Remote"**. Setups are saved and recalled. **PRESENT THE OXI** is the light show: the sixteen knobs as a
4 × 4 picture, 22 pictures crossfading in turning colours, the same picture on the screen. The app's name is on the
E16's screen at every start, its signature.

- App: `./build.sh` → /Applications/DJ Mantra Ableton Remote for OXI E16 (Mantra).app (v1, signed "Mantra Apps").
- Tool: `build/e16looks seed | list | show NAME | cycle 4 | present [s] | exit`.
- Setups: ~/Library/Application Support/DJ Mantra Ableton Remote/setups/<NAME>.json.

---

# Oxi Controller

A Mac app (Swift) for the **OXI Instruments E16**: presets the E16 can load to drive **Ableton Live**, with every change
reaching the device at once (the OXI App edits a copy and needs a "send scene"). In the star under **Ableton Live**.
Requests word for word: `momentaryupdates.md`. What is known about the device and where it comes from: `RESEARCH.md`
and MANTRA_MANIFEST `modules/oxi-e16.md`.

## What works (26.10.2026)

- **Looks: store and recall the device's visible side.** `tools/e16looks` (Swift, CoreMIDI) keeps looks as JSON in
  `~/Library/Application Support/Oxi Controller/looks/` — a 16-character title, sixteen 4-character labels, sixteen
  rings (RGB 0-127 and how much is lit) — and puts one on the E16 through **Remote Mode** (SysEx on USB1:
  `06 55` enter, `06 03` labels, `06 04` rings, `06 00` exit). Proven through the camera: OCEAN and LIVE MIX recalled,
  rings and screen changed at once.
- **A moving picture:** `tools/e16wave` sends plain CC 1-16 on USB3 (a sine around the rings) — the camera's stress test.

Build: `swiftc -O Sources/E16/E16Remote.swift tools/e16looks/main.swift -o build/e16looks`, then
`build/e16looks seed | list | show NAME | cycle 4 | exit`. `exit` gives the device back to its scene: without it the
E16 stays blank.

## The Anthropic key and the chat

*(v18, 26.10.2026.)* Every knob has a **prompt**: in the LIST view, the field where the note used to be. Write in
your own words what the knob should do and press Return. The CHAT beside the knobs opens and Claude answers.

**What Claude answers.** The app gives Claude a catalogue of everything a knob can do today (the TURN and PUSH roles of
the knob's SETUP) and asks for one of three verdicts:

- **POSSIBLE**: the roles that do it, with an **APPLY** button that sets them on the knob.
- **PARTLY**: what works now, and under *To make it possible* what is missing.
- **NOT YET · CAN BE BUILT** *(v19)*: the app cannot do it today but can be extended. Claude names the route: a new
  AbletonOSC handler on Live's API, acting as a Mackie Control unit, a Live keyboard shortcut, or MIDI Map.
- **IMPOSSIBLE**: only when no route can do it at all (Live exposes nothing for it, or the E16 cannot), and why.
  *(v18 called the zoom "impossible"; Marko: "it is possible ... with the Mackie protocol". v19 makes the difference.)*

Nothing Claude writes runs by itself. The app accepts only roles from its own list and changes a knob only when
APPLY is pressed. Answer back in the chat to go another round. Each knob keeps its own conversation (CLEAR starts
again), stored in `~/Library/Application Support/DJ Mantra Ableton Remote/chats.json`.

**Settings (⌘,).**
- **Choose key files…** opens the file dialog, several files at once. The files can be ordinary notes with other text
  in them: the key is found by its shape (`sk-ant-…`), and the words beside it become its title. This is the Keyring
  parser of MANTRA_MANIFEST `modules/keyring.md` §4, §6b and §10d.
- The keys picked are stored with their titles in `~/Library/Application Support/DJ Mantra Ableton Remote/keys.txt`
  (keyring v1 format, permissions 0600), never in this repository. A radio chooses the key in force. On screen a key
  is named only by its position and title, never shown.
- **The order a key is looked for:** `ANTHROPIC_API_KEY` in the environment, then the keys picked in Settings, then
  `keyring get anthropic`, then the notes in `~/Downloads/API` (files named Claude or Anthropic first).
- **Model:** Opus, Sonnet or Haiku. The app asks the API (`GET /v1/models`) for the newest model of that family once a
  session, so no model version is written in the code (`modules/model-names.md`).

**Which model** (measured 26.10.2026, the same three questions on each):

| | Simple ("turn = parameter I clicked, push = play/stop") | Tempo | Hard ("record a take, loop the last N bars") | Per question |
|---|---|---|---|---|
| Haiku 5.5 | right, 4.8 s | right, 6.6 s | "impossible", one confused sentence | ~0.05 cent |
| Sonnet 5.5 | right, 4.2 s | right, 7.5 s | "impossible", contradicts itself on loop length | ~0.7 cent |
| **Opus 5.5** | right, 4.8 s, suggests renaming the knob | right, 7.2 s, and advises a narrow tempo range | **"partly", accurate: map record by MIDI, loop by a new role** | ~1.5 cents |

Opus is the default. The point of the chat is an honest *possible / impossible*, and that is where Opus was clearly
better, at about a cent and a half a question.

**From the Terminal** (the same code as the window):

    "DJ Mantra Ableton Remote for OXI E16 (Mantra).app/Contents/MacOS/DJMantraAbletonRemote" --import ~/Downloads/API/HAIKU-KEY.txt
    "DJ Mantra Ableton Remote for OXI E16 (Mantra).app/Contents/MacOS/DJMantraAbletonRemote" --family opus --ask 6 "Turning this knob should change the tempo."

`--ask` opens no window and leaves the E16 alone. Little Snitch asks once whether the app may reach `anthropic.com`;
allow that domain.

## ZOOM (v20, 26.10.2026)

The TURN role **ZOOM** zooms the timeline of Live's arrangement: to the right zooms in, to the left zooms out. It
uses Live's own `Application.View.zoom_view`, the same call Live's Mackie Control script makes for Zoom + the
cursor keys, through a handler added to AbletonOSC (`/live/view/zoom_arrangement`, copy in `tools/AbletonOSC-view.py`).
Knob 15 has it. Tested in Live 12.4.6 on "01 Jai Ganesha Pahi Mam": four steps left went from bars 21–121 out to
1–673, two steps right came back in to about 33–289.

## Pages, fixed numbers, your own words, the ring (v21, 26.10.2026)

- **Fixed numbers.** Knob 1 turns CC 1 and pushes note 1, knob 16 is CC 16 and note 16. Page 2 goes on from 17, and so
  on. The numbers can no longer be changed; only the ring's colour and intensity, the name and the role can.
- **The last page.** A MIDI channel has 128 CC and 128 note numbers. CC 0 is bank select, and CC 120–127 are MIDI's
  channel mode messages (all notes off, reset controllers…), which a knob must never send. So a channel uses 1–112,
  7 pages of 16. After page 7 the numbers start again from 1 on channel 2, and so on through channel 16:
  **112 pages, 1,792 knobs.** The window shows the page, its numbers and its channel.
- **Turning the pages.** ◀ PAGE / PAGE ▶ / FIRST in the window. On the E16, hold Shift and turn knob 16.
- **No help knob.** Knob 16 is an ordinary knob now (Marko: "help is already written in this application").
- **TURN and PUSH columns** in the LIST view. The app writes what each one does; ✎ lets you write your own words over
  it (for example after a MIDI Map in Live: "filter cutoff, Bass"). An empty field gives the app's words back.
- **The ring.** Under RING: thirteen colours (twelve hues and white), any other colour from the colour picker, and the
  intensity from 10 to 100 %.
- Pushes are **momentary** by default: note on when pressed, off when released. Live's MIDI-mapped buttons then flip
  on every press.

## The screen and the page cross (v22, 26.10.2026)

- **The screen** has no title any more: it shows sixteen cells in the knobs' own 4 × 4 order. Each cell has two lines
  of five letters, the turn on top and the push under it. Both lines are yours: SETUP → "Screen, turn line" and
  "Screen, push line". By default they read CC17 / N17, or a word for an app role (TRK / AUTO, TIME / PLAY …). The
  knob just touched is drawn inverted, and Shift shows the values on the top line. The app draws the screen itself in
  a 5 × 7 pixel font (app/Screen.swift), because a system font smears at this size.
- **What Live answers** (TRACK …, ZOOM IN) fills the screen in big letters for two seconds, then the labels come back.
- **The page cross.** Tap Shift twice (within half a second). The rings paint a cross:
  - the two middle knobs of the top row: ▲ the last page in use;
  - of the bottom row: ▼ page 1;
  - the left column's middle two: ◀ one page back;
  - the right column's middle two: ▶ one page on;
  - the four in the middle, white: turn them to flip the pages one by one, push one to leave;
  - the corners stay dark.
  The screen shows PAGE n OF 112. Tap Shift twice again, or push the middle, to go back to the knobs.
- Seen through the Mantra Manual Camera above the E16 (`MANTRA_NDI/scripts`, `mcam snap`; focus 0.5 is sharp at this
  distance).

## Profiles on pages (v24, 26.10.2026)

Marko: *"Each profile can be assigned to the range of pages … I can directly do everything from my device."*

- **A profile** is a saved set of knobs: one page, or several. AUTOMATION is one.
- **SAVE PROFILE** saves the page you are on, under the name in the field. If the page belongs to a run of pages with
  the same name, it saves the whole run. The page then carries that name.
- **PROFILES…** lists every profile, how many pages it has, and where it sits on the E16 now. Choose a page and
  press **PLACE**: the profile is copied onto the E16 from that page on, its knobs renumbered for those pages, and the
  pages take its name ("NAME 1", "NAME 2" when it has several).
- **The layout** is what the E16 holds: every page with its knobs and its name. The app saves it on every change in
  `~/Library/Application Support/DJ Mantra Ableton Remote/layout.json` and loads it at the start. So everything
  placed is played from the device: tap Shift twice, push the page's knob, tap Shift twice, play. When you leave the
  picker, the screen shows the page and its name for two seconds.
- **The page name** can also be written by hand, in the field beside the page buttons.
- Tested 26.10.2026: AUTOMATION placed on page 5 (knob 1 TRK on CC 65). The picker on the E16 showed P1 and P5 named
  AUTOM, P5 inverted, page 5's ring white, pages 1–4 orange, knob 16 orange (seen through the Mantra Manual Camera).

## Next

1. The app itself (Swift, the camera's rail language): looks and presets on a page, edited live.
2. Ableton Live: AbletonOSC (as Ableton Assistant A1 uses it), MIDI, and Mackie Control (MANTRA_MACKIE) — combined, so a
   preset says what each knob does in Live and its ring shows Live's value.
3. A Lua script on the E16 (firmware 1.3) for live colours and labels without Remote Mode's takeover (RESEARCH.md §4).

Third-party knowledge: OXI's Remote Mode sheet; charlesvestal/schwung and charlesvestal/oxi-e16-lua (packing, ACK,
upload protocol). Nothing of theirs is copied into this repository.

## 15.12.2026, v41: the E16 smooth, and one owner (both apps: E16 Ableton Remote, E16 for DaVinci Resolve)
Marko: "E16 control is still stuttering ... slow when I start ... jumpy" / "connect my E16 directly to any application using E16".
Causes found in v40: (1) every click to a slow target (Live over AbletonOSC: nudge_selected_parameter, changeParameter, scrub,
clip pitch; Resolve: a Python script per click) started its own round trip on a global queue: at 25-40 clicks a second they
queued (Live answers on its 100 ms tick), so the value kept moving after the hand stopped and arrived in jumps; (2) every MIDI-role
click redrew the whole screen (1024-byte framebuffer, ~1170 bytes of SysEx) and every Live answer did too: 25-40 KB a second into
the E16 while it should be reading its knobs; (3) the rings waited for a 30 Hz timer and carried all sixteen; (4) the app took the
E16 at launch whoever held it (AAM is the default holder): two apps in Remote Mode, both drawing rings = flicker and jumps.
v41: app/Coalesce.swift (one request in flight per target, the clicks meanwhile summed); Engine.sendScreen (at most 20 a second,
newest wins); rings through kits/e16-badge E16Remote.swift v2 E16RingSender (at once, only changed rings); kits/e16-badge
E16Kit.swift: the E16 badge first in the first row; the app connects only while E16Owner.holds(APP_NAME), lets go without EXIT
when another app is chosen, GIVE BACK holds until CONNECT or a badge click; APP_NAME is "E16 for DaVinci Resolve (Mantra)" in the
Resolve bundle. LED colours also follow the universal light (E16Light). The release now carries resolve.zip too.
Not measured on the device: Live was open with Marko's project (a nudge test would change his parameters) and the E16 was held
by Ableton Live Assistant. Model of the coalescing (30 clicks a second for 1 s, a Live answer every 100 ms): v40 makes 30 requests
and, serialised on the shared answer port, finishes about 2 s after the hand stops; v41 makes about 10 and finishes within one answer (100 ms).
Not done: the E16's SCREEN switch of the light panel (the screen is a framebuffer here, not LABELS) and the tag (EAR / EDR) on the
screen.

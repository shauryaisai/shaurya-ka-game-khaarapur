# Shaurya ka game: Khaarapur (Android app)

**[Download Khaarapur.apk](https://github.com/shauryaisai/shaurya-ka-game-khaarapur/releases/latest/download/Khaarapur.apk)** for Android 8 or newer. Open the file on the phone and allow installing from the browser when asked. The game works without internet. The phone vibrates on crashes, blows, blasts and button presses; turn it off in the pause menu.

Play in a browser instead: https://shauryaisai.github.io/khaarapur/

An original 3D open-world game set in an invented Indian port city. It runs in the browser on a PC (keyboard and mouse) or a phone (touch controls).

Walk around, drive scooters, autos, taxis, trucks, buses and the city metro train, play ten story missions with Hinglish dialogue and voices, do passenger jobs and collect kites.

## Controls

| PC | Phone | Action |
| --- | --- | --- |
| W A S D | Left stick on foot, arrow buttons and pedals in a vehicle | Walk and drive |
| Shift | Push the stick fully | Run |
| Mouse | Drag on the right side | Look around |
| E | Car or door button | Enter or leave a vehicle, use a metro lift, board the train |
| Space | Up arrow or (P) button | Jump, climb (next to a wall or vehicle), handbrake in a vehicle, or dodge in a fight |
| Left click | Fist button | Punch, or shoot with the slingshot |
| Right click or X | Boot button | Kick |
| M | Map button | Open the map |
| P | Pause button | Pause, settings and the list of button symbols |

In a fight, press dodge just before a punch lands (the ring under the opponent turns red), then hit back for a strong counter.

## Climbing

Press Space next to a building, container or vehicle to climb it. W and S go up and down, Space lets go. On a roof, press Space at the edge to climb down. You can ride on top of a moving vehicle. A long fall hurts.

## Crashes

Every vehicle has its own weight and spin. Hits push, turn, dent and sometimes roll the cars over, glass breaks, and a hard hit throws you off a scooter. A car on its roof is set upright again after a moment; press A or D to rock it, or press E next to someone else's. When the engine burns, get out: the car explodes after about six seconds. The G marker repairs everything.

## Metro

Four stations sit above the middle road (M on the map). Stand in the lift on the pavement and press E to go up. The train comes to the station you are waiting at. When it has stopped, press E on the platform to drive it: W to go, S to brake, H for the horn. Stop at a station and hold still to pick up passengers and earn money; the closer you stop to the right spot, the more you earn. Press E at a station to get off. The train runs by itself when you are not driving it.

## How the app is built

The game is in `game`, the Android part in `android`. GitHub Actions builds the APK, tries it on an emulator and puts it under Releases. Each build is signed with a new key, so remove the old app before installing a newer one; this also removes the saved game.

## Credits

- 3D people and motion capture: Microsoft Rocketbox avatars and animations, converted and compressed for this game (MIT License, text below)
- 3D trees: Quaternius (CC0)
- 3D vehicles, all [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). They were simplified, recoloured and cut into moving parts for this game:
  - [LCT 3000 '95](https://sketchfab.com/3d-models/663a0953c038434a918cb85725c88ffa), [Canyon '75 Taxi](https://sketchfab.com/3d-models/9e8f92a215784f3d8aaaaeab1bef54c4), [Lasley '67](https://sketchfab.com/3d-models/1269720ec7b84c899eac77c1d325141e), [Saba V12 '95](https://sketchfab.com/3d-models/3ab977050c334c13b6abb5de078b4957), [Lightbody Lifted '85](https://sketchfab.com/3d-models/67beae18c3d24be68f9c8f0ec382d8e3) and [Riverside '88](https://sketchfab.com/3d-models/8509a7f82665442592627940b7a1cfab) by Daniel Zhabotinsky
  - [Auto Rikshaw](https://sketchfab.com/3d-models/bb66fedb7b4a4abfa81033342febf6a8) by rgbguy
  - [3December 2021 Day 2: Scooter](https://sketchfab.com/3d-models/db9f2f8c6c4f418c9a2ca170ee60a737) by Liberi Arcano
  - [Generic Town Bus](https://sketchfab.com/3d-models/14fe03d792914d51b6c6250b393c44fd) by own.guest
  - [Indian Express Train Passenger Compartment](https://sketchfab.com/3d-models/1e5e4bd92b3b4da092af1ee3c802d3d8) by Prabhu Ram
  - [Train](https://poly.pizza/m/7UGWg1k6Pwp) by Poly by Google
- 3D lift cabin: [Elevator](https://poly.pizza/m/8Yfw9zU245s) by Poly by Google, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/), simplified and given moving doors
- Fighting, climbing and getting up: motion capture from mocap.cs.cmu.edu, free for any use. The data used in this project was obtained from mocap.cs.cmu.edu. The database was created with funding from NSF EIA-0196217.
- Street props, jumping and getting in and out: KayKit by Kay Lousberg (CC0)
- Surface photos: Poly Haven (CC0)
- Hindi speech: Piper voices Pratham and Priyamvada, trained on AI4Bharat data (CC BY-NC-SA 4.0)

Because of the voice licence, use `voices.mp3` for non-commercial purposes only.

- Fonts: Modak and Mukta by Ek Type (SIL Open Font License)

## Licence of the people models and motion capture

MIT License

Copyright (c) 2020 Microsoft

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

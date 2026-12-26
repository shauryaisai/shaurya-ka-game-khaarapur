# Shaurya ka game: Shahdara (Android app)

**[Download the Shahdara app](https://github.com/shauryaisai/shaurya-ka-game-khaarapur/releases/latest/download/Khaarapur.apk)** for Android 8 or newer. Open the file on the phone and allow installing from the browser when asked. The game works without internet. The phone vibrates on crashes, blows, blasts and button presses; turn it off in the pause menu.

Play in a browser instead: https://shauryaisai.github.io/khaarapur/

An original 3D open-world game set in an invented Indian port city. It runs in the browser on a PC (keyboard and mouse) or a phone (touch controls).

Walk around, drive scooters, autos, taxis, trucks, buses and the city metro train, work a digger, crane, dumper, forklift, tractor, ambulance and fire engine, play ten story missions with Hinglish dialogue and voices, do paid jobs and collect kites.

## Controls

| PC | Phone | Action |
| --- | --- | --- |
| W A S D | Left stick on foot, arrow buttons and pedals in a vehicle | Walk and drive |
| Shift | Push the stick fully | Run |
| Mouse | Drag on the right side | Look around |
| E | Car or door button | Enter or leave a vehicle, use a metro lift, board the train, buy chai, pet a dog |
| T | Job button | Start or stop a paid job in an auto, taxi, ambulance or work vehicle |
| B | Phone button | Open the phone: book a taxi ride or take photos |
| I K J L, U O, Y N, X, G | Symbol buttons that appear in the vehicle | Work the arms, hook, bed, forks, plough, water and siren |
| Space | Up arrow or (P) button | Jump, climb (next to a wall or vehicle), handbrake in a vehicle, or dodge in a fight |
| Left click | Fist button | Punch, or shoot with the slingshot |
| Right click or X | Boot button | Kick |
| M | Map button | Open the map |
| P | Pause button | Pause, settings and the list of button symbols |

In a fight, press dodge just before a punch lands (the ring under the opponent turns red), then hit back for a strong counter. People in the street may hit back too, and their neighbours may join in.

## Work vehicles

Orange dots on the big map show where they stand. Most are at the Building Site and Green Farm. Each one shows its own controls on the screen, and its hydraulics really move. Press T inside for its job:

- Digger: scoop sand from the heap and tip it on the green square. Press G to change between the loader and the digger arm.
- Crane: hook the containers and set them down in the blue bays.
- Dumper: load sand under the hopper, drive it to the marker and tip it out.
- Forklift: carry the crates to the yellow squares.
- Tractor: lower the plough and plough the field.
- Fire engine: drive to the fire and put it out with the water cannon.
- Ambulance: fetch the patient and drive to City Hospital.

## Things that break

Street lamps, traffic lights, benches, bins, fences, umbrellas, hydrants and even chai stalls break when a vehicle hits them hard enough. They are repaired after a while when you are away.

## Climbing

Press Space next to a building, container or vehicle to climb it. W and S go up and down, Space lets go. On a roof, press Space at the edge to climb down. You can ride on top of a moving vehicle. A long fall hurts.

## Crashes

Every vehicle has its own weight and spin. Hits push, turn, dent and sometimes roll the cars over, glass breaks, and a hard hit throws you off a scooter. A car on its roof is set upright again after a moment; press A or D to rock it, or press E next to someone else's. When the engine burns, get out: the car explodes after about six seconds. The G marker repairs everything.

## Metro

The metro line runs round the whole city, and the train drives by itself (M shows the line on the map). Stand in the lift on the pavement and press E, or the lift button on a phone, to go up. When the train has stopped, press E at a door to ride along for ₹10. Walk about inside and press E at any station to get off. Press T, or the wheel button, to drive the train yourself: W to go, S to brake, H for the horn. Stop at a station and hold still to pick up passengers and earn money; the closer you stop to the right spot, the more you earn.

## Inside the buildings

Every building has a street door, and every room on every floor is open. Walk through the door, take the stairs, sleep in a bed to get your health back (E), or go out on the roof from the top floor (E). Vivekanand School has classrooms, laboratories, a library, a hall, a basketball court and a playground.

## Phone

Press B or the phone button. The taxi app sends a cab that takes you to the place you choose. The camera app takes pictures and selfies.

## Police

One star means officers on foot and a fast chase. From two stars they also shoot, and they follow you into buildings. Break their line of sight and stay away to lose them.
## How the app is built

The game is in `game`, the Android part in `android`. GitHub Actions builds the APK, tries it on an emulator and puts it under Releases. Each build is signed with a new key, so remove the old app before installing a newer one; this also removes the saved game.

## Credits

- 3D people and motion capture: Microsoft Rocketbox avatars and animations, converted and compressed for this game (MIT License, text below)
- 3D trees and dogs: Quaternius (CC0)
- 3D vehicles, all [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). They were simplified, recoloured and cut into moving parts for this game:
  - [LCT 3000 '95](https://sketchfab.com/3d-models/663a0953c038434a918cb85725c88ffa), [Canyon '75 Taxi](https://sketchfab.com/3d-models/9e8f92a215784f3d8aaaaeab1bef54c4), [Lasley '67](https://sketchfab.com/3d-models/1269720ec7b84c899eac77c1d325141e), [Saba V12 '95](https://sketchfab.com/3d-models/3ab977050c334c13b6abb5de078b4957), [Lightbody Lifted '85](https://sketchfab.com/3d-models/67beae18c3d24be68f9c8f0ec382d8e3) and [Riverside '88](https://sketchfab.com/3d-models/8509a7f82665442592627940b7a1cfab) by Daniel Zhabotinsky
  - [Auto Rikshaw](https://sketchfab.com/3d-models/bb66fedb7b4a4abfa81033342febf6a8) by rgbguy
  - [3December 2021 Day 2: Scooter](https://sketchfab.com/3d-models/db9f2f8c6c4f418c9a2ca170ee60a737) by Liberi Arcano
  - [Generic Town Bus](https://sketchfab.com/3d-models/14fe03d792914d51b6c6250b393c44fd) by own.guest
  - [Backhoe Truck Finished](https://sketchfab.com/3d-models/0a50537f3b2d415cb4bc46aa84ca039a) by katie01bug05
  - [Mobile Crane Animation3](https://sketchfab.com/3d-models/42141d069d8148e3b6eb2d1d803f3596) by Aptronics
  - [Ambulance](https://sketchfab.com/3d-models/1061168f9ec345db81cffb81c17f3649) by RCC Design
  - [CCF](https://sketchfab.com/3d-models/a12a11e501ac4248837cbd56318e5245) by Artyotrix
  - [Tractor](https://sketchfab.com/3d-models/278fc1e0516c401eba358d3aa2e55635) by le0tard
  - [Dump Truck](https://sketchfab.com/3d-models/781c616da8f44982a59cb3fc3fa67f98) by ElectroNick
  - [Forklift Truck](https://sketchfab.com/3d-models/1567f5f71c1a40eebe487b1b8f570250) by kray3d
  - [Indian Express Train Passenger Compartment](https://sketchfab.com/3d-models/1e5e4bd92b3b4da092af1ee3c802d3d8) by Prabhu Ram
  - [Train](https://poly.pizza/m/7UGWg1k6Pwp) by Poly by Google
- 3D lift cabin: [Elevator](https://poly.pizza/m/8Yfw9zU245s) by Poly by Google, [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/), simplified and given moving doors
- Fighting, climbing, getting up and serving chai: motion capture from mocap.cs.cmu.edu, free for any use. The data used in this project was obtained from mocap.cs.cmu.edu. The database was created with funding from NSF EIA-0196217.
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

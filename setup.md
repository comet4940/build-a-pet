---
layout: default
title: Setting up your board
permalink: /setup/
---

<p class="kicker">Start here</p>

# Setting up your board

Do this once, before session 1. It takes about 30 minutes. After that, you just plug in and code.

We wrote this after setting up our own board, so it covers every snag we hit and every question we had along the way.

<p class="note"><b>The short version:</b> use Chrome. Burn the firmware with M5Stack's WebBurner. Give it your 2.4 GHz Wi-Fi. Unplug and replug the board. Link it to UiFlow2 with the access code and a nickname. Send pictures over USB.</p>

## What you need

- **M5StickC Plus SE**, the board
- **A USB-C cable that carries data.** Many cables only charge. If your computer can't see the board, swap the cable first.
- **A computer with Chrome or Edge.** Safari and Firefox can't talk to USB devices from a web page.
- **Wi-Fi on 2.4 GHz.** The board can't join a 5 GHz-only network. If your router shows two names, like "Home" and "Home-5G", use the one without 5G.
- **A free M5Stack account.** You'll make one in step 1 or step 4.

## Step 1: Put UiFlow2 on the board

The board arrives with a factory demo that shows "RTC Time." That demo gets replaced in this step, and nothing on the board needs saving.

1. Plug the board into your computer.
2. Open **[burner.m5stack.com](https://burner.m5stack.com/)** in Chrome. This is M5Stack's WebBurner.
3. Find the firmware called **UIFlow2.0 StickC Plus (SE)**.
4. Click **Select COM**. Chrome shows a list of ports.
    - **Mac:** pick **M5stack (cu.usbserial-…)**. Ignore the Bluetooth and debug-console ones.
    - **Windows:** pick the new **COM** port that appears when you plug the board in.
5. Click **Configuration** and fill in the form (see the next section). Then click **Save**.
6. Click **Burn**. It takes a minute or two. Don't unplug the board until the console says **Burn successfully**.

> **Use the WebBurner, not the M5Burner app.** M5Stack is shutting down the M5Burner desktop app on January 1, 2027. On a Mac, the app also gets blocked with an "Apple could not verify" warning. The WebBurner needs no install and no warnings.

### Filling in the Configuration form

| Field | What to put |
|---|---|
| **WIFI SSID** | Your Wi-Fi name, exactly, capitals included. The 2.4 GHz one. Plain letters only. |
| **WIFI Password** | Your Wi-Fi password. |
| **Timezone** | Your time zone. See the tip below. |
| **SNTP0, SNTP1, SNTP2** | Time servers. The defaults work anywhere. In the US, you can swap in closer ones: `us.pool.ntp.org`, `time.nist.gov`, and `pool.ntp.org`. |
| **Server, Baud rate, Boot Option** | Leave as they are. |

**Timezone tip:** some lists write time zones backwards, so US Pacific time might show as **GMT+8** instead of GMT-8. Pick your best guess. After setup, if the board's clock is wrong by many hours (16, for Pacific time), switch to the other one. The clock matters later, because your pet goes to sleep at night.

### If the burn goes wrong

- **No board in the port list:** try a different USB-C cable first, since most problems are charge-only cables. If that doesn't help, see [Drivers](#drivers) below.
- **It fails partway through:** change **Baud rate** from 1500000 to **115200** and burn again. It's slower but more reliable.

## Step 2: Restart the board

After the burn, the board doesn't always restart properly. You might see the old "RTC Time" screen frozen, or a blank screen.

**Unplug the USB cable and plug it back in.** That's what worked for us.

The board's power button is the small one on the side:

- **On:** press it for about 2 seconds.
- **Off:** hold it for about 6 seconds.

## Step 3: Check the screen

After it restarts, the board should show something like:

```
CLOUD
WIFI OK
SERVER OK
Access Code: xxxxx
Nickname:
```

- **WIFI OK** and **SERVER OK** mean you're connected.
- The **access code** is how you link the board to your account in the next step. Keep it to yourself.
- If Wi-Fi fails, burn again with the right Wi-Fi name and password. The most common causes are a 5 GHz network or a typo.

## Step 4: Link the board to UiFlow2

1. Open **[uiflow2.m5stack.com](https://uiflow2.m5stack.com/)** in Chrome and sign in.
2. Add your device with the **access code** from the board's screen.
3. **Give it a nickname in the same form.** If you leave the nickname blank, UiFlow2 says "invalid nickname" and won't link. Your kid can rename it later. Naming the board is a nice moment in session 1.
4. The board shows up as **StickC-Plus** with your nickname and **Online: Yes**. The SE uses the StickC-Plus setup in UiFlow2, so that's correct.

If UiFlow2 asks "This operation may delete some blocks", click **Create and save the file**. It only refers to whatever is on the canvas, and saving is the safe choice.

Give the project a name at the top, like `build-a-pet`, and click **Save**.

## Step 5: Run a test program

1. Drag a **Label** from the tool column next to the board picture onto its black screen.
2. Change its text to **Hello!**
3. Click **Run** (▶). "Hello!" appears on the real board within a few seconds.

Good to know:

- **Run is temporary.** The program runs until the board restarts. **Download** saves it onto the board for good. You'll use Download once there's a pet worth keeping.
- **Running an empty project gives a blank screen.** That's normal, not broken.

## Gotchas in the editor

Small things that tripped us up once the board was running:

- **Buttons do nothing.** In the green **Loop** block, the **Update button, touch, etc.** toggle must say **Update**, not "No Update." Long **sleep** blocks inside Loop also make buttons feel slow, because the board only checks them between waits.
- **A label shows its own name**, like "label2". Every label starts with its name as its text. Set its text in **Setup**, or change it in the label's settings.
- **A variable "doesn't work" on the first press.** Variables start empty, not at 0. Give each one a starting value in **Setup**, like **set counter to 0**.
- **Changing a variable doesn't change the screen.** Add a **Set label text** block after the change to show the new value.
- **Old stuff stays on the screen after Run.** Run doesn't fully restart the board, so leftovers from an earlier program can keep drawing. Unplug the board, plug it back in, and Run again.
- **A label says "error" in red.** That's a **Label+**, which loads its text from a web address. With no address, it shows "error." Use a plain **Label** instead.
- **The red LED isn't in the hardware list.** It's on **pin 10**, which isn't in the pin dropdown. Drag a number block from **Math** onto the pin slot and type 10, with mode **OUT**. The LED works backwards: **False (0) turns it on**, and True (1) turns it off. Session 2's teacher notes show how to wrap this in friendly **LED On** and **LED Off** blocks.
- **Only the last note of a tune plays.** The buzzer starts a note and moves straight on. Put a **sleep** a little longer than each note between notes.

## Adding pictures

You'll need this in session 3, when your kid draws their pet. The picture showed in UiFlow2's preview but not on our board until we sent the file over USB.

1. **Make the picture small.** The whole screen is 135 × 240 pixels, and the board has little memory. Big pictures fail without any error. About **120 × 120 pixels, saved as JPG**, works well.
2. **Close the WebBurner tab**, if it's open. Only one tab can use the board's USB connection at a time.
3. In UiFlow2, under the board picture, change **Connection** from Cloud Access Code to **USB**. Pick **M5stack (cu.usbserial-…)** in Chrome's pop-up.
4. Open the **WebTerminal**, then **File**, then **Send File**. Put the picture in the **res/img** folder.
5. Click the Image on the screen preview and pick your file.
6. Click **Run**.

Garbled characters in the WebTerminal, like `f��0x��>`, are normal and harmless.

To close the WebTerminal, click its **X**. The broken-link button disconnects USB, and then you can switch Connection back to Cloud Access Code.

## Charging

Plug the board into the computer or any USB phone charger. It runs and charges at the same time, so it can stay plugged in during sessions. The small battery fills up within about an hour. Hold the power button for 6 seconds to turn it off when you're done.

## Drivers {#drivers}

**You probably don't need one.** On our Mac, Chrome found the board as soon as it was plugged in.

Only install a driver if no board appears in the port list, even with a cable you know carries data:

1. Get the USB driver from M5Stack's [StickC-Plus SE page](https://docs.m5stack.com/en/core/StickC-Plus_SE).
2. On a Mac, check your chip under Apple menu → **About This Mac**.
    - **Apple M1, M2, M3 or M4:** use the **MacOS_ARM64** driver.
    - **Intel:** use the **MacOS_Intel** driver.
3. If macOS asks, allow it in **System Settings → Privacy & Security**. Then unplug and replug the board.

**If a Mac says an app "can't be verified":** click **Done**, not Move to Trash. Then go to **System Settings → Privacy & Security** and click **Open Anyway**. Only do this for files you downloaded from M5Stack's own site.

## Questions we had

**The firmware list shows StickC, StickC-Plus, StickC-Plus2 and StickS3, but no SE. Which one do I pick?**
In the WebBurner, look for **UIFlow2.0 StickC Plus (SE)**. In lists that don't have the SE by name, pick **StickC-Plus**. The SE is the same board without the motion sensor, and no Build-a-Pet lesson needs that sensor.

**How many buttons does it have?**
Two you can program, plus power. **A** is the big button on the front, and **B** is on the side. The **power button** is on the other side, and it isn't for your code.

**Can it understand voice commands?**
It can hear how loud things are, so it can react to claps, whistles and shouting. Session 11 uses this. It can't tell words apart. Understanding words needs a bigger board or a computer doing the listening.

**What about the newer StickS3?**
It's a more powerful board, with a real speaker, a motion sensor, more memory and a bigger battery. It's great for a pet that talks back. But it's thicker (15 mm versus 8.4 mm), so the Build-a-Pet shells don't fit it. The lessons here are written for the Plus SE.

**Where do I get the 3D shell files?**
The [downloads]({{ '/#downloads' | relative_url }}) section has the fit tests and five shell designs. No printer? Many public libraries and tool libraries print for free or very cheaply.

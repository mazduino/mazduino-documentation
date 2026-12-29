# Send a Data Log

Send a data log when the engine does not start, or runs with a problem:
hesitation, stalling, unstable idle or lost power. The data log is sent together
with the tune file as one link.

## 1. Record a Data Log

Connect the laptop to the ECU, then record according to what the engine does:

- **Engine does not start**: make sure the battery is charged, start recording,
  then crank for about 10 seconds.
- **Engine runs but badly**: record while the problem happens.

!!! warning "Never operate a laptop while driving"
    If the problem only happens on the road, take a second person to handle the
    laptop.

### TunerStudio

1. Choose **Data Logging → Start Logging**, then name the file.
2. Crank the engine, or wait for the problem to happen.
3. Choose **Data Logging → Stop Logging**.
4. Save the tune: **File → Save Tune As** (`.msq` file).

Find the log file with **Data Logging → Show DataLog Folder**.

### Mazduino Tuner

While the ECU is connected, data is recorded automatically.

1. Crank the engine, or wait for the problem to happen.
2. Open the **Logger** tab and click **Save** (`.mlg` file).
3. Save the project with **Save** in the toolbar (`.mdt` file).

See [Logger and Real Time](mazduino-tuner-logger.md).

## 2. Upload to mazduino.com/tune

1. First sign in to your account on
   [mazduino.com](https://mazduino.com/auth/login).
2. Open [mazduino.com/tune](https://mazduino.com/tune), click
   **Open a tune file** and pick the `.msq` or `.mdt` file. If it asks for an
   INI, choose or upload the `.ini` file of your ECU firmware.
3. Under **Share this tune**, fill in **Vehicle and engine**, then click
   **Create link**.
4. Click **Open** next to the link.
5. On that tune page, click **Open a log** and pick the log file.
6. Click **Attach log** and wait until it finishes.
7. Click **Copy link**.

!!! warning "Anyone with the link can open it"
    Anyone with the link can view the tune, download the `.msq` file and open the
    log. Click **Stop sharing** when you are done.

## 3. Send the Link to the Shop Chat

Paste the link into the shop chat on [mazduino.com](https://mazduino.com), and
write:

- the board and its revision, for example LITE v0.3;
- the engine;
- the trigger: type and tooth count, crank and cam sensors;
- what happens, and when.

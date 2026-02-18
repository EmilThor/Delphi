# Delphi 6 Shell Runner Example

This is a Delphi 6 VCL sample project with:

- an edit box to enter a command line,
- a **Run Process** button,
- a `RunProcessShell` routine that executes commands through `ShellExecute`,
- shell show mode support (`SW_HIDE`, `SW_SHOWNORMAL`, `SW_SHOWMINIMIZED`, `SW_SHOWMAXIMIZED`).

## Files

- `Delphi6ShellRunner.dpr` - project file
- `MainForm.pas` - form logic and process routine
- `MainForm.dfm` - form design

## How it works

To support full command-line input in one edit box, the app calls:

```pascal
ShellExecute(Handle, 'open', 'cmd.exe', PChar('/C ' + ACommandLine), nil, AShowCmd);
```

Example commands:

- `notepad.exe`
- `dir C:\`
- `ping 127.0.0.1 -n 3`

## Delphi 6 usage

1. Open `Delphi6ShellRunner.dpr` in Delphi 6.
2. Build and run.
3. Type your command line and select a show mode.
4. Click **Run Process**.

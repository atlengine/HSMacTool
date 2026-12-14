# Configuration

Set `HEARTHSTONE_ROOT` in `config.ini` to the directory containing the branch
directories. Use an absolute path or a path beginning with `~/`, without quotes:

```ini
HEARTHSTONE_ROOT=~/Team5/Hearthstone
```

Paths may contain spaces. This setting is shared by the launcher, launcher
generator, branch sync, DBF import, and RefreshOnPlay embedding scripts. The
archive script uses its own archive destination and is unaffected.

Run `provideRefreshOnPlay.command` to copy `RefreshOnPlay.cs` into
`Pegasus/Client/Assets/Editor` in each branch containing a Unity client project.
Existing destination files are left unchanged.

# The two levels

How strict an usher is, is its administrator's choice. There are two levels. A unit runs at the ordinary one unless it is told otherwise, and the ordinary one is right for most places.

| | The ordinary level, `standard` | The extended level, `extended` |
| --- | --- | --- |
| Setting the unit up | A name and a password | A name, a password, and the unit's code |
| A password | 12 characters or more | 16 characters or more |
| A PIN, for a person at the front desk | Six digits | Eight digits |
| Signed in for | Twelve hours | Eight hours |
| Kept signed in on a device | Thirty days, where the box is ticked | Never: the box is not offered |

Everything else is the same at both: signing in is the one way in, a password and a PIN are kept as a hash, five wrong tries hold a name, a person at the front desk has the counter alone ([[The-front-desk]]), and the people are looked after on the page [[People]].

## Which one

**The ordinary level** fits a unit that stands where only the people it is meant for reach it before it is set up: a small office, a small hotel, a home with a proper network, a site whose management network is closed to guests. Whoever opens the new unit first sets it up, and from then on it takes a name and a password. Nothing has to be read off the unit, and nothing has to be typed that cannot be remembered.

**The extended level** fits a unit that others can reach before its administrator has opened it, or a site whose rules ask for more. Setting the unit up then takes a code that only someone with the unit itself, or its files, can read. Sessions are shorter, and no browser stays signed in after it is closed.

The level does not change what a person can do once signed in, and it can be changed later: the people and everything else the unit keeps stay as they are.

## Choosing it

The level is named where the unit is started, in `USHER_SECURITY`. With nothing said it is `standard`. A value that is neither of the two stops the unit from starting, and says so: a mistyped level is never taken for the laxer one.

**A unit installed from a package.**

```sh
sudo systemctl edit evo
```

In the editor that opens, type the two lines

```ini
[Service]
Environment=USHER_SECURITY=extended
```

save, and start the service again:

```sh
sudo systemctl restart evo
```

To go back, `sudo systemctl revert evo` takes the two lines away again; then restart.

**A unit in a container.** The repository's `packaging/docker/extended.yaml` is named after the Compose file, with the unit's code in a file `unit-code` beside it:

```sh
od -An -N6 -tx1 /dev/urandom | tr -d ' \n' > unit-code
chmod 644 unit-code
USHER_VERSION=<version> docker compose -f compose.yaml -f extended.yaml up -d
```

[[In-Docker]] has the rest.

**For a look, from a checkout of the repository.** `USHER_SECURITY=extended scripts/try.sh` runs the usher at the extended level and prints the code.

## The unit's code

<p align="center"><img src="images/set-up-code.png" width="760" alt="The form that sets an usher up at the extended level, with a field for the unit's code"></p>

At the extended level the form that sets the usher up has one more field, **The unit's code**.

| The unit | Where the code is read |
| --- | --- |
| Installed from a package | `sudo cat /run/evo/unit-code`, on the unit. Twelve characters, digits and the letters a to f. The unit makes a new one at every start, and only root and the usher's own account can read it. |
| In a container | It is the code you put into the file `unit-code`. A unit in a container makes none of its own and has nowhere to show one. |

The code is asked once, when the unit is set up, and by nothing after that: people sign in with a name and a password at both levels. Five wrong codes in a row hold the code for fifteen minutes.

A new password that whoever keeps the unit sets on the unit itself takes no code: whoever can run that command can read the code as well. It is held to the level's length of a password, as every password is; on a unit installed from a package the level is named with the command, as [[A-forgotten-password]] shows.

At the ordinary level the unit makes no code, and asks for none.

## How it is held

Each row of the table at the top is held by the repository's tests. A unit installed from a package is run at both levels by [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh): it makes no code at the ordinary level, and at the extended one refuses to be set up without its code, with a wrong one, and with a password of fifteen characters; the command that sets an administrator a new password on the unit refuses fifteen characters too, where it is told the extended level. A unit in a container is run at both by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh).

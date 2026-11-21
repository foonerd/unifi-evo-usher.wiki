# A forgotten password

Nobody can read a password back out of an usher: it keeps a hash, not the password. A lost one is replaced by a new one. Who can do that depends on who else there is.

A PIN is the same, and simpler: a person at the front desk who lost theirs asks an administrator, who presses **Make a new PIN** in their row on **People** and gives them the new one. [[The-front-desk]] has it. The rest of this page is about an administrator's password.

## There is another administrator

They sign in, open **People**, press **Set a new password** in your row, and give you the new one. You sign in with it, and change it to one of your own with **Change my password**. [[People]] has the steps.

This is the reason to have two people on an usher from the start, each with their own name.

## A name is held after wrong tries

Five wrong passwords in a row hold a name for fifteen minutes, and so do five wrong PINs. A name that is held is not a lost password: nothing on the unit is wrong. Wait, and type the right one.

If you do not know it, or cannot wait, a new password lifts the hold at once, whoever sets it: another administrator on **People**, or whoever keeps the unit, on the unit itself, as below.

## There is nobody else

Then the way back in is the unit itself. Whoever keeps the unit gives an administrator a new password there, with one command. The usher is not stopped, and nobody else is touched.

The usher's own program is asked, with the administrator's name. A name of more than one word goes in quotes: `"Anna Maria"`.

**A unit installed from a package.** On the unit:

```sh
sudo /opt/evo/bin/evo-usher-steward --reset-password <name>
```

**A unit run by Docker.** On the machine that runs the container:

```sh
docker exec -it <container> /opt/evo/bin/evo-usher-steward --reset-password <name>
```

**A unit run by Compose.** From the folder the Compose file is in:

```sh
docker compose exec usher /opt/evo/bin/evo-usher-steward --reset-password <name>
```

**A unit run by Kubernetes.**

```sh
kubectl exec -it <pod> -- /opt/evo/bin/evo-usher-steward --reset-password <name>
```

### What it asks

The new password, twice. What you type is not shown.

```text
A new password for Anna:
The same once more:
Anna has a new password, and signs in with it from now on.
Whoever was signed in as Anna is signed out.
```

A password is held to the same as any other: 12 characters or more, 16 at the extended level, and a few words in a row are enough ([[Setting-up]]).

### What happens

- The new password signs in at once. The usher is not started again.
- The old password signs in no longer.
- Whoever was signed in as that administrator is signed out, on every browser, as when a new password is set on **People**.
- A hold that wrong tries put on the name is lifted.
- Everyone else stays as they are, signed in or not, and so does everything else the unit keeps.

Sign in with the new password, and change it to one of your own with **Change my password** if someone else typed it for you.

### What it can say

| It says | What it means |
| --- | --- |
| There is nobody called *name*. The administrators of this usher are: *names*. | The name was mistyped, or is not an administrator's. The names to choose from are listed. |
| *name* works the front desk and signs in with a PIN. An administrator makes them a new PIN on the page People. | The command is for an administrator. Sign in as one, or give one a new password first, and make the PIN on **People**. |
| A password is 12 characters at least; this one has *n*. | Choose a longer one. At the extended level it says 16. |
| The two are not the same. Nothing was changed. | The second typing did not match the first. Run it again. |
| No people are kept in *directory*. | Nobody has set this usher up yet: open its address and set it up ([[Setting-up]]). Or the unit keeps its files somewhere else than the command looked: run it as the unit is run, in its container or with its configuration. |
| The people in *directory* are kept for another account than this one. | Run it with `sudo`. |
| *file* is there, and cannot be read as the people of this usher: *why*. Nothing was changed. | The list of people is damaged or belongs to another account. The command does not write over a file it cannot read: see [the usher cannot read the list of its people](#the-usher-says-it-cannot-read-the-list-of-its-people). |

The command ends with 0 when the password was set, with 1 when it was refused, and with 2 when it was asked wrongly: without a name, for one.

### At the extended level

A unit in a container needs nothing more: the command is told the level as the container is.

A unit installed from a package is told its level where the service is started ([[The-two-levels]]), which a command typed on the unit does not see. Name it with the command, so that the password is held to 16 characters:

```sh
sudo env USHER_SECURITY=extended /opt/evo/bin/evo-usher-steward --reset-password <name>
```

### From a script

Where there is no terminal, the command reads the new password as one line of its input, and asks nothing. Keep the password in a file that only you can read, not on the command line, where it would stay in the shell's history:

```sh
docker compose exec -T usher /opt/evo/bin/evo-usher-steward --reset-password <name> < new-password.txt
```

`docker exec -i` and `kubectl exec -i` take the place of `docker compose exec -T` for a unit run by Docker or by Kubernetes; on a unit installed from a package the line is the one above with `< new-password.txt` after it.

### Who can do this

Whoever can run a program on the unit as root or as the usher's own account, or in its container. There is no page for it and no address on the network that does it, and the usher's pages do not show the command: it starts nothing and listens to nothing. The password is written nowhere but as its hash: not in what the command says, and not in a log.

The package and the Compose file are run on every push to the repository: [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh) gives an administrator a new password on an installed unit, as root and as the usher's own account, and [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) does it in a container run by Compose. The lines for Docker alone and for Kubernetes ask the same program in the same way; they are from the documentation of `docker exec` and `kubectl exec`, and were run on no cluster.

## The usher says it cannot read the list of its people

In the place of the form to sign in, the usher says:

> This usher cannot read the list of its people, so nobody can sign in or set it up. Whoever keeps the unit can put that right on the unit itself.

There is nothing to type and nothing to press. The usher says this when the file it keeps its people in is there, and cannot be read or holds something else than a list of people: it was copied in part, damaged, changed by hand, or given to another account. The usher cannot tell who its people are, so it lets nobody in, and it does not let the unit be set up over the file either. The satellites go on handing out vouchers ([[Satellites]]).

Nothing is lost by it, and nothing is started again. The moment the file reads, the form to sign in is back by itself, and everyone signs in as before.

What to do, on the unit:

1. **Read why.** The usher's log names the file and the reason, once, and never what is in the file. On a unit installed from a package: `journalctl -u evo | grep "people of this usher"`. In a container: `docker compose logs usher`.
2. **The log says `Permission denied`.** The file belongs to another account than the usher's, as after it was put back by root. On a unit installed from a package: `sudo chown evo:evo /var/lib/evo/state/usher/people.json`. In a container the file is put in again so that the image's account, 10001, can read it.
3. **The log says `it is not a file of people`**, with the line and the column where it stops being one. Put back a copy that reads, from a backup of what the unit keeps.
4. **There is no copy that reads.** Then the last resort below is left: the file is taken away, and the unit is set up anew.

The command that gives an administrator a new password does not help here. It refuses a file it cannot read, says why, and leaves the file as it is.

## The last resort: setting the unit up anew

Where the command cannot be run, there is one more way. Whoever has the unit's files takes the list of people away, and the usher asks to be set up again, by whoever opens it next. It happens at once; the usher is not stopped.

It costs more than a new password. Everyone who was signed in is signed out, and every name is gone: the people are added again afterwards. Everything else the unit keeps stays as it is: the controller and its key, the network, the voucher types, the vouchers held, the record of what was handed out, and the satellites, which go on handing out vouchers ([[Satellites]]).

**A unit installed from a package.** On the unit:

```sh
sudo rm /var/lib/evo/state/usher/people.json
```

**A unit in a container.** The image has no shell to remove a file with. A file that holds nobody is put in the place of the list, from the folder the Compose file is in:

```sh
echo '[]' > people.json
docker compose cp people.json usher:/var/lib/evo/state/usher/people.json
```

Then open the usher's address. It shows **Set up this usher**: choose a name and a password, as on [[Setting-up]]. Do it straight away, from the unit's own network: until someone has, whoever opens it first sets it up. A unit at the extended level asks for the unit's code as well: [[The-two-levels]].

Both ways are run on every push to the repository: the first by `scripts/prove-unit.sh` on an installed unit, the second by `scripts/prove-proxy.sh` on a unit in a container.

## What this says about the unit's files

Whoever can write to what the unit keeps can let themselves in, with the command above or without it. That is true of every machine: whoever has the disk has what is on it. Keep the unit, and the volume of a unit in a container, where only its administrators reach them. [[The-least-to-set]] says what else a unit needs.

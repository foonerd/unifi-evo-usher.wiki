# A forgotten password

Nobody can read a password back out of an usher: it keeps a hash, not the password. A lost one is replaced by a new one. Who can do that depends on who else there is.

A PIN is the same, and simpler: a person at the front desk who lost theirs asks an administrator, who presses **Make a new PIN** in their row on **People** and gives them the new one. [[The-front-desk]] has it. The rest of this page is about an administrator's password.

## There is another administrator

They sign in, open **People**, press **Set a new password** in your row, and give you the new one. You sign in with it, and change it to one of your own with **Change my password**. [[People]] has the steps.

This is the reason to have two people on an usher from the start, each with their own name.

## A name is held after wrong tries

Five wrong passwords in a row hold a name for fifteen minutes, and so do five wrong PINs. Wait, and type the right one. If you do not know it, see above: a new password set by another administrator, or a new PIN made by one, also lifts the hold.

## There is nobody else

Then the way back in is the unit itself. Whoever has the unit's files takes the list of people away, and the usher asks to be set up again, by whoever opens it next. It happens at once; the usher is not stopped.

Everything else the unit keeps stays as it is: the controller and its key, the network, the voucher types, the vouchers held, the record of what was handed out, and the satellites, which go on handing out vouchers ([[Satellites]]). Everyone who was signed in is signed out, and every name is gone: the people are added again afterwards.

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

Both ways are run on every push to the repository: the first by [`scripts/prove-unit.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-unit.sh) on an installed unit, the second by [`scripts/prove-proxy.sh`](https://github.com/foonerd/unifi-evo-usher/blob/main/scripts/prove-proxy.sh) on a unit in a container.

## What this says about the unit's files

Whoever can write to what the unit keeps can let themselves in. That is true of every machine: whoever has the disk has what is on it. Keep the unit, and the volume of a unit in a container, where only its administrators reach them. [[The-least-to-set]] says what else a unit needs.

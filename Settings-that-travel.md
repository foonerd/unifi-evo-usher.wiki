# Settings that travel

Two things leave an usher as a file, both from the page **Site**:

| | What it is | What it is for |
| --- | --- | --- |
| **A profile** | The voucher types, and the site's name, time zone, language and logo. No secret, nothing of one unit's own. | Setting a site up once, in the lab, and giving the same settings to the unit on site, or to twenty of them. |
| **A unit, to be moved** | Everything the unit keeps, sealed under a passphrase. | Moving the usher to another machine: from a small computer to a server, from an installed package to Docker. |

<p align="center"><img src="images/site-travel.png" width="900" alt="The page Site: under the site's name and logo, the part Settings that travel, with a profile to export and apply, and the form by which everything is exported under a passphrase"></p>

## A profile

### Export it

On the page **Site**, under **Settings that travel**, press **Export the settings**. The browser keeps a file, `usher-profile-` and the day. It is safe to keep anywhere and to send to a colleague: it holds no password, no key and nobody's name.

### Apply it

On the other unit, an administrator opens the page **Site**, presses **Apply a profile** and chooses the file. The page says what the file holds before anything is done:

<p align="center"><img src="images/site-apply-profile.png" width="900" alt="The form a profile is applied by: the file chosen, and what it holds listed: the site's name, time zone and language, two voucher types by name, and the default type"></p>

Press **Apply**. What happens:

- **It adds and sets.** A voucher type the unit does not have is added. One of the same name is set to what the file says. The file's default becomes the default, and the file's types stand first, in the file's order.
- **It takes nothing away.** A voucher type the unit has and the file does not stays as it is.
- **It says what was refused.** Every setting is held to the same rules as when it is typed on its own page. Where one is refused, the page says which and why, and the rest is applied all the same.
- **The satellites follow.** A screen is told of the new name, logo and voucher types the next time it asks, within half a minute. Nobody visits a screen.

### Give it to a unit when it is started

For many units, or for one that is to come up ready, a unit is started with the profile's file named in `USHER_PROFILE`. It applies the file before it answers anyone, so even the form a person signs in by wears the site's name.

| Where | How |
| --- | --- |
| With Docker | `-v "$PWD/profile.json:/etc/evo/profile.json:ro" -e USHER_PROFILE=/etc/evo/profile.json` beside the rest of `docker run` |
| With the repository's Compose file | A `compose.override.yaml` beside it, with the two lines: [[In-Docker]] |
| From a package | `sudo systemctl edit evo`, then the lines `[Service]` and `Environment=USHER_PROFILE=/etc/evo/profile.json`, with the file put there |

A file is applied **once**. What an administrator changes afterwards stays, through every restart. Put another file in its place, and that one is applied when the unit next starts.

## Moving the usher to another machine

### On the machine it runs on

1. Sign in as an administrator and open the page **Site**.
2. Under **Move this unit**, press **Export everything**.
3. Choose a **passphrase** and type it twice. It is as long as a password is, at least. Type **your own password** once more.
4. Press **Export**. The browser keeps a file, `usher-unit-` and the day.

Whoever has the file and its passphrase has the usher: its people, the key to the controller, its satellites. Keep the two apart, and take the file away from where it was downloaded once the move is done.

### On the machine it moves to

1. Install the usher, or start its container, and open it. It asks to be set up, as every new usher does.
2. Press **Set up from a file**.
3. Choose the file, and type its passphrase. At the extended level the unit's code is asked as well: [[The-two-levels]].
4. Press **Set up from this file**.

<p align="center"><img src="images/set-up-from-file.png" width="760" alt="The form a new usher is set up by, in its other way: the unit's file chosen, and the passphrase of the file"></p>

The usher takes the file in and starts again by itself. The page says so, waits, and then shows the form to sign in. Sign in with a name and a password of the usher that was moved: it is that usher now.

### What comes with it, and what does not

| Comes with it | Does not |
| --- | --- |
| The people, with their passwords and PINs | Who was signed in: everyone signs in once more |
| The satellites, with their PINs, logos and voucher types | |
| The controller and the key to it; the network chosen | |
| The voucher types and the site | |
| The vouchers set aside, and the record of who handed out what | |
| What the usher's certificate is signed by | |

### The satellites, after a move

Nothing is done at a screen. Give the new machine the **name** the old one was reached under, the same address in the screens' browsers, and each screen finds its way by itself: it is refused once, presents the secret it has kept since it was adopted, and goes on handing out vouchers. A browser that trusted the old machine's certificate trusts the new one's, since it is signed by the same authority; behind a proxy it is the site's certificate, as before: [[Behind-a-proxy]].

Stop the old machine before the new one takes its name: two ushers with the same satellites would each count their own vouchers.

## What the page says, and what to do

| The page says | What to do |
| --- | --- |
| That is not the passphrase the file was sealed under, or the file was changed since. | Type the passphrase again. Five wrong ones in a row are held for fifteen minutes. |
| That file holds settings alone, and sets no unit up. | It is a profile. Set the usher up with a name and a password, then apply the file on the page **Site**. |
| That is not a file an usher made. | Choose the file that **Export the settings** or **Export everything** kept. |
| That file was made by a later version of the usher than this one. | Update this usher first: [[Installing]]. |
| That file is a demo's, and a demo does not become a unit. | A demo's file is for a demo: [[A-demo]]. |
| This usher is set up already. Sign in. | A file sets up a new usher only. To give this one settings, apply a profile. |
| What this unit keeps is too long for one file. | Move it by copying its files: [[In-Docker]] says where they are. |

Behind nginx, a proxy of your own has to let a long file through: the example in the repository sets `client_max_body_size`, and yours needs the same line.

## Further

- What a unit is on the network, and where it keeps its files: [[In-Docker]], [[Installing]].
- Who may export and apply: an administrator. Who may set a new usher up from a file: whoever may set it up. [[Who-may-ask]].
- The details, for whoever runs it: [`docs/deploying.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/deploying.md).

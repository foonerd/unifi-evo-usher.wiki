# The site

The page **Site** says what the place the usher serves is called, gives it a logo, and sets the time zone it keeps and the language it speaks. An administrator sets them once. The usher keeps them, and every page, every form and every guest is shown the same.

<p align="center"><img src="images/site.png" width="900" alt="The page Site: the name, the time zone and the language in one form; under it the logo as it stands on a dark page and on a light one, a file to choose, and the buttons Save the logo and Remove the logo. The bar wears the logo and the name"></p>

| | Where it shows |
| --- | --- |
| The name | In the bar, in the browser's tab, on the forms a unit is set up and signed in to by, and above a voucher shown to a guest. |
| The logo | Where the usher's own mark stands, in the bar and on those forms; and above a voucher shown to a guest. |
| The time zone | In every time the pages show: when a voucher was made, when it was handed out, the day a person was added. |
| The language | In every text of the pages, for everyone who has picked no language of their own: [[Languages]]. |

Each is set by itself. A unit with no name goes by the usher's own, "Usher"; one with no logo wears the usher's mark; one with no time zone shows a time as each browser keeps it; one that was given no language speaks English.

## The name

Type it into **Name** and press **Save**. It is one line, 64 characters at most. The bar goes by it at once, and so does the browser's tab.

<p align="center"><img src="images/site-worn.png" width="900" alt="The counter, under a bar that wears the site's logo and its name where the usher's mark and name stood"></p>

Saved empty, the unit has no name of its own again.

## The time zone

Choose it in **Time zone** and press **Save**. The list is the one your browser has of the world's time zones, each by its name, `Europe/Warsaw` for one, with `UTC` at its head. Under the list the page says which zone your own browser keeps.

| Chosen | What a page shows |
| --- | --- |
| A time zone | Every time as a clock there shows it, whichever browser looks. A browser that keeps another zone adds which zone the time is in, as `1 Jan 2026, 01:00 CET`. A browser that keeps the same one adds nothing. |
| **Each browser's own**, the first in the list | Every time as the browser that looks keeps it. This is how a unit starts. |

Set the zone of the place the vouchers are handed out at. Whoever looks at the list of vouchers from elsewhere then reads the times the front desk reads.

Two browsers can call one zone by two names, as `Asia/Kolkata` and `Asia/Calcutta`. The usher keeps the name that was chosen, and a browser that lists the zone under the other name shows the kept one at the end of its list.

## The language

Choose it in **Language** and press **Save**. The list is of the languages the usher speaks, each under its own name.

<p align="center"><img src="images/language-site.png" width="900" alt="The page Site with the field Language, set to Deutsch, and under it the box Use each browser's own language where the usher speaks it, ticked"></p>

Under the list is a box, **Use each browser's own language where the usher speaks it**. It is not ticked on a new unit: a screen nobody has picked a language on speaks the site's.

| The box | What a page speaks |
| --- | --- |
| Not ticked, as a unit starts | The site's language, on every screen nobody has picked another on. |
| Ticked | The browser's own language where the usher speaks it, and the site's language where it does not. A guests' desk with a German browser starts in German, the one beside it in English. |

Either way, a person who picks a language, at the top of the form to sign in or in the bar, gets that one on that screen, and it is the one the screen starts in from then on. A page whose language changes by what was saved opens anew in it at once. [[Languages]] has the whole of it.

## The logo

A logo is a PNG file, 256 KiB at most, and its picture is 1024 by 512 pixels at most. The page says so before a file is chosen.

1. Press **Choose file** and pick the file.
2. The page shows the logo as it will stand in the bar, beside the name, on a dark page and on a light one. Nothing is saved yet, and the bar wears what it wore.
3. Press **Save the logo**. The bar wears it at once.

The logo stands as high as a line of the bar, so a wide one with little room around it reads best. The usher's pages are dark or light as each browser asks, so look at both pictures before saving: a logo with a clear ground stands on both, and one drawn in dark ink alone is lost on the dark page.

The usher keeps the file as it was given, and reads no more of it than it takes to know that it is a PNG, whole and undamaged, and how large its picture is.

**Remove the logo** asks once more, "Remove the logo?". **Yes, remove it** takes it away, and the usher's own mark stands in its place; **No** leaves it.

## What the guest sees

**Show to the guest**, on the counter, puts the voucher alone on the screen under the site's logo and its name:

<p align="center"><img src="images/site-guest.png" width="900" alt="The voucher alone on the screen for the guest: the site's logo and name, the network's name, the square, the code"></p>

A site with neither shows the voucher as before, from the network's name down: [[The-counter]].

## What the forms wear

The form a person signs in by wears the logo and the name, and so does the form a new unit is set up by:

<p align="center"><img src="images/site-sign-in.png" width="760" alt="The form to sign in, wearing the site's logo and name"></p>

So the name and the logo are told to anyone who can reach the unit, signed in or not, and so is the language the site speaks. Put nothing in them that is not for everyone who can reach the unit to see. Nothing else of the site is told to a caller who has not signed in, and nobody who has not signed in changes any of it: [[Who-may-ask]].

## Given where the unit is started

A unit can be given its name, its time zone and its language before anyone has opened it, so that the form it is set up by wears the name already, in that language.

| Where | How |
| --- | --- |
| In Docker | `USHER_SITE_NAME`, `USHER_TIME_ZONE` and `USHER_LANGUAGE` in the `.env` beside the Compose file: [[In-Docker]]. |
| From a package | `sudo systemctl edit evo`, then the lines `[Service]`, `Environment="USHER_SITE_NAME=Parish Hall"`, `Environment=USHER_TIME_ZONE=Europe/Warsaw` and `Environment=USHER_LANGUAGE=de`, then `sudo systemctl restart evo`. The service's own file shows all three as comments. |

They are the first values and no more. A unit goes by them until an administrator presses **Save** on the page; from then on what was saved stands, and a restart with other values changes nothing. While a unit still goes by them, the page says so: "These were given to the unit where it was started. What is saved here takes their place, and stays through a restart."

A value that is no name, no time zone or no language is left out, and the unit starts without it. A language is given by its tag, `en` for English and `de` for German. There is no variable for the logo: it is chosen on the page.

## What the page can say

| Message | What it means |
| --- | --- |
| Saved. | The name, the time zone and the language are kept. |
| A site's name is 64 characters at most; this one has *n*. | Shorten it. The field itself takes no more than 64. |
| A site's name is plain text on one line. | The name held a line break or a character that is none. |
| *name* is not the name of a time zone. One is written as Europe/Warsaw. | What was sent is not written as a time zone's name is. The list on the page offers none like it. |
| *name* is not a language as one is named. One is named as en, de or pt-BR. | What was sent is not written as a language's tag is. The list on the page offers none like it. |
| This file is not a PNG picture. A logo is a PNG file. | The file is of another kind, whatever it is called. Save the logo as a PNG. |
| This file is *n* KiB. A logo is 256 KiB at most. | Make the picture smaller, or save it with fewer colours. |
| This picture is *w* by *h* pixels. A logo is 1024 by 512 pixels at most. | Make the picture smaller. |
| This PNG file is cut short or damaged, and cannot be a logo. | Said when the logo is saved: the file is not whole. Save it anew from the program it was made in. |
| The file did not arrive whole. Choose it again. | The file was damaged on its way to the unit. |
| The logo is saved. | The bar wears it. |
| The logo is removed. The usher wears its own mark. | |
| The change could not be written down, and was not made. | The unit could not write to its disk. Look at the unit: [[Troubleshooting]]. |

Every refusal leaves the site as it was.

## Where it is kept

On the unit, with everything else it keeps, for the usher's own account alone: the name, the time zone and the language in `/var/lib/evo/plugins/org.evoframework.usher.site/state/site.json`, and the logo beside it as `logo.png`, the file as it was given. They are part of what the unit keeps, and go where that goes: into a backup, on to a new machine.

The pages, the forms and the counter all ask one place for them, as a part of the usher of its own: [[How-it-works]].

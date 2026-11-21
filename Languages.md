# Languages

The usher speaks eleven languages, and whoever stands at a screen chooses one before anything else.

| Language | Tag | Language | Tag |
| --- | --- | --- | --- |
| English | `en` | Dutch | `nl` |
| German | `de` | Polish | `pl` |
| Spanish | `es` | Portuguese, of Portugal | `pt` |
| French | `fr` | Russian | `ru` |
| Italian | `it` | Chinese, in simplified characters | `zh` |
| Japanese | `ja` | | |

On the screen each language stands under the name it calls itself, in its own letters.

The translations were made for the usher, and not every one has been read by someone whose language it is. Whoever finds a text that reads wrong in their language can put it right: [[Translating]] says how.

<p align="center"><img src="images/language-polish.png" width="900" alt="The counter in Polish: the menu, the voucher types and the list of languages in the bar set to Polski"></p>

## Choosing a language before anything else

The list of the languages stands at the top of the form a person signs in by, before the name and the password or the PIN, and at the top of the form a new unit is set up by. Nobody has to sign in, or type anything, in a language they do not read:

<p align="center"><img src="images/language-form-japanese.png" width="760" alt="The form to sign in, in Japanese, with the list of languages at its top, before the fields"></p>

Once signed in, the same list is at the right end of the bar on every page. Pick a language and the page opens anew in it.

<p align="center"><img src="images/language-japanese.png" width="900" alt="The counter in Japanese"></p>

## Which language a screen starts in

<p align="center"><img src="images/which-language.png" width="900" alt="Asked in turn as a page is opened: the language last picked on this screen; the browser's own, only where the box is ticked; the site's; and English. A new unit has the box unticked, so a screen nobody has picked a language on starts in the site's, which is English until it is set."></p>

| | What | Set where |
| --- | --- | --- |
| 1 | The language last picked on that screen. It is kept in that browser, for you and for whoever uses the screen after you, through signing out, until another is picked. | The list of languages on the form or in the bar. |
| 2 | The site's language. It is English, unless an administrator set another. | The page **Site**, or `USHER_LANGUAGE` where the unit is started. |

So a screen nobody has picked a language on speaks English.

## The site's language

An administrator sets it on the page **Site**, in the field **Language**. [[The-site]] shows the page. It is the language of every screen on which nobody has picked one.

| You want | Set |
| --- | --- |
| New screens to start in English | Nothing. This is how a unit starts. |
| New screens to start in another language | Choose it in **Language** and press **Save**; or give the unit `USHER_LANGUAGE=pl` where it is started: [[In-Docker]], or a line of the service's drop-in for a unit from a package, as [[The-site]] has it. |
| Each desk to start in the language of its own browser | Tick **Use each browser's own language where the usher speaks it**. A browser set to German of Austria then starts in German, and one whose language the usher does not speak starts in the site's. The box is not ticked unless you tick it. |

The site's language is told to anyone who can reach the unit, signed in or not: the form to sign in has to know it.

## What is said in the language

- Every text of the pages, the forms and the menu.
- What the usher refuses. Where a refusal carries a detail of the controller's or of the network, the detail follows in brackets, in the usher's own English words, so that it can be looked up on [[Troubleshooting]] or passed on as it is.

<p align="center"><img src="images/language-german.png" width="900" alt="The page of the voucher types in German, with what the page refused said in German under the list"></p>

- Numbers and times, as the language writes them: "7,2 Mbit/s" in German. A browser set to a country's variant of the language reads them that country's way, so a British browser reads a date the British way.
- Counts, in the forms the language has for them: Polish and Russian say one day, two days and five days three different ways, and the usher does.

<p align="center"><img src="images/language-russian.png" width="900" alt="The counter in Russian"></p>

What is yours stays as you wrote it: the site's name, the names of the voucher types, the names of people, the controller's own names for its sites and networks.

A text a language has no words for yet is said in English, so nothing is ever left unsaid.

## What the guest sees

**Show to the guest**, on the counter, puts the voucher before the guest in the language the page speaks. A desk with guests of another language picks that language in the bar first.

## If it is not what you expect

| What is seen | Why, and what to do |
| --- | --- |
| A page in a language you do not read | Someone picked it on that screen. The list of languages is at the top of the form to sign in and at the right end of the bar; each language stands there under its own name. |
| A new screen starts in English, and the site is of another language | The site's language was not set. Set it on the page **Site**. |
| The site was set to one language, and a screen speaks another | Someone picked the other there; or the box on the page Site is ticked, and that browser has the other language as its own. |
| The Compose file says one language, the pages another | A language was saved on the page Site since. What is saved there stands; change it on the page. |
| Part of a message is in English | What stands in brackets is the usher's own detail or the controller's own words. [[Troubleshooting]] lists them. |
| A unit that ran 0.3.17 still starts screens in the browser's language | The page Site was saved under 0.3.17, when the box was ticked from the start. Untick it. |
| Letters show as empty boxes | The machine the browser runs on has no font for that language. Install one there; the usher sends text, not letters' shapes. |

## Another language

The usher's texts are one file for each language, and a language is added by translating one: [[Translating]].

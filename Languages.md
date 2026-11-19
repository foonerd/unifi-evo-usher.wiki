# Languages

The usher speaks English and German. Which of them a page speaks is settled for each browser, as the page is opened, and anyone at a screen can pick the other.

<p align="center"><img src="images/language-german.png" width="900" alt="The page of the voucher types in German: the menu, the list, what the page refused, and the list of languages in the bar set to Deutsch"></p>

## Which language a page speaks

<p align="center"><img src="images/which-language.png" width="900" alt="Four things are asked in turn: what the person picked on this browser, the browser's own language where the site follows browsers, the site's language, and English. The first that names a language the usher speaks decides"></p>

Four things are asked in turn, and the first that names a language the usher speaks decides:

| | What | Set where |
| --- | --- | --- |
| 1 | What a person picked on that browser. | The list of languages in the bar, or under the form to sign in. |
| 2 | The browser's own language: the first of the languages it names that the usher speaks. A browser set to German of Austria is spoken to in German. | The browser's own settings. Used while the site follows browsers. |
| 3 | The site's language. | The page **Site**, or `USHER_LANGUAGE` where the unit is started. |
| 4 | English. | |

## Picking a language on a screen

The bar has a list of the languages, each under its own name. Pick one and the page opens anew in it. What you pick is kept in that browser, for you and for whoever uses that browser after you, until another is picked; signing out does not change it.

The same list stands under the form a person signs in by, and under the form a new unit is set up by, so nobody has to sign in in a language they do not read:

<p align="center"><img src="images/language-sign-in.png" width="760" alt="The form to sign in, in German, with the list of languages under it"></p>

## The site's language

An administrator sets it on the page **Site**: the field **Language**, and under it the box **Use each browser's own language where the usher speaks it**. [[The-site]] shows the page.

| You want | Set |
| --- | --- |
| Each desk in the language of its own browser | Leave the box ticked. The site's language is then what a browser of any other language is spoken to in. |
| Every screen in one language | Choose the language and untick the box. |
| A unit that speaks German from its first start | `USHER_LANGUAGE=de` where the unit is started: [[In-Docker]], or a line of the service's drop-in for a unit from a package, as [[The-site]] has it. |

The site's language is told to anyone who can reach the unit, signed in or not: the form to sign in has to know it.

## What is said in the language

- Every text of the pages, the forms and the menu.
- What the usher refuses: "Der Name oder das Passwort ist falsch." Where a refusal carries a detail of the controller's or of the network, the detail follows in brackets, in the usher's own English words, so that it can be looked up on [[Troubleshooting]] or passed on as it is.
- Numbers and times, as the language writes them: "7,2 Mbit/s" in German. A browser set to a country's variant of the language reads them that country's way, so a British browser reads a date the British way.

What is yours stays as you wrote it: the site's name, the names of the voucher types, the names of people, the controller's own names for its sites and networks.

A text a language has no words for yet is said in English, so nothing is ever left unsaid.

## What the guest sees

**Show to the guest**, on the counter, puts the voucher before the guest in the language the page speaks. A desk with guests of another language picks that language in the bar first.

## If it is not what you expect

| What is seen | Why, and what to do |
| --- | --- |
| A page in the wrong language | Someone picked it on that browser. Pick yours in the bar. |
| The site was set to one language, and a screen speaks another | The box on the page Site is ticked, and that browser has the other language as its own; or someone picked it there. Untick the box for one language on every screen. |
| The Compose file says one language, the pages another | A language was saved on the page Site since. What is saved there stands; change it on the page. |
| Part of a message is in English | What stands in brackets is the usher's own detail or the controller's own words. [[Troubleshooting]] lists them. |

## Another language

The usher's texts are one file for each language, and a language is added by translating one: [[Translating]].

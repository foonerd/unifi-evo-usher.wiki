# Translating

Every text a person reads on the usher's pages stands in one file for each language. Adding a language is translating one file and naming the language in a list. Nothing else in the usher changes.

This page is written from the repository's guide, [`docs/translating.md`](https://github.com/foonerd/unifi-evo-usher/blob/main/docs/translating.md).

## Where the texts are

In the repository, under [`ui/org.evoframework.usher.shell/lang/`](https://github.com/foonerd/unifi-evo-usher/tree/main/ui/org.evoframework.usher.shell/lang):

| File | What it is |
| --- | --- |
| `languages.json` | The languages the usher speaks: for each its tag, as `en` or `de`, and what the language calls itself, as `English` or `Deutsch`. Eleven come with the usher: [[Languages]] lists them. |
| `en.json` | The texts in English. Every other language says what this file says. |
| `de.json` | The texts in German. |

## Adding a language

1. Copy `en.json` to a file named after the language's tag: `fr.json` for French, `pt-BR.json` for the Portuguese of Brazil.
2. Translate the text of every key. Leave the keys as they are.
3. Add the language to `languages.json`, under its tag and the name it calls itself by.
4. Run `scripts/check.sh`. It says which key the language lacks or has beside English's, and which text speaks of other values than the English one.
5. Look at it: `scripts/try.sh` starts an usher from the working tree. Pick the language in the bar.

A key a language has no text for is said in English, so a language can be looked at before it is finished.

## What a text is

The words themselves, with a name in braces wherever a value goes:

```json
"people.remove_named": "Remove {name}",
```

A translation keeps every such name as it is written, and puts it where its language wants it:

```json
"people.remove_named": "{name} entfernen",
```

Where the words depend on a count, the text has the words for each count the language tells apart: `one` and `other` in English and German, `one`, `few`, `many` and `other` in Polish and Russian, `other` alone in Japanese and Chinese, and `zero` and `two` where a language has them. `other` is always there.

```json
"vouchers.lasts_days": { "one": "{count} day", "other": "{count} days" },
```

Numbers, dates and times are not in the files. The browser writes them as the language does.

## Refusals

What the usher refuses has a text too, under `refusal.` and the code of the refusal:

```json
"refusal.wrong_name_or_password": "The name, or the password or PIN, is wrong.",
```

`{words}` in such a text is what the usher said itself, in English: a detail of the controller's or of the network that has no translation. Keep it where it stands, in brackets.

## Correcting a translation

The translations were made for the usher, and not every one has been read by someone whose language it is. A text that reads wrong, or that no one would say that way, is put right by whoever reads the language:

- an issue that names the language, the key or the text as it stands on the screen, and the better text is enough;
- a pull request changes the text in the language's file and nothing else. The keys, the names in braces and the forms for a count stay as they are; `scripts/check.sh` says where one was lost.

A word that names a thing of the usher's, as the voucher, the satellite or the front desk, is the same word wherever the language's file says it: a correction of such a word is made at every place it stands.

## What the check holds

`scripts/check.sh` fails where a language is not whole, and says what is missing:

- a language that is listed has no file, or a file is not listed;
- a language lacks a key English has, or has one English has not;
- a text speaks of other values than the English one;
- a script or a page asks for a key that is in no file, or a text is asked for by nothing;
- a text for a person is written into a script instead of the files.

And in a browser: a language that was picked stays after the page is loaded again, every language the usher lists is picked on the form to sign in and in the bar and is spoken, a screen nobody has picked one on is spoken to in the site's whatever its browser's own, a browser is spoken to in its own where the site says so, a refusal is said in the language, and a text a language lacks is said in English.

[[Languages]] says which language a page speaks.

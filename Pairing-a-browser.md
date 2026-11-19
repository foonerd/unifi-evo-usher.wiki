# Pairing a browser

The usher lets in browsers it knows, and no others. A browser becomes known by being paired: once, with a code that only someone with the unit in their hands can read.

<p align="center"><img src="images/pairing.png" width="760" alt="The dialog that asks for the pairing code"></p>

## How it goes

```mermaid
sequenceDiagram
    participant B as The browser
    participant U as The usher
    participant A as You at the unit
    B->>U: Opens the usher's pages
    U-->>B: Who is asking? (the pairing dialog)
    A->>U: sudo cat /run/evo/pairing-code
    U-->>A: The code of this start
    A->>B: Types the code, presses Pair
    B->>U: The code
    U-->>B: A pass for this browser, which it keeps
    B->>U: Every request from now on, with the pass
```

1. Open `https://<the unit>:8443/`. The dialog asks for the pairing code.
2. Read the code on the unit:

   ```sh
   sudo cat /run/evo/pairing-code
   ```

   It is twelve characters, digits and the letters a to f. Only root and the usher's own account can read the file.
3. Type it and press **Pair**. The dialog closes, and the usher's pages are in front of you.

The browser keeps the pass it was given, so it is asked only once. Another browser, or the same one after its stored data for the unit was cleared, pairs again.

## One code, one browser, once

A code pairs one browser, and its first use spends it, right or wrong. That is why the dialog shows the code as you type it: look it over before it is sent.

The unit makes a new code at every start. So:

| You want to | Do |
| --- | --- |
| pair the first browser | Read the code and type it. |
| pair another browser | Start the service again, `sudo systemctl restart evo`, and read the new code. Browsers already paired stay paired. |
| try again after a wrong code | The same: the code was spent by the wrong guess. Start the service again and read the new one. |

A code that was seen or used is good for nothing after the next start.

## What the dialog can say

| Message | What it means |
| --- | --- |
| No code is typed. Nothing was sent. | **Pair** was pressed on an empty field. Type the code. |
| The steward takes no such code. A code is spent by its first use, right or wrong; the unit takes it again when it is next started. | The code was wrong, or was used before. Start the service again and read the new code. |
| The steward does not answer. | The unit is not reached: it is off, the service is stopped, or the network is in the way. |

**Not now** closes the dialog without pairing. The panes then say that the usher refused them, and the dialog comes back the next time a page asks the usher for something.

## The certificate warning

The usher speaks HTTPS with a certificate signed by an authority of its own, made when the unit first starts. A browser that has never seen that authority warns. On a unit the authority is the file `/var/lib/evo/state/https/ca.crt`; once it is installed in the browser, or in the machines' store of trusted authorities, the warning is gone.

## Where pairing stands in the whole

Pairing is the only way in. What a browser that was never paired gets, from the same network or from outside, is on [[Who-may-ask]].

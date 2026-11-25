# Printers

A voucher can be put on paper: a label or a ticket with the network's name, the code, what the voucher gives, the site's name, and the square a phone joins an open network from. The usher draws it itself, dot by dot, and sends it to the printer in the printer's own language. No driver, no spooler and no browser's print dialog stands between the two.

A site has as many printers as it needs. Each has a name and a place, and each point where vouchers are handed out, the counter and every satellite, prints on the printers you give it. The **Printers** page is an administrator's.

<p align="center"><img src="images/printers.png" width="900" alt="The page Printers: printers listed under their places, each with where it hangs, what it is, whether it is switched on, and what can be done with it"></p>

## Where a printer hangs

| | How it is reached | What you give |
| --- | --- | --- |
| **On a USB port of this unit** | Through the unit's own USB printer device. A printer on a USB port tells the unit what it is, and is found again by that wherever it is plugged in. | A choice among the printers the unit finds. |
| **On the network** | Over the printer's own port, 9100 unless you name another. One printer can serve many points of issue. | Its name or address, with a port or without. |
| **Simulated** | Nowhere: it takes a label and shows it on this page. | Nothing. It is for trying the usher with no printer at hand; a [[A-demo]] has one. |

<p align="center"><img src="images/printers-add.png" width="900" alt="Add a printer: its name, where it stands, the three ways it hangs, and what it is: language, type and paper"></p>

## What it is

What a printer speaks is never guessed by sending it something: a word of one printer language is a command of another. So a printer is said to be what it is, unless it hangs on a USB port and says so itself.

| | What you choose |
| --- | --- |
| **Language** | The language the printer is spoken to in: Brother QL raster, ZPL, or ESC/POS. |
| **Type** | The model, or, where the model is not in the list, the generic type that has the printer's numbers: its resolution and how many dots it prints across. A printer's self-test page gives both. |
| **Paper** | What is loaded: a tape or label from the list for a Brother QL; the paper's width, 80 or 58, for a ticket printer; the label's size in millimetres for a ZPL printer, as `57x32`, or its width alone, as `57`, for paper that is cut or torn where the label ends. |
| **Print the label the other way round** | For a printer whose labels come out upside down as you read them. Which edge leaves a printer first differs from printer to printer: try it with a test print. |

Beside every type stands how far the evidence goes that the usher prints on it, and no type is given a step it has not taken:

| Evidence | What it means |
| --- | --- |
| proven | Printed on the printer itself with the usher. |
| to reference | The usher sends, byte for byte, what a program confirmed on that model sends. |
| to specification | Written from the maker's command reference and held to it by tests; not yet compared with a print. |

The types, by language:

| Language | Types |
| --- | --- |
| Brother QL raster | QL-500, QL-550, QL-560, QL-570, QL-580N, QL-650TD, QL-700, QL-1050, QL-1060N, QL-600, QL-710W, QL-720NW, QL-800, QL-810W, QL-820NWB, QL-820NWBc, QL-1100, QL-1110NWB, QL-1115NWB and the others `evo-usher-station printer models` lists |
| ZPL | Generic types at 203 and 300 dpi with a 2 inch or a 4 inch head; Zebra ZD421 and ZD621 at both resolutions, GX420t, GX430t, GK420d; Brother TD-4420TN and TD-4520TN in their ZPL emulation. A printer of another maker that takes ZPL is given the generic type with its numbers. |
| ESC/POS | Generic types for 80 mm paper at 576 or 512 dots and for 58 mm paper at 384, 420 or 360 dots; Epson TM-T20II, TM-T20III, TM-T88IV, TM-T88V, TM-T88VI, TM-T88VII; Star printers in their ESC/POS mode. |

## How a printer is, and a test print

**How it is** asks the printer and says what it answers: ready, or what it reports wrong in words (the cover is open, no paper is loaded), with the model it names and what it has loaded; or that it was not reached. **Test print** prints a specimen label: every part of a voucher label in its place, and nothing on it that lets anyone in. For a simulated printer, **Show the last label** draws what it was sent last.

A printer that is **switched off** stays as it is set and is offered to nobody.

## Who prints where

<p align="center"><img src="images/printers-who.png" width="900" alt="Who prints where: the unit's counter with two printers in order, and a satellite with one"></p>

Under the list stand the points where vouchers are handed out: **This unit's counter**, which is everyone who hands out a voucher signed in as a person, and every satellite by its name. Each is given printers, in order:

- The **first** is where its labels go.
- The **others** are where a label goes when the first is away or reports trouble. The page that printed says where the label came out, and which printer did not print and why.

A printer may be given to many, and a point of issue to several printers. One that is given none offers no print.

## Printing a voucher

**At the counter.** Where the counter has a printer, **Print** stands with the voucher, and in what is shown to the guest. With more than one printer a choice stands beside it; the browser remembers the choice, so that each desk prints at its own printer.

<p align="center"><img src="images/counter-print.png" width="900" alt="A voucher at the counter with the button Print and the choice of a printer beside it"></p>

**At a satellite.** A satellite that was given a printer shows **Print** on the voucher. The guest presses it and is told where the label came out. A satellite prints the voucher it handed out itself, once; a member of staff prints it again from the page [[Vouchers]].

<p align="center"><img src="images/satellite-printed.png" width="640" alt="A satellite's voucher after Print: Your voucher was printed at Hall, Building A, lobby"></p>

**From the list.** On the page [[Vouchers]], a voucher that was handed out here in the last half hour has **Print** among what can be done with it.

The outcome is said in words:

| What is said | What happened |
| --- | --- |
| Printed at *name* | The printer reported the label printed. |
| Sent to *name* | The label was sent, and the printer says nothing of what became of it: some printers, and some connections, do not. |
| *name* did not print, with the reason | The printer was not reached, or reports trouble. With another printer behind it, the label went there. |

## What is not there yet

- A printer that hangs on a **satellite's own machine**. Today a satellite prints on the unit's printers and on those on the network.
- A voucher handed out **more than half an hour ago** is not printed from the list.
- The words on a label are **English**.
- No type is **proven** yet: each is written from its maker's documents and held to them by tests, and is marked so until it has printed.

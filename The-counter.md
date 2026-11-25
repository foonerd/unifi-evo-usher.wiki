# The counter

The **Counter** is the page for the front desk: one button for each voucher type, and one press to hand a guest a voucher. It is the page the usher opens on, and the one page a person at the front desk has: [[The-front-desk]]. Where guests are to help themselves, a screen with one button hands out the default type with nobody at it: [[Satellites]].

<p align="center"><img src="images/counter-voucher.png" width="900" alt="The counter: the voucher types as buttons, and the voucher just handed out with its code, its square and what it gives"></p>

## One press

Each button is a voucher type, with what a voucher of it gives written under its name: "1 day; one device", "2 hours; one device; 1 set aside". The buttons stand in the order the administrator put them in, and the default type is marked **Default**.

Press the type the guest is to have. The voucher appears below:

| On the screen | What it is |
| --- | --- |
| The code, large | The voucher itself. The guest types it where the network asks for it. |
| The square | A code a phone's camera reads to join the network. Shown where the network is joined without a passphrase. |
| For the network | The Wi-Fi network the guest joins. |
| Type, Lasts, Lets in, Limits | What this voucher gives. Its time runs from its first use. |
| From | "those set aside on this unit", or "the controller, made just now". See below. |

**Done** clears the voucher from the screen. The page is then ready for the next guest.

## A type that asks first

Some types leave the days or the number of devices to you. Pressing one opens a small form:

<p align="center"><img src="images/counter-choice.png" width="900" alt="A type that asks for days and devices before the voucher is issued"></p>

Type the days and the devices this guest is to have. The form says how far each goes ("From 1 to 30."), and refuses a number beyond it before anything is asked of the controller. **Issue the voucher** makes it; **Cancel** closes the form. The voucher then says what it was issued for: 12 days, 2 devices.

## Show to the guest

**Show to the guest** puts the voucher alone on the screen, large enough to read across a desk:

<p align="center"><img src="images/guest.png" width="900" alt="The voucher alone on the screen: the network's name, the square, the code, what it gives"></p>

What to tell the guest:

1. Point your phone's camera at the square, and join the network it offers. Without a square, pick the network by the name shown.
2. Type the code where the network asks for it.

**Done** closes it.

A site that has a logo or a name of its own shows them above the voucher, so that the guest sees whose network it is: [[The-site]].

## Print

Where the counter was given a printer, **Print** stands with the voucher and in what is shown to the guest. With more than one printer a choice stands beside it, and the browser remembers the choice, so that each desk prints at its own printer. The page says where the label came out, or what the printer reports: [[Printers]].

<p align="center"><img src="images/counter-print.png" width="900" alt="A voucher at the counter with the button Print and the choice of a printer beside it"></p>

## Set aside, or made now

A voucher can be set aside ahead, on [[Vouchers]], and is then kept on the unit for its type. A button says how many are ("1 set aside"). A voucher that was set aside is handed out before a new one is made, the oldest first, and is handed out while the controller cannot be reached.

With none set aside, the usher has the controller make one there and then. That takes the controller, so it can fail when the controller is away: the counter then says so, and nothing was handed out.

A type that asks for days or devices is always made now, for what was chosen.

## On a narrow screen

On a phone or a small tablet the menu folds into a **Menu** button; pressed, it lists the pages. The counter is used the same way.

<p align="center"><img src="images/narrow.png" width="320" alt="The usher on a narrow screen, the menu opened from its button, on a unit that has no voucher type yet"></p>

## When the counter says no

| Message | What it means |
| --- | --- |
| No voucher type is enabled for the front desk. An administrator defines and enables them under Voucher types. | There is nothing to press yet. See [[Voucher-types]]. |
| No wireless network is chosen for vouchers. An administrator chooses one under Network. | Choose one on [[The-network]]. |
| The controller could not be asked just now. (the controller was not reached: ...) | The controller is away, or the network between is. Vouchers set aside on the unit are still handed out. |
| This could not be done on the controller. (...) | The controller's side refused, and what stands in the brackets says why, in the usher's own English words. Look at [[The-controller]]. |
| *Field*: a whole number from 1 to *most*. | Days or devices outside what the type allows. |

The rest are on [[Troubleshooting]]. Every voucher handed out is written down by the usher: which, of which type, when, whether it was one set aside or made now, and who handed it out, or at which satellite. The list on [[Vouchers]] shows it.

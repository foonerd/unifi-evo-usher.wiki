# Vouchers

The **Vouchers** page shows every voucher the controller has for the site, and the vouchers this unit holds ready. It is where a voucher made elsewhere is assigned for handing out, taken back, or revoked.

<p align="center"><img src="images/vouchers-assigned.png" width="900" alt="The controller's vouchers, one of them assigned for hand-out, and the unit holding one voucher of that type"></p>

## The controller's list

Each line is one voucher: its code, how it stands, when it was made, how long it lasts, its limits, and its note. The note is the name of the voucher type it was made on.

| Status | Meaning |
| --- | --- |
| not used yet | Made, and no guest has used it. |
| for hand-out | Assigned on this unit: held, and handed out next for its type. |
| handed out, with the moment | Handed to a guest here, who has not used it yet. |
| in use | A guest is on the network with it. |
| expired | Its time is over. Expired vouchers are folded away under **Expired**. |

The line above the list counts them: "4 valid, 0 expired, on the controller." Where the controller has more than a hundred, the newest hundred are shown. **Ask again** asks the controller afresh.

## Assigning a voucher for handing out

A voucher that is already on the controller, and that no guest has used, can be handed out by the usher: press **Assign**. It is then held on this unit for the type its note names, and the counter hands it out before it has a new one made.

Why assign? Vouchers held on the unit are handed out while the controller cannot be reached, and vouchers made in bulk on the controller are used up before new ones are made.

What happens on **Assign**:

| The voucher's note | What the usher does |
| --- | --- |
| names a type you have, on the same terms | Holds the voucher for that type. |
| names no type you have | Brings the type with it: a type of that name is added, on the voucher's own terms. |
| names a type you have, on other terms | Refuses: "the voucher type '*name*' is kept on other terms than this voucher's". |
| names a type with days or devices to choose | Refuses: no voucher is held for such a type. |

**Take back** undoes it: the voucher is no longer for hand-out, and stays on the controller as it was.

## Revoking

**Revoke** removes a voucher from the controller, so that it lets nobody on. The page asks once more, "Revoke?", and does it on **Yes**. A voucher that was held on the unit is given up with it.

Revoking cannot be undone. A guest who is on the network with that voucher is the controller's to deal with.

## Vouchers that went bad elsewhere

A voucher assigned here can be revoked, used or expire on the controller without the usher's doing. The page says so when it sees it:

> One voucher assigned for hand-out is no longer good on the controller: revoked, used or expired.

**Take it back** gives it up, so that it is not handed to a guest.

## Held on this unit

The second pane counts what the unit holds, by type: "Walk-in 1". These are the vouchers the counter hands out first. **Count again** counts afresh.

With none held it says so, and the counter has a new voucher made at each press.

## What was handed out

<p align="center"><img src="images/vouchers.png" width="900" alt="The list after two hand-outs: two vouchers marked handed out, with the moment"></p>

Every voucher the usher hands out is written down on the unit: which voucher, of which type, when, and whether it was held or made at that moment. The moments on this page, when a voucher was made and when it was handed out, are shown in the time zone the site keeps, where it keeps one: [[The-site]]. The list shows it on the voucher's line, "handed out" with the moment, until the guest uses the voucher. A voucher that was handed out is not offered for assigning again.

The record is kept through a restart, and keeps the newest ten thousand hand-outs.

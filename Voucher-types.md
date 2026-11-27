# Voucher types

A voucher type is what the front desk can hand out: a name, how long a voucher lasts, how many devices it is for, and its limits. The administrator defines the types on the **Voucher types** page; the front desk only presses them. A new usher has none.

<p align="center"><img src="images/voucher-types.png" width="900" alt="The list of voucher types, each with what a voucher of it gives, whether it is enabled, which is the default, and what can be done with it"></p>

## Adding a type

**Add a voucher type** opens the form. With no type defined yet, it is open already.

<p align="center"><img src="images/voucher-types-form.png" width="900" alt="The form: name, lasts, counted in, devices, the two choices, data, download, upload"></p>

| Field | What it is |
| --- | --- |
| Name | What the type is called at the front desk. It is also the note the type's vouchers carry on the controller, so a voucher can always be traced to its type. Up to 64 characters. |
| Lasts, Counted in | How long a voucher gives access, in days, hours or minutes, from its first use. |
| Devices | How many devices one voucher lets on. Empty for any number. |
| Whoever issues the voucher chooses the days, up to this many | Tick it and the number of days becomes the most: the front desk says for how many days each voucher is, from 1 up to it. Counted in days, 2 or more. |
| Whoever issues the voucher chooses the devices, up to this many | The same for devices: from 1 up to the number, which is 2 or more. |
| Data, in MB | A data allowance. Empty for no limit. |
| Download, in Mbit/s; Upload, in Mbit/s | Speed limits, as `7.2`. Empty for no limit. |

**Save** keeps it; **Cancel** closes the form and keeps nothing. A type is known by its name: a name that is taken is not added over, and the page says "Edit that one, or use another name."

Some types as examples of what the fields can say:

| A type for | Lasts | Devices | Choices |
| --- | --- | --- | --- |
| a day guest with one phone | 1 day | 1 | none: issued at one press |
| a family | 1 day | 4 | devices chosen, up to 4 |
| a guest staying several nights | 14 days | 2 | days chosen, up to 14 |
| a contractor | 30 days | 1 | days chosen, up to 30 |

## Fixed, or chosen for each voucher

A type whose days and devices are fixed is issued at one press. A type with a choice asks the front desk first, and the voucher is made for what was chosen: "up to 30 days" becomes a voucher for 12 days when 12 is typed. [[The-counter]] shows how that looks.

A type with nothing to choose can also be given to a protected satellite, a screen that gives a voucher for its PIN, which then shows a button for it: [[Satellites]]. A type with a choice cannot: a screen asks nothing.

## The list

Each type in the list shows what a voucher of it gives, and has:

| | |
| --- | --- |
| **Enabled** | The switch for the front desk. A disabled type stays defined, with everything it says, is not offered at the counter, and is handed out to nobody: the unit refuses a request that names it all the same. Use it for a type that is only wanted at certain times. |
| **Default**, or **Make default** | One type is the default: the type a desk with a single button gives out. So the default has nothing to choose, and is enabled. The first such type you add becomes the default; **Make default** moves the mark. |
| **Up**, **Down** | The order. The types stand at the counter in the order of this list; a type added later stands last until you move it. |
| **Edit** | Opens the form filled in. Everything can be changed, the name too: a type that is renamed keeps its place, whether it is enabled and whether it is the default; what is set aside for it, and the satellites it was given to, go with it. Vouchers made before keep the old name as their note on the controller. |
| **Delete** | Removes the type. Vouchers already issued as it stay as they are. |

The buttons stay in view where the list is wider than the screen: the list is moved sideways under them.

The list is worked with the keyboard as with a pointer: Tab goes through a row's controls, the space bar works the switch, and after a change you are still where you were.

## The default cannot simply go

The default is not deleted, disabled or given a choice while another type could be the default. The page says so, in these words:

> Day guest is the default voucher type and cannot be deleted. Make another type the default first.

Make another type the default, then do what you meant to. Where no other type could take its place, the change is made and there is no default until a type can be one again.

## What is refused

| Message | What to do |
| --- | --- |
| A voucher type needs a name. | Give it one. |
| How long it lasts: a whole number, 1 or more. | Digits only, 1 or more. |
| Days to choose from: counted in days, 2 or more. | A type whose days are chosen is counted in days, and allows 2 or more. |
| Devices to choose from: 2 or more. | A type whose devices are chosen allows 2 or more. |
| *Field*: megabits per second, as 7.2; empty for no limit. | A speed limit, as a number. |
| There is a voucher type *name* already. Edit that one, or use another name. | Names are unique. |
| No more voucher types can be kept. Delete one first. | The usher keeps 24 types at most. Delete one that is no longer needed. |
| *name* has days or devices to choose, and the default is given out as it stands. | Only a type with nothing to choose can be the default. |
| *name* is disabled, and the default is a type that is enabled. | Enable it first. |

A limit the controller itself would refuse is refused by the controller when the first voucher of the type is made, and the counter says so, with the controller's own words after it.

Everything on this page is kept on the unit and survives a restart.

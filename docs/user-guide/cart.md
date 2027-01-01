---
title: The cart
sidebar_position: 16
---

# The cart

The Cart is a temporary holding space for People records. You can add People to the Cart, then process these People records all at once, by generating labels or dumping the contents of the cart to a group.

You may put an unlimited number of People in the Cart. Putting someone in the Cart does nothing to their record, they are just temporarily assigned to the Cart. You can put someone in the Cart, then remove then without doing any processing, and their record will remain unchanged.

The Cart is user- and session-specific. Every User has his or her own Cart, and that Cart will only last until the User logs off -- Carts do not span sessions.

## How can I see what's in my Cart?

A real-time counter in the header shows how many records are in the Cart; it updates as you add or remove records.

To see the actual records in your Cart, click on the cart icon in the upper right corner. This will display a context menu for quick cart actions. You may also choose to "View Cart" to show all people currently in the cart.

If another count in the header fails to load, the cart menu still opens. You can still view the cart, assign the people in it to a family or group, and check them into an event. Reloading the page retries loading the other counts, but if the problem continues they may stay unavailable until it is resolved.

## How do I add a Person to the Cart?

There several ways to do this:

### To add an individual Person

1. Go to **People → Person Listing** to list people, or  
2. Enter a name in the search/filter box and press Enter.
3. When the results of the filter are displayed, find the desired Person. Under **Actions** on the far right of that row, open the dropdown menu and click **Add to Cart**. If the Person is already in the cart, this item reads **Remove from Cart**.
4. If this Person does not already exist in the cart, they will be added.

### Alternately

1. View the desired Person record and find the **Cart** button at the top of the record.
2. Clicking this button accomplishes the same thing as the process described above. Click it again to remove the Person from the cart.
3. To add the results of a report: Some reports will allow you to dump the results to the Cart, and some won't -- it depends what the report returns. Since the cart holds People, a report that returned Family records will not allow the results to be placed in the Cart.

Once a group's members are added, the cart holds them together, ready to email or label as one mailing:

![The Cart with a group's people added: everyone listed together, with the Email and Labels actions for the mailing](https://cdn.churchcrm.io/screenshots/en/desktop/communication-mailing-list.png)

## Run the desired report

On a People Report, click **Add All to Cart** in the results header to add every row to the cart.
## Add group members to the cart

To add all people assigned to a Group, open the Group View page and click **Cart** → **All Members**. To add only the members with one role, choose that role from the **Cart** menu.

## Add cart to a group

There is no **Groups → Cart to Group** menu item.

On the Cart page, **To Group** opens the **Select Group and Role** dialog. Choose a group under **Select Group** and, if the group has more than one role, check the role under **Select Role**, then click **OK**. This adds everyone in the cart to the group. Anyone who could not be added remains in the cart. If the group or role list fails to load, the dialog closes and the error is shown, with nobody moved: fix the problem and open **To Group** again, with the cart exactly as it was.

To make a new group from the cart, open `/groups/cart/add` and click **Create Group + ADD Cart**.

## Add to Family

**To Family** on the Cart Functions bar opens `/people/cart/to-family`. You assign the people in the cart who are not already in a family to an existing family, or create a new one, then click **Assign to Family**. People who are already in a family are marked **Not included** and stay in their current family. After that commit succeeds, the cart is cleared.

## Generate mailing labels

To open the cart, click the cart icon in the header and choose **View Cart**. The cart is at `/people/cart`; the **People** menu has no **Cart** item. On the cart page, **Labels** produces mailing labels for everyone in the cart. **Labels** is shown to users who can add records.

![Cart Functions bar with the Empty, To Group, To Family, Check In, Map, Tags, Labels, Email and Directory buttons](https://cdn.churchcrm.io/screenshots/en/desktop/cart-functions-bar.png)

1. Add the people you want to mail to the Cart (see above).
2. Click the cart icon, choose **View Cart**, and click **Labels**. The **Generate Labels** dialog opens.
3. Choose your options and click **Generate Labels**. The labels open in a new browser tab as a PDF (or download as a CSV file) and the dialog closes. Your choices are remembered for the next time you open it.

![Generate Labels dialog with grouping, presort, label type, font, start row and column and file type options](https://cdn.churchcrm.io/screenshots/en/desktop/cart-generate-labels.png)

| Option | What it does |
|--------|--------------|
| **Label Grouping** | **All Individuals** prints one label per person. **Grouped by Family** prints one label per family, addressed to the family. |
| **Bulk Mail Presort** | Sorts the labels into ZIP-code bundles for bulk-mail discounts and prints the bundle note as the first line of each label. **Quiet Presort** (available once presort is ticked) sorts the same way but leaves the bundle note off the labels. |
| **To the parents of** | Prefixes labels for children with "To the parents of". |
| **Ignore Incomplete Addresses** | Skips anyone without a usable street, city, state and ZIP instead of printing a blank label. Ticked by default. |
| **Label Type** | Tractor (continuous feed), Avery 5160, 5161, 5162, 5163, 5164, 8600 or L7163. |
| **Font** and **Font Size** | Typeface and point size; **default** uses the report's standard 10 pt. |
| **Start Row** / **Start Column** | Where on the first sheet to begin, so you can use up a partly used sheet of labels. |
| **File Type** | **PDF** for printing, or **CSV** to open the addresses in a spreadsheet or a mail-merge. **CSV** is available only to users who can export people lists. |

### Which address is used

Each label uses the person's **own address** when one has been entered on their record, and otherwise the family's **mailing address**: the family's second address when it is ticked as **This is the mailing address**, and the primary family address otherwise (see [Second Address and Mailing Address](./families.md#second-address-and-mailing-address)). A household whose address is recorded only on the family record — the normal case — is addressed correctly; the whole address block (both street lines, city, state and ZIP) always comes from one record, never a mix of the two.

### Labels for a filtered mailing

To send a mailing to a subset of people — for example everyone with a birthday or wedding anniversary in a date range:

1. Go to **Admin → Export → Open CSV Export**, set the filters you need, and choose **Add Individuals to Cart** as the output.
2. Click the cart icon, choose **View Cart**, and check the list.
3. Click **Labels** and generate the labels as above.

[People Reports](/user-guide/reports-and-queries#people-reports) offer **Add All to Cart**, which feeds the same workflow.

People Reports can print the filtered list directly. On the report results, **Print Labels** sits next to **Add All to Cart** and uses this same dialog without putting anyone in the Cart. See [Print Labels on People Reports](/user-guide/reports-and-queries#print-labels-on-people-reports).

## How do I remove a person from the Cart?

1. Open the cart from **View Cart** on the cart icon. The page is `/people/cart`.
2. Find the person and open the dropdown menu under **Actions** in that person's row.
3. Click **Remove from Cart** to take that person out of the cart. Their person record is unchanged.

To clear everyone at once, click **Empty** on the Cart Functions bar. **To Group** is the separate action that moves people into a group. The bar also has **To Family** and **Email**.

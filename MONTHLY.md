# Amazon invoices: monthly steps

Do this in the first days of each month, on the PC that has the app. About 10 minutes, mostly waiting.

## 1. Download the Amazon report (2 minutes)

1. Sign in to Amazon Business at https://www.amazon.ca/b2b/aba/reports
2. Reports menu -> **Reconciliation by shipment level**.
3. Order Date dropdown: choose **Last month**. Click **Generate report**.
4. When the banner says the download is available, download it. It lands in Downloads as
   `reconciliation by shipment level_from_<dates>.csv`. Leave it there.

## 2. Run the routine (one click)

1. Double-click **Amazon invoices.bat** in `C:\Users\amin\amazon-recon` (make a Desktop shortcut to it).
   A black window opens and the app opens in your browser. Leave the black window open.
2. On the Home page, in **Month-end - one click**, leave the month blank, choose
   "write drafts to review", click **Run month-end**. Wait for the page to come back.
3. The email drafts are in `C:\Users\amin\amazon-recon\data\monthly\<month>\` (one per card).
   Open an `.eml`, check it, press Send. Or choose "send to accounting" in step 2 next time.
4. Close the black window when done.

Command-line equivalent: `python -m app.cli month-end` (or `--send`).

## If something is reported

| Message | What to do |
|---|---|
| "Amazon sign-in expired" or "signed-out" | Click **Sign in to Amazon again** on the Home page (or `python -m app.cli amazon-login`), sign in to the Business account in the window, close it, run month-end again. |
| "no ... CSV found in Downloads" | Step 1 was skipped or the file has a different name. Download it and run again. |
| "N without invoice" | Amazon hasn't issued those invoices yet (orders still shipping). They're picked up next month automatically. |
| Anything else | Copy the text and send it to Claude. |

## When accounting asks for something specific (any time)

Website: https://recon-innhouse.web.app (sign in with your innhouse.bc.ca Google account)
- Pick the card and dates, or paste the statement lines from their email.
- **Download invoices as one zip**, attach to the reply.
- A refund line (negative amount) has no invoice; it carries the same code as the original charge, so paste it and the original order shows.

## Where things are

| What | Where |
|---|---|
| Invoice PDFs (master copy) | `C:\Users\amin\amazon-recon\data\invoices` |
| Monthly packages and email drafts | `C:\Users\amin\amazon-recon\data\monthly\<month>` |
| Website for the team | https://recon-innhouse.web.app |
| Code | https://github.com/innhouse/amazon-recon |

## Settings (set once, already done)

Email: `RECON_MAIL_TO`, `RECON_MAIL_CC`, `RECON_SMTP_USER`, `RECON_SMTP_PASSWORD` (a Google app password).
To change the recipient: `setx RECON_MAIL_TO "someone@innhouse.bc.ca"`, then restart the app.

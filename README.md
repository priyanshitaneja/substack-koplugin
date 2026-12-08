# Substack for KOReader

Read your Substack posts on your e-reader.

- New posts download as e-books (EPUB).
- You read them from an **Inbox**.
- Posts you save in the Substack app show up under **Saved**.
- Finished articles clean themselves up.

---

## Install

1. If you have an old `substack.koplugin` folder, delete it.
2. Copy the `substack.koplugin` folder into KOReader's `plugins` folder:

   | Device | Folder |
   |---|---|
   | Kindle | `/mnt/us/koreader/plugins/` |
   | Kobo | `/mnt/onboard/.adds/koreader/plugins/` |
   | PocketBook | `/applications/koreader/plugins/` |
   | Android | `koreader/plugins/` |

3. Restart KOReader.
4. Open it from the top menu: 🛠 **Tools** → **More tools** → **Substack**.

---

## Get started (2 minutes)

1. **Sign in:** Account → **Sign in with an email code**. (See [Signing in](#signing-in) for help.)
2. **Import:** say yes when it offers to import your subscriptions and the people you follow.
   You can also add a publication by hand: Publications → **+ Add publication…**
3. **Sync:** tap **Sync now**. Posts from the last 7 days download.
4. **Read:** open **Inbox**.

---

## Everyday use

### Inbox

Your unread articles, grouped by writer.

- **Tap a writer's heading** to fold or unfold it. Or use **Collapse all / Expand all**.
- **Long-press a heading** to see only that writer.
- **Grouped by writer** (at the top) switches to one plain list.
- **Sort:** newest, oldest, shortest, or by publication.
- **Short reads:** only articles you can finish in 5, 10 or 15 minutes.
- **Mark all as finished…** clears the Inbox.
- **Read next** opens an article you've started first, then the newest one.

**Long-press an article** to:
mark it finished or unread · re-download it · keep it (never auto-delete) · follow its publication · delete it.

### Sync now

- Gets new posts from everything you follow.
- If you're signed in, it also updates your **Saved** list and its covers.
- Tap the progress message to stop it.

### When you finish an article

A prompt offers: **Read next**, **Back to my book**, **Inbox**, **Keep**, **Delete article**, **Close article** or **Stay on this page**.

Don't want it? Turn it off in Settings. You'll get KOReader's normal end-of-book screen.

### Closing an article

Closing an article takes you back to the list you opened it from (a publication, Inbox, Latest, Saved or Digests).

While reading, open the Substack menu. The first item is **‹ Back to …**.

---

## Saved posts (from your phone)

Save a post in the Substack app on your phone. Read it on your e-reader.

**What you see:** a card for each post:
- title, subtitle, author and reading time
- a small cover on the right
- how far you've read it on the e-reader ("Not downloaded", "Not started", "45% read", "Finished")

**How it updates:**
- The list is kept on your device, so it opens **without internet**.
- It updates when you tap **Sync now**, or **☰ → Sync saved posts** (Saved only).
- Each sync gets your **latest 30 saves** and their covers.
- Older saves **stay on the list**. They don't disappear.

**Removing a post:** long-press it → **Remove from Saved list**.
- This only removes it from this list.
- It does **not** unsave it on Substack.
- If you downloaded it, the article and your highlights stay.

**Other options:**
- Tap a card to open it. It downloads the first time.
- ☰ → **Save all in this list for offline…** downloads every post in the list.

*Saved posts use an unofficial Substack feature, so it may break if Substack changes it.*

---

## More features

### Publications

- Tap a publication to see its posts. This works offline. Tap **Refresh** to update.
- **Long-press a publication** to:
  - **Mute** it: its posts stay out of your Inbox, Latest and syncs. You can still browse it here.
  - turn auto-download on or off
  - see what it recommends
  - unfollow it

### People you follow

On Substack, *subscribing* to a publication and *following* a person are different things.

- **Import my subscriptions & the people I follow** brings in both.
- If a person has their own publication, it's added with their Substack username.
- People without a publication are listed under Publications → **People you follow**. Their posts arrive with each sync.
- Notes aren't articles, so they're skipped.

### Latest from all publications

One list of the newest posts from everything you follow.

### Discover

- **Search publications.** You need to be signed in. Substack only allows search for signed-in users.
- **Recommended for you:** publications recommended by the ones you follow. The most recommended come first.
- In any list: **tap** to preview, **long-press** to follow.

### Library

- **Archive** (finished articles), **Kept & highlighted**, **All saved articles**.
- **Digests:** bundle unread articles into one magazine-style e-book with a table of contents. Afterwards it offers to move them to the Archive.
  - Make one any time: **Make a digest**.
  - Or turn on **Settings → Weekly digest** to get one every Monday.
- **Export highlights (Markdown):** all your highlights and notes in one file. Each one has the article title, author, publication and link. Works with Notion, Obsidian and similar apps.
- **Back up publications & settings:** saves your publication list and settings. It never saves your sign-in. The `.opml` file also works in other feed readers.
- **Restore from backup or OPML…:** restores a backup, or an OPML file from another reader.
- **Storage:** shows space used. Offers **Delete finished articles now**.

### My reading (stats)

A page about your reading:
- articles and reading time, this week and in total
- streaks
- the publications and writers you read most
- the days and times you read
- the article length you prefer
- a few simple observations

It opens like an article. It's never added to your bookshelf or history.

### While reading an article

The Substack menu also has:
- **Next unread article**
- **Follow** (if you don't follow that publication yet)

### Gestures

Put Substack actions on a tap or swipe:

⚙ → Taps and gestures → Gesture manager → pick a gesture → General → **Substack: …**

Available actions:
- sync now
- inbox
- next unread article
- latest posts
- saved posts
- close article (back to list)

Tip: a corner tap or a two-finger swipe down works well for "close article".

### Bookshelf home screen

If you use the Bookshelf plugin, closing an article shows Bookshelf with your list on top. So Back from the list lands on Bookshelf, not the file browser.

Turn this off: Settings → **Return to Bookshelf after closing an article**.

---

## Settings

| Setting | Options |
|---|---|
| **Download posts from** | last 12 hours, 1, 3, **7** (default), 14, 30 or 90 days, any date, or a custom number of days. Older posts aren't downloaded, which saves space. |
| **Sync automatically when Wi-Fi connects** | Off by default. At most once every 3 hours. |
| **Turn Wi-Fi off after syncing** | Only if the sync turned Wi-Fi on. |
| **Weekly digest** | A digest every Monday. |
| **New articles per sync** (all publications) | 10, **20**, 40, 80 |
| **New posts per publication per sync** | 1, **3**, 5, 10 |
| **Images** | **standard**, large, small or none. Smaller images open faster. Re-download an article to apply a change. |
| **Weekly reading goal** | 3, **5**, 7, 10 or 15 articles. Shown at the top of My reading. |
| **Short reads** | up to **5**, 10 or 15 minutes |
| **Comments** | **off**, top 10 or top 25. Added as a separate chapter. |
| **Podcast episodes** | **skipped**, or show notes only. KOReader can't play audio. |
| **Offer the next unread article when I finish one** | The end-of-article prompt. On by default. |
| **Return to Bookshelf after closing an article** | For the Bookshelf plugin. On by default. |
| **Keep articles out of "current read" and history** | Your book stays as your current read, and articles stay out of KOReader's history. On by default. |
| **Auto-delete finished articles** | after 7, **30** (default) or 90 days, or never. |
| **Download folder** | Where articles are saved. |
| **Reset settings to defaults** | Keeps your publications, sign-in and articles. |

---

## Signing in

### Option 1: Email code (easiest)

Substack only sends codes to a real web browser. So:

1. On your **phone**, open **substack.com/sign-in** in the browser (not the Substack app).
2. Enter your email and ask for a code. **Don't type the code there.**
3. On the **e-reader**: Account → **Sign in with an email code**. Enter your email, tap **Next**, then type the code.

No password needed.

### Option 2: Cookie file (most reliable)

Use this if the code doesn't work, or Substack asks for a captcha.

1. Open `substack_cookie.txt` (in the plugin folder) on a computer. The steps are written inside it.
2. In short: copy your `connect.sid` value from your browser
   (Developer Tools → Application → Cookies → substack.com).
   Some accounts have `substack.sid` instead.
3. Paste it over the placeholder line. Save the file as plain text.
4. Copy the file back into the `substack.koplugin` folder.
   (The top level of the device, or your KOReader home folder, also works.)
5. On the e-reader: Account → **Load session cookie from file**.

The plugin checks the value with Substack, then offers to delete the file.

### Option 3: Paste

Account → **Paste session cookie (advanced)**. Type or paste the same value.

### Good to know

- **Check sign-in** (in Account) tells you if Substack still accepts your session.
- If your sign-in expires, the next sync tells you.
- Your password is never stored. Only the session is.
- **Treat the session value like a password.** Never share it.

---

## How it handles lots of publications

- **Each sync downloads at most 20 new articles** (you can change this). It picks the newest across everything you follow. The rest stay under Publications, and the sync tells you how many.
- **Finished articles are deleted after 30 days.** Kept and highlighted ones never are.
- **Downloads stop when the device is almost full** (under 150 MB free). A message tells you what to clear.
- **Too many requests?** If Substack says so, the plugin waits and tries again.
- **Wi-Fi:** if Wi-Fi was off when a sync started, it's turned off again afterwards.
- **Speed:** menus stay quick with hundreds of articles. Offline lists keep 40 posts per publication.

---

## What the e-books look like

- One EPUB per article.
- The top shows the publication, title, subtitle, author, date and reading time.
- Images become e-ink-friendly JPEGs. Tiny decorative images are skipped.
- The post's cover image becomes the book cover.
- Footnotes open as pop-ups. Videos and tweets become links.
- Comments (if turned on) are a separate chapter.
- The publication is set as the series, so KOReader's highlight export gives properly labelled notes.

### Where files are saved

| What | Folder |
|---|---|
| Articles | `koreader/substack/<publication>/` |
| Digests | `koreader/substack/Digests/` |
| Exports and backups | `koreader/substack/Exports/` (copy them off over USB) |
| Stats page | `koreader/substack/Reports/` |

These folders sit outside your home folder, so articles don't mix with your books.

---

## Known limits

- It uses Substack's **unofficial** website features. It can break if Substack changes them.
- Email codes: Substack usually won't send a code when the e-reader asks. Ask for it from a phone or computer browser instead (see [Signing in](#signing-in)).
- **Paid posts** need an account that has access to them.
- Tested on a jailbroken Kindle Paperwhite only. Other KOReader devices should work, but haven't been tested.
- If the Kindle sleeps while an article is open, that's the Kindle's own sleep timer, not the plugin.

---

## Reset or uninstall

**Reset:** close KOReader. In KOReader's `settings/` folder, delete:
- `substack.lua`, `substack_library.lua`, `substack_cache.lua`
- **and** their `.old` copies (otherwise KOReader quietly restores them)

**Remove downloaded articles:** delete the `koreader/substack/` folder.

**Uninstall:** do both of the above, then delete `plugins/substack.koplugin`.

---

## Where settings are stored

KOReader's `settings/` folder: `substack.lua`, `substack_library.lua`, `substack_cache.lua`.

# Setting up sign-in for you and your friends

The app uses **Firebase** (free, by Google) for accounts and saved data, and **GitHub Pages** (free)
for its web link. Setup takes about 10 minutes, easiest on a computer. You only do it once.

## 1. Create a Firebase project
1. Go to https://console.firebase.google.com and sign in with your Google account.
2. Click **Create a project** (or **Add project**). Name it something like `lifehax`.
3. Google Analytics is optional: turn it off to keep things simple. Click **Create project**.

## 2. Turn on sign-in
1. In the left menu: **Security → Authentication → Get started**.
2. Under **Sign-in method**, click **Email/Password**, turn on the first switch, then **Save**.
   LifeHax uses usernames and passwords; behind the scenes each username becomes an internal
   address like `jake123@users.lifehax.app` that nobody ever sees or receives mail at.

## 3. Create the database and lock it down
1. Left menu: **Build → Firestore Database → Create database**.
2. Pick a location near you, then choose **Start in production mode**.
3. Open the **Rules** tab, delete what's there, paste everything from `firestore.rules`
   in this repo, and click **Publish**.
   This makes sure each person can only see their own data.

## 4. Get your app settings
1. Click the gear icon next to **Project Overview → Project settings**.
2. Under **Your apps**, click the web icon `</>`. Give it a nickname, leave Hosting unticked, click **Register app**.
3. You'll see a block like `const firebaseConfig = { apiKey: "...", ... }`.
   Copy those six values into `firebase-config.js`, replacing each `PASTE_...`.
   (Or paste the block to Claude and ask it to do this.) These values are safe to publish.

## 5. Put the app online with GitHub Pages
1. On GitHub, open this repository → **Settings → Pages**.
2. Under **Build and deployment → Source**, choose **GitHub Actions**.
3. Merge this branch into `main`. Every push to `main` then updates the site automatically
   (see the **Actions** tab). Your link will be `https://<your-github-username>.github.io/<repo-name>/`.
   Note: GitHub Pages on a *private* repository needs a paid GitHub plan. On a free plan, make the
   repository public. Your friends' data is still private, because it lives in Firebase, not in the repo.

## 6. Allow your new link to sign in
1. Back in Firebase: **Authentication → Settings → Authorized domains → Add domain**.
2. Add `<your-github-username>.github.io` (no `https://`, no path).

## 7. Share it
Send your friends the link. They tap **Create account** and pick a username and password.

### Someone forgot their password
There's no email reset with usernames. In Firebase: **Authentication → Users**, find
`theirname@users.lifehax.app`, open the ⋮ menu and **Delete account**. They can then sign up again with the
same username (their old progress is not carried over). Signed-in users can change their own password
under **Status → Account**.
On a phone they can use **Add to Home Screen** so it opens like an app.

### Optional: only let your friends in
By default anyone with the link can make an account (they still only ever see their own data).
To limit saving to people you choose, edit the rule in Firebase as described in the comment inside
`firestore.rules`, list their emails, and click **Publish**.

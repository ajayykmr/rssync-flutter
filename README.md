# RSSync

An RSS reader for Android and web, built with Flutter. Sign in, follow the feeds you like, and read the posts from all of them in one list.

I made it as the client for my [RSS aggregator backend in Go](https://github.com/ajayykmr/rssync-go), which fetches the feeds and stores the posts.

<p>
  <img src="screenshots/rssync-posts.png" width="32%" alt="Posts from followed feeds">
  <img src="screenshots/rssync-feeds.png" width="32%" alt="List of feeds with follow buttons">
  <img src="screenshots/rssync-add-feed.png" width="32%" alt="Adding a feed">
</p>

## What you can do

- Sign up, sign in, or continue as a guest
- See the latest posts from the feeds you follow, and open one to read it
- Browse all feeds, and follow or unfollow them
- Add a new feed by its URL

## How it works

- **State.** Each feature (auth, feeds, posts) has its own BLoC, so the screens only send events and show states such as loading, loaded or failed.
- **Layers.** Data providers make the HTTP calls, repositories turn the responses into models, and the BLoCs use the repositories.
- **Session.** The user and their token are stored on the device with `flutter_secure_storage`, so you stay signed in after closing the app.
- **Follow button.** Following or unfollowing a feed reloads only the follow list, not the whole feed list.

## Run it

Start the [backend](https://github.com/ajayykmr/rssync-go) first, then pass its address to the app:

```bash
flutter pub get
flutter run --dart-define=API_URL=http://localhost:8080/v1
```

"Continue as Guest" signs in as `guest@gmail.com` with the password `password`, so sign up with those once on your own backend to use it.

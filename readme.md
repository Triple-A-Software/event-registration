# Event registration

A plugin for [neleto](https://neleto.io/) that adds registrations to neleto's events and blog articles: visitors sign up for an event or an article (a webinar, a workshop announced as a post) on the website, and the page shows how many spots are still free.

## Features

- Registration can be switched on per event, with a capacity (or unlimited), a maximum number of seats per registration and an optional registration window. By default registration closes when the event starts.
- Free spots are shown on the event page and in event lists, e.g. "Noch 12 Plätze frei", "Ausgebucht" or "Warteliste".
- With the waitlist switched on, a fully booked event keeps taking registrations as waitlisted. When someone cancels, the oldest waitlisted registrations move up.
- The form asks for name, email and optionally organization, phone and a comment.
- In the settings you can link your privacy policy page: the form then has a required privacy checkbox. A newsletter checkbox can be switched on too, and the choice shows in the admin and the CSV.
- The confirmation email contains a link to cancel without logging in.
- In the admin you see the registrations of each event, can cancel or delete them and export them as CSV.
- Blog articles work the same way, in their own "Blog articles" tab. An article has no start date, so its registration stays open until the "Closes at" date or until it's fully booked.

## Usage in templates

Switch registration on for an event in the plugin's admin first; without that, both helpers render nothing.

On the event detail page (the page with the `/events/:slug` route), inside the component that shows the event:

```hbs
{{#if relations.global.event as event}}
  …
  {{ event_registration(event.id) }}
{{/if}}
```

In an event list, the free spots badge for each event:

```hbs
{{ event_spots(event.id) }}
```

On the blog post page (the `/blog/:slug` route) and in post lists, the same with `post_`:

```hbs
{{#if relations.global.post as post}}
  …
  {{ post_registration(post.id) }}
{{/if}}

{{ post_spots(post.id) }}
```

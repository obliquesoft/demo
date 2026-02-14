# Turbo 8 DOM Morphing Demo

A minimal Rails blog that demonstrates how to build SPA-like CRUD using Turbo 8's DOM morphing with standard RESTful routes — no custom Turbo Stream code in controllers.

## The Pattern

Turbo 8 introduced DOM morphing (`turbo_refreshes_with method: :morph`), which means standard `redirect_to` calls now produce smooth, SPA-like page updates. Combined with `turbo_frame_tag` scoping, you can build a full CRUD interface that operates inline from the index page.

### Key Idea

- **Index, Show, Edit** views share `turbo_frame_tag` scoping (keyed on `dom_id(post)`)
- **Create and Update** use vanilla `redirect_to` — morphing handles the smooth DOM update
- **Destroy** is the *only* action that responds to `turbo_stream` format, with a one-line `destroy.turbo_stream.erb` template

That's it. No `respond_to :turbo_stream` in create/update. No Turbo Stream broadcasting. No Stimulus controllers. Just frames + morphing + one stream template.

## Key Files to Reference

When using this demo as context for an LLM or skill, these are the files that matter:

### Layout (morphing setup)

**`app/views/layouts/application.html.erb`** — Look for:
```erb
<% turbo_refreshes_with method: :morph, scroll: :preserve %>
```
This single line in the `<head>` enables DOM morphing and scroll preservation for every page. It replaces Turbo's default behavior of swapping the entire `<body>`.

### Controller

**`app/controllers/posts_controller.rb`** — Look for:
- `create` and `update` use **standard `redirect_to`** with no format handling
- `destroy` is the only action with `respond_to` — it handles `format.turbo_stream` alongside `format.html`
- No `before_action :set_format`, no `respond_to :html, :turbo_stream` at the class level

### Views (turbo_frame scoping)

**`app/views/posts/_post.html.erb`** (index partial):
```erb
<%= turbo_frame_tag dom_id(post) do %>
  ...
<% end %>
```

**`app/views/posts/show.html.erb`** — Same `turbo_frame_tag dom_id(@post)` wrapping. When clicked from the index, the show content loads *inline* within that post's frame.

**`app/views/posts/edit.html.erb`** — Same frame ID. The edit form loads inline on the index. On submit, the redirect response is fetched within the frame, replacing the form with the updated content.

**`app/views/posts/destroy.turbo_stream.erb`** — The one Turbo Stream template:
```erb
<%= turbo_stream.remove @post %>
```

### Routes

**`config/routes.rb`** — Vanilla `resources :posts`. No custom routes needed.

## How It Feels

From the index page:
1. Click a post title → show content loads **inline** (no page reload)
2. Click "Edit" → form appears **inline** (no page reload)
3. Submit edit → updated post appears **inline** (redirect + morph within the frame)
4. Click "Delete" → post is **removed from the DOM** (turbo_stream.remove)
5. Click "New post" → navigates to new page, submit redirects back, **morphing** makes it smooth

## Setup

```sh
bin/setup
bin/rails db:seed
bin/rails server
```

## References

- [A Happier Happy Path in Turbo with Morphing](https://dev.37signals.com/a-happier-happy-path-in-turbo-with-morphing/) — 37signals blog post
- [Basecamp Fizzy](https://github.com/basecamp/fizzy) — Production Rails app using this pattern

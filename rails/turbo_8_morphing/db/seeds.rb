Post.find_or_create_by!(title: "Getting Started with Turbo 8 Morphing") do |post|
  post.body = "Turbo 8 introduces DOM morphing, which mutates existing DOM trees rather than replacing them. This preserves client state like scroll position, focus, and CSS transitions during page updates. Combined with turbo_frame scoping, you can build SPA-like CRUD interfaces using standard RESTful Rails routes."
end

Post.find_or_create_by!(title: "Why Morphing Changes Everything") do |post|
  post.body = "Before morphing, you needed Turbo Streams for every update — prepend, replace, remove actions scattered across your codebase. With morphing, a standard redirect_to is all you need. Turbo detects the page change and morphs the DOM instead of replacing it. The result feels instant, like a single-page app, but with zero JavaScript and vanilla Rails controllers."
end

Post.find_or_create_by!(title: "The One Exception: Destroy") do |post|
  post.body = "The only action that needs a Turbo Stream response is destroy. Since there's no page to redirect to that would naturally remove the element, we respond with turbo_stream format and use a simple destroy.turbo_stream.erb template containing turbo_stream.remove @post. That's it — one template, one line of Turbo Stream code for the entire resource."
end

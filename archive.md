---
layout: page
title: Archive
permalink: /archive/
---

The posts below are archived. Their contents are out of date and may no longer be applicable.

<div class="posts">
  {% assign archived_posts = site.posts | where_exp: "post", "post.archived == true" %}
  {% for post in archived_posts %}
    <article class="post">

      <h1><a href="{{ post.url | relative_url }}">{{ post.title }}</a></h1>

      <div class="entry">
        {{ post.excerpt }}
      </div>

      <a href="{{ post.url | relative_url }}" class="read-more">Read More</a>
    </article>
  {% endfor %}
</div>

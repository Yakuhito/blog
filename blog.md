---
layout: default
title: Blog
permalink: /blog
description: Field notes from my adventures across blockchain protocol development and cybersecurity
---

<article class="page blog-index">
  <h1>{{ page.title }}</h1>

  <div class="posts">
    <h2 class="section-label"><span class="special-colour">&gt; </span>Protocols &amp; DeFi</h2>
    <ul class="posts">
      {% assign protocol_posts = site.posts | where: "section", "protocols" %}
      {% for post in protocol_posts %}
        <li class="post">
          <span class="special-colour">>> </span>
          <a href="{{ site.baseurl }}{{ post.url }}" class="post-entry">{{ post.title }}</a>
          <span class="post-date"> ({{ post.date | date: "%B %e, %Y" }}) </span>
        </li>
      {% endfor %}
    </ul>
  </div>

  <div class="posts">
    <h2 class="section-label"><span class="special-colour">&gt; </span>Cybersecurity</h2>
    <ul class="posts">
      {% assign cyber_posts = site.posts | where: "section", "cybersecurity" %}
      {% for post in cyber_posts %}
        <li class="post">
          <span class="special-colour">>> </span>
          <a href="{{ site.baseurl }}{{ post.url }}" class="post-entry">{{ post.title }}</a>
          <span class="post-date"> ({{ post.date | date: "%B %e, %Y" }}) </span>
        </li>
      {% endfor %}
    </ul>
  </div>

  <div class="posts">
    <h2 class="section-label"><span class="special-colour">&gt; </span>HackTheBox</h2>
    <ul class="posts">
      {% assign htb_posts = site.posts | where: "section", "htb" %}
      {% for post in htb_posts %}
        <li class="post">
          <span class="special-colour">>> </span>
          <a href="{{ site.baseurl }}{{ post.url }}" class="post-entry">{{ post.title }}</a>
          <span class="post-date"> ({{ post.date | date: "%B %e, %Y" }}) </span>
        </li>
      {% endfor %}
    </ul>
  </div>
</article>

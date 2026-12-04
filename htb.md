---
layout: default
title: HTB Walk-Throughs
permalink: /htb
description: Field notes from my adventures across blockchain protocol development and cybersecurity
---

<article class="page">
  <h1>{{ page.title }}</h1>
  <ul class="posts">
    {% for post in site.categories.htb %}
      {% assign title = post.title | remove: " - HackTheBox Write-Up" %}
      <li class="post">
        <span class="special-colour">>> </span>
        <a href="{{ site.baseurl }}{{ post.url }}" class="post-entry">{{ title }}</a>
        <span class="post-date"> ({{ post.date | date: "%B %e, %Y" }}) </span>
      </li>
    {% endfor %}
  </ul>
</article>

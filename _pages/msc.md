---
layout: page
title: MSc
permalink: /msc/
description: My courses and the projects that came out of them.
---

{% assign m = site.data.msc %}

<style>
  .msc-table { width: 100%; border-collapse: collapse; margin-bottom: 2rem; }
  .msc-table th, .msc-table td { text-align: left; padding: .45rem .5rem; border-bottom: 1px solid var(--global-divider-color); }
</style>

**{{ m.program }}**, {{ m.university }}{% if m.gpa %} · Cumulative GPA: {{ m.gpa }}{% endif %}{% if m.credits %}<br>{{ m.credits }}{% endif %}

{{ m.intro }}

## Courses

<table class="msc-table">
  <thead><tr><th>Course</th><th>Term</th><th>Status</th><th>Grade</th><th>What I built</th></tr></thead>
  <tbody>
  {% for c in m.courses %}
    <tr><td>{{ c.name }}</td><td>{{ c.term }}</td><td>{{ c.status }}</td><td>{{ c.grade }}</td><td>{% if c.project and c.project != "" %}<a href="{{ c.project | relative_url }}">{{ c.built }}</a>{% else %}{{ c.built }}{% endif %}</td></tr>
  {% endfor %}
  </tbody>
</table>

---
layout: page
title: MSc
permalink: /msc/
description: Where my degree and thesis stand. Updated as things move.
---

{% assign m = site.data.msc %}

<style>
  .msc-stats { display: grid; grid-template-columns: repeat(auto-fit, minmax(10rem, 1fr)); gap: 1rem; margin: 1rem 0 2rem; }
  .msc-stat { border: 1px solid var(--global-divider-color); background: var(--global-card-bg-color); border-radius: 8px; padding: .8rem 1rem; }
  .msc-stat .v { font-size: 1.5rem; font-weight: 600; color: var(--global-theme-color); }
  .msc-stat .l { font-size: .85rem; color: var(--global-text-color-light); }
  .msc-bar { height: 8px; background: var(--global-divider-color); border-radius: 999px; overflow: hidden; margin: .5rem 0 0; }
  .msc-bar span { display: block; height: 100%; background: var(--global-theme-color); }
  .msc-timeline { list-style: none; padding: 0; margin: 0 0 2rem 9px; border-left: 2px solid var(--global-divider-color); }
  .msc-timeline li { position: relative; padding: 0 0 1.1rem 1.4rem; }
  .msc-timeline li::before { content: ""; position: absolute; left: -9px; top: .35rem; width: 12px; height: 12px; border-radius: 50%; background: var(--global-bg-color); border: 2px solid var(--global-divider-color); }
  .msc-timeline li.done::before { background: var(--global-theme-color); border-color: var(--global-theme-color); opacity: .55; }
  .msc-timeline li.now::before { background: var(--global-theme-color); border-color: var(--global-theme-color); box-shadow: 0 0 0 4px var(--global-divider-color); }
  .msc-timeline .when { font-size: .8rem; color: var(--global-text-color-light); display: block; }
  .msc-table { width: 100%; border-collapse: collapse; margin-bottom: 2rem; }
  .msc-table th, .msc-table td { text-align: left; padding: .45rem .5rem; border-bottom: 1px solid var(--global-divider-color); }
</style>

> **Placeholder data.** Every date, course and number here is invented. Edit `_data/msc.yml` to update this page; adding a file to `_news/` adds an entry to the research log.

**{{ m.program }}**, {{ m.university }}<br>
Thesis: _{{ m.thesis_title }}_{% if m.supervisor != "" %} · Supervisor: {{ m.supervisor }}{% endif %}<br>
Current stage: {{ m.current_stage }}

<div class="msc-bar" aria-label="Overall progress {{ m.overall_percent }}%"><span style="width: {{ m.overall_percent }}%"></span></div>

<div class="msc-stats">
{% for s in m.stats %}
  <div class="msc-stat"><div class="v">{{ s.value }}</div><div class="l">{{ s.label }}</div></div>
{% endfor %}
</div>

## Milestones

<ol class="msc-timeline">
{% for x in m.milestones %}
  <li class="{{ x.status }}"><span class="when">{{ x.when }}</span><strong>{{ x.what }}</strong>{% if x.note %}<br><small>{{ x.note }}</small>{% endif %}</li>
{% endfor %}
</ol>

## Coursework

<table class="msc-table">
  <thead><tr><th>Course</th><th>Term</th><th>Status</th></tr></thead>
  <tbody>
  {% for c in m.courses %}
    <tr><td>{{ c.name }}</td><td>{{ c.term }}</td><td>{{ c.status }}</td></tr>
  {% endfor %}
  </tbody>
</table>

## Outputs

{% for o in m.outputs %}
- {% if o.url %}[{{ o.text }}]({{ o.url | relative_url }}){% else %}{{ o.text }}{% endif %}
{% endfor %}

## Research log

{% assign log = site.news | reverse %}
{% for item in log %}
{% if item.content contains "MSc:" %}
- **{{ item.date | date: "%b %-d, %Y" }}**: {{ item.content | remove: "<p>" | remove: "</p>" | strip }}
{% endif %}
{% endfor %}

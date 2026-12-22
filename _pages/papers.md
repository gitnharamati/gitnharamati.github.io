---
layout: page
title: Papers
permalink: /papers/
editor: true
description: Papers, posters and reports I have written.
---

{% capture paper_count %}{% bibliography_count %}{% endcapture %}
{% if paper_count == "0" %}
My own papers, posters and reports will be listed here as I write them. For the research I'm reading, see the Research library on the [PhD page]({{ '/phd/' | relative_url }}).
{% else %}
{% bibliography %}
{% endif %}

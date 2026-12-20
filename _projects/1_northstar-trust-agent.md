---
layout: page
title: NorthStar Trust Agent
description: An AI agent that stops poisoned documents from reaching a company assistant's answers.
importance: 1
category: security
github: https://github.com/gitnharamati/northstar-deploy
---

Capstone project for Applied AI Agents for Cybersecurity Operations at Laurentian University, built with Group 11B in Fall 2026.

Company assistants answer from a knowledge base, so a fake memo slipped into it can end up repeated as advice. Our agent checks how far each retrieved document can be trusted, explains its decision with evidence, and sends sensitive recommendations to a human analyst for approval.

On our test questions it cut attacks that reached the answer from 85% to 0%. On new attacks written after the rules were frozen it caught about half, and the write-up is honest about that limit.

**Built with:** Python, retrieval-augmented generation, Gradio dashboard.

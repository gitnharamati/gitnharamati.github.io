---
layout: page
title: PhD
permalink: /phd/
editor: true
description: Early notes towards a PhD on ethical AI. This page is still being written.
---

## Research library

Papers and sources for the PhD project. Links open in a new tab.

{% include phd_research.liquid %}

## Ethical frameworks for AI development and implementation

_Literature review and annotated bibliography, December 2026_

### Overview

The scholarship largely agrees on what AI ethics should value and disagrees about whether stating those values changes anything. Early work catalogued and consolidated principles. Since about 2019 the harder questions have been how principles become engineering and organizational practice, who enforces them, and whose moral traditions they represent. "(not read in full)" marks works known here only from an abstract, record or summary; read those before relying on them.

### The frameworks

#### Principlism

Principle-based ethics is the dominant framework. [Floridi et al. 2018](https://doi.org/10.1007/s11023-018-9482-5) compared 47 principles from six initiatives, found that they mapped onto the four principles of bioethics (beneficence, non-maleficence, autonomy, justice), and added a fifth, explicability, covering both intelligibility and accountability. A review of 84 guidelines found transparency in 73, justice and fairness in 68, non-maleficence and responsibility in 60 each, and privacy in 47 ([Jobin et al. 2019](https://doi.org/10.1038/s42256-019-0088-2)). No principle appeared in every document, and the same words carried different interpretations, justifications and intended actors.

#### Alternatives to principles

Several traditions start somewhere other than a list of principles. Virtue approaches locate ethics in the character and motivation of developers: [Hagendorff 2022](https://doi.org/10.1007/s13347-022-00553-z) (not read in full) proposes justice, honesty, responsibility and care, supported by prudence and fortitude, and [Vallor 2016](https://doi.org/10.1093/acprof:oso/9780190498511.001.0001) (not read in full) is the standard book-length treatment. Design approaches ask how values can be built into systems ([van de Poel 2020](https://doi.org/10.1007/s11023-020-09537-4) (not read in full); [Umbrello and van de Poel 2021](https://doi.org/10.1007/s43681-021-00038-3) (not read in full)). For alignment, [Gabriel 2020](https://doi.org/10.1007/s11023-020-09539-2) (not read in full) argues that the task is to find fair principles that people with different moral beliefs could endorse, not to identify the true ones.

#### Relational and decolonial ethics

A growing body of work argues that the apparent consensus is regionally narrow. The guideline surveys support the premise: Africa and South America had no independent representation among the 84 documents in [Jobin et al. 2019](https://doi.org/10.1038/s42256-019-0088-2), and South America, Africa and Oceania together supplied under 4.5% of the 200 in [Corrêa et al. 2023](https://doi.org/10.1016/j.patter.2023.100857). The responses draw on decolonial theory ([Mohamed et al. 2020](https://doi.org/10.1007/s13347-020-00405-8) (not read in full); [Nemorin and Bonami 2026](https://doi.org/10.1007/s00146-026-02935-9) (not read in full)), relational ethics ([Birhane 2021](https://doi.org/10.1016/j.patter.2021.100205) (not read in full); [Mhlambi and Tiribelli 2023](https://doi.org/10.1007/s11245-022-09874-2) (not read in full)), Ubuntu ([Odero et al. 2024](https://doi.org/10.12688/wellcomeopenres.23021.1) (not read in full)) and Indigenous knowledge ([Lewis et al. 2024](https://doi.org/10.1007/s00146-024-02099-4) (not read in full)).

### From principles to practice

#### The case against principles alone

A central critique is that the bioethics analogy fails. [Mittelstadt 2019](https://doi.org/10.1038/s42256-019-0114-4) argues that AI development lacks four things that make principles work in medicine: common aims and fiduciary duties, a professional history with settled norms, proven methods for translating principles into practice, and legal and professional accountability. [Hagendorff 2020](https://doi.org/10.1007/s11023-020-09517-8) adds, from 21 guidelines, that coverage clusters on issues open to technical fixes, such as privacy, accountability and fairness, while labour, ecological cost and political abuse are neglected. He also cites a controlled study in which reading a professional code of ethics did not measurably change the decisions of students or developers. [Munn 2022](https://doi.org/10.1007/s43681-022-00209-w) (not read in full) goes further and calls AI ethics useless; [Seger 2022](https://doi.org/10.1007/s13347-022-00538-y) (not read in full) defends principlism.

#### Tools and audits

Tools have multiplied without closing the gap. [Morley et al. 2021](https://doi.org/10.1007/s11023-021-09563-w) conclude that most are either too flexible, which invites ethics washing, or too strict to fit context. They propose "Ethics as a Service", which splits responsibility between an independent board and the company's own staff, though they describe it as untested. The best-known practical instruments are model cards ([Mitchell et al. 2019](https://doi.org/10.1145/3287560.3287596) (not read in full)), datasheets ([Gebru et al. 2021](https://doi.org/10.1145/3458723) (not read in full)) and end-to-end internal audits ([Raji et al. 2020](https://doi.org/10.1145/3351095.3372873) (not read in full)).

#### Organizational evidence

Interview studies place the main obstacle in organizations and not in the principles. [Ali et al. 2023](https://doi.org/10.1145/3593013.3593990), with 25 interviews, found launch deadlines overriding ethics review, values that resisted the metrics driving incentives, and reorganizations that erased institutional knowledge, leaving individuals to carry the career risk. [Ahlawat et al. 2024](https://doi.org/10.48550/arXiv.2409.06926), a preprint, with 26 interviews at eight technology companies, found that these teams could usually measure problems but rarely had authority to fix them, and that regulatory pressure was their most effective argument. Both samples are small and drawn from the technology sector. [Dotan et al. 2026](https://doi.org/10.1007/s10664-026-10861-z) (not read in full) study the same split between statements and operations as organizational "decoupling".

#### Governance and law

Voluntary guidance dominates the documents, which explains much of the enforcement complaint. In the preprint of [Corrêa et al. 2023](https://doi.org/10.1016/j.patter.2023.100857), 98% of 200 guidelines were non-binding, 4.5% proposed legally binding rules, and 2% offered practical implementation tools. Academic work on governance is thin in the same places: the preprint of [Batool et al. 2025](https://doi.org/10.1007/s43681-024-00653-w) found that only 5 of 61 studies addressed who governs, what is governed, when and how together. The published version reports 28 articles, so quote its figures and not the preprint's.

#### Generative AI

Generative AI has widened the agenda faster than the evidence. [Hagendorff 2024](https://doi.org/10.1007/s11023-024-09694-w) identified 378 normative issues in 19 areas across 179 papers, led by fairness and safety. He also warns that the literature leans toward risk, repeats claims with little empirical support, and gives little attention to multimodal models and agents. [Weidinger et al. 2022](https://doi.org/10.1145/3531146.3533088) (not read in full) is the usual starting taxonomy for language-model risks.

### Research gaps

Four openings suit a doctoral project.

1. **Outcome evidence.** The organizational studies read here rest on interviews about process. None measures whether adopting a framework reduces harm.
2. **Conflicts between principles.** Guidelines seldom say which principle prevails when two collide ([Jobin et al. 2019](https://doi.org/10.1038/s42256-019-0088-2)).
3. **Non-Western frameworks in use.** The relational and decolonial works found here are mainly conceptual; tests inside development teams would be new ground.
4. **Agents and multimodal systems.** The generative AI review names both as under-studied ([Hagendorff 2024](https://doi.org/10.1007/s11023-024-09694-w)).

### Annotated bibliography

Notes on works marked "(not read in full)" describe their subject and stated aim, not verified findings. Years are of first publication, which may precede the printed issue.

#### Books, single-author and textbooks

- Bartneck, C., Lütge, C., Wagner, A., & Welsh, S. (2021). _An Introduction to Ethics in Robotics and AI_. Springer. [doi:10.1007/978-3-030-51110-4](https://doi.org/10.1007/978-3-030-51110-4) (not read in full)  
  Introductory textbook. Open access.

- Boddington, P. (2017). _Towards a Code of Ethics for Artificial Intelligence_. Springer. [doi:10.1007/978-3-319-60648-4](https://doi.org/10.1007/978-3-319-60648-4) (not read in full)  
  Early book-length study of what a code of ethics for AI requires.

- Coeckelbergh, M. (2020). _AI Ethics_. MIT Press. [doi:10.7551/mitpress/12549.001.0001](https://doi.org/10.7551/mitpress/12549.001.0001) (not read in full)  
  Short introduction to the philosophical and policy debates.

- Crawford, K. (2021). _Atlas of AI: Power, Politics, and the Planetary Costs of Artificial Intelligence_. Yale University Press. [doi:10.12987/9780300252392](https://doi.org/10.12987/9780300252392) (not read in full)  
  Critical account of the labour, data, materials and power behind AI.

- D'Ignazio, C., & Klein, L. F. (2020). _Data Feminism_. MIT Press. [doi:10.7551/mitpress/11805.001.0001](https://doi.org/10.7551/mitpress/11805.001.0001) (not read in full)  
  Intersectional feminist framework for data science.

- Dignum, V. (2019). _Responsible Artificial Intelligence: How to Develop and Use AI in a Responsible Way_. Springer. [doi:10.1007/978-3-030-30371-6](https://doi.org/10.1007/978-3-030-30371-6) (not read in full)  
  A computer scientist's guide to responsible design, for developers as well as ethicists.

- Floridi, L. (2023). _The Ethics of Artificial Intelligence: Principles, Challenges, and Opportunities_. Oxford University Press. [doi:10.1093/oso/9780198883098.001.0001](https://doi.org/10.1093/oso/9780198883098.001.0001) (not read in full)  
  Unifies the main principle sets, then treats risks, good practice and policy.

- Stahl, B. C. (2021). _Artificial Intelligence for a Better Future: An Ecosystem Perspective on the Ethics of AI and Emerging Digital Technologies_. Springer. [doi:10.1007/978-3-030-69978-9](https://doi.org/10.1007/978-3-030-69978-9) (not read in full)  
  Treats AI ethics as an ecosystem problem, not one of individual systems. Open access.

- Vallor, S. (2016). _Technology and the Virtues: A Philosophical Guide to a Future Worth Wanting_. Oxford University Press. [doi:10.1093/acprof:oso/9780190498511.001.0001](https://doi.org/10.1093/acprof:oso/9780190498511.001.0001) (not read in full)  
  Virtue ethics for emerging technology.

- Vallor, S. (2024). _The AI Mirror: How to Reclaim Our Humanity in an Age of Machine Thinking_. Oxford University Press. [doi:10.1093/oso/9780197759066.001.0001](https://doi.org/10.1093/oso/9780197759066.001.0001) (not read in full)  
  Philosophical critique of how machine-learning systems reflect human values back at us.

- Wallach, W., & Allen, C. (2009). _Moral Machines_. Oxford University Press. [doi:10.1093/acprof:oso/9780195374049.001.0001](https://doi.org/10.1093/acprof:oso/9780195374049.001.0001) (not read in full)  
  Foundational work on building moral decision-making into machines.

#### Books, handbooks and edited collections

- Dubber, M. D., Pasquale, F., & Das, S. (Eds.) (2020). _The Oxford Handbook of Ethics of AI_. Oxford University Press. [doi:10.1093/oxfordhb/9780190067397.001.0001](https://doi.org/10.1093/oxfordhb/9780190067397.001.0001) (not read in full)  
  Interdisciplinary, context-focused reference work.

- Eke, D. O., Wakunuma, K., & Akintoye, S. (Eds.) (2023). _Responsible AI in Africa: Challenges and Opportunities_. Springer. [doi:10.1007/978-3-031-08215-3](https://doi.org/10.1007/978-3-031-08215-3) (not read in full)  
  Edited volume on responsible AI in African contexts.

- Floridi, L. (Ed.) (2021). _Ethics, Governance, and Policies in Artificial Intelligence_. Springer. [doi:10.1007/978-3-030-81907-1](https://doi.org/10.1007/978-3-030-81907-1) (not read in full)  
  22 chapters on ethics, governance and policy.

- Gouveia, S. S. (Ed.) (2026). _The Palgrave Handbook on the Ethics of Artificial Intelligence_. Palgrave Macmillan. [doi:10.1007/978-3-032-15112-4](https://doi.org/10.1007/978-3-032-15112-4) (not read in full)  
  The newest handbook found: 56 chapters, including sector-specific ones.

- Gunkel, D. J. (Ed.) (2024). _Handbook on the Ethics of Artificial Intelligence_. Edward Elgar. [doi:10.4337/9781803926728](https://doi.org/10.4337/9781803926728) (not read in full)  
  Critical handbook on moral opportunities and challenges.

- Liao, S. M. (Ed.) (2020). _Ethics of Artificial Intelligence_. Oxford University Press. [doi:10.1093/oso/9780190905033.001.0001](https://doi.org/10.1093/oso/9780190905033.001.0001) (not read in full)  
  Philosophers' essays on AI ethics.

- Smuha, N. A. (Ed.) (2025). _The Cambridge Handbook of the Law, Ethics and Policy of Artificial Intelligence_. Cambridge University Press. [doi:10.1017/9781009367783](https://doi.org/10.1017/9781009367783) (not read in full)  
  Recent handbook joining ethics to law and policy, with an open-access chapter on design for values.

- Voeneky, S., Kellmeyer, P., Mueller, O., & Burgard, W. (Eds.) (2022). _The Cambridge Handbook of Responsible Artificial Intelligence: Interdisciplinary Perspectives_. Cambridge University Press. [doi:10.1017/9781009207898](https://doi.org/10.1017/9781009207898) (not read in full)  
  Philosophical, legal and technical perspectives on responsible AI.

- Véliz, C. (Ed.) (2021). _Oxford Handbook of Digital Ethics_. Oxford University Press. [doi:10.1093/oxfordhb/9780198857815.001.0001](https://doi.org/10.1093/oxfordhb/9780198857815.001.0001) (not read in full)  
  Places AI ethics within wider digital ethics.

#### Articles on principles and guidelines

- Corrêa, N. K., Galvão, C., Santos, J. W., et al. (2023). Worldwide AI ethics: A review of 200 guidelines and recommendations for AI governance. _Patterns_, 4(10), 100857. [doi:10.1016/j.patter.2023.100857](https://doi.org/10.1016/j.patter.2023.100857)  
  Extends the survey to 200 documents from 37 countries. Read as preprint, where some figures differ between sections.

- Floridi, L., & Cowls, J. (2019). A Unified Framework of Five Principles for AI in Society. _Harvard Data Science Review_, 1(1). [doi:10.1162/99608f92.8cd550d1](https://doi.org/10.1162/99608f92.8cd550d1) (not read in full)  
  Shorter, widely cited restatement of the five principles.

- Floridi, L., Cowls, J., Beltrametti, M., et al. (2018). AI4People—An Ethical Framework for a Good AI Society: Opportunities, Risks, Principles, and Recommendations. _Minds and Machines_, 28(4), 689-707. [doi:10.1007/s11023-018-9482-5](https://doi.org/10.1007/s11023-018-9482-5)  
  Derives the five principles; offers 20 policy recommendations.

- Jobin, A., Ienca, M., & Vayena, E. (2019). The global landscape of AI ethics guidelines. _Nature Machine Intelligence_, 1(9), 389-399. [doi:10.1038/s42256-019-0088-2](https://doi.org/10.1038/s42256-019-0088-2)  
  The benchmark survey: 84 documents. Corpus closes in April 2019 and leans toward English.

- Seger, E. (2022). In Defence of Principlism in AI Ethics and Governance. _Philosophy & Technology_, 35(2), 45. [doi:10.1007/s13347-022-00538-y](https://doi.org/10.1007/s13347-022-00538-y) (not read in full)  
  Defends principlism against its critics.

- Whittlestone, J., Nyrup, R., Alexandrova, A., & Cave, S. (2019). The Role and Limits of Principles in AI Ethics: Towards a Focus on Tensions. _Proceedings of the 2019 AAAI/ACM Conference on AI, Ethics, and Society_, 195-200. [doi:10.1145/3306618.3314289](https://doi.org/10.1145/3306618.3314289) (not read in full)  
  Argues for focusing on tensions between principles.

#### Articles on critiques

- Bietti, E. (2020). From ethics washing to ethics bashing: A view on tech ethics from within moral philosophy. _Proceedings of the 2020 Conference on Fairness, Accountability, and Transparency_, 210-219. [doi:10.1145/3351095.3372860](https://doi.org/10.1145/3351095.3372860) (not read in full)  
  Examines both ethics washing and the dismissal of ethics.

- Fukuda‐Parr, S., & Gibbons, E. (2021). Emerging Consensus on ‘Ethical AI’: Human Rights Critique of Stakeholder Guidelines. _Global Policy_, 12(S6), 32-44. [doi:10.1111/1758-5899.12965](https://doi.org/10.1111/1758-5899.12965) (not read in full)  
  Assesses guidelines against human rights standards.

- Greene, D., Hoffmann, A. L., & Stark, L. (2019). Better, Nicer, Clearer, Fairer: A Critical Assessment of the Movement for Ethical Artificial Intelligence and Machine Learning. _Proceedings of the Annual Hawaii International Conference on System Sciences_. [doi:10.24251/hicss.2019.258](https://doi.org/10.24251/hicss.2019.258) (not read in full)  
  Critical reading of the ethical AI movement's own statements.

- Hagendorff, T. (2020). The Ethics of AI Ethics: An Evaluation of Guidelines. _Minds and Machines_, 30(1), 99-120. [doi:10.1007/s11023-020-09517-8](https://doi.org/10.1007/s11023-020-09517-8)  
  Compares 21 guidelines and their omissions. A published correction exists that was not opened.

- Mittelstadt, B. (2019). Principles alone cannot guarantee ethical AI. _Nature Machine Intelligence_, 1(11), 501-507. [doi:10.1038/s42256-019-0114-4](https://doi.org/10.1038/s42256-019-0114-4)  
  Why medical principlism does not transfer to AI; recommends licensing developers of high-risk systems.

- Munn, L. (2022). The uselessness of AI ethics. _AI and Ethics_, 3(3), 869-877. [doi:10.1007/s43681-022-00209-w](https://doi.org/10.1007/s43681-022-00209-w) (not read in full)  
  Argues that AI principles are ineffective.

- Rességuier, A., & Rodrigues, R. (2020). AI ethics should not remain toothless! A call to bring back the teeth of ethics. _Big Data & Society_, 7(2). [doi:10.1177/2053951720942541](https://doi.org/10.1177/2053951720942541) (not read in full)  
  Calls for ethics to recover its critical force.

- van Maanen, G. (2022). AI Ethics, Ethics Washing, and the Need to Politicize Data Ethics. _Digital Society_, 1(2), 9. [doi:10.1007/s44206-022-00013-3](https://doi.org/10.1007/s44206-022-00013-3) (not read in full)  
  Argues for politicizing data ethics.

#### Articles on virtue, design and alignment

- Gabriel, I. (2020). Artificial Intelligence, Values, and Alignment. _Minds and Machines_, 30(3), 411-437. [doi:10.1007/s11023-020-09539-2](https://doi.org/10.1007/s11023-020-09539-2) (not read in full)  
  Distinguishes possible targets of alignment and defends fair principles.

- Hagendorff, T. (2022). A Virtue-Based Framework to Support Putting AI Ethics into Practice. _Philosophy & Technology_, 35(3), 55. [doi:10.1007/s13347-022-00553-z](https://doi.org/10.1007/s13347-022-00553-z) (not read in full)  
  Four basic AI virtues and two second-order ones.

- Umbrello, S., & van de Poel, I. (2021). Mapping value sensitive design onto AI for social good principles. _AI and Ethics_, 1(3), 283-296. [doi:10.1007/s43681-021-00038-3](https://doi.org/10.1007/s43681-021-00038-3) (not read in full)  
  Adapts value sensitive design to AI for social good.

- van de Poel, I. (2020). Embedding Values in Artificial Intelligence (AI) Systems. _Minds and Machines_, 30(3), 385-409. [doi:10.1007/s11023-020-09537-4](https://doi.org/10.1007/s11023-020-09537-4) (not read in full)  
  Account of what it means for an AI system to embody values.

#### Articles on relational and non-Western frameworks

- Birhane, A. (2021). Algorithmic injustice: a relational ethics approach. _Patterns_, 2(2), 100205. [doi:10.1016/j.patter.2021.100205](https://doi.org/10.1016/j.patter.2021.100205) (not read in full)  
  Relational ethics as an alternative to rationalist fairness.

- Lewis, J. E., Whaanga, H., & Yolgörmez, C. (2024). Abundant intelligences: placing AI within Indigenous knowledge frameworks. _AI & SOCIETY_, 40(4), 2141-2157. [doi:10.1007/s00146-024-02099-4](https://doi.org/10.1007/s00146-024-02099-4) (not read in full)  
  AI within Indigenous knowledge frameworks.

- Mhlambi, S., & Tiribelli, S. (2023). Decolonizing AI Ethics: Relational Autonomy as a Means to Counter AI Harms. _Topoi_, 42(3), 867-880. [doi:10.1007/s11245-022-09874-2](https://doi.org/10.1007/s11245-022-09874-2) (not read in full)  
  Relational autonomy as a response to AI harms. A published correction exists that was not opened.

- Mohamed, S., Png, M., & Isaac, W. (2020). Decolonial AI: Decolonial Theory as Sociotechnical Foresight in Artificial Intelligence. _Philosophy & Technology_, 33(4), 659-684. [doi:10.1007/s13347-020-00405-8](https://doi.org/10.1007/s13347-020-00405-8) (not read in full)  
  Decolonial theory applied to AI, with proposed tactics.

- Nemorin, S., & Bonami, B. (2026). AI ethics through a decolonial lens: what does AI ethics look like if we take seriously the push to decolonise it?. _AI & SOCIETY_, 41(7), 6445-6457. [doi:10.1007/s00146-026-02935-9](https://doi.org/10.1007/s00146-026-02935-9) (not read in full)  
  What a decolonial AI ethics would require in concept and practice.

- Odero, B., Nderitu, D., & Samuel, G. (2024). The Ubuntu Way: Ensuring Ethical AI Integration in Health Research. _Wellcome Open Research_, 9, 625. [doi:10.12688/wellcomeopenres.23021.1](https://doi.org/10.12688/wellcomeopenres.23021.1) (not read in full)  
  Ubuntu-based framework for AI in health research. The record retrieved was version 1 on a platform with post-publication peer review; check its review status.

#### Articles on tools, auditing and documentation

- Gebru, T., Morgenstern, J., Vecchione, B., Wortman Vaughan, J., Wallach, H., Daumé, H., III, & Crawford, K. (2021). Datasheets for datasets. _Communications of the ACM_, 64(12), 86-92. [doi:10.1145/3458723](https://doi.org/10.1145/3458723) (not read in full)  
  Proposes datasheets for datasets.

- Laine, J., Minkkinen, M., & Mäntymäki, M. (2024). Ethics-based AI auditing: A systematic literature review on conceptualizations of ethical principles and knowledge contributions to stakeholders. _Information & Management_, 61(5), 103969. [doi:10.1016/j.im.2024.103969](https://doi.org/10.1016/j.im.2024.103969) (not read in full)  
  Systematic review of ethics-based auditing.

- Mitchell, M., Wu, S., Zaldivar, A., et al. (2019). Model Cards for Model Reporting. _Proceedings of the Conference on Fairness, Accountability, and Transparency_, 220-229. [doi:10.1145/3287560.3287596](https://doi.org/10.1145/3287560.3287596) (not read in full)  
  Proposes model cards.

- Morley, J., Elhalal, A., Garcia, F., Kinsey, L., Mökander, J., & Floridi, L. (2021). Ethics as a Service: A Pragmatic Operationalisation of AI Ethics. _Minds and Machines_, 31(2), 239-256. [doi:10.1007/s11023-021-09563-w](https://doi.org/10.1007/s11023-021-09563-w)  
  Conceptual proposal for shared ethical responsibility.

- Morley, J., Floridi, L., Kinsey, L., & Elhalal, A. (2019). From What to How: An Initial Review of Publicly Available AI Ethics Tools, Methods and Research to Translate Principles into Practices. _Science and Engineering Ethics_, 26(4), 2141-2168. [doi:10.1007/s11948-019-00165-5](https://doi.org/10.1007/s11948-019-00165-5) (not read in full)  
  Typology of tools for applying principles across the machine-learning pipeline.

- Mökander, J., & Floridi, L. (2021). Ethics-Based Auditing to Develop Trustworthy AI. _Minds and Machines_, 31(2), 323-327. [doi:10.1007/s11023-021-09557-8](https://doi.org/10.1007/s11023-021-09557-8) (not read in full)  
  Short argument for ethics-based auditing.

- Prem, E. (2023). From ethical AI frameworks to tools: a review of approaches. _AI and Ethics_, 3(3), 699-716. [doi:10.1007/s43681-023-00258-9](https://doi.org/10.1007/s43681-023-00258-9) (not read in full)  
  Review of approaches from frameworks to tools.

- Raji, I. D., Smart, A., White, R. N., et al. (2020). Closing the AI accountability gap: Defining an end-to-end framework for internal algorithmic auditing. _Proceedings of the 2020 Conference on Fairness, Accountability, and Transparency_, 33-44. [doi:10.1145/3351095.3372873](https://doi.org/10.1145/3351095.3372873) (not read in full)  
  End-to-end internal audit framework.

- Selbst, A. D., Boyd, D., Friedler, S. A., Venkatasubramanian, S., & Vertesi, J. (2019). Fairness and Abstraction in Sociotechnical Systems. _Proceedings of the Conference on Fairness, Accountability, and Transparency_, 59-68. [doi:10.1145/3287560.3287598](https://doi.org/10.1145/3287560.3287598) (not read in full)  
  Pitfalls of abstracting fairness from social context.

#### Articles on implementation in organizations

- Ahlawat, A., Winecoff, A., & Mayer, J. (2024). Minimum Viable Ethics: From Institutionalizing Industry AI Governance to Product Impact. arXiv preprint 2409.06926. [doi:10.48550/arXiv.2409.06926](https://doi.org/10.48550/arXiv.2409.06926)  
  26 interviews on turning AI ethics into product decisions.

- Ali, S. J., Christin, A., Smart, A., & Katila, R. (2023). Walking the Walk of AI Ethics: Organizational Challenges and the Individualization of Risk among Ethics Entrepreneurs. _2023 ACM Conference on Fairness Accountability and Transparency_, 217-226. [doi:10.1145/3593013.3593990](https://doi.org/10.1145/3593013.3593990)  
  25 interviews with AI ethics workers.

- Dotan, R., Gershoni, T., Hadar, I., & Luria, G. (2026). Decoupling in AI ethics: Learning how to walk the talk. _Empirical Software Engineering_, 31(5), 131. [doi:10.1007/s10664-026-10861-z](https://doi.org/10.1007/s10664-026-10861-z) (not read in full)  
  Empirical study of the gap between AI ethics statements and operations.

- Madaio, M. A., Stark, L., Wortman Vaughan, J., & Wallach, H. (2020). Co-Designing Checklists to Understand Organizational Challenges and Opportunities around Fairness in AI. _Proceedings of the 2020 CHI Conference on Human Factors in Computing Systems_, 1-14. [doi:10.1145/3313831.3376445](https://doi.org/10.1145/3313831.3376445) (not read in full)  
  Co-designs fairness checklists with practitioners.

- Morley, J., Kinsey, L., Elhalal, A., Garcia, F., Ziosi, M., & Floridi, L. (2021). Operationalising AI ethics: barriers, enablers and next steps. _AI & SOCIETY_, 38(1), 411-423. [doi:10.1007/s00146-021-01308-8](https://doi.org/10.1007/s00146-021-01308-8) (not read in full)  
  Asks practitioners what motivates, blocks and would help them.

- Rakova, B., Yang, J., Cramer, H., & Chowdhury, R. (2021). Where Responsible AI meets Reality: Practitioner Perspectives on Enablers for Shifting Organizational Practices. _Proceedings of the ACM on Human-Computer Interaction_, 5(CSCW1), 1-23. [doi:10.1145/3449081](https://doi.org/10.1145/3449081) (not read in full)  
  Practitioner interviews on structures that help or hinder.

- Ratul, S. H. M., Howlader, N. A., Sayed, N. A., et al. (2026). The implementation gap in responsible AI: a systematic review of ethical, employment, and operational mechanisms. _AI and Ethics_, 6(6), 691. [doi:10.1007/s43681-026-01555-9](https://doi.org/10.1007/s43681-026-01555-9) (not read in full)  
  Very recent systematic review of the implementation gap.

- Wecker, L., Nielsen, J. A., Nasrollahi, K., & Ploug, T. (2025). A review of ethical AI frameworks in product development: taking stock and moving forward. _AI and Ethics_, 6(1), 78. [doi:10.1007/s43681-025-00952-w](https://doi.org/10.1007/s43681-025-00952-w) (not read in full)  
  Reviews 62 frameworks for AI product development, 2015 to 2024.

#### Articles on governance and regulation

- Baeyaert, J. (2025). Operationalising ethical AI governance: a triadic framework for the European AI act. _AI and Ethics_, 6(1), 21. [doi:10.1007/s43681-025-00882-7](https://doi.org/10.1007/s43681-025-00882-7) (not read in full)  
  Framework for operationalizing ethics under the EU AI Act.

- Batool, A., Zowghi, D., & Bano, M. (2025). AI governance: a systematic literature review. _AI and Ethics_, 5(3), 3265-3279. [doi:10.1007/s43681-024-00653-w](https://doi.org/10.1007/s43681-024-00653-w)  
  Systematic review organized by who, what, when and how. Read as an earlier preprint with a larger corpus.

- Gunasekara, L., El-Haber, N., Nagpal, S., Moraliyage, H., Issadeen, Z., Manic, M., & De Silva, D. (2025). A Systematic Review of Responsible Artificial Intelligence Principles and Practice. _Applied System Innovation_, 8(4), 97. [doi:10.3390/asi8040097](https://doi.org/10.3390/asi8040097) (not read in full)  
  Systematic review of responsible AI principles and practice.

- Papagiannidis, E., Mikalef, P., & Conboy, K. (2025). Responsible artificial intelligence governance: A review and research framework. _The Journal of Strategic Information Systems_, 34(2), 101885. [doi:10.1016/j.jsis.2024.101885](https://doi.org/10.1016/j.jsis.2024.101885) (not read in full)  
  Review and research framework for responsible AI governance.

- Veale, M., & Zuiderveen Borgesius, F. (2021). Demystifying the Draft EU Artificial Intelligence Act — Analysing the good, the bad, and the unclear elements of the proposed approach. _Computer Law Review International_, 22(4), 97-112. [doi:10.9785/cri-2021-220402](https://doi.org/10.9785/cri-2021-220402) (not read in full)  
  Legal analysis of the 2021 draft EU AI Act, not the final law.

#### Articles on generative AI

- Hagendorff, T. (2024). Mapping the Ethics of Generative AI: A Comprehensive Scoping Review. _Minds and Machines_, 34(4), 39. [doi:10.1007/s11023-024-09694-w](https://doi.org/10.1007/s11023-024-09694-w)  
  Scoping review of 179 papers; includes preprints of uneven quality.

- Weidinger, L., Uesato, J., Rauh, M., et al. (2022). Taxonomy of Risks posed by Language Models. _2022 ACM Conference on Fairness Accountability and Transparency_, 214-229. [doi:10.1145/3531146.3533088](https://doi.org/10.1145/3531146.3533088) (not read in full)  
  Taxonomy of risks from language models.

### Coverage

Coverage: the works read in full came as automatic summaries of their full text, not the text itself, so check an exact number against the paper before you reuse it. Springer's site refused access, so its 2025 and 2026 articles are known only from abstracts and search summaries, and no books were read. This was a broad search and not a PRISMA-style systematic one: Scopus, Web of Science and PhilPapers were not searched, and preprints from the last few weeks may be missing.

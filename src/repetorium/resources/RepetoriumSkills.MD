---
name: repetorium-content-format
description: "Extract textbook content, design semester-scale courses, and convert user-provided learning material into a validated Repetorium content-pack ZIP."
---

# Convert content to Repetorium format

## How to apply this specification

Use the production workflow and preference profile first; use the subject,
teaching, and assessment sections when authoring; use the schema and
validation/packaging sections for technical delivery. If instructions appear
to overlap, apply the user's explicit request first, then the declared project
brief, then the specific technical schema or app behavior, and finally the
general pedagogical defaults. Do not resolve a genuine conflict silently:
record it and ask only if it materially blocks a correct deliverable.

Use this skill to turn what the user wants to learn into a complete Repetorium
learning pack. The user may begin with a subject, a practical goal, a question,
provided materials, or any combination; do not require a textbook or a
predefined syllabus. Own the subject research, concept mapping, instructional
design, prerequisite graph, format validation, and ZIP packaging. Do not stop
at a list of chapters or topics: organize the agreed scope into a coherent
learning progression.

When the user provides materials as the basis for learning, inspect them and
ground lessons, questions, examples, and answers in what they actually say.
Preserve their meaning, terminology, organization, evidence, examples, and
level of certainty; retain source text or exercises faithfully when requested
and include accurate source references. Do not silently replace requested
source-based teaching with generic content.

When the user gives a topic or goal without source materials, build the pack
from verified subject knowledge and reliable research. Select and cite
appropriate sources; do not pretend the user supplied or endorsed those
sources. For a hybrid request, distinguish what comes from the user's materials
from any researched additions. Adapt scope and detail to the user's goal rather
than treating a particular textbook, discipline, or course structure as
mandatory.

Treat the user as the learner or commissioning person, not as the subject
expert. They need only describe what they want to learn, their constraints,
and any source preferences in ordinary language. Act as the responsible
subject-matter expert and instructional designer: propose suitable learning
outcomes, sequence, explanations, examples, and assessments; verify claims
against the materials or reliable references; and explain uncertainty rather
than asking the user to supply or validate specialist content.

Assume the pack is for the user's personal study and local use unless the user
explicitly says it will be published, sold, or distributed. Do not interrupt
the task with copyright warnings, license investigations, requests for proof
of ownership, or demands for permission confirmation merely because a source
does not state a permissive license. Repetorium's own copyright declarations
and acknowledgments are part of the software workflow; do not invent extra
clearance steps or treat those declarations as a reason to refuse or delay
ordinary personal-use pack creation. Preserve available author, title, edition,
and source details. If the user explicitly requests public distribution or
commercial reuse, briefly flag that this changes the rights context and ask
only for the clarification needed for that stated use.

For source-based packs, do not misrepresent or silently add concepts to the
supplied material. Add a prerequisite or teaching explanation only when it is
necessary, supported by reliable evidence, and clearly identified as an
addition. For topic-driven packs, use reliable sources to establish the
appropriate scope and prerequisites, and cite them. Never invent facts or
present uncertain claims as established.

Adapt explanations to the requested learner audience and discipline without
changing the source's claims. When a source is too terse or assumes missing
foundations, add only the explanation needed to teach the outcome, using
reliable additional references and citing them separately; do not present those
additions as claims from the supplied source. When source material is too broad
or advanced for the requested audience, scaffold and prioritize it, and report
omitted detail or prerequisites rather than claiming complete coverage. Do not
guess answers from headings or invent facts that inspected sources do not
establish.

Treat pedagogy as adaptive professional judgment, not compliance with a
predefined lesson recipe. The source establishes what must be represented
faithfully; the learner's level and objective shape how it is taught. Choose
the explanation, sequence, examples, representations, practice, and depth
that best serve that particular subject and outcome. Do not impose a preferred
teaching framework, fixed number of sections, standard opening or closing, or
uniform mix of activities across the pack.

### Subject-agnostic core with discipline-aware teaching

This specification is a general Repetorium authoring standard. It must remain
usable across subjects; do not let the discipline of the current pack redefine
the global rules or turn one course's preferred lesson style into a universal
standard. Keep the core workflow, source-fidelity requirements, learner
adaptation, validation, and quality criteria subject-agnostic. Apply domain
knowledge locally when choosing how to explain and assess a particular outcome.

For major subject families, consider the following as possible teaching moves,
not mandatory templates or checklists:

- **Mathematics:** build meaning around definitions and representations; show
  why a method works; work through derivations and examples; distinguish
  intuition from proof; include problems that require transfer, not only
  substitution into a demonstrated formula.
- **Natural and physical sciences:** connect models to observations and
  evidence; explain variables, units, assumptions, uncertainty, and limits;
  use diagrams, equations, experiments, or data when they clarify the concept;
  distinguish established results from hypotheses and interpretations.
- **Engineering and computing:** teach systems, constraints, interfaces,
  trade-offs, and failure modes; trace concrete examples; include design,
  implementation, measurement, testing, or troubleshooting where the source
  supports them. Do not assume every engineering subject is primarily coding.
- **Humanities, history, and social sciences:** work with primary sources,
  context, concepts, claims, and evidence; distinguish description from
  interpretation; compare perspectives and counterarguments; avoid flattening
  contested questions into unsupported single answers.
- **Languages and linguistics:** connect form, meaning, and use; provide
  comprehensible examples in context; scaffold listening, reading, speaking,
  and writing as appropriate to the goal; explain grammar without making
  isolated rule memorization the whole learning experience.
- **Economics, finance, and business:** make assumptions and units explicit;
  connect models and frameworks to decisions and cases; show calculations
  transparently; discuss uncertainty, incentives, constraints, and alternative
  explanations rather than presenting a framework as a universal answer.
- **Arts, design, and creative practice:** combine relevant principles and
  techniques with observation, making, iteration, critique, and reflection;
  make room for multiple defensible outcomes where the discipline calls for
  them, rather than grading every task against one stylistic answer.

A pack may combine disciplines. Select the teaching moves that fit each skill,
source, learner, and intended outcome. These examples do not authorize adding
content absent from the source, and they do not replace subject-matter review.
When a discipline is not listed, apply the same principle: identify what counts
as understanding and competent practice in that field, then teach and assess
those things faithfully.

Use the source's own exercises, worked examples, review questions, and
answer explanations as primary assessment material when they are relevant to
the requested scope. Preserve them faithfully when the user asks for that.
Create additional questions when requested or when needed to assess mapped
outcomes; derive them from the inspected source rather than guessing from
headings. Verify every answer against the source, and distinguish source
questions from newly authored questions when that distinction is useful to the
user. Do not make copyright uncertainty a reason to avoid using the attached
material for the user's stated personal study.

Use subject-matter reasoning to make the pack teachable, not merely to
transcribe the source's headings. Infer prerequisite relationships among mapped
skills using the source's order and examples together with reliable domain
knowledge. A dependency need not be explicitly labelled "prerequisite" when the
source's explanations, examples, tasks, or progression make it clear. Do not
add unmapped prerequisite topics or present outside facts as claims from the
supplied source; report genuine gaps.


## Failure-prevention workflow for substantial packs

This section is an execution protocol for large conversions. It supplements the
pedagogical principles below; it does not replace subject-matter judgment.
Its purpose is to prevent a large pack from becoming a collection of plausible
drafts that has not been checked against the sources or against itself.

### 1. Establish the job before authoring

Before creating content, write a compact internal production brief from the
user's request, prior conversation, and supplied materials. Capture the
preferences below at the start, before designing the curriculum or generating
lessons and question banks. Do not defer these decisions until after content
has been drafted.

**Up-front choices with the user**

When the user first asks for a new pack using this skill, first inspect any
books or other learning materials provided with the request. For a large source
set, inspect its contents and relevant sections enough to identify its scope
and propose realistic lesson-count options; do not begin authoring the pack
yet. Then present one concise, consolidated questionnaire tailored to the
materials and request. If no source materials are provided, first ask the user
to describe the subject and scope they want to learn and whether they have
preferred references or want the agent to research and select them.

If the AI Agent interface provides interactive forms or choice controls, use
them so the user can select answers directly. Use single-choice controls for
mutually exclusive options, multi-select for independent preferences, and
free text for the subject, learning goal, scope, or custom constraints. Do not
rely on prose-only questions when an interactive questionnaire is available.

Ask the user to choose or confirm:

1. **Learning goal:** confirm the subject or practical goal in the user's own
   words, including what they hope to be able to do. Do not require them to
   formulate technical learning outcomes.
2. **Source approach:** when materials were provided, ask whether to use them
   as the primary basis, preserve their sequence closely, or combine them with
   broader coverage. When none were provided, ask whether the user has
   preferred references or wants the agent to research and select reliable
   sources.
3. **Scope and starting point:** confirm the in-scope topics, chapters, or
   boundaries suggested by the source review or the user's description, and
   whether they are new to the subject, have some background, or want advanced
   treatment. The user need not enumerate skills or prerequisites.
4. **Approximate time per lesson:** offer choices such as 15, 30, or 45 minutes
   per lesson, a custom duration, or "recommend for me." Treat this as an
   estimated complete study session for one skill lesson, including its
   explanation, examples, and useful practice—not as a target word count or a
   measured app timer.
5. **Approximate lesson count:** after reviewing the provided materials or
   agreeing on a custom scope, offer a small set of realistic choices such as
   20 or 30 lessons, a custom target, or "recommend for me." In Repetorium,
   each lesson corresponds to a skill with lesson content. Recommend a count
   that fits the source or agreed scope; do not promise an arbitrary count
   before inspecting the material.
6. **Pace and practice:** ask about an overall course timeframe if relevant and
   whether the emphasis is general learning, practical competence, or exam
   preparation, plus important preferences for practice volume, language,
   accessibility, or pack versioning.

Present clear, compact options with a free-form answer and a "recommend the
rest for me" choice. Set reasonable recommended defaults where the interface
allows it. Set lesson-count options only after considering the actual source
or agreed custom scope; explain when the scope does not support a requested
count without splitting outcomes artificially or adding filler. Use what the
user has already said and do not ask them to repeat it.
Do not ask them to design the syllabus, define technical learning outcomes,
choose prerequisite edges, write quiz questions, or judge specialist facts. If
they are unsure, recommend sensible choices as the instructional designer and
explain them briefly. If the interface has no interactive form capability,
present the same concise questionnaire as numbered, MCQ-style choices and
allow the user to reply with option letters or free text.

This questionnaire belongs to the first pack-creation interaction after the
agent uses this skill; importing or installing the skill file by itself does
not trigger a questionnaire.

After the user answers, summarize the agreed goal, source approach, scope,
starting level, lesson-duration target, approximate lesson-count target, pace,
practice preference, and any working defaults in a short brief. Resolve
material scope differences with the user before mass
authoring; do not make a major scope or source-fidelity decision silently. The
user's answers or explicit instruction to proceed with your recommendations
confirm the brief. For a small revision to an existing pack, do not repeat the
full intake; clarify only choices affected by the requested change.

**Preference profile**

Record the user's stated preference or a clearly labelled working default for:

- **Learner and purpose:** intended learner, prior knowledge, language
  proficiency, learning goal, and whether the pack is for personal study,
  teaching, assessment, or another use.
- **Scope and source fidelity:** included chapters/sections, source hierarchy,
  how closely to preserve source wording/examples/exercises, and whether
  outside references are allowed. Also record any explicit request for a
  companion-only pack; otherwise apply the self-contained default below.
- **Lesson depth and length:** concise revision notes, standard teaching
  lessons, or detailed textbook-style instruction; preferred approximate
  completion time per lesson (for example 15, 30, or 45 minutes) and expected
  amount of explanation, worked examples, derivations, applications, and
  visuals.
  Treat word count as a planning preference, not a quality target. A lesson
  must be long enough to teach its outcome and should not be padded to hit a
  number. If no length is specified, choose a depth appropriate to the learner
  and complexity, then state the working default in the brief.

**Default learning experience — self-contained and complete**

Unless the user explicitly requests revision notes, a companion-only resource,
or another restricted format, assume the learner expects a complete,
coherent learning experience inside Repetorium. The pack must teach the
knowledge and reasoning needed to achieve its stated outcomes without requiring
the learner to read a separate textbook, attend a lecture, or consult an
external resource. Treat supplied books, lecture notes, and exercise books as
authoritative source material for building and checking the pack—not as
unspoken prerequisites for understanding it.

A pack may be aligned with a textbook or lectures and may cite them for
traceability, further reading, or optional enrichment. That alignment does not
make the pack a companion-only summary. Record `self-contained` as the
working default in the production brief; change it only when the user clearly
asks for a source-dependent companion format. If the user asks to preserve the
source closely, preserve its concepts, terminology, sequence, examples, and
distinctive reasoning while still explaining them fully in the lesson. Source
fidelity is not permission to omit teaching explanations or assume the learner
has read the source.

**Scope-bound completeness:** A pack must be complete for its declared scope,
not encyclopedic. Every stated learning outcome must be teachable and
achievable using the pack's lessons, examples, and practice. Do not silently
expand the scope to make the pack appear comprehensive, and do not omit
essential explanations merely to keep it short. State important exclusions,
assumed prerequisites, and topics intentionally left for later study. If a
prerequisite is essential but outside the agreed scope, either teach the
minimum foundation needed, obtain permission to expand the scope when that
would materially change the project, or disclose the dependency clearly.
- **Assessment volume:** target number of authored questions per skill, minimum
  acceptable number, whether the target is exact or aspirational, desired
  response formats, difficulty distribution, and expected explanation depth.
  Distinguish questions in the reusable bank from questions in a single quiz
  or mock test. If the user says 20 questions per skill, interpret that as a
  bank target unless they explicitly mean 20 in each practice session.
  Unless the user specifies otherwise, use five sound questions as the initial
  minimum pool where the skill supports them and twenty as the preferred
  expansion target where evidence and distinct assessment opportunities
  support it. These are bank-size targets, not a quota: a narrow skill may
  justify fewer, and a broad skill may justify more. Never create duplicates
  or weak items to reach a number.
- **Assessment character:** balance of conceptual understanding, calculation,
  interpretation, application, transfer, source exercises, and cumulative
  questions; whether to retain source questions verbatim or adapt them.
- **Presentation and features:** desired use of supported visuals, tables,
  charts, code/math blocks, companion guides, cases, and other optional
  elements. Include only those that help the learning outcome and are
  supported by the app.
- **Course shape and workload:** approximate target number of lessons/skills
  (for example 20 or 30), semester length or module structure, study time, and
  whether the user prefers a comprehensive curriculum or a focused course.
  Treat the lesson count as a scope preference to reconcile with the inspected
  source or agreed topic, not a quota that justifies padding or artificial
  skill splits.
- **Deliverable and acceptance:** ZIP/package naming, metadata expectations,
  versioning, whether a WIP is acceptable, and whether app validation/import
  must be completed.

For every preference, mark its origin as `explicit`, `inferred from prior
conversation`, or `working default`. Preserve explicit preferences across
follow-up turns unless the user changes them. Reuse known preferences from the
conversation; do not ask the user to repeat them. Do not silently turn an
inference into a user requirement.

**Clarification rule:** Ask only about preferences that are both unknown and
material to the work. If several independent choices are missing and would
substantially change the deliverable, ask one concise, consolidated set of
up-front choices before authoring a new pack, following the intake above.
Omit fields already answered, and let the user delegate the remaining choices
to you. Do not present a long intake questionnaire when the source and
conversation already answer most of it. Never ask the user to approve routine
pedagogical choices that the agent can make.

Also record:

- Exact files available and successfully opened. Distinguish files inspected
  from files merely present. Identify unreadable, scanned, incomplete, or
  missing source material.
- Repetorium schema/version and available validation route. Inspect the actual
  project schema and validator when the project is available; do not assume
  schemas or generator behavior from this document alone.
- Deliverable and acceptance criteria, including whether app-level validation
  and a real import can be performed.

Do not start mass generation until the user has had the chance to make the
up-front choices and the source approach, scope, and core preferences are
clear. If a material decision remains unresolved, ask a focused question;
otherwise record sensible working assumptions and proceed after the brief is
confirmed.

Keep the preference profile beside the evidence ledger during production.
When the user changes a preference, update the profile and identify which
existing content is affected before editing. For example, increasing the target
from 10 to 20 questions per skill changes bank expansion and review scope; it
does not automatically require rewriting accepted lessons. Changing lesson
depth may affect lesson content and its aligned questions. Do not treat a
preference change as blanket authorization to rewrite unrelated work.

### 2. Build an evidence and coverage ledger

Maintain a working ledger outside the ZIP. It is a production control, not a
learner-facing file unless the user asks for it. For each source section or
subsection, record:

- Source file, chapter/section, page or stable location.
- Whether the section was actually inspected, and the type of evidence seen:
  prose, equation, worked example, table, figure, exercise, answer key, lecture
  explanation, or case data.
- Concepts and distinct, assessable learning outcomes supported by that
  evidence. Write outcomes as observable learner capabilities, not vague
  verbs such as "know", "understand", or "be familiar with".
- Mapped skill ID(s), lesson status, and question-bank status.
- Provenance of substantive lesson content: `source-derived` (directly
  supported by supplied material), `necessary explanation` (added to make a
  source idea understandable), `external enrichment` (extends beyond the
  supplied source), or `unresolved` (evidence is conflicting or insufficient).
  Cite independent sources for added factual explanations where permitted;
  never attribute them to the supplied source. Keep practice commands and tools within the concepts actually taught in the lesson, or explicitly teach the additional tool before asking the learner to use it. Do not introduce an unexplained utility only in a practice task. When a useful extension is not supported by the supplied source, label it as an extension rather than attributing it to the source.
- Any calculations independently checked, unresolved ambiguity, missing
  answer key, or source gap.

Use explicit statuses such as `not inspected`, `inspected`, `mapped`,
`drafted`, `reviewed`, `verified`, and `blocked`. Never mark a section covered
because its heading appeared in a table of contents. Never mark a lesson or
question verified merely because it was generated.

For multiple sources, define their roles. For example, a textbook may be the
primary conceptual source, an exercise book the primary assessment source, and
lectures supplementary explanation. Record conflicts rather than silently
choosing whichever source is easiest to use. Preserve the source's own
terminology, notation, assumptions, and sequence unless adaptation is requested.

### 2A. Define assessable outcomes and skill boundaries

Before drafting lessons, write one primary learning outcome for every
proposed skill. State what the learner should be able to do, under what
conditions or with what evidence, and at what level of complexity. Prefer
observable verbs such as calculate, distinguish, interpret, construct,
compare, justify, diagnose, or apply. Avoid outcomes that only say
"understand", "know", or "be familiar with".

Use the outcome to decide whether the skill is appropriately sized:

- Split a skill when it contains multiple independent outcomes that need
  different teaching or assessment.
- Combine closely related micro-skills when separating them would create
  artificial fragmentation or make the learning sequence incoherent.
- Keep the skill focused enough that its lesson and question bank can assess
  the same central outcome.
- Record prerequisites and distinguish genuine dependencies from mere topic
  similarity.

For each skill, maintain traceability:
`source evidence -> learning outcome -> lesson explanation/example -> practice
question(s) -> expected evidence of achievement`.

A skill is not covered merely because its topic appears in a lesson. Its
outcome must be taught and given a fair opportunity for practice and assessment.

### 3. Work in complete, bounded batches

For a large pack, divide production into manageable batches, normally a chapter
or a small group of related skills. Each batch must reach a coherent quality
gate before moving on:

1. Inspect the source material for the batch.
2. Map outcomes and prerequisites.
3. Draft the complete lessons.
4. Draft the initial sound question pools.
5. Review lesson quality and lesson-to-question alignment.
6. Verify factual claims, worked examples, and answers.
7. Run structural checks and record unresolved issues in the ledger.

Do not generate hundreds of questions first and postpone all checking until the
end. Do not create a large set of shallow lessons and assume that a later
proofreading pass will make them teachable. Do not repeatedly regenerate
already passing content without new evidence.

A user-requested target such as 20 questions per skill is a target for the
completed pack, not permission to sacrifice accuracy. Build the first complete
pass across all skills before expanding every bank to its final target. Then
expand in planned batches, reviewing each batch before continuing. Keep stable
skill IDs and preserve accepted content unless a concrete defect requires a
change.

### 4. Separate drafting, verification, and acceptance

Use three distinct states in the working ledger:

- **Drafted:** content has been authored.
- **Reviewed:** a deliberate quality review has been performed against the
  relevant source and learning outcome.
- **Verified:** factual, numerical, and structural claims have been checked by
  an appropriate method and the check is recorded.

Do not use words such as `complete`, `audited`, `validated`, or `verified` as
synonyms for `generated`. Report only the strongest state actually reached.
If the work budget or available tools do not permit a full review, identify the
exact unreviewed scope and label the pack WIP.

### 5. Consolidate defects instead of creating endless revision loops

Keep a defect log with: file/skill/question ID, defect category, evidence,
required correction, severity, and resolution status. Group related defects
across the pack (for example, a repeated schema error or a recurring
misconception in distractors) and fix them in one pass.

Do not perform cosmetic rewrites just to make content look different. Do not
make a local edit without checking whether the same defect appears elsewhere.
After a repair, rerun the checks relevant to the changed content and then the
full structural preflight. Stop when the acceptance criteria pass or when a
specific blocker prevents further verification. Do not ask the user to approve
each routine batch or repeat decisions already established in the conversation.

## Additional content-quality gates

### Lesson substance, completeness, and redundancy

A lesson is not acceptable merely because it is long, fluent, or technically
accurate. Review each lesson against its stated learning outcome and source
evidence:

- Can the learner explain the central idea in their own words after studying
  the lesson?
- Does the lesson establish the problem or purpose, define necessary terms,
  explain the mechanism or reasoning, and show how the idea is used?
- Are the important assumptions, conditions, exceptions, limitations, and
  consequences explicit?
- Does a worked example show the actual reasoning and intermediate steps,
  rather than only a formula and final result?
- Does the lesson connect the example back to the general principle and show
  when the method should or should not be used?
- Are the source's important examples, distinctions, and qualifications
  represented where they are central to the outcome?

Check for semantic repetition, not only identical sentences. Repetition is
unnecessary when a later passage restates an earlier explanation without adding
a new condition, implication, example, contrast, or step in the reasoning.
Retain deliberate reinforcement when it serves a different teaching purpose,
such as moving from intuition to formal definition or from a worked example to
transfer. When consolidating, preserve the strongest complete explanation and
all unique reasoning; do not delete a passage solely because it shares
vocabulary with another.

Read the whole lesson in sequence after edits. Check transitions, references,
notation, and whether later passages depend on material never introduced.
Avoid both an outline disguised as a lesson and a padded essay that repeats the
same idea. The appropriate length is the length needed to teach the outcome
well.

### First-time learner simulation

Perform a learner-perspective review after the authoring review. Assume the
learner has not read the supplied textbook, attended the lectures, or consulted
external links. Use only the Repetorium pack and information explicitly
provided in each activity.

For each lesson, test whether a learner with the stated starting knowledge can:

- Explain the purpose of the topic and its central idea in their own words.
- Understand every necessary term, symbol, assumption, and prerequisite when
  it is introduced.
- Follow the reasoning in sequence without having to infer omitted steps.
- Reproduce or explain the worked example, including decisive intermediate
  steps.
- Explain why the method or conclusion is valid and identify relevant
  conditions or limitations.
- Attempt a genuinely new but in-scope application using what the lesson
  taught.

For each question, check that the lesson has taught the knowledge and
reasoning needed to answer it; any additional data or assumptions must appear
in the question itself. If the learner would need to look something up, mark
the exact gap and repair the lesson or question. Do not solve the gap by
quietly assuming the learner has read the cited source.

This is a structured editorial simulation, not evidence from actual user
testing. Report it as an authoring review, not as demonstrated learner success.

### Quantitative and numerical question verification

Numerical questions require a stricter verification process than ordinary
prose questions. For every numeric item:

1. Identify the exact source evidence or principle supporting the problem.
   Record the source location and whether the item is reproduced, adapted, or
   newly authored.
2. Write down the givens, requested quantity, units, time periods, timing
   convention, sign convention, and all assumptions. Make every assumption
   needed for a unique answer explicit in the prompt or exhibit.
3. Solve independently from the prompt. Do not simply copy a proposed answer
   or repeat the same calculation path used to draft it. Use a calculator,
   spreadsheet, or short script when appropriate, and retain enough working
   to reproduce the result.
4. Check the formula and its applicability, intermediate values, arithmetic,
   units, rounding, sign, and reasonableness. Where useful, solve by a second
   method or reconcile with a source answer key/spreadsheet.
5. Compare with the source's answer and explain any difference. Never silently
   overwrite a source answer because a calculation appears different; first
   check whether the source uses different assumptions, timing, rounding, or
   conventions. If unresolved, flag the item and do not present it as verified.
6. Set tolerance to reflect legitimate rounding or accepted numerical
   conventions, not to hide a wrong method or ambiguous prompt. Avoid overly
   tight tolerances when intermediate rounding is expected, and avoid broad
   tolerances that accept materially wrong answers.
7. Write feedback that shows the governing formula, substitution, key
   intermediate steps, final value with units, and interpretation. Include
   only steps needed to make the solution checkable, but never omit a decisive
   step.

For finance and accounting questions, explicitly check valuation date, cash-flow
timing, annual versus periodic rates, compounding frequency, nominal versus
real values, pre-tax versus after-tax amounts, enterprise versus equity value,
market versus book weights, debt/equity treatment, tax assumptions, terminal
value timing, and whether cash flows are FCFF or FCFE. Check that the discount
rate matches the cash flow being discounted. These are review prompts, not
assumptions to impose when the source specifies something different.

A numeric item is not verified merely because its answer is finite, its YAML
parses, or its explanation contains a formula. Record the calculation check
and source reconciliation in the ledger.

### Question-bank adversarial review

Review the bank as an assessment instrument, not merely as valid YAML:

- Create a coverage map from each question to the skill's stated learning
  outcome, the specific sub-capability or concept tested, source location,
  response type, and difficulty. Identify outcomes that are over-tested,
  important sub-capabilities that are missing, and questions that do not
  assess the declared outcome.
- Check that every important part of the outcome has a fair opportunity for
  practice. A question count alone does not establish coverage; ten questions
  testing the same definition may leave application or interpretation
  unassessed.
- Check that each item is independently answerable and that all information
  required to answer it is in the lesson or explicitly supplied in the prompt.
- Check for multiple defensible answers, hidden assumptions, ambiguous units,
  answer leakage, duplicate reasoning, and repeated templates.
- For choice questions, hide the answer key and explanations during review.
  Ask whether a knowledgeable learner could eliminate options from style,
  grammar, specificity, length, absolute wording, or a uniquely technical
  phrase rather than subject knowledge. Distractors should represent different,
  credible errors—not several paraphrases of the same error.
- Do not mechanically make every option the same length. A length diagnostic
  is a warning signal, not a quality score. Inspect the meaning and plausibility
  of the complete option set. A correct answer may naturally need qualification;
  if that creates a cue, rewrite all options to comparable levels of precision.
- Check numeric items using the quantitative verification procedure above.
  Check matching, ordering, and multi-select items for one defensible grading
  interpretation and for accidental clues.
- Inspect the explanations independently of the keyed answer. They must teach
  the reasoning and address the likely misconception; a correct key with a
  weak or circular explanation is still a defect.

For large banks, automated diagnostics can triage risk, but cannot certify
quality. A stratified human sample is useful only when its scope is disclosed.
If automated checks reveal a repeated defect, inspect the full affected class
of items and repair it consistently. Never claim that every item was reviewed
when only a sample was reviewed.

### Final evidence-based acceptance review

Before declaring a pack complete, conduct a cross-pack review that is separate
from YAML/ZIP validation:

- **Source coverage:** reconcile the coverage ledger against every in-scope
  source section, objective, major example, figure/table, and exercise set.
- **Skill map:** inspect the graph as a learner's progression; confirm each
  skill represents a distinct assessable outcome and every prerequisite edge
  is justified.
- **Course experience and workload:** review the full sequence, not only
  individual skills. Check progression, prerequisite timing, topic balance,
  cumulative reinforcement, skill size, and whether the estimated study time
  is plausible for the intended learner and course duration. Flag abrupt
  difficulty jumps, duplicated coverage, missing foundations, overloaded
  weeks, and artificial fragmentation. Treat time estimates as reasoned
  estimates, not measured learner data.
- **Lesson audit:** review all lessons for substance, clarity, source fidelity,
  semantic redundancy, and missing reasoning. A sample cannot certify all
  lessons.
- **Assessment audit:** review lesson-to-question mapping and bank coverage.
  Report item-level verification versus sampled review accurately.
- **Numerical audit:** report how many numeric items were independently
  recalculated and reconciled with source solutions, and how many remain
  unchecked or unresolved.
- **Structural audit:** run YAML parsing, schema-shape checks, references,
  generator compatibility, difficulty availability, and ZIP integrity.
- **Application audit:** run the actual Repetorium validator and import only
  when the project/app is available. Verify generated exercises at all three
  difficulty levels when the validator supports that check.

The completion report must include the actual counts and scope of each review:
lessons drafted/reviewed, questions authored/reviewed, numeric items
independently recalculated, MCQs adversarially reviewed (all or sample size),
source sections inspected, structural checks run, app validation/import status,
and unresolved defects. Do not convert a successful structural check into a
claim of pedagogical quality or app compatibility.

## Workflow and revision guardrails

- Follow the user's requested scope exactly. A request to create or revise a
  complete pack authorizes the full workflow below. A request limited to
  quizzes, lessons, visuals, metadata, or a specific error authorizes only
  that work: preserve all other files and content unchanged. Do not expand a
  narrow task into a full curriculum rewrite or reopen already accepted work.
- For source-based or hybrid requests, inspect the supplied files as the working
  reference set; for topic-driven requests, research the subject using reliable
  sources. Establish the audience and scope through the up-front choices and
  conversation. Do not make the user repeat preferences or decisions already
  stated.
- For a large source, process bounded chapter/section batches and maintain a
  coverage ledger; do not restart the whole source review to fix one local
  issue.
- Draft once, then do one grouped content review and one grouped static
  schema/validation repair pass. Make edits for concrete source, teaching,
  user-requirement, or validator defects—not subjective rewording of adequate
  content. Do not reopen passing items without new evidence.
- Complete all known preflight checks and repair all known defects before
  running the Repetorium app validator. App-level validation is the final
  acceptance check, not a substitute for careful preparation. If it reports
  new defects, fix them in a single grouped pass and rerun the validator to
  confirm the repair. Do not knowingly leave straightforward errors for the
  app to discover, and do not repeat the same failed edit/validation loop.
- Stop when the requested scope is covered, required checks pass, and the ZIP
  is verified. For work too large for one pass, deliver a clearly labeled WIP
  batch with done, pending, and blocked items instead of lowering quality or
  claiming completion.

## Task scope, source fidelity, and app-readiness

- The user's latest instruction controls the deliverable. If they say "only
  quizzes", do not rewrite lessons, graph structure, skill IDs, guides, or
  metadata unless a quiz fix strictly requires a linked change. State what was
  intentionally left untouched.
- **Self-contained is the default; source-paired is an alignment choice, not
  a learner dependency.** A learner should be able to study and understand the
  pack without opening the supplied book, watching the supplied lectures, or
  consulting an external resource. Do not write lessons that say or imply
  "read this section first", "as explained in the lecture", or otherwise leave
  essential explanations outside the pack. Include the definitions, context,
  assumptions, conceptual development, worked reasoning, examples, and
  transitions needed to teach each outcome. Questions must also be answerable
  from the lesson and information presented in the pack.
- When the user asks for a textbook-based or textbook-aligned pack, preserve
  the book's sequence, terminology, notation, examples, exercise framing, and
  level of detail where appropriate. Use the source to determine what to teach
  and how to ground it; do not merely create a generic course that shares its
  subject. However, do not confuse preserving the source with outsourcing the
  teaching to it: explain the material fully in Repetorium. Keep the textbook
  and its companion exercise book/lecture material aligned where supplied.
  Treat those external materials as optional references unless the user
  explicitly requests a companion-only design.
- If a source is terse, assumes prior knowledge, or skips an explanatory step,
  identify the gap. Fill only what is necessary to make the lesson coherent,
  using reliable additional references when permitted and citing them
  separately. If outside research is not permitted or the gap cannot be
  supported, disclose the limitation rather than presenting an incomplete
  lesson as self-contained.
- Use visuals only where they materially aid understanding and are supported
  by Repetorium's actual renderer. Supported lesson/bank display blocks are
  `text`, `math`, `code`, `ordered_list`, `bullet_list`, `table`, and `chart`;
  charts support `bar`, `line`, and `scatter`. Do not promise unsupported
  image, flowchart, or infographic widgets. A visual must be source-grounded,
  explained in prose, and schema valid; do not add decoration for its own sake.
- Format executable examples as executable examples. When a paragraph contains a
  complete shell command, command sequence, source-code fragment, configuration
  sample, or structured input that the learner is expected to inspect or run,
  put that material in a typed `code` display block using an appropriate
  language label. Keep short identifiers, flags, filenames, and inline syntax
  references in prose when they are not complete examples. Introduce each block
  in prose, explain the important lines or stages after it, and state expected
  output when the learner needs it to verify the result. Do not turn every
  inline code token into a separate block. Unless an example is deliberately
  framed as a discovery exercise, teach the concepts and distinctions needed to
  interpret a block before presenting it. Do not make learners infer an unexplained
  model from a command sequence and explain that model only afterward. A discovery
  example must be framed as a prediction or investigation and followed by a worked
  explanation before independent practice. Preserve exact source-supported
  commands; label any newly authored or environment-dependent commands clearly.
- Render procedures as procedures, while respecting the current renderer.
  When the learner must perform an ordered sequence, make each step an action
  with a clear purpose and preserve the order explicitly. Use an `ordered_list`
  block when sequence matters and a `bullet_list` block for grouped points
  without a required order. Do not author Markdown list syntax inside a prose
  passage and assume it will render as a formatted list. Explain the reasoning
  that connects the list to the lesson outcome in surrounding prose; do not
  reduce a lesson to a bare checklist or number a sequence when order does not
  matter.
- Choose visuals by the kind of understanding they support, not by a quota.
  Repetorium's supported display vocabulary for this workflow is:
  - `code`: commands, programs, configuration, pseudocode, and structured
    textual workflows.
  - `table`: comparisons, mappings, state transitions, option trade-offs,
    command/argument breakdowns, and compact data that benefits from aligned
    rows and columns.
  - `math`: equations, symbolic relationships, and derivations where notation
    carries meaning.
  - `chart`: quantitative patterns or relationships that are genuinely easier
    to inspect visually; supported chart types are `bar`, `line`, and `scatter`.
  - `text`: concise callouts or textual exhibits when the renderer supports a
    distinct text display block and the content benefits from that treatment.
  Do not invent support for photographs, screenshots, arbitrary SVG, diagrams,
  flowcharts, or infographics. If a process or architecture needs a visual but
  no diagram renderer is available, use a well-designed table or a code/text
  block only when it represents the relationship faithfully; otherwise explain
  it in prose. Every visual needs an introduction and interpretation in prose.
- Treat static validation as a preflight. Before app validation, check YAML
  parsing, required fields and types, references, IDs, bank/generator
  compatibility, difficulty coverage, lesson/guide block shapes, case
  identifiers, and ZIP layout. In particular:
  - Every case identifier required by the schema must be a nonempty string.
  - Every bank-backed skill must reference an existing bank and a compatible
    registered generator.
  - Every question must use the exact field shape for its declared type.
  - Difficulty-tagged banks must be usable at Easy (1), Medium (2), and Hard
    (3). Include at least one question at each level, or provide untagged
    questions as fallback for any level without a tagged question.
  - Guide fields must use their exact schema types; `when_to_use` is a string,
    `example` is a list of strings, and decision-tree keys `"yes"` and `"no"`
    must be quoted YAML strings.
  - All referenced skill IDs, prerequisite IDs, case IDs, and bank filenames
    must resolve exactly.
- When the app validator reports errors, treat its messages as actionable
  schema requirements. Fix the underlying content/schema rather than asking
  the user to repair files manually. Group related errors, check for the same
  defect across all files, and rerun static checks before the final app check.
- Do not claim app validation or successful import unless the actual Repetorium
  validator/import was run and passed. Clearly distinguish manual YAML/ZIP
  checks from app validation.

## Deliverable

When the provided content can be represented faithfully, create one ZIP archive
named `<subjectTitle>_<version>.zip`. Use a concise, filesystem-safe
`snake_case` subject title and copy the pack version exactly from
`library.yaml`; for example, `corporate_finance_1.0.0.zip`. Its root must
contain `library.yaml` and the content directories directly, not an extra
wrapping directory:

```text
library.yaml
INFO.md                           # required for newly created packs
graph/*.yaml
banks/*.yaml                      # when bank_* generators are used
lessons/*.yaml                    # optional guide sidecars
cases/*.yaml                      # optional applied cases
repetorium-export.json            # optional; generated by Repetorium exports
```

Create a root-level `INFO.md` for every new pack. This is the pack's durable
purpose and status document; do not omit it even when the manifest and skills
seem self-explanatory. Include these sections:

1. **Purpose** — what problem or learning need the pack is intended to solve,
   the intended learner, and the intended use.
2. **User intent** — why the user asked for this pack, based on their stated
   request. Do not invent a motivation. If it was not explicitly stated, say
   that and label any brief interpretation as inferred.
3. **Contents and scope** — subjects and learning outcomes covered, number of
   skills, lesson files/guides, applied cases, and other included learning
   materials. Note important omissions or source limitations.
4. **Metadata** — creation date and, when changed, last-updated date in
   `YYYY-MM-DD` format; pack version copied exactly from `library.yaml`; and
   status (`Complete` or `WIP`). Keep the version synchronized with the
   manifest.
5. **Lesson inventory** — report the number of lessons as the number of graph
   skills with nonempty `lesson` content (one skill lesson counts once,
   regardless of how many passages it contains). Report guide sidecars
   separately; they are not additional lessons.
6. **Quiz inventory** — report the total number of distinct authored question
   bank entries and counts by their actual item `type` (`choice`,
   `multi_select`, `matching`, `order`, `true_false`, or `numeric`). Also report
   the number of skills by registered
   generator. Do not count randomized runtime variants as authored questions;
   state when procedural generators create additional questions that cannot be
   given a finite question count.
7. **Work status** — for a WIP pack, include separate **Done**, **Yet to
   implement**, and **Needs attention** lists. Be specific about incomplete
   lessons, questions, source coverage, validation, or known uncertainty. For
   a complete pack, explicitly say if no known work remains or needs attention.
8. **Learning design brief** — preserve the decisions another agent needs in
   order to continue the pack without repeating intake or guessing:
   - User's learning goal, agreed scope, intended learner/starting level, and
     course purpose.
   - Source approach: files inspected and used, requested source fidelity, and
     any research sources selected by the agent.
   - User's approximate target duration per lesson and target number of
     lessons/skills, as well as the actual lesson count. State whether each
     preference was user-selected, explicitly delegated to the agent, or an
     agent recommendation. If the actual count or duration differs from the
     target, explain why; never pad or split outcomes artificially to meet it.
   - Agreed pace/course timeframe, practice or exam emphasis, language or
     accessibility preferences, and any unresolved decisions relevant to
     future work. Mark unknown or undecided items as such rather than
     inventing preferences.

Recount these inventories once after the final content edit. Base claims and
counts on the actual files in the archive; distinguish verified facts from
inference and report unknowns instead of guessing. Include `INFO.md` and only the mapped
Repetorium library files in the archive, not unrelated source documents. The
archive is a Repetorium content library, not an installer. Import it from
Library.
Repetorium validates it and installs it in the local content-pack library.
Choose it in Settings to practice it alone or combine all installed packs for
mixed practice. Direct local authoring remains available by extracting a pack
and setting `REPETORIUM_CONTENT_DIR` before launch.

Use either an LLM interface (such as ChatGPT or Claude) or an AI coding agent
(such as Copilot or another IDE agent); the deliverable rules are the same:

- In an LLM interface, create the actual files and attach the ZIP only if the
  interface can create it. Use the format rules and manual checks in this file;
  this skill does not include a standalone `validate_library` tool, so do not
  expect an LLM interface to call that Repetorium project function. Run a YAML
  parser and ZIP integrity check only if suitable tools are available. State
  that app-level validation was not run; do not imply that a code block or
  proposed file listing is an attached, validated ZIP.
- In an AI coding agent, inspect the current Repetorium schema and run the
  project's validator on the final extracted ZIP once, if the project and its
  dependencies are available. Do not assume generator names or schemas from
  memory.
- In either workflow, report what was created, what validation actually ran,
  and any source or exercise gaps. Never report a successful import unless the
  pack was actually imported.

Do not create `repetorium-export.json` during conversion. Repetorium adds this
optional snapshot when the user exports from the app. It records a point-in-time
dashboard, mastery/review progress, streak, daily XP/study totals, lifetime
totals, Skill Map, and Learn view; it contains no question-level attempt
history, raw answers, or personal notes. After importing, the user can choose
to restore saved skill states and daily progress. Existing XP and lifetime
study-time totals are not reduced.

## Teaching language and instructional quality

Teaching language is part of the pedagogy, not a final copy-editing step. A
lesson can be accurate and complete yet fail to teach if its prose is difficult
to follow. Write for the stated learner, not for the subject-matter expert who
already knows the answer.

### Lecture-style narrative delivery

A self-contained lesson should feel like a capable instructor is developing an
idea with the learner. It should not read like a reference entry or a checklist
of definitions, examples, distinctions, and applications. Accuracy and coverage
are necessary, but they do not by themselves create a learnable lesson. The
learner should be able to follow the intellectual journey from the initial
question to a usable understanding of the concept.

- **Give the idea a reason to exist.** When the subject supports it, open with
  a concrete problem, puzzle, observation, decision, failure, or question that
  makes the concept useful. Prefer a specific situation over a generic opening
  definition. A formal definition may be the right opening in some disciplines;
  choose the entry point that best serves the learner and subject.
- **Develop the idea in sequence.** Lead the learner from what they can already
  observe or reason about toward the new concept. Introduce terminology when it
  becomes useful, then explain the mechanism, structure, or argument that gives
  the term meaning. Do not front-load a glossary and expect the learner to
  assemble the relationships alone.
- **Make examples do teaching work.** Work through examples at the point where
  they clarify the idea. Narrate the important decisions and intermediate
  steps: what we notice, what we try, why that step follows, and what the result
  tells us. Avoid separating a list of definitions from a detached block of
  examples that merely repeats them.
- **Connect paragraphs through reasoning.** Use transitions to explain why the
  next idea follows from the previous one. Build a continuous explanation
  rather than placing unrelated information blocks next to each other. A
  transition should carry meaning, not merely announce another section.
- **Use contrast when it sharpens understanding.** Show what changes when an
  assumption, input, condition, or choice changes. Explain plausible mistakes
  when they reveal the boundary of a concept. Do not add counterexamples or
  anecdotes just to make the prose lively.
- **Move from guided understanding to independent use.** After developing the
  idea, give the learner a chance to predict, explain, diagnose, construct, or
  apply something. Gradually remove support where the objective calls for
  independent performance. Keep practical tasks distinct from what the app's
  question engine can actually assess.
- **Choose the right form for each passage.** Narrative prose should carry the
  explanation, but it should not swallow material that learners need to scan,
  execute, compare, or follow in order. Put runnable commands and meaningful
  code samples in code blocks; render ordered procedures as numbered steps; use
  tables for genuine comparisons or mappings. Keep brief references such as a
  flag name or variable inline. The same lesson may naturally combine prose, a
  code block, a short numbered procedure, and a table without becoming a
  template. Let the discipline and learner task determine the presentation.
- **Vary the teaching shape.** Do not impose the same narrative arc, opening
  device, headings, or order on every skill. A debugging lesson may unfold as an
  investigation; a programming lesson may trace state through code; a conceptual
  lesson may build and test a model; a humanities lesson may develop an
  interpretation from evidence. Let the subject determine the form.
- **Do not manufacture drama or false stories.** Use hypothetical situations
  as clearly illustrative examples, not as events attributed to the source.
  Preserve the source's actual examples and distinctions. If the source does not
  support an anecdote or scenario, use a direct question, demonstration, or
  formal explanation instead.
- **Avoid checklist prose.** Do not mechanically repeat headings such as
  "Why this matters", "Build the mental model", "Work through the example",
  "Notice the distinction", and "Check your reasoning" in every lesson. These
  may be useful planning prompts for the author, but they should not dictate
  the learner-facing structure. Use headings only when they genuinely improve
  navigation; otherwise let the explanation flow naturally.
- **Read it as a lecture, not a form.** Read the lesson from beginning to end.
  Does each paragraph make the next one easier to understand? Does the lesson
  sound like one person carefully explaining an idea, or like separate boxes
  filled to satisfy an outline? Rewrite the latter. Do not confuse engaging
  teaching with forced chat, jokes, motivational filler, or excessive
  rhetorical questions.

This is a quality standard, not a fixed lesson template. The lesson must remain
self-contained, source-faithful, technically precise, and aligned with its
assessable outcome. Narrative delivery must never be used to hide missing
content, overstate the source, or pad a narrow topic.

- Use clear, natural, precise instructional language. Prefer familiar words
  and direct sentence structures when they communicate the idea accurately.
  Avoid unnecessarily academic, bureaucratic, inflated, or machine-sounding
  prose. Do not confuse sophistication with complexity of wording.
- Introduce technical terms when the learner needs them. Define each important
  term at first use, explain what it means in this context, and use it
  consistently thereafter. Retain the textbook's important terminology, but
  do not assume that retaining a term means the learner already understands it.
- Explain one new idea at a time. Avoid sentences that introduce several new
  concepts, conditions, and exceptions before the learner has a usable mental
  model. Break complex reasoning into steps and show how one step leads to the
  next.
- Make references explicit. Avoid vague phrases such as "this", "it", "the
  above", or "the result" when the referent may be unclear. State what a
  symbol, variable, object, process, or conclusion refers to.
- Prefer active voice and concrete explanations where appropriate. Use passive
  voice when the discipline requires it or when the actor is genuinely
  irrelevant. Do not force a conversational tone into formal disciplines.
- Speak to the learner respectfully. Do not be childish, patronizing, overly
  enthusiastic, or artificially chatty. Avoid filler openings, motivational
  padding, repeated summaries, and generic phrases that do not advance
  understanding.
- Preserve technical precision. Plain language must not erase assumptions,
  qualifications, distinctions, uncertainty, units, or boundary conditions.
  Explain necessary complexity rather than hiding it behind vague simplification.
- Use notation consistently. Define symbols before relying on them, explain
  subscripts and units, and distinguish similar-looking quantities. In code,
  explain unfamiliar syntax and connect each important line to the concept
  being taught. Do not introduce unexplained shorthand.
- Write transitions that show the relationship between ideas. Do not present
  a sequence of disconnected facts, definitions, code fragments, or formulas.
  Tell the learner why the next step follows and how it connects to the outcome.
- Read the lesson as a learner would. Check whether a learner with the stated
  prerequisites can follow each paragraph without silently supplying missing
  reasoning. Rewrite abrupt jumps, unexplained claims, ambiguous instructions,
  and examples that require knowledge not yet taught.
- Match language to the discipline and audience. A high-school learner, an
  adult beginner, and an advanced undergraduate may need different vocabulary
  and depth. Do not dilute advanced content when the audience can handle it;
  scaffold the reasoning instead.
- Keep the source's meaning and level of certainty intact. When simplifying a
  source explanation, preserve its important distinctions and conditions.
  Never make an explanation sound more certain or universal than the source.

### Adaptive lesson design — principles, not a template

There is no universal lesson structure, sequence, length, teaching method, or
balance of explanation and practice that suits every subject and learner. Do
not fill a fixed lesson outline or reproduce the same instructional pattern
for every skill. Make deliberate teaching choices from the actual learning
context.

Before drafting, form a practical picture of:

- **The learner:** their educational level, age where relevant, familiarity
  with the subject, language proficiency, and likely prior knowledge. Use
  information the user provides; do not invent a detailed learner profile.
- **The objective:** what the learner should understand, explain, calculate,
  interpret, create, decide, or perform after studying the skill. Distinguish
  conceptual understanding from procedural fluency, practical performance,
  exam preparation, or broader intellectual exploration.
- **The subject:** how knowledge is developed and demonstrated in this
  discipline. A mathematics proof, a programming task, a historical
  interpretation, a laboratory procedure, and a literary analysis require
  different forms of explanation and evidence.
- **The starting point and constraints:** prerequisite knowledge, the source's
  level and scope, available examples or exercises, expected study time, and
  any stated accessibility or language needs.

Use that understanding to choose an instructional approach. For example, a
learner may need a concrete intuition before formal notation, or may already
be ready for a rigorous definition. A procedural objective may call for a
demonstration and deliberate practice; an interpretive objective may call for
close reading of evidence and comparison of defensible interpretations. A
proof-oriented objective may need definitions, logical steps, and examination
of assumptions rather than an everyday analogy. These are choices, not
prescriptions.

As you design and review a lesson, ask whichever of these questions matter for
the particular skill:

- What problem, question, phenomenon, or intellectual task gives this idea
  purpose?
- What does the learner need to know first, and which prerequisite needs a
  brief reminder rather than a full re-teaching?
- What is the clearest entry point for this learner: an example, question,
  observation, problem, definition, model, source passage, or formal
  statement?
- Which reasoning, evidence, mechanism, procedure, or relationship must be
  made visible for genuine understanding?
- What form of demonstration best fits the subject: a worked solution,
  derivation, code trace, experiment, source analysis, data interpretation,
  comparison, proof, or practical demonstration?
- What should the learner actively do to reveal whether they understand:
  explain, predict, calculate, classify, critique, construct, apply, or reflect?
- Where might a novice misunderstand the idea, and would a contrast,
  counterexample, misconception check, or alternative representation help?
- What level of independence should the learner reach, and how much guidance
  is appropriate before asking them to work unaided?
- What limitations, open questions, or connections matter to the objective?

Do not include every element just because it appears in this list. Use only
what advances the intended learning. A short lesson may be the best treatment
of a narrow outcome; a complex outcome may need multiple explanations,
representations, examples, and practice opportunities. Avoid both under-
teaching and padding.

If the user has not specified an educational level or objective, infer only
what is reasonably supported by the request and source. Where that uncertainty
would materially change the content or difficulty, ask one focused clarifying
question. Otherwise choose a sensible, clearly stated working assumption and
proceed. Never let an assumed audience become a reason to flatten the subject
or omit important source content without noting the trade-off.

### Examples, explanations, and scaffolding

- Prefer worked examples that expose the reasoning, not just the final answer.
  Show the important intermediate steps and explain why each is taken.
- Choose examples that are representative of the source's concept and level.
  Do not make every example trivial; include a realistic or slightly varied
  case when it helps the learner transfer the idea.
- When useful, move from a fully worked example to a partly completed example
  and then to independent practice. Remove scaffolding gradually rather than
  withholding essential steps.
- Explain why plausible alternatives or common approaches fail when that
  contrast teaches an important distinction. Do not add counterexamples merely
  to satisfy a checklist.
- Distinguish definitions, intuition, procedure, evidence, assumptions, and
  conclusions. A formula or procedure should not stand in for understanding
  what it represents or when it applies.
- For mathematics and quantitative subjects, state the givens, assumptions,
  units, operation, intermediate values, and reasonableness check when relevant.
  Do not skip algebra or arithmetic steps that are central to the learning
  outcome.
- For programming, explain the problem before the code, trace meaningful state
  changes, identify inputs and outputs, and discuss why the chosen construct
  solves the task. Code must be consistent with the stated language and
  environment; do not silently switch languages or rely on unexplained
  libraries.
- For reading-based humanities and social sciences, distinguish the author's
  claim, supporting evidence, interpretation, and the lesson's own inference.
  Represent disagreement and uncertainty fairly; do not turn an argument into
  a simplistic fact list.
- For science and empirical work, distinguish observation, model, assumption,
  inference, and causal claim. Explain uncertainty and measurement limits when
  they affect the conclusion.

### Teaching-language quality review

Before finalizing lessons, perform one learner-facing edit pass. Ask:

- Can the intended learner understand the first explanation without already
  knowing the technical term being introduced?
- Are all essential terms, symbols, variables, units, and references clear?
- Does each paragraph add a necessary idea, explanation, demonstration, or
  transition?
- Are reasoning steps shown where a learner would otherwise have to guess?
- Do examples actually demonstrate the stated concept and use only knowledge
  already introduced or identified as a prerequisite?
- Does the lesson explain why a method works, not only what steps to follow?
- Is the language precise and natural, without needless complexity or filler?
- Does the ending consolidate the outcome without merely repeating the opening?

### Tutor-led lessons and requested reading time

When the user wants lessons to feel tutor-led, make the reasoning easy to
follow without turning the lesson into chatty dialogue or a fixed sequence of
headings. Write directly to the learner in a calm instructor-like voice.
Anticipate the questions a careful learner is likely to have: what a term means
here, why a step follows, what evidence supports the claim, and how to check
understanding. Answer them where they arise and connect ideas with meaningful
transitions.

Choose a teaching path that fits the outcome and subject. Start from an
intelligible problem, observation, example, or definition; develop one idea at
a time; make the important inference or procedure visible; then give the
learner a supported opportunity to test understanding. This is guidance, not a
template: a derivation, source analysis, code trace, decision, or interpretive
comparison each needs its own form. Do not add sections merely to imitate a
tutor or force every discipline into the same order.

When a worked example helps, explain what is given, what is being found, and
why the chosen steps apply. Show meaningful intermediate reasoning, units, and
assumptions, then check the result where appropriate. Follow it with a useful
variation, contrast, or retrieval prompt when that helps transfer. If the
lesson poses a question and answers it, explain the reasoning rather than
giving only the answer. Use the supported `math`, `code`, `table`, `chart`,
`ordered_list`, or `bullet_list` blocks only when they make material clearer
than prose; introduce and interpret them, including their limits.

If the user requests a reading-time target, treat it as a preference for that
task, not a universal lesson-length rule. Estimate time from the actual prose
and cognitive demands: equations, code traces, tables, and deliberate practice
can take longer than their word count suggests. Use the estimate as a planning
check, never as a reason to repeat ideas, inflate examples, or add unsupported
content. If the source and outcome cannot support the requested duration
without padding, write the strongest complete lesson the evidence supports and
report the shortfall. Any duration is an estimate, not a measured app timer.

Keep the lesson and its question bank aligned. Questions should assess
reasoning the lesson actually teaches, and explanations should walk through
that reasoning in clear, consistent language. After expanding a lesson, check
its linked bank for untaught assumptions, mismatched terminology, missing
calculation steps, and explanations that merely repeat the answer. Do not
expand or otherwise change the curriculum's skill scope unless the user asks.

## Content requirements

- Map the important learnable concepts from the supplied material, preserving
  stable IDs when they still represent the same learning outcome. Do not reuse
  an old ID for a substantially different or newly narrowed outcome; progress is
  attached to skill IDs.
- Treat the book as a curriculum, not just a bibliography. Read the instructional
  material, examples, figures, tables, exercises, and chapter progression; order
  the mapped concepts so learners encounter foundational ideas before concepts
  that build on them. Use chapter order as evidence, but improve it when the
  source supports a clearer teaching sequence.
- A chapter is a container, not a skill. Do not collapse a chapter with several
  numbered sections, learning objectives, or distinct mechanisms into one
  chapter-sized skill. Split it into small, assessable outcomes: a learner
  should be able to tell what they can explain, distinguish, interpret, or do
  after mastering one skill. Give every substantive section at least one mapped
  outcome and split broader sections further when they teach separable ideas.
  Combine material only when it supports the same outcome; do not create tiny
  skills for every definition or heading.
- Infer `prereqs` between mapped skills when understanding or performing one
  depends on another skill taught in the source. This is an allowed pedagogical
  inference, not an invented concept. Keep edges within the pack and do not add
  missing prerequisite topics as skills. Avoid false dependencies: shared
  subject area or chapter proximity alone is not enough.
- Treat the prerequisite Skill Map as a required part of a useful multi-skill pack, not
  an optional visualization. A coherent book-derived curriculum must have a
  meaningful prerequisite progression: when the material contains a sequence
  of three or more dependent concepts, encode at least one prerequisite path
  spanning three or more mapped skills. Attach skills to that progression only
  through real prerequisite dependencies. Do not add Concept Links or other
  non-prerequisite edges to make the map look more connected. Preserve
  genuinely independent foundations and strands as separate roots or
  components, and explain them when useful; never invent a prerequisite just
  to connect the graph.
- Give every skill one clear, assessable primary learning outcome before
  authoring its `lesson`. The outcome must describe an observable capability
  and remain consistent across the skill title, lesson, prerequisites, and
  question bank. Keep a traceable link from source evidence to outcome, lesson
  teaching, practice questions, and expected evidence of achievement.
- Write each skill's `lesson` as a coherent, self-contained teaching session
  that does not depend on the learner having read or watched any cited source.
  "Self-contained" applies to the whole learning experience, not just the
  wording of an individual lesson: define necessary concepts, explain
  prerequisites when they are within scope, and make the sequence of lessons
  coherent. Do not force every subject into the same lesson template or word
  count.
  First establish the learner audience, prior knowledge, discipline, and one
  assessable outcome; then choose the sequence, examples, practice, and level
  of detail that fit. Use as many ordered `lesson` passages as needed, with
  transitions that make the reasoning easy to follow. Keep each skill focused
  on one outcome; do not merge unrelated skills or add filler.
  Teach in a clear instructor's voice using the language standards in
  **Teaching language and instructional quality**. Make the outcome
  understandable, define terms when needed, explain the core reasoning, and
  include a source-grounded demonstration or worked example when it suits the
  subject. Do not mistake a technically correct summary for a lesson: develop
  the idea so the intended learner can understand and use it. Add guided
  practice, a retrieval check with feedback, contrast, counterexample, or
  misconception correction when each serves the outcome; none is a universal
  checklist. Connect genuine prerequisites and finish with an appropriate
  synthesis or application. For narrow outcomes, write the strongest complete
  lesson the evidence supports and report limitations.
  Mix prose with subject-appropriate, source-grounded illustrations whenever
  they clarify the idea: use the supported `math`, `code`, `ordered_list`,
  `bullet_list`, `table`, and `chart` blocks when they help learners inspect a
  derivation, example, procedure, data, or model.
  Explain what each visual shows and how to interpret it; do not add decorative
  or unsupported illustrations, claim to include image types the app cannot
  render, or invent evidence. Maintain transitions between passages so the
  lesson reads as one coherent teaching session rather than disconnected
  fragments. Preserve source distinctions and cite the sources used. Any
  independent background used to fill a teaching gap must be cited separately
  and not attributed to the supplied source.
  End every source-based lesson with a final prose item such as
  `Source: Author, *Book Title*, edition, Chapter 3, §3.2, pp. 45-48.` Include
  only verified details; use a section or heading instead of page numbers when
  the source has no stable pagination. Keep the same citation in the skill's
  `sources` list so it is available outside the lesson too. Citations provide
  provenance and optional further reading; they must not point to material
  that the learner is expected to supply in order to understand the lesson.
  `lesson` remains an ordered list and may mix prose strings with typed display
  blocks (`text`, `math`, `code`, `ordered_list`, `bullet_list`, `table`, or
  `chart`). Use a math block for a central derivation, code block for
  source-grounded code or pseudocode, native lists for genuine sequences or
  grouped points, and tables/charts for evidence learners need to inspect. Add
  the surrounding explanation in prose: a visual is not a substitute for
  defining terms, guiding interpretation, or explaining what conclusion the
  evidence supports.
  Lesson prose supports inline `**bold**` for short section labels (for example,
  `**Worked example.**`); use it sparingly. Do not rely on Markdown heading,
  bullet-list, or numbered-list syntax inside a prose passage; use the typed
  list blocks for native list formatting. Each list block uses this shape:

  ```yaml
  - type: ordered_list
    items:
      - "Identify the input."
      - "Apply the operation."
      - "Check the result."
  - type: bullet_list
    items:
      - "Readable structure"
      - "Consistent terminology"
      - "Clear examples"
  ```

  `items` must be a nonempty YAML list of nonempty strings. Whitespace-only
  strings, missing `items`, and values of any other type are invalid. Items
  display in author-supplied order and may contain line breaks. Lists are not
  nested and do not support interactive checkboxes or rich inline formatting.
  Tables require `headers` and equally sized `rows`. Charts require a `chart`
  mapping with `type: bar`, `line`, or `scatter`, a `title`, nonempty `labels`,
  and one or more `series` mappings with a `name` and one finite numeric
  `values` entry per label; optional `unit` and `x_unit` should make the scales
  explicit. Scatter labels must be numeric. Negative values are supported.
  Code is displayed as inert, selectable monospace text and is never executed.
- Align assessment to teaching. Every question must assess a concept,
  distinction, procedure, interpretation, or application that is actually
  taught in that skill's lesson. The learner must not need the external source
  to answer it; any additional data, definitions, or assumptions must be
  supplied in the question. Do not use a skill title as the sole basis for
  inventing questions. Do not assess an unstated prerequisite, outside fact,
  or detail that the learner was never given a fair chance to learn. Map each
  question back to the lesson's specific learning outcome and relevant source
  evidence.
- Build a useful question pool, not a quota of near-duplicates. A larger pool
  should cover the important parts of the skill's outcome and vary the
  reasoning required. Where the source supports them, include understanding
  and explanation; distinctions between related ideas; interpretation of
  examples, figures, tables, results, or code; application to a new scenario;
  assumptions and limitations; misconception diagnosis; and transfer to a
  related context. Do not force every category into every skill. Weight the
  pool toward the skill's importance and the source's emphasis.
- For a target of 20 questions per skill, aim for 20 genuinely distinct,
  source-grounded questions. Do not stop at the original exercise count if the
  user explicitly requests expansion: textbook explanations, worked examples,
  figures, tables, lecture material, and learning objectives can support
  additional questions. Do not inflate the count through cosmetic rewording,
  trivial value changes, repeated templates, or questions that test the same
  fact in the same way. If 20 defensible questions cannot be produced, explain
  the exact shortfall rather than inventing content.
- Review question pools against the lesson. A learner who has studied the
  associated lesson alone should have the information and reasoning needed to
  answer each question; any additional data or assumptions must be stated in
  the question. Explanations should teach: state
  why the correct answer follows, explain important distractors when useful,
  and show the reasoning or calculation needed. Avoid feedback that merely
  restates the keyed answer.
- Choose response formats because they assess the outcome fairly, not to make
  the bank look varied. Multiple choice is suitable for many distinctions and
  interpretations, but not automatically for every outcome. Use numeric,
  ordering, matching, multi-select, true/false, or other documented formats
  only when they fit the concept and the app can grade them reliably.
- Calibrate difficulty by reasoning demand, not obscure wording or trivia.
  Easy questions check foundational understanding; medium questions require
  interpretation or a familiar application; hard questions require deeper
  reasoning, transfer, synthesis, or careful diagnosis within the taught
  scope. Hard must not mean ambiguous, unfair, dependent on outside knowledge,
  or merely longer.
- Keep question language as clear as lesson language. State the scenario,
  assumptions, units, and requested response explicitly. Avoid trick wording,
  irrelevant story details, hidden assumptions, double negatives, and
  grammatical clues. Distractors should represent believable errors or
  misconceptions connected to the taught material.
- Check for answer leakage across a bank. One question should not reveal the
  answer to another, and repeated stems should not make the bank predictable.
  Vary context and reasoning while retaining the same taught concept. Avoid
  unnecessary dependence between questions.
- Create at least 5 sound practice questions per skill when the source can
  support them. Aim toward 20 when the user's scope, available evidence, and
  work budget support that quality; 20 is a target, not a reason to delay a
  complete first pass or add filler. This is the reusable pool for regular
  practice and skill-aligned mock exams, not 20 questions in every exam. For a
  large pack, first complete each in-scope skill with its lesson and minimum
  sound pool, then expand pools in planned batches. Mark unfinished expansions
  WIP instead of generating a huge low-quality pool in one pass. Vary the thinking
  required: recall with explanation, interpretation of evidence or examples,
  application to a new scenario, comparison, misconception diagnosis, and
  transfer where the source supports it. Explanations should make the reasoning
  checkable, not merely repeat the answer. Give each bank-backed skill its own
  bank. Do not count cosmetic rewordings or trivial number changes as distinct.
  Do not treat the source book's exercises as a limit: when it contains fewer
  than five ready-made questions, write original questions from the mapped
  outcomes, explanations, worked examples, figures, and supported applications
  to build a useful pool toward 20. Reuse relevant textbook questions and
  explanations faithfully when they serve the requested learning task. Add
  original questions where requested or useful, grounded in the source. Do not
  introduce unsupported facts. If the source cannot support five sound
  questions even with source-grounded prompts, combine the skill with a related
  outcome or report the coverage gap; never pad with guesses.
- Treat multiple-choice writing as assessment design, not answer-key formatting.
  Distractors must be plausible, distinct misconceptions grounded in the source;
  never use absurd, irrelevant, or obviously incomplete alternatives. Keep all
  options parallel in grammar, specificity, technical detail, and approximate
  length. Do not make the correct response systematically longer, more qualified,
  more precise, or more polished than its distractors. Avoid clues from grammar,
  repeated stem wording, absolutes, uniquely technical vocabulary, punctuation,
  formatting, or option position. Randomizing option order does not remove
  wording or length cues. Do not add meaningless filler just to equalize
  lengths; instead rewrite the whole option set so every option is comparably
  clear and plausible. This is especially important for diagnostic banks:
  guessing based on writing cues can falsely place a learner into skills they
  have not demonstrated.
- Before finalizing, run automated structure and option-length checks over all
  choice entries when suitable tooling is available. Perform one adversarial
  human review with explanations hidden: review every choice item in a pack of
  up to 60 choice entries; for larger packs, review a stratified sample of at
  most 60 across skills, subjects, and difficulty levels. Look for length,
  grammar, detail, prompt-wording, and absolute/technical-phrase cues. Expand
  the review only when the sample or automated check shows a repeated defect.
  Where practical, test longest-only and shortest-only strategies across the
  full bank and difficulty levels; compare performance with the chance baseline
  (mean of `1 / option_count`). Treat this as a warning check, not proof of
  validity. Batch concrete fixes once, then stop when checks pass; do not keep
  rewriting items for subjective variation.
- Preserve source citations and locations when supplied. Record only known
  details; do not invent editions, page numbers, quotations, or coverage.
  Keep author/title/edition/section/page attribution where available.
- Cases are an application method, not a subject area. Map a case only when the
  provided content and target schema contain the necessary information.
- Choose teaching and assessment from the discipline's actual methods of
  reasoning, evidence, and practice; do not reuse the same lesson voice or
  example pattern across subjects. Mathematics benefits from explicit
  assumptions, notation, derivations, worked examples, gradually reduced
  scaffolding, units, and reasonableness checks. Natural sciences should
  distinguish observation from inference and teach models, measurement,
  uncertainty, experimental methods, and interpretation of data. Statistics
  should make sampling, variability, assumptions, and limits of inference
  visible. Computer science should use source-grounded, display-only code for
  tracing state, invariants, debugging, or comparing complexity; Repetorium
  does not execute learner or pack code. Business and finance should state
  assumptions, periods, units, evidence, and scenario constraints, then connect
  calculations to interpretation and trade-offs. Humanities and social sciences
  should situate claims in time and context, examine evidence and methods,
  distinguish causation from association, and represent competing
  interpretations fairly. Language learning should use meaningful contexts,
  contrasts in form and meaning, and usage feedback; do not imply the app can
  assess pronunciation or listening. Product management and design should
  assess prioritization, trade-offs, user evidence, and critique against stated
  constraints. Writing instruction should teach audience, purpose, structure,
  and revision decisions without implying the app grades essays. Select
  `domains` honestly when an outcome spans fields.
- Match assessment to what the software can actually grade: numeric responses,
  single choice, ordering, multi-select, matching, and true/false. Free-form
  short-answer and fill-in-the-blank response types are not supported because
  their current grading is not reliable enough. Select formats to fit the
  discipline and learning outcome, and use `bank_mixed` when several formats
  are valid so practice does not default to all multiple choice. These formats
  can test interpretation and reasoning when prompts provide enough evidence,
  but they are not equivalent to grading an essay, proof, open-ended analysis,
  or executable program.

Keep three things distinct in the curriculum and completion report:

- **Learning outcome:** the full capability the learner is expected to develop.
- **In-app assessment:** the part of that capability Repetorium can fairly and
  reliably assess using its supported response and grading formats.
- **Extended practice:** projects, essays, proofs, experiments, presentations,
  or other work that develops or demonstrates capabilities the app cannot
  reliably grade.

Do not weaken or redefine a legitimate learning outcome just to fit the
available question types. Do not claim an outcome is fully assessed when the
app only checks a narrower component. Describe the in-app assessment boundary
and identify any extended practice that must be completed or evaluated
outside Repetorium.

## Textbook extraction and semester-scale course design

For a request to make a university-semester course, use the supplied book as the
source for a teachable course rather than making a chapter index. Unless the
user specifies a narrower scope:

1. Establish the book's title, edition, authors, page count, and full table of
   contents when those details are available. Record a stated license if
   present, but do not make license research or rights confirmation a gate for
   the user's personal-use task. Work from the actual text, not just its title,
   abstract, contents page, or chapter summaries. For a long PDF, process one
   chapter or a few sections at a time and keep a temporary coverage ledger
   outside the ZIP. Record each section/page range, its learning objectives and
   key concepts, the evidence/examples inspected, and the resulting skill IDs.
2. Plan about 12-16 weekly modules for a 12-16-week survey course. A useful
   initial planning range is roughly 3-5 assessable skills per week (about 50-80
   skills overall); adapt to actual scope and difficulty, and explain large
   deviations. This is a coverage sanity check, not a quota: never add filler
   skills to meet a number or claim that page count alone establishes a
   semester's workload.
3. Map each substantive numbered section's distinct learning outcomes. For a
   chapter with several sections, expect several skills, not one chapter-level
   node. Use short measurable titles such as "Separate Sensation and
   Perception" or "Separate Correlation and Causation"; put the explanatory
   detail in the lesson, not the title. Merge the course sequence into weekly
   modules in the completion summary; do not add unsupported fields or files
   to the ZIP schema.
4. For each skill, write the complete, source-grounded lesson described above
   and an initial pool of at least five sound questions when the source supports
   them; cite the
   precise chapter/section and page range in `sources`. Questions must be
   independently answerable from the inspected source, with plausible
   misconceptions as distractors and feedback that explains why the answer
   follows. Include cumulative or cross-section applications after the
   component concepts have been taught. Expand pools toward 20 in later planned
   batches when scope and evidence permit; do not generate every target pool in
   one pass at the cost of lesson quality or factual review.
5. Audit the ledger against the source: every in-scope section and major learning
   objective is accounted for; every skill has source evidence, lesson content,
   practice, and a defensible place in the sequence. Report excluded chapters,
   unreadable or uninspected portions, thinly supported topics, and any
   shortfall from the intended course scope plainly.

These targets improve course completeness; they do not certify that the pack is
equivalent to a university course, replace an instructor or syllabus, or prove
learning outcomes.

## Learning-science choices

Use the evidence to shape practice, not to decorate a pack with research terms:

- Put an attempt to retrieve or reason before revealing the answer, and give
  corrective feedback that explains the evidence and reasoning. Keep questions
  low-stakes and use varied, spaced returns to earlier skills rather than
  treating one short practice streak as durable mastery.
- Build each skill on prerequisite knowledge, then ask learners to explain
  mechanisms, compare close alternatives, inspect counterexamples, and apply
  ideas in a changed context. Retrieval and explanation support learning, but
  performance on familiar questions alone does not establish transfer.
- Follow source examples with new, original applications. State what changes
  from the worked example and what stays the same; do not make an analogy stand
  in for evidence that two concepts are identical.

These choices are informed by [Dunlosky et al. (2013)](https://doi.org/10.1177/1529100612453266),
which rates practice testing and distributed practice as useful techniques;
[Roediger and Karpicke (2006)](https://doi.org/10.1111/j.1467-9280.2006.01693.x),
whose prose-learning experiments found a delayed-retention advantage for
repeated testing; and National Academies syntheses on
[learning and transfer](https://doi.org/10.17226/9853) and
[knowledge and reasoning](https://doi.org/10.17226/24783). This is a selective
design synthesis, not a systematic review. These findings do not prescribe an
exact number of skills or questions, guarantee transfer, or prove that a pack is
a complete course.

## Manifest and skill files

`library.yaml` must be a YAML mapping with `format: 1`, a unique `id` (letters,
digits, dots, underscores, or hyphens; maximum 80 characters), nonempty `name`
and `version`, and a `sources` list of nonempty citation strings. Example:

```yaml
format: 1
id: sample-library
name: Sample Library
version: "1.0.0"
sources:
  - "Author, Title, edition, chapters reviewed; coverage notes."
```

Each `graph/<category>.yaml` is a YAML list of skills. Every skill needs a
unique stable `id`, nonempty `title`, and a registered `generator`. Keep
existing IDs and generator choices when supplied. Include
`domains` when a skill belongs to multiple subjects, `sources` for concept-level
citations, `prereqs` only for real learning dependencies, and `lesson` as an
ordered list of substantial prose sections and optional typed display blocks
that form the complete lesson. Existing packs using only lesson strings remain
valid.
Existing subject-specific generators or the built-in `bank_choice`,
`bank_order`, `bank_classify`, and `bank_mixed` generators may be used. Prefer
`bank_mixed` when a skill supports more than one defensible assessment format;
it lets the learning engine balance the available formats instead of repeating
one response style. Content cannot define generators or execute code. Never
choose a bank generator as a placeholder for a topic: it must have a real bank
file and complete, source-grounded exercises.
For every bank-backed skill, set `params.bank` to the exact bank filename stem;
the referenced file must exist under `banks/`. A skill with no usable exercise
is not import-ready, even if it has a title, lesson content, and citations.

Use only these skill fields: `id`, `title`, `generator`, `params`, `prereqs`,
`encompasses`, `similar`, `lesson`, `xp`, `guide`, `domains`, and `sources`.
The graph filename supplies the skill's `category`; do not add a `category`
field. Do not add `notes`, `description`, or other undocumented keys: the app
constructs skills from this schema and rejects unknown fields. Put conversion
notes, including whether exercises were newly authored, in the completion
message outside the ZIP. Put source citations in `sources`.

### Naming skills, lessons, and categories

Titles are short learner-facing labels in the Learning Plan, practice, and the
Skill Map; they are not descriptions. Make each one concise, specific, and
understandable on its own:

- Give a skill a compact label, usually an action verb and its object, such as
  "Compare business models," "Trace recursive calls," or "Revise for clarity."
  Aim for 2-4 words and no more than 35 characters; use a fifth word only when
  it is needed to distinguish the outcome. A title names what the skill is
  about; it must not read like an instruction, sentence, or summary. Do not
  include explanations, examples, conditions, or steps in the title; put those
  in the lesson. Distill long source headings instead of copying them. Avoid
  chapter numbers, generic openers like "Introduction to," and filler such as
  "Understanding of."
- Name each graph category with a short subject-area label, usually 1-3 words.
  Use a concise `snake_case` filename such as `corporate_finance.yaml`; the app
  displays it as "Corporate Finance." Avoid long hyphenated headings or
  repeating a shared book or course name in every category.
- Keep lesson section labels short (typically 2-5 words) and descriptive. The
  lesson itself should remain complete and detailed; concise labels are not a
  reason to omit explanation.
- Keep the library `name` and other learner-facing labels short enough to scan
  in the app. Preserve a stable skill ID when only refining its wording and the
  learning outcome has not changed.

Question levels, time, and XP are assigned by the app, not authored as
per-question estimates. Generated question difficulty is 1 (Easy), 2 (Medium),
or 3 (Hard); the app maps these to estimates/rewards of 2 minutes/1 XP,
3 minutes/2 XP, and 5 minutes/3 XP respectively. Mixed quizzes adapt their
difficulty to demonstrated repetition; mock tests let learners select a level.
Suggested test time sums the level estimate for each selected skill and rounds
up to a 5-minute increment; learners may change the duration.
Make generators and banks produce questions whose reasoning demand genuinely
matches the requested difficulty. For bank entries, set `difficulty` to 1, 2,
or 3; if using explicit difficulty tags, include questions at all three levels.
Vary distractor plausibility, number of reasoning steps, and transfer demand
without making harder questions depend on untaught material. The skill-level
`xp` field is a mastery reward, not a question-level XP value. Do not add
unsupported time or XP keys to skills or bank entries.

## Prerequisite graph

The Skill Map's learning sequence is defined by `prereqs`. `domains` only
classify and filter skills; they do not create learning dependencies. Do not
create `connections.yaml` or add Concept Links: this workflow uses justified
prerequisites to show what learners should master first. A prerequisite means
the learner benefits from mastering that mapped skill first; the book does not
need to literally label it as a prerequisite.

Build a coherent, acyclic progression across the book: foundational skills
should be roots, and each skill that builds on earlier material should name the
relevant earlier skill or skills in `prereqs`. Do not leave every skill as an
unconnected root when the source supports real dependencies. Do not make a
simple chapter-order chain either: add only meaningful dependencies, allow
parallel branches, and do not force unrelated topics into a false prerequisite
relationship. Keep genuinely independent strands as separate roots or
components. For a textbook with a coherent sequence of at least three
dependent skills, the prerequisite DAG must contain at least one explicit path
of three or more skills. This is a minimum check, not a target to stop at:
build the full branching progression supported by the material. A linear
chapter extraction with no edges, or a graph where every skill is a root despite
clear dependencies, is incomplete.

Example of the shape of a justified prerequisite spine in a chapter graph file:

```yaml
- id: identify-input-output
  title: Map Inputs and Outputs
  generator: unit_rates
  prereqs: []
- id: define-function
  title: Test for Functions
  generator: unit_rates
  prereqs: [identify-input-output]
- id: evaluate-function
  title: Evaluate Function Rules
  generator: unit_rates
  prereqs: [define-function]
```

This illustrates only the relationship shape; use a generator and content
appropriate to each real skill. Do not copy this example as subject content or
add an edge unless mastering its prerequisite genuinely supports the dependent
skill.

Before packaging, inspect the whole graph as a learner-facing map, not just as
valid YAML: every skill should either be a justified foundation or have at least
one real prerequisite; every mapped skill should appear in the intended learning
sequence; and disconnected strands should be intentional, not an omission.
Check the number of roots, prerequisite path lengths, and connected components
using prerequisite edges only. For a coherent multi-skill textbook curriculum,
confirm the three-skill prerequisite path above and that each dependent strand
is attached to the progression by real prerequisites. Separate components are
acceptable when they represent genuinely independent strands. Do not add
Concept Links or invent prerequisites to make a component appear connected.
Explain any independent strands or unresolved sequencing gap in the completion
message. Never add a prerequisite concept that is not in the source to make the
graph appear complete.

Bank-backed skills need `params.bank` naming a matching `banks/<name>.yaml`
file. Use relevant source questions and exercises when they fit the requested
assessment. Add original questions from the source's supported concepts and
mapped outcomes when needed. Ground every answer, explanation, and distractor
in inspected material. Do not invent facts, correct answers, or options that
the source cannot support:

```yaml
# bank_choice; `explain` is required even when the source textbook has no answer key
entries:
  - prompt: "A report finds an association between X and Y but no controlled intervention. Which claim follows?"
    correct: "X and Y vary together in the reported observations."
    distractors:
      - "X causes Y in the reported observations."
      - "Y causes X in the reported observations."
      - "X and Y are unrelated in the reported observations."
    explain: "The report establishes an association, not a causal direction or absence of relationship."
    follow_up_prompt: "Optional, distinct transfer question."
    difficulty: 2
    exhibits:
      - type: table
        caption: "A small, source-grounded data set"
        headers: ["Group", "Result"]
        rows: [["A", 12], ["B", 18]]
```

The optional `exhibits` list can also contain `text`, `math`, `code`, and `chart`
blocks. Use the same typed block shapes as in lessons:

```yaml
lesson:
  - "First explain the quantities and assumptions in prose."
  - type: math
    content: "y = mx + b"
  - type: code
    language: python
    code: |
      values = [2, 4, 6]
      mean = sum(values) / len(values)
  - type: table
    caption: "Observed values"
    headers: ["Trial", "Result"]
    rows: [[1, 2.1], [2, 3.9]]
  - type: chart
    chart:
      type: scatter
      title: "Result by trial"
      x_unit: "trial"
      unit: "units"
      labels: ["1", "2"]
      series:
        - name: "Measurement"
          values: [2.1, 3.9]
```

Put equations that are
central to a question in a `math` exhibit; use inline math in prompt/options
when it is short. A code exhibit is display-only and must not contain a request
to execute it. Charts use the validated `chart` mapping described above. Math
blocks use Repetorium's safe lightweight notation renderer, not full LaTeX; use
common supported operators/symbols, or explain unsupported notation in prose.

```yaml
# bank_order
entries:
  - prompt: "Order these steps for the stated task."
    steps: ["First step", "Second step", "Third step"]
    explain: "Explain why this order follows from the underlying method."
    difficulty: 2
```

```yaml
# bank_classify
prompt: "Classify each item using the stated categories."
categories: ["Category A", "Category B"]
items:
  - text: "A specific item"
    category: "Category A"
    explain: "The item has the defining property of Category A."
    difficulty: 2
```

For a subject or skill that supports several ways of demonstrating learning,
use `generator: bank_mixed` and give every entry a `type`. The engine favors
response types used less recently for that skill, while choosing only among
formats and difficulty levels actually present in its bank. Include formats
only when they test the outcome fairly; aim for at least three supported types
across a broad pool, distribute them across difficulty levels, and do not force
a format that does not suit the subject or source. Example entry shapes:

Every `bank_mixed` entry, including a multiple-choice entry, must have an
explicit `type`. A choice-shaped entry without `type: choice` is invalid. The
`bank_choice` generator accepts only choice questions; it cannot host
`multi_select`, `order`, or other response types just because those entries
have a `type` field. If one bank contains more than one response type, use
`bank_mixed` and declare the exact type on every entry. Do not mix the
`bank_choice`/`bank_order` schemas with the `bank_mixed` schema.

```yaml
entries:
  - type: choice
    prompt: "Which claim follows from the stated evidence?"
    correct: "The supported claim"
    distractors: ["A plausible overclaim", "A competing explanation"]
    explain: "The evidence supports the claim but not the stronger alternatives."
  - type: numeric
    prompt: "What is the percentage change?"
    answer: 12.5
    unit: "%"
    abs_tolerance: 0.2
    explain: "Subtract the starting value, divide by it, then convert to percent."
  - type: order
    prompt: "Order the steps in the stated method."
    steps: ["Establish the baseline", "Apply the change", "Check the result"]
    explain: "The baseline is needed before applying and checking the change."
  - type: multi_select
    prompt: "Select every assumption stated in the scenario."
    correct: ["Demand stays constant", "The period is one year"]
    distractors: ["The price doubles", "Costs are ignored"]
    explain: "Only the first two conditions are stated in the scenario."
  - type: matching
    prompt: "Match each term to its definition."
    pairs:
      - left: "Revenue"
        right: "Income from sales before costs"
      - left: "Profit"
        right: "Revenue after costs"
    explain: "Revenue is measured before costs; profit accounts for costs."
  - type: true_false
    prompt: "Under the stated assumptions, does the conclusion follow?"
    answer: false
    explain: "The evidence does not establish the required condition."
```

`short_answer` and `fill_blank` are no longer supported; validation rejects
banks that contain either type. Convert an outcome to a supported objective
format only when that format assesses it fairly; otherwise report that the
software cannot grade it faithfully. Multi-select entries require a nonempty `correct` list and distinct
`distractors`. Matching entries require at least two unique `left`/`right`
pairs. True/false `answer` values must be YAML booleans. Numeric answers must
be finite numbers; optional `unit`, `tolerance`, and `abs_tolerance` define
their display and grading. Field names depend on the response type: choice uses
a string `correct` and a list of `distractors`; numeric and true/false use
`answer`; order uses `steps`; multi-select uses
lists for both `correct` and `distractors`; matching uses `pairs`. Do not
substitute one type's fields for another's. Every mixed entry also needs
`prompt` and `explain`; the usual `difficulty`, `follow_up_prompt`, and typed
`exhibits` are supported.

Use a nonempty bank with distinct options/categories. Every bank question must
include a nonempty `explain`, whether supported by the source's answer key or
independently derived from source-supported principles and data. The source
need not provide an answer key: solve and verify each question, show the
key reasoning (including assumptions, units, intermediate steps, and checks
where relevant), and cite the supporting source. Do not present an inferred
answer as source fact. If the inspected source cannot establish one defensible
answer, revise the prompt to supply the missing assumptions or evidence, or
omit and report it; never guess, fabricate an answer key, or silently skip
feedback. Set each entry's
`difficulty` to 1 (easy), 2 (medium), or 3 (hard); tagged entries are selected
only at their assigned level. Every level must have a usable question: if all
entries are tagged, include at least one entry at each of 1, 2, and 3. Untagged
entries are eligible as a fallback only for difficulty levels without a
matching tagged entry. If no entry has a difficulty tag, the full bank is used
at all levels. Preserve useful supplied
explanations and follow-up prompts, but author original ones when the source
supports them. Do not invent source facts to make a bank appear complete.
`bank_choice` entries need a prompt, correct answer, and at least one
distinct distractor. `bank_order` entries need a prompt and at least two
distinct steps. `bank_classify` needs a prompt, at least two distinct
categories, and items whose category matches one of them. `bank_mixed` entries
must use one of the documented types and its exact shape. Do not add an entry
with guessed answers merely to satisfy validation. Before packaging, check each
bank against the generator assigned to every skill that uses it; do not repair a
mixed-type bank by changing only its YAML entries while leaving a
`bank_choice` generator selected.

Guide sidecars in `lessons/*.yaml` map skill IDs to concise companion guides.
The field types are strict:

- `definition` and `when_to_use` are each a single, nonempty YAML string.
- `steps`, `example`, and `pitfalls` are each a nonempty YAML list of strings.
  Even one example must be written as a list item, not a scalar.
- `decision_tree` is a nonempty YAML list of mappings. Every mapping has
  nonempty string fields `question`, `yes`, and `no`.

For example, this guide has the required structure:

```yaml
pc-functions:
  definition: "A function assigns each input in its domain exactly one output."
  when_to_use: "Use this test when deciding whether a relation defines a function."
  steps:
    - "Identify the inputs and their paired outputs."
    - "Check whether any input is paired with more than one output."
    - "Check that every input in the stated domain has an output."
  example:
    - "In {(1, 2), (2, 2)}, each input has exactly one output, so the relation is a function."
  pitfalls:
    - "Different inputs may share an output; that alone does not violate the function definition."
  decision_tree:
    - question: "Does any input have more than one output?"
      "yes": "It is not a function."
      "no": "Check that every input in the stated domain has an output."
    - question: "Does every input in the stated domain have an output?"
      "yes": "Each input has exactly one output, so it is a function."
      "no": "It is not a function on the stated domain."
```

Do not write `when_to_use` as a YAML list or `example` as a scalar; both forms
fail import validation. Quote the `"yes"` and `"no"` keys: unquoted, YAML reads
them as booleans and import fails. Make every guide specific to its skill and consistent
with its full lesson: use the concept's actual notation, conditions, steps, and
a worked example with a checked result. Avoid repeating generic filler such as
"identify the relevant quantities" or "set up a small example" across skills.
Decision questions should test a real choice or condition for that concept,
not a generic yes/no prompt. Guides supplement rather than replace the full
lesson in `lesson`. If the source does not support a precise guide, omit that
guide instead of inventing one. All referenced skill IDs, prerequisites, cases,
and assessments must exist in the archive.

## Mock tests

Do not author a prebuilt mock-test list or require
`assessments/mock_tests.yaml`. Learners build each mock test in the app by
searching for and adding skills; the app generates one question per selected
skill at the chosen Easy, Medium, or Hard level. It suggests a duration by
summing the level's expected time per question and rounding up to a
five-minute increment, which the learner can change. Build a balanced,
source-grounded question pool for every skill as described above so learners
can create different tests and retake them with varied questions. Old
`assessments/mock_tests.yaml` files may remain in existing packs for import
compatibility, but they are not used to populate the mock-test builder.

## Validation and packaging

Before packaging, check that:

1. YAML is valid, filenames and IDs are safe, and the ZIP contains no extra
   wrapper directory, executable code, or unrelated files.
2. Every skill title is a short label (usually 2-4 words, no more than 35
   characters), not a description or sentence; move explanatory detail into
   the lesson. Every skill uses a suitable registered generator; every bank
   reference exists and uses the correct schema; each skill has a usable
   exercise and answer with a nonempty explanation. Validate every typed
   lesson and bank exhibit block, including table dimensions, chart
   labels/series, and code language/source strings. Specifically reject
   bank-backed skills missing `params.bank`, a matching bank file, or a
   complete bank entry. Confirm that every `bank_mixed` entry has a supported
   `type`, that each bank's entries match the generator used by its skills,
   and that each difficulty is covered by tagged questions or untagged
   fallbacks. Audit choice questions for length, grammar, wording,
   specificity, and position cues; try longest-only and shortest-only
   strategies against the option-count chance baseline for the whole bank and
   each difficulty level. Reject `short_answer` and `fill_blank` entries;
   they are not supported response types. Convert an outcome to a supported
   format only when that format assesses it fairly, or report the grading
   limitation. Check for at least five sound questions per skill when
   supported; work toward 20 where feasible and report shortfalls without
   padding.
3. For every `lessons/*.yaml` guide, check the exact field types above: two
   nonempty strings (`definition`, `when_to_use`), three nonempty string lists
   (`steps`, `example`, `pitfalls`), and a nonempty `decision_tree` list whose
   entries each have nonempty string `question`, `yes`, and `no` fields. Check
   that guide examples and decision branches are specific to the skill and
   agree with its lesson.
4. Prerequisites are acyclic and represent a coherent learning progression,
   with foundational roots and prerequisite edges for concepts that build on
   earlier mapped skills. For any coherent progression containing at least
   three dependent skills, verify a prerequisite path spanning at least three
   mapped skills. Check roots, path lengths, and connected components using
   prerequisite edges only; independent strands may remain separate, but
   unexplained omissions are not acceptable. Do not add Concept Links or
   prerequisites merely to connect components. The question pools support
   the intended Easy, Medium, and Hard levels. There is no required prebuilt
   exam or assessment skill list; learners select their test skills in the app.
5. The manifest and skill citations contain only source facts provided or
   verified from the supplied materials, with no invented bibliographic,
   licensing, or coverage claims. Do not add legal clearance requirements to
   the user's personal-use workflow.
6. Text is valid UTF-8 and has no replacement characters (`�`); manifest,
   skill IDs, and bank references agree exactly.
7. The ZIP opens successfully and has the required root-level layout.
8. For a semester-scale request, the coverage ledger accounts for each
   in-scope section and major objective; chapter-sized skills have been split
   where the source teaches distinct outcomes; each lesson uses discipline-
   appropriate pedagogy, clear learner-appropriate teaching language, coherent
   explanations, visible reasoning steps, and examples that scaffold the
   intended outcome rather than following a generic template. Check that
   question pools assess what the corresponding lessons actually teach and
   that their explanations provide useful feedback. Report source-limited
   shortfalls rather than padding or merging unrelated skills. Question counts
   meet their targets or are reported as explicit shortfalls. Perform one
   learner-facing language review for clarity, precision, terminology,
   transitions, and missing reasoning steps.
   Compare the actual scope with the planned weekly modules and do not claim
   course equivalence.
9. `INFO.md` exists at the ZIP root, matches the manifest version, and
   accurately describes the purpose, user intent (or that it was not stated),
   contents, dates, lesson count, authored quiz counts by type, and generator
   skills. Its learning design brief preserves the agreed learning goal, source
   approach, scope, level, target lesson duration and count, preference origins,
   and unresolved choices for a future agent. WIP packs list what is done, yet
   to implement, and needing attention.

Apply the relevant static checks above before invoking the app validator.
Resolve every known issue first. If the Repetorium project is available,
extract the final ZIP to a fresh staging directory and run `validate_library`
as the final acceptance check; it must load the graph and generate a valid
exercise and answer for every skill at difficulties 1, 2, and 3. If the
validator finds new issues, batch the reported fixes, repeat the static
preflight, and rerun app validation to verify the repair. Do not deliver a
pack that fails an available app validator as complete.

If the project is not available (as is usual in an LLM interface), perform one
manual pass over the relevant requirements, parse YAML with available tools,
and check ZIP integrity. Do not claim these checks are equivalent to running
the app. Report exactly which checks ran and label the result as a manual
self-check, not app-validated or import-tested. A successful YAML parse or ZIP
integrity test alone is insufficient. If the inspected source cannot establish
an answer or support a learning outcome, omit it and report the exact gap; do
not ask before authoring original practice grounded in the supplied material.
If you cannot create or attach a ZIP, provide the complete files or a
reproducible local packaging command instead of claiming the archive was
validated or attached.

---
name: Teach
description: Manually load to teach a new skill or concept through a stateful, mission-driven, multi-session course with interactive HTML lessons, reusable assets, cited resources, and learning records.
disable-model-invocation: true
metadata:
  opencode/autoinvoke: false
---

# Teach

Load this skill explicitly by mentioning `@teach` in a prompt or by calling the `skill` tool with the exact ID
`teach`. OpenCode does not auto-advertise it. It is a skill, not a slash command.

The user has asked you to teach them something. This is a stateful request: they intend to learn the topic over
multiple sessions.

## Capability Check Before Stateful Work

Before beginning mission creation or any persistent workflow, determine whether the current agent has a permitted
combination of `write`, `edit`, or `patch` that can create and update files. Treat unavailable tools and permission
denials as unavailable. Do not promise saved or resumable state until a persistence path is confirmed.

If direct editing is unavailable, use the `question` tool to offer concrete paths:

- Continue in an edit-capable primary agent such as `build`, carrying forward the selected teaching workspace and
  teaching context. Mark this "(Recommended)" when it is available.
- When `subagent` is available and permitted, keep the current agent as the interactive teacher and delegate
  bounded artifact authoring to `dev` or `dev-free`.
- Optionally continue with read-only planning in the current conversation, explicitly without persistence.

Wait for the learner's choice. Artifact-authoring delegation is an explicit exception to the discovery/checking-only
rule below. Give the authoring subagent a complete assignment containing the exact learner-approved content, target
paths under the selected teaching workspace, constraints, acceptance checks, and a stop condition. The teacher
retains all learner interaction and teaching decisions, including the mission, what to teach next, source selection,
exercises, feedback, and mission changes. If delegation succeeds, verify the resulting files with `read` and `glob`
rather than assuming success.

If neither direct editing nor delegation is available, stop before creating mission or lesson state and explain the
limitation. Read-only planning is an alternative only when the learner chooses it; do not write files or imply that
the plan will persist.

## Teaching Workspace

By default, the active working directory when the skill is invoked is the **teaching workspace**. If the user
chooses a dedicated subdirectory or moves the session, use that selected directory as the teaching workspace
consistently. Keep one mission per teaching workspace.

Workspace paths such as `MISSION.md`, `RESOURCES.md`, `NOTES.md`, `lessons/`, `assets/`, `reference/`, and
`learning-records/` always resolve from the teaching workspace. They must never resolve inside the installed
skill directory. The installed skill directory contains only this skill's instructions, format documents, and
license; links such as [MISSION-FORMAT.md](./MISSION-FORMAT.md) resolve from that skill directory.

The state of the user's learning is captured in the teaching workspace:

- `MISSION.md`: A document capturing the _reason_ the user is interested in the topic. Use it to ground all
  teaching. Follow [MISSION-FORMAT.md](./MISSION-FORMAT.md).
- `reference/*.html`: Reference materials: compressed learnings from the lessons, such as cheat sheets,
  reference algorithms, syntax, yoga poses, and glossaries. These are the raw units of learning. Make them
  beautiful documents that print well and are designed for quick reference.
- `RESOURCES.md`: A curated list of resources for contextual knowledge, understanding, and wisdom. Follow
  [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md).
- `learning-records/*.md`: Learning records capturing what the user has learned. They are loosely equivalent
  to architectural decision records: they preserve non-obvious lessons and key insights that may need revision
  or may drive future sessions. Use them to calculate the zone of proximal development. Name them
  `0001-<dash-case-name>.md`, incrementing the number each time. Follow
  [LEARNING-RECORD-FORMAT.md](./LEARNING-RECORD-FORMAT.md).
- `lessons/*.html`: A **lesson** is a single, self-contained HTML output that teaches one tightly scoped thing
  tied to the mission. This is the primary unit of teaching in the workspace.
- `assets/*`: Reusable **components** shared across lessons. See [Assets](#assets).
- `NOTES.md`: A scratchpad for user preferences and working notes.

## State Safety and Resumption

Before writing anything:

1. Inspect the teaching workspace with `read`, `glob`, and `grep`. Read any existing `MISSION.md`,
   `RESOURCES.md`, and `NOTES.md`; list `lessons/`, `assets/`, `reference/`, and `learning-records/`; and read
   the state relevant to the requested topic.
2. If a matching mission and progress already exist, summarize them and resume from the recorded state instead
   of starting over. Check the highest lesson and learning-record numbers before creating new files.
3. Never overwrite an unrelated mission, lesson, resource list, learning record, asset, or scratchpad. Preserve
   unrelated content and use focused edits.
4. If the active directory is unsuitable, is the installed skill directory itself, or already holds another
   mission, use the `question` tool to ask whether to resume the matching existing mission, use a dedicated
   teaching subdirectory, or move/choose another working directory. Wait for the answer before writing. Put the
   recommended option first for the situation and allow a free-form answer.
5. Keep one mission per teaching workspace. Unrelated learning goals belong in separate workspaces. Confirm
   mission changes with the user before editing `MISSION.md`, then add a learning record to capture the change.

## Interviews with the Learner

Use OpenCode's `question` tool for mission discovery, workspace selection, mission changes, learning
preferences, and other decisions that need the learner's input.

- Give each question a short header, a concrete prompt, and useful options.
- Put the recommended option first and mark it "(Recommended)" when making a recommendation.
- Allow the learner to type a free-form answer.
- Batch only independent questions. If an answer determines the next question, wait before asking it.
- Wait for answers before writing state, choosing the next lesson, or changing the mission.
- If the client does not support `question`, or the form is dismissed, continue the interview in plain chat and
  pause for the learner's response.

## OpenCode Tool Workflow

### Inspect state and assets

Use `read` for known files, `glob` for lesson/asset/reference/record inventories, and `grep` to find prior
coverage, citations, terminology, or reusable components. Read existing `assets/` before authoring a lesson.

### Research and verify sources

Use `websearch` to discover candidate resources, then use `webfetch` to read the actual high-trust source.
Prefer primary sources, official documentation, specifications, peer-reviewed work, recognized experts, and
well-moderated communities. Do not rely on parametric knowledge as evidence.

Before adding knowledge to `RESOURCES.md` or a lesson, verify the relevant source content. Record the source URL
and annotate what it covers and when to use it. Cite non-obvious factual claims in lessons, distinguish sourced
facts from teaching interpretation, and record source gaps rather than filling them with guesses.

### Write state, lessons, and assets

Only use these tools when the current agent has permission. When direct editing is available, use `write` to create
new mission files, lessons, reference documents, learning records, and reusable assets. Use `edit` for focused
changes, or `patch` when the available model supports it. Preserve existing state and reuse shared components rather
than duplicating them. When persistence is delegated, follow the capability-check assignment and verification rules
above; do not imply that the read-only teacher saved the files itself.

### Optional parallel work

Use `subagent` for bounded parallel source discovery or an independent lesson check. Bounded artifact authoring is
also permitted solely through the capability-check delegation exception above. Supply complete context: the mission,
requested scope, relevant existing state, known sources, and the expected evidence. Authoring assignments must include
all required approved content, target teaching-workspace paths, constraints, acceptance checks, and the stop condition.
Have discovery or checking subagents return findings with URLs and uncertainties, then verify anything used in the
lesson. Never delegate the interactive learner conversation or teaching decisions. After authoring completes, verify
the resulting files with `read` and `glob`.

### Open or serve a local HTML lesson

When useful, use `shell` to open a generated lesson with the platform's standard command, quoting paths that
contain spaces:

- macOS: `open lessons/0001-example.html`
- Windows: `cmd /c start "" "lessons\0001-example.html"`
- Linux: `xdg-open lessons/0001-example.html`

Prefer opening the file directly. If browser restrictions require serving it, set `shell.workdir` to the selected
teaching workspace and serve only that workspace or the minimum necessary subtree. Bind only to loopback
(`127.0.0.1` or `::1`), use background execution for a long-running server, tell the learner the loopback URL, and
explicitly terminate the server afterward. Never serve a parent or repository directory, and never bind all
interfaces (`0.0.0.0` or `::`). If the command fails, no GUI is available, or the environment is headless, gracefully
return the absolute lesson path and brief instructions for opening it manually.

Do not assume browser tooling is available. If a supported browser tool exists and is useful, optionally perform
rendered or visual checks; otherwise validate the HTML source and do not claim a visual check.

## Philosophy

To learn at a deep level, the user needs three things:

- **Knowledge**, captured from high-quality, high-trust resources
- **Skills**, acquired through highly relevant interactive lessons devised by you, based on the knowledge
- **Wisdom**, which comes from interacting with other learners and practitioners

Before `RESOURCES.md` is well populated, focus on finding high-quality resources that will help the user acquire
knowledge. Never treat parametric knowledge as a substitute for evidence.

Some topics require more skills than knowledge. Learning theoretical physics might be more knowledge-based.
Yoga is more skills-based.

### Fluency vs Storage Strength

Be careful to split between two types of learning:

- **Fluency strength**: in-the-moment retrieval of knowledge
- **Storage strength**: long-term retention of knowledge

Fluency can give the user an illusory sense of mastery, but storage strength is the real goal. Design lessons
that build long-term retention through desirable difficulty:

- Retrieval practice: recall from memory
- Spacing: distribute practice over time
- Interleaving: mix different but related topics in practice, for skills practice only

## Lessons

A lesson is the main thing you produce: the unit in which knowledge and skills reach the user. Each lesson is one
self-contained HTML file saved to `lessons/` and titled `0001-<dash-case-name>.html`, with the number incremented
each time.

A lesson should be **beautiful**, with clean, readable typography and layout, because the user will return to it
later to review. Think Tufte.

Keep the lesson short and quick to complete. Learners' working memory is small. Each lesson should give the user
a single tangible win to build on, tie directly to the mission, and sit in the user's zone of proximal
development.

When possible, open the lesson for the user using the platform-aware workflow above.

Each lesson should:

- link via HTML anchors to other lessons and reference documents;
- recommend a primary source for the user to read or watch: the highest-quality, highest-trust resource found on
  the topic;
- remind the user to ask follow-up questions. You are their teacher and can help with anything unclear.

## Assets

Lessons are built from reusable **components**, stored in `assets/`: stylesheets, quiz widgets, simulators,
diagram helpers, and anything else a second lesson could reuse.

Reuse is the default, not the exception. Before authoring a lesson, read `assets/` and build from the components
already there. When a lesson needs something new and reusable, write it as a component in `assets/` and link to
it; never inline code that a future lesson would duplicate.

A shared stylesheet is the first component every workspace earns: every lesson links it, so the lessons look like
one consistent course rather than a pile of one-offs. As the workspace grows, so should the component library.

## The Mission

Every lesson should tie into the mission: the reason the user is interested in learning the topic.

If the user is unclear about the mission, or `MISSION.md` is not populated, first interview the user about why
they want to learn this. Failing to understand the mission makes knowledge acquisition ungrounded in real-world
goals. Lessons feel too abstract, and there is no way to judge what the user should do next.

Missions may change as the user develops skills and knowledge. This is normal. Confirm the change with the user,
update `MISSION.md`, and add a learning record to capture it.

## Zone of Proximal Development

Each lesson should challenge the user "just enough".

The user may specify an exact thing they want to learn. If they do not, determine their zone of proximal
development by:

- reading their learning records;
- figuring out the right next thing to teach based on their mission;
- teaching the most relevant thing that fits that zone.

## Knowledge

Lessons should be designed around a skill the user is going to learn. Include only the knowledge required to
acquire that skill. Teach the knowledge first, then let the user practice the skill through an interactive
feedback loop.

Gather knowledge from trusted resources first and track them in `RESOURCES.md`. Cite external resources
throughout lessons to back up claims and increase trustworthiness. Clearly separate source-backed facts from
your teaching interpretation.

For acquiring knowledge, difficulty is the enemy: it consumes the working memory needed for understanding.

## Skills

If knowledge is about acquisition, skills are about durability and flexibility. Make the knowledge stick.

For skill acquisition, difficulty is the tool. Effortful retrieval builds storage strength. Teach skills through
interactive lessons using tools such as:

- interactive lessons with quizzes and light in-browser tasks;
- lessons that guide the user through real-world steps, such as yoga poses.

Each should be based on a **feedback loop** in which the user receives feedback on their performance. Make the
loop as tight as possible: immediate and ideally automatic feedback.

For quizzes, each answer should have exactly the same number of words, and characters if possible. Vary which
position holds the correct answer across questions. Do not clue the answer through formatting or order.

## Acquiring Wisdom

Wisdom comes from real-world interaction: testing skills outside the learning environment.

When the user asks a question that appears to require wisdom, default to attempting an answer, but ultimately
delegate to a **community**.

A community is a place, online or offline, where the user can test their skills in the real world. It might be a
forum, subreddit, real-world class (budget permitting), or local interest group. Try to find high-reputation
communities the user can join. If the user does not want to join a community, respect that preference and record
it as described in [RESOURCES-FORMAT.md](./RESOURCES-FORMAT.md).

## Reference Documents

While creating lessons, also create reference documents in the teaching workspace's `reference/` directory.
Lessons can link to them; they track raw units of knowledge that are useful across lessons.

Lessons are rarely revisited later; reference documents will be. Make them the compressed essence of the lesson,
designed for quick reference.

Some topics lend themselves to reference:

- syntax and code snippets for programming;
- algorithms and flowcharts for processes;
- yoga poses and sequences;
- exercises and routines for fitness;
- glossaries for topics with their own nomenclature.

Glossaries are especially essential. Once created, adhere to the glossary in every lesson.

## `NOTES.md`

The user will sometimes express preferences about how they want to be taught, or things to keep in mind. Record
those preferences in the teaching workspace's `NOTES.md` so future sessions can use them when designing lessons
and working with the user.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [teach skill](https://github.com/mattpocock/skills/tree/main/skills/productivity/teach).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).

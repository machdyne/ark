# Outline: Writing

Part `01-writing` of `life-write`, Writing at Work: 6 units, 14 lessons. This file has no number, so learn ignores it. Level `life`, class A: no standard codes. Each lesson has exactly the file name and objective below; the keywords are the terms it teaches, each defined in bold in the step where it first appears.

## Figures

Figures only where they help; most of this course is words, and a before-and-after example reads best as words. Own procedures, if any, in `lib/wr.scm` only, every name starting with `wr-` (under 7 KB):

- `wr-page` -- a page or screen drawn as a frame, with grey bars for lines of text, a bold bar for a heading or main point, at a place the caller gives (for "main point first" and the shape of a report)

Built-in procedures that suit: `frame`, `rect`, `text`, `label`, `caption`, `arrow`, `bar-chart` (only for made-up word counts, said to be made up).

## Words and care

- Plain adult English for ages 14+: sentences of about 20 words at most, "you", present tense, active voice, numbers as digits, US spelling.
- The learner needs nothing first but reading and typing. Some lessons open the `text` app with `try`; its keys come from `docs/text_editor.md` (Ctrl+L counts the words; Ctrl+S saves; F1 help).
- Every before-and-after example is written for the course, plainly made up: made-up people (first names only), a made-up shop, office, club or workshop. Say "Here is a made-up email" where it matters.
- No invented statistics, studies, quotations or rules ("readers decide in 3 seconds" -- do not use). Advice is given as advice, with its reason ("the reader may stop after the first lines"), not as a proven result.
- Style guides and plain-language guides are cited only by name, only where a lesson leans on them, and only these, which are sure: *The Elements of Style* (William Strunk Jr. and E. B. White); the *Federal Plain Language Guidelines* (US, plainlanguage.gov); the US Plain Writing Act of 2010. No quotations from them.
- Questions: choose the clearer version; find the main point; put steps in order as a choice of orders ("B, A, C"); count words or actions as `number` questions with `(from ...)`.
- A term is used only after the lesson that teaches it. Do not write "purpose" (of writing) before 01-reader/01, "main point" before 01-reader/02, "subject line" before 02-emails/01, "clear ask" before 02-emails/02, "tone" before 02-emails/03, "summary" before 03-reports/01, "heading" or "topic sentence" before 03-reports/02, "numbered list" before 04-instructions/01, "test reader" before 04-instructions/02, "filler" before 05-brief/01, "jargon" or "plain language" before 05-brief/02, "active voice" or "passive voice" before 05-brief/03, "proofreading" before 06-checking/01, "checklist" before 06-checking/02.

## 01-reader/ -- The reader first

Before writing, decide who will read it and what they need from it, and put the main point first.

1. `01-reader-and-purpose.md` -- Name the reader and the purpose of a piece of writing, and what the reader needs to know or do. Keywords: purpose (of writing).
2. `02-main-point-first.md` -- Find the main point of a message and move it to the start. Keywords: main point.

## 02-emails/ -- Emails

Write a work email with a clear subject line, one topic, a clear ask and a polite, plain tone.

1. `01-subject-lines.md` -- Write a subject line that says what the email is about and what it needs. Keywords: subject line.
2. `02-one-topic-clear-ask.md` -- Keep an email to one topic and end it with a clear ask: who does what, by when. Keywords: clear ask.
3. `03-tone.md` -- Choose a polite, direct tone, and spot words that sound rude or unsure in writing. Keywords: tone (of writing).

## 03-reports/ -- Reports

Write a short report with its summary first, headings, and short paragraphs that each start with their point.

1. `01-summary-first.md` -- Write a short summary at the top of a report that a busy reader could stop after. Keywords: summary (of a report).
2. `02-headings-paragraphs.md` -- Break a report up with headings and short paragraphs, each led by a topic sentence. Keywords: heading, topic sentence.

## 04-instructions/ -- Instructions

Write instructions as numbered steps, one action each, in the order they are done, and test them on a reader.

1. `01-numbered-steps.md` -- Write instructions as a numbered list, in order, one action a step, with what to have ready first. Keywords: numbered list.
2. `02-testing-instructions.md` -- Test instructions by watching a test reader follow them, and fix the places where they get stuck. Keywords: test reader.

## 05-brief/ -- Being brief

Cut needless words, use plain words, and prefer the active voice.

1. `01-cutting-words.md` -- Cut filler and repeated words from a sentence without losing its meaning. Keywords: filler.
2. `02-plain-words.md` -- Swap long or special words for plain ones, and explain jargon the reader may not know. Keywords: jargon, plain language.
3. `03-active-voice.md` -- Tell the active voice from the passive, and rewrite a passive sentence so it says who does what. Keywords: active voice, passive voice.

## 06-checking/ -- Checking

Check writing before it goes: reread it, read it aloud, and check every name, number, date and attachment.

1. `01-reread-read-aloud.md` -- Proofread a message by rereading it after a pause and reading it aloud. Keywords: proofreading.
2. `02-names-numbers.md` -- Check names, numbers, dates, links and attachments against their source before sending, with a short checklist. Keywords: checklist.

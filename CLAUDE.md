# Claude workflow — MATH 53 Syllabus (Winter 2027)

PreTeXt article, published automatically on every push to `main`:

- Website: https://mahmadi-ops.github.io/MATH53-Syllabus-Winter2027/
- PDF: https://mahmadi-ops.github.io/MATH53-Syllabus-Winter2027/math53-syllabus-winter2027.pdf

Do **not** reorganize the sections, rename files, or restructure the article
unless the instructor asks.

This repo began (Dec 2026) as a copy of the Winter 2027 MATH 13 syllabus,
`mahmadi-ops/MATH13-Syllabus-Winter2027`, which is not edited from here. The
textbook comes from the Spring 2026 MATH 53 syllabus. The section "Course
Goals" was removed at the instructor's request on Dec 11, 2026.

## Facts and where they come from

- One section, 53-1, MWF 9:15 to 10:20 AM (Registrar's Winter 2027 schedule of
  Nov 5, 2026). Final exam: Friday, March 19, 9:10 AM to 12:10 PM, from the
  Registrar's Undergraduate Final Exams Schedule.
- Midterms on the same Fridays as MATH 13: Jan 22, Feb 12, Mar 5.
- Grading as in MATH 13: three midterms (20 each), the final (30), assignments
  (10); no dropped midterm and no bonus points. `assets/grade-calculator.html`
  keeps its scores in the browser under `math53-grade-calculator-winter2027`.
  `assets/grade-calculator-preview.png` is a screenshot of it for the PDF;
  retake it if the calculator's look changes.
- The textbook is required: the assignment problems come from it. Assignments
  are posted and collected in Gradescope, not in Camino.

## Still to be added (marked `TODO` in the source)

- The Zoom link for the office hours (`source/course-info.ptx`). The office
  hours themselves (Zoom, Tuesdays and Thursdays, 10:30 to 11:30 AM) were given
  by the instructor on Dec 11, 2026; the room, O'Connor Hall 105, on Dec 10.

## Hidden for now: the mini-project

At the instructor's request (Dec 21, 2026) the syllabus does not mention the
mini-project until he has decided how to run it. Do not bring it back, in any
section, before he says so. Three places had it, last in commit `b2ed94f`; see
them with `git show b2ed94f:source/<file>`:

- `source/assignments.ptx`: the subsection `mini-project`, "Group
  Mini-Project", after `gradescope`.
- `source/schedule.ptx`: week 10, "classes end; group mini-project due".
- `source/policies.ptx`: the first item, "The ten written assignments are
  individual assignments; only the mini-project is group work."

When it returns, how to sign up and what it is worth must be settled. If it
counts, `table-components`, the subsection `grade-calculator` and the
calculator itself change too.

## Session map (`exam-topics` in `source/grading.ptx`)

The topics are one list, `session-map` (with the paragraph `session-map-hub`
above it): a chapter is an item, and its sessions, exams and days off are the
items of the list inside it; the applications are the last item. The list is
the content and the only place to edit. The site draws it as a map with
`assets/custom.css` ("Session map"), the PDF with `xsl/print.xsl`, which
`project.ptx` names for the print target. Both go by the `xml:id` values:
`map-ch-N` chapter, `map-s-N` session, `map-exam-N` exam, `map-off-N` day
without new topics, `map-app-N` application. In a session, the first paragraph
is the heading and every other paragraph is one topic.

Each topic links a section of the notes (https://mahmadi-ops.github.io/MATH-53/)
and names, in parentheses, the matching sections of Lay, Lay and McDonald, 6th
edition; "Textbook and Lecture Notes" sends students
here for that. If a section of the notes is renumbered or renamed, change it in
the list. Once the notes are released section by section, links to later
sections answer 404 until then; "Textbook and Lecture Notes" tells students so.

The map came from the instructor's 24-session plan (Dec 11, 2026): no
application is scheduled ("to do if there is time", each with the exam it could
come before), exams are black, Exam #1 covers Chapters 1 and 2, Exam #2
Chapters 3 to 5, Exam #3 Chapters 6 to 8, and Chapter 10 is for the final.

Accessibility: keep it a list (no picture of the map), keep the links
underlined, and keep every text color at a contrast of 4.5 to 1 or more.

## Look

Same theme (denver), font (TeX Gyre Pagella) and colors (olive #4A5D23, wine
#5E011C, mustard #876801) as the notes. `assets/custom.css` says which part is
copied from the notes. The pictures are the five
`assets/math53-*` illustrations that the instructor supplied (Dec 10, 2026),
with his captions and descriptions, and the textbook cover from his Spring 2026
syllabus. On Dec 11, 2026 he replaced the first one (the course tour) with
`math53-at-a-glance.jpg`, caption "MATH 53 at a glance." He wants only these:
do not add other figures.

Validate any edit with `xmllint --noout source/<file>.ptx` before
committing; publishing happens when the change reaches `main`.

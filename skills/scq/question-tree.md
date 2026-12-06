# Question tree (issue tree)

Read when an SCQ is signed off and its question needs breaking down before anyone can answer it. Fuller guide: https://reasoncommons.com/question-trees

Draft the tree; the owner corrects it.

- The SCQ's question goes at the top, then 3–5 branches with **no gaps and no overlaps**. Split by the parts of a sum or product, the steps of a process, or kinds of cause. A list of ideas is not a split.
- Every branch is a question that could be settled, never a task. "Set up analytics" is a task; "Are fewer people finding us?" is a branch.
- Split a branch again only until it can be answered by looking something up, asking someone or a small test. Two levels is usually enough.
- Fold in the SCQ's Open questions; drop any that no longer belong.
- Mark each branch `open`, `proposed: <answer>` or `decided: <answer> (<who>, <date>)`. "Decided" needs the owner's word.
- In the file the tree replaces Open questions, as nested bullets headed `Question tree:` under the criteria. In chat, show it as plain ASCII, under 70 characters a line.
- Ask once: "What's missing, and what here isn't really a question?" Then update the `Planning:` line.

```text
What should we do about having more
visitors than our fixers can handle?
|- Can each fixer get through more?
|  |- Which repairs take longest?        open
|  `- Could visitors do the simple ones? open
|- Can we have more fixer hours?
|  |- What would make fixers stay?       open
|  `- Could we open longer, or twice?    open
`- Should fewer people come at once?
   |- Would fixers accept booked slots?  open
   `- Who would we be turning away?      open
```

Next, in one line: who answers which open branch, and by when. If a branch turns out to be a goal that is stuck, that is a case for the Logical Thinking Process (see `project-planning`).

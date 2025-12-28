Here is a "Keep It Simple, Stupid" (KISS) workflow to use your three MCP servers efficiently during development.

You have a powerful trio here: **External Knowledge** (`context7`), **Deep Reasoning** (`sequential-thinking`), and **Long-term Memory** (`obsidian`).

Here is how to weave them into a simple loop: **Fetch → Solve → Save.**

---

### 1. Fetch: fast documentation with `context7`

Stop tabbing out to Chrome to check docs. When you use a new library or forget a syntax, ask me to look it up right here.

* **When to use:** You are installing a new package or getting errors with a specific library.
* **What to say:**
> "Check the docs for [Library Name] using context7 and tell me how to implement X."
> "I'm getting an error with [Library]. Can you find the relevant docs?"



### 2. Solve: Break down hard problems with `sequential-thinking`

When a feature is complex or a bug is baffling, don't let me guess wildly. Force me to think step-by-step.

* **When to use:** You need to architect a new feature, refactor messy code, or debug a "logic" error.
* **What to say:**
> "This feature is complex. Use sequential thinking to plan the architecture before we write code."
> "I'm stuck on this bug. Use sequential thinking to analyze the root cause."



### 3. Save: "Lazy" Documentation with `obsidian`

This is your main goal. Instead of writing documentation *after* you finish (which no one does), document *while* you work.

* **The KISS Strategy:** Use a single "Dev Log" or "Project Note" and just append to it.
* **When to use:** You successfully fixed a bug, found a useful snippet, or made an architectural decision.
* **What to say:**
> "We just fixed that bug. Append the solution and the code snippet to my 'Dev_Log.md' file in Obsidian."
> "Create a new note called 'Project_X_Architecture' and outline what we just discussed."
> "Search my Obsidian vault to see if I've solved a similar auth issue before."



---

### Summary Workflow Cheat Sheet

| Stage | Tool | Trigger Command (Example) |
| --- | --- | --- |
| **Stuck on Syntax?** | `context7` | "Get docs for `TanStack Query`..." |
| **Stuck on Logic?** | `sequential-thinking` | "Think through this race condition..." |
| **Solved it?** | `obsidian` | "Append this fix to `Daily_Log.md`..." |

### Recommended "KISS" Obsidian Structure

To keep it simple, don't over-organize folders yet. Just tell me to manage these two file types:

1. **`Daily_Log.md`**: For quick dumps, error logs, and "what I did today."
2. **`[Project_Name]_Docs.md`**: For final decisions, clean code snippets, and setup instructions.

---

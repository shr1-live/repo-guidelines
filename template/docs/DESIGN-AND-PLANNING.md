# Design and planning

## Planning (before code)
1. Run the `architect` agent. Output goes to `docs/PLAN.md`: problem, options, chosen design, files, risks, scenario list, tickets.
2. Put each ticket in `TASKS.md` with the check command. The owner approves the plan.
3. For a feature with several parts, split into tickets that merge independently.
4. Write the scenario list now, not after the code.

## Design
- Write `docs/DESIGN.md` once: colours, type, spacing as tokens in one place (CSS variables at the top of the stylesheet), light and dark themes.
- Accessibility: WCAG 2.2 AA, visible focus, keyboard works, contrast checked.
- Responsive: no sideways scroll on phone, tablet, laptop, wide.
- Copy: short plain sentences; say what happened and what to do next; empty states say what to do.
- Use Figma (MCP) for screens when the owner wants a mock first; build components from the design system, not hard-coded values.
- Check each screen in the browser per role before calling it done.

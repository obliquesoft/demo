# Demos

Reference implementations and code examples for common patterns in Rails and other frameworks.

## Purpose

These demos serve as **concrete, working examples** that can be:

1. **Shared with LLMs** as context when prompting for code generation — paste a demo's key files to show the AI exactly how you like things built
2. **Used as Claude Code agent skills** — point a custom skill at a demo to teach it your preferred patterns for a specific technique
3. **Referenced by teammates** — link someone to a demo instead of explaining a pattern from scratch

Each demo is a minimal, self-contained app that focuses on one technique. No extra gems, no fancy styling, no distractions — just the pattern.

## Structure

```
demos/
├── rails/
│   └── turbo_8_morphing/     # SPA-like CRUD with Turbo 8 DOM morphing
│   └── .../                  # future demos
└── README.md
```

## How to Use with an LLM or Skill

Each demo has a README that calls out the key files and patterns to look for. When using a demo as context:

- Read the demo's README first — it tells you what matters
- Focus on the files it highlights (usually a controller, a few views, and the layout)
- The pattern is in the *structure*, not the content — a blog post CRUD is just the vehicle

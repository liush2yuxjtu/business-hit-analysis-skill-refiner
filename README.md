# Business Hit-Analysis Skill Refiner

A reusable Claude Code subagent for turning **real, read-only business data** into:

- evidence-backed business questions and gold-standard answers;
- trigger-routing evals for a target Skill;
- answer-quality evals and reviewable HTML;
- concrete improvements to a `SKILL.md` or Claude Agent SDK skill route.

It is domain-agnostic: no company, industry, database, schema, table, or credential is hard-coded.

## Safety first

The agent defaults to read-only discovery and querying. It must not print credentials, run DDL/DML, publish raw private data, or invent “real business” evidence when access is unavailable.

> You are responsible for database authorization, privacy review, and the outputs you publish. Use a read-only database account with least privilege.

## Install

### Claude Code — user installation

```bash
git clone https://github.com/liush2yuxjtu/business-hit-analysis-skill-refiner.git
cd business-hit-analysis-skill-refiner
./install.sh --user
```

This installs the agent to:

```text
~/.claude/agents/business-hit-analysis-skill-refiner.md
```

### Claude Code — project installation

From the cloned repository:

```bash
./install.sh --project /path/to/your/project
```

Or copy the file directly:

```bash
mkdir -p /path/to/your/project/.claude/agents
cp .claude/agents/business-hit-analysis-skill-refiner.md \
  /path/to/your/project/.claude/agents/
```

### Claude Agent SDK or another agent runtime

Use the Markdown body as the subagent/system prompt, then map `Read`, `Grep`, `Glob`, and `Bash` to equivalent, permission-controlled host tools. Inject database and Skill access through your runtime; never embed credentials in the prompt.

## Dependencies and citations

The agent orchestrates two external Skills. They are **not vendored** in this repository:

1. **Skill Creator** — eval design, baselines, benchmarking, and HTML review tooling.
   - Source: [Anthropic `skill-creator`](https://github.com/anthropics/skills/tree/main/skills/skill-creator) · [direct `SKILL.md`](https://github.com/anthropics/skills/blob/main/skills/skill-creator/SKILL.md) · Apache-2.0.
2. **Explore Data** — schema profiling, data-quality checks, and evidence discovery.
   - Source: [Anthropic Knowledge Work Plugins / Data](https://github.com/anthropics/knowledge-work-plugins/tree/main/data) · [direct `SKILL.md`](https://github.com/anthropics/knowledge-work-plugins/blob/main/data/skills/explore-data/SKILL.md) · Apache-2.0.

Useful standards and documentation:

- [Agent Skills specification](https://agentskills.io/)
- [Anthropic Agent Skills repository](https://github.com/anthropics/skills)
- [Claude Code subagents documentation](https://docs.anthropic.com/en/docs/claude-code/sub-agents)
- [Claude Agent SDK documentation](https://platform.claude.com/docs/en/agent-sdk/overview)

Install or otherwise expose those dependencies using the instructions in their upstream repositories. Runtime-specific slash commands may differ; the agent explicitly permits loading equivalent Skill content when a slash command is unavailable.

See [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) for attribution details.

## Configure

Copy the template only if your project does not already provide equivalent configuration:

```bash
cp .env.example .env
```

Set either `BUSINESS_HIT_DB_URL`/`BUSINESS_HIT_DB_DSN` **or** the discrete host/port/user/password variables. The agent can also discover existing project configuration, MCP servers, ORM clients, or secret managers.

Do not commit `.env`, schemas containing private metadata, human annotations, raw eval inputs, or generated reports containing business evidence.

## Use

In Claude Code, ask the subagent to refine a target Skill, for example:

```text
Use the business-hit-analysis-skill-refiner agent to improve
./skills/sales-analysis/SKILL.md from our authorized read-only warehouse.
Generate trigger and answer-quality evals, review HTML, and a benchmark.
```

Expected outputs are written to a configurable workspace, normally:

```text
skill-evals/<target-skill-name>/
```

The agent should report `BLOCKED` instead of fabricating data whenever required access, schema evidence, or dependencies are unavailable.

## Repository contents

```text
.claude/agents/business-hit-analysis-skill-refiner.md  # reusable subagent
.env.example                                          # safe configuration template
install.sh                                            # user/project installer
THIRD_PARTY_NOTICES.md                                # dependency citations
```

## Contributing

Issues and pull requests are welcome. Do not include credentials, private schemas, PII, customer data, or proprietary eval results in bug reports or fixtures. See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## License

Apache License 2.0. See [`LICENSE`](LICENSE).

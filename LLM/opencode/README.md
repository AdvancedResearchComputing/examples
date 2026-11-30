# OpenCode — ARC Examples

Examples and configuration files for using OpenCode locally with ARC's hosted LLMs. OpenCode is the recommended coding agent for ARC.

## Contents

- `AGENTS.md` — Agent instructions file for OpenCode. Drop this into your local project folder before starting a session. It tells the agent about ARC's context limits, restricted features, SSH safety rules, and ARC expectations.

## Usage

### Project-specific installation

Download the instructions into your project folder before starting a session.

```bash
mkdir -p ~/my-arc-project
cd ~/my-arc-project
curl -fL https://raw.githubusercontent.com/AdvancedResearchComputing/examples/master/LLM/opencode/AGENTS.md -o AGENTS.md
opencode
```

### Global installation

To automatically load ARC's agent instructions across all OpenCode sessions, including the desktop application:

```bash
mkdir -p ~/.config/opencode
curl -fL \
  https://raw.githubusercontent.com/AdvancedResearchComputing/examples/master/LLM/opencode/AGENTS.md \
  -o ~/.config/opencode/AGENTS.md
```

### Updating agent instructions

To retrieve the latest ARC agent instructions, rerun:

```bash
curl -fL \
  https://raw.githubusercontent.com/AdvancedResearchComputing/examples/master/LLM/opencode/AGENTS.md \
  -o ~/.config/opencode/AGENTS.md
```

Start a new OpenCode session after updating. This command overwrites the existing global `AGENTS.md`; preserve any custom instructions before updating.

## Further reading

- [ARC Coding Agents and IDEs documentation](https://docs.arc.vt.edu/ai/040_coding_agents.html)
- [ARC LLM API](https://docs.arc.vt.edu/ai/011_llm_api_arc_vt_edu.html)
- [OpenCode documentation](https://opencode.ai/docs/)
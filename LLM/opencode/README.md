# OpenCode — ARC Examples

Examples and configuration files for using OpenCode locally with ARC's hosted LLMs. OpenCode is the recommended coding agent for ARC.

## Contents

- `AGENTS.md` — Agent instructions file for OpenCode. Drop this into your local project folder before starting a session. It tells the agent about ARC's context limits, restricted features, SSH safety rules, and ARC expectations.

## Usage

```bash
mkdir -p ~/my-arc-project
cd ~/my-arc-project
curl -o AGENTS.md https://raw.githubusercontent.com/AdvancedResearchComputing/examples/master/LLM/opencode/AGENTS.md
opencode
```

## Further reading

- [ARC Coding Agents and IDEs documentation](https://docs.arc.vt.edu/ai/040_coding_agents.html)
- [ARC LLM API](https://docs.arc.vt.edu/ai/011_llm_api_arc_vt_edu.html)
- [OpenCode documentation](https://opencode.ai/docs/)
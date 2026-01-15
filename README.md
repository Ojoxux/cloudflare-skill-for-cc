# Cloudflare Skill for Claude Code

Comprehensive Cloudflare platform reference docs for Claude Code. Covers Workers, Pages, storage (KV, D1, R2), AI (Workers AI, Vectorize, Agents SDK), networking, security, and infrastructure-as-code.

> Based on [dmmulroy/cloudflare-skill](https://github.com/dmmulroy/cloudflare-skill) (OpenCode version)

## Install

### Via Plugin (Recommended)

```bash
/plugin marketplace add Ojoxux/cloudflare-skill-for-cc
/plugin install cloudflare-skill@cloudflare-skill-for-cc
```

### Via curl

**Project-level** (available to anyone who clones your repo):

```bash
curl -fsSL https://raw.githubusercontent.com/Ojoxux/cloudflare-skill-for-cc/main/install.sh | bash
```

**Personal** (available in all your projects):

```bash
curl -fsSL https://raw.githubusercontent.com/Ojoxux/cloudflare-skill-for-cc/main/install.sh | bash -s -- --global
```

## Usage

Once installed, Claude Code automatically discovers the skill when working on Cloudflare tasks. Claude will ask for permission to use it when relevant.

You can also invoke it directly with `/cloudflare`.

## Structure

```
skills/cloudflare/
├── SKILL.md              # Main manifest + decision trees
└── references/           # 60+ product subdirectories
    └── <product>/
        ├── README.md         # Overview, when to use
        ├── api.md            # Runtime API reference
        ├── configuration.md  # wrangler.toml + bindings
        ├── patterns.md       # Usage patterns
        └── gotchas.md        # Pitfalls, limitations
```

### Decision Trees

The `SKILL.md` contains decision trees for:
- Running code (Workers, Pages, Durable Objects, Workflows, Containers)
- Storage (KV, D1, R2, Queues, Vectorize)
- AI/ML (Workers AI, Vectorize, Agents SDK, AI Gateway)
- Networking (Tunnel, Spectrum, WebRTC)
- Security (WAF, DDoS, Bot Management, Turnstile)
- Media (Images, Stream, Browser Rendering)
- Infrastructure-as-code (Terraform, Pulumi)

## Products Covered

Workers, Pages, D1, Durable Objects, KV, R2, Queues, Hyperdrive, Workers AI, Vectorize, Agents SDK, AI Gateway, Tunnel, Spectrum, WAF, DDoS, Bot Management, Turnstile, Images, Stream, Browser Rendering, Terraform, Pulumi, and 40+ more.

## License

MIT - see [LICENSE](LICENSE)

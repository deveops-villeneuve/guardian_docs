# Guardian Agent Enterprise - Documentation

Official documentation repository for the Guardian Agent Enterprise project.

## 📚 Contents

- **Project_Documentations/** - Technical and architectural documentation organized by module
  - `02_01_Zero_Day_Genesis/` - AWS/GCP/Azure service mockups and simulation data (50K+ JSON files)
  - `00_ROOT/` - Documentation integrity verification and governance
  - Additional modules covering all Guardian subsystems

- **The_Sovereign_Codex/** - Governance standards, engineering principles, and operational protocols

## 🎯 Purpose

This repository was created to:

1. **Optimize CI/CD Performance**: Separating documentation from source code reduces Jenkins checkout from 641K to ~50K files
2. **Independent Lifecycle**: Documentation can evolve at its own pace without triggering CI builds
3. **Easier Contribution**: Contributors can focus on docs without navigating complex source code structure
4. **Better Organization**: Clear separation of concerns between implementation and documentation

## 📖 Related Repositories

- **Main Repository**: [guardian_agent_enterprise](https://github.com/deveops-villeneuve/guardian_agent_enterprise) - Source code and implementation
- **Documentation**: This repository - All technical docs, architecture diagrams, and reference materials

## 🚀 Usage

### Cloning

```bash
git clone https://github.com/deveops-villeneuve/guardian_docs.git
cd guardian_docs
```

### Structure

```
guardian_docs/
├── Project_Documentations/     # Module-specific documentation
│   ├── 00_ROOT/               # Core governance
│   ├── 02_01_Zero_Day_Genesis/ # AWS/GCP/Azure mockups
│   └── ...                    # Other modules
└── The_Sovereign_Codex/       # Engineering standards
```

## 📝 Contributing

When contributing documentation:

1. Follow the existing structure
2. Maintain consistency with `.md` formatting
3. Update index files when adding new modules
4. Run integrity verification before committing

## 📜 License

Same as [guardian_agent_enterprise](https://github.com/deveops-villeneuve/guardian_agent_enterprise)

---

**Guardian Agent Enterprise** - Autonomous Cloud Security & Compliance Platform

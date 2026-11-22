# Shell Configuration

Terms used to distinguish the shared prompt from platform-specific shell profiles and their integrations.

## Language

**Prompt plugin**:
The shared, platform-independent component that defines the Git-aware prompt and its editing interaction: vi mode, key-sequence timeout, and prefix-history arrow bindings. It does not own history persistence.
_Avoid_: Shell profile, zsh configuration

**Shell profile**:
The platform-specific collection of personal shell settings and activated integrations. The macOS and NixOS profiles may implement the same preferences without sharing configuration code.
_Avoid_: Prompt plugin, host environment

**Shell integration**:
Optional behavior activated by the host environment and backed by an external dependency, such as fzf bindings, autosuggestions, or syntax highlighting.
_Avoid_: Shell profile, plugin installation

**Host environment**:
The platform-specific configuration responsible for installing the prompt plugin and shell integrations, then assembling a shell profile.
_Avoid_: Prompt plugin, operating system

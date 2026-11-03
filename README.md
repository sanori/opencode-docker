# Opencode docker

Docker image to prevent computer damage caused by the malfunction of `opencode`.

## Debian packages to consider
### Packages required to run `opencode`
By install Method:
  - YOLO: coreutils, bash, tar, grep, sed, unzip, curl, ca-certificates
  - NPM: node.js (or bun)

By running envirionment:
  - common: git
  - TUI: locales-all less

### Packages required on additional platforms
- Mise: extrepo to add mise's repository
- Node.js through mise: libatomic

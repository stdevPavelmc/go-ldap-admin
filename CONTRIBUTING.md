# Contributor Guidelines

Welcome to provide feedback, bug reports, and pull requests. You can submit them by clicking on [issue](https://github.com/eryajf/go-ldap-admin/issues).

If this is your first time collaborating on GitHub, you can refer to: [Collaborative Development Process](https://howtosos.eryajf.net/HowToStartOpenSource/01-basic-content/03-collaborative-development-process.html)

1. The project uses `golangci-lint` for code checking. Before submitting a PR, please run `make lint` locally and ensure it passes.

2. Unless necessary, be cautious about adding new configuration files to avoid unexpected issues during upgrades.

3. Pay attention to functional adjustments. If they involve frontend page adjustments, try to have the two PRs related to each other, otherwise it will be difficult to merge.


# Contributing to Hytale-Server Docker

First off, thank you for considering contributing! 🚀 Your contributions help improve the project and make it better for everyone.

This document outlines how to contribute to the Hytale-Server Docker project.

---

## Table of Contents
1. [How to Contribute](#how-to-contribute)
2. [Reporting Issues](#reporting-issues)
3. [Pull Requests](#pull-requests)
4. [Code Style](#code-style)
5. [Environment Variables & Configuration](#environment-variables--configuration)
6. [Testing](#testing)
7. [License](#license)

---

## How to Contribute
You can contribute in several ways:

- **Bug reports**: Report issues or unexpected behavior.
- **Feature requests**: Suggest new features or improvements.
- **Pull requests**: Submit code changes, fixes, or enhancements.
- **Documentation**: Improve README, examples, or add helpful guides.

Before creating a pull request, please check if a similar issue or PR already exists.

---

## Reporting Issues
When reporting an issue, please provide:

- Description of the problem.
- Steps to reproduce.
- Expected vs actual behavior.
- Docker image version (`ghcr.io/skogrine/hytale-server:2.0.0` or `temporalhq/hytale-server:2.0.0`).
- Logs or error messages (if applicable).

---

## Pull Requests
To contribute code:

1. Fork the repository.
2. Create a new branch with a descriptive name:
   ```bash
   git checkout -b feature/add-env-vars
   ```
3. Make your changes.
4. Commit with a clear message:
  ```bash
  git commit -m "Add new ENV variables for server configuration
  ```
5. Push to your fork
  ```bash
  git push origin feature/add-env-vars
  ```
6. Open a pull request and describe your changes.

**Note**: Keep pull requests focused and small if possible

---

## Code Style
* Follow standard Dockerfile best practices.
* Use clear and descriptive names for scripts and variables.
* Script should be **POSIX-compliant** if possible for maximum portability.
* Maintain readable formatting and consistent indentation.

---

## Environment Variables & Configuration
The image supports the following ENV variables:
* `HYTALE_VERSION` – Select server version (default: latest) [ver: 2.0.0]
* `SERVER_PORT` – Custom server port (default: 25565)
* `MAX_PLAYERS` – Maximum number of players (default: 20)
* `SERVER_NAME` – Server display name
* `AUTO_UPDATE` – Automatically update server on container restart (true/false) [ver: 2.0.0]
* `ENABLE_LOGINSCRIPT` – Enable automatic login script (true/false) [ver: 2.0.0]

If adding new ENV variables, please update the README and examples accordingly.

---

## Testing
Before submitting a pull request:
* Build the Docker image locally:
  ```bash
  docker build -t hytale-server:test .
  ```
* Run the container and ensure expected behavior:
  ```bash
  docker run -it -p 5520:5520 hytale-server:test
  ```
* Make sure any automated scripts work and ENV variables are respected.

---

## License
By contributing, you agree that your contribution will be licensed under the project's MIT license.

---

Thank you for helping improve **Hytale-Server Docker**! Your contributions make the project stronger and more reliable for everyone.

# Security Policy

## 🔒 Supported Versions

We release patches for security vulnerabilities in the following versions:

| Version | Supported          | Status |
| ------- | ----------------- | ------ |
| 2.x.x   | :white_check_mark: | In active development |
| 1.x.x   | :white_check_mark: | Maintained with bug fixes until v2 release |
| < 1.0   | :x:               | Not supported |


**Note:** We recommend always using the latest version to ensure you have all security patches.

## 🐛 Reporting a Vulnerability

We take the security of our Docker image seriously. If you discover a security vulnerability, please follow these steps:

### 1. **Do NOT** create a public GitHub issue

Security vulnerabilities should be reported privately to prevent exploitation before a fix is available.

### 2. Report via GitHub Security Advisories (Recommended)

1. Go to the **Security** tab of this repository
2. Click on **"Report a vulnerability"**
3. Fill out the advisory form with:
   - Clear description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Affected versions
   - Suggested fix (if known)

### What to Include

Please provide as much information as possible:

```
- Vulnerability Type: (e.g., CVE in base image, code injection, privilege escalation)
- Affected Component: (e.g., Dockerfile, entrypoint.sh, base image)
- Affected Versions: (e.g., 1.0.0, all versions)
- Description: Detailed explanation of the vulnerability
- Steps to Reproduce:
  1. Step one
  2. Step two
  3. ...
- Proof of Concept: (code, logs, screenshots if applicable)
- Impact: What could an attacker do?
- Suggested Fix: (optional but appreciated)
- CVE IDs: (if already assigned)
```

## 📅 Response Timeline

- **Initial Response:** Within 48 hours of report
- **Status Update:** Every 7 days until resolved
- **Fix Timeline:** 
  - Critical: 24-48 hours
  - High: 7 days
  - Medium: 30 days
  - Low: 90 days

## 🔄 Vulnerability Handling Process

1. **Acknowledge:** We'll confirm receipt of your report
2. **Assess:** We'll evaluate severity and impact
3. **Develop:** We'll create and test a fix
4. **Notify:** We'll inform you when the fix is ready
5. **Release:** We'll publish the patched version
6. **Disclose:** We'll publicly disclose the issue (with credit to reporter, if desired)

## 🏆 Recognition

We believe in recognizing security researchers who help us:

- **Public Credit:** We'll credit you in the security advisory (unless you prefer to remain anonymous)
- **Release Notes:** Your contribution will be mentioned in release notes

## 🛡️ Security Best Practices

### For Users

When using this Docker image:

1. **Always use specific version tags** (not `latest` in production)
2. **Regularly update** to the newest version
3. **Scan your images** with tools like:
   ```bash
   docker scout cves temporalhq/hytale-server:latest
   trivy image temporalhq/hytale-server:latest
   ```
4. **Never commit sensitive data** (auth.enc, passwords, tokens)
5. **Use Docker secrets** or environment variables for sensitive configuration
6. **Run containers as non-root** when possible
7. **Limit container capabilities** in production

### For Contributors

If you're contributing to this project:

1. **Never commit secrets** or credentials
2. **Use `.dockerignore`** to exclude sensitive files
3. **Follow least privilege principle** in Dockerfile
4. **Pin base image versions** (avoid `latest` tags)
5. **Run security scans** before submitting PRs
6. **Update dependencies** regularly

## 🔍 Known Security Considerations

### Base Image

We use Eclipse Temurin as our base image. We actively monitor:
- CVEs in the JRE
- Operating system vulnerabilities (Alpine/Debian)
- Regular updates to base images

### Authentication

- OAuth credentials are stored in `auth.enc` (encrypted by Hytale)
- This file should **never** be committed to version control
- It should be mounted as a volume or generated at runtime

### Network Security

- The server exposes port 5555 by default
- Ensure proper firewall configuration in production
- Consider using reverse proxies for additional security

## 📊 Security Scanning

We perform regular security scans:

- **Automated:** GitHub Dependabot alerts
- **Weekly:** Trivy scans on all supported versions
- **Monthly:** Full security audit
- **On Release:** Comprehensive security review

You can run scans yourself:

```bash
# Docker Scout
docker scout cves temporalhq/hytale-server:latest

# Trivy
trivy image temporalhq/hytale-server:latest --severity HIGH,CRITICAL

# Grype
grype temporalhq/hytale-server:latest
```

## 📜 Security Updates

Security updates are released as:
- **Patch versions** for minor security fixes (1.0.1)
- **Minor versions** for moderate security improvements (1.1.0)
- **Major versions** for significant security changes (2.0.0)

All security updates are documented in:
- GitHub Security Advisories
- CHANGELOG.md
- Release notes

## 🔗 Related Resources

- [Docker Security Best Practices](https://docs.docker.com/develop/security-best-practices/)
- [CIS Docker Benchmark](https://www.cisecurity.org/benchmark/docker)
- [OWASP Docker Security](https://cheatsheetseries.owasp.org/cheatsheets/Docker_Security_Cheat_Sheet.html)
- [Eclipse Temurin Security](https://adoptium.net/support/)

## 📞 Contact

- **Security Email:** [digitalcraftinfo@gmail.com]
- **GitHub Issues:** For non-security bugs only
- **GitHub Discussions:** For questions and community support

## ⚖️ Disclosure Policy

- We follow **coordinated disclosure**
- We'll work with you to understand and fix the issue
- We'll publicly disclose after a fix is released
- We'll credit researchers who report responsibly

---

**Thank you for helping keep the Hytale Docker community safe!** 🛡️

*Last updated: January 2026*

# Security

## Contents

- [01] [Keep private information out of reports](#01-keep-private-information-out-of-reports)
- [02] [Report a security issue](#02-report-a-security-issue)
- [03] [Developer credentials](#03-developer-credentials)

## [01] Keep private information out of reports

Do not post tokens, passwords, signing keys, personal files, ROMs, saves or
memory dumps in public issues. Redact device identifiers and local paths from
logs.

## [02] Report a security issue

For a security issue, use GitHub's private "Report a vulnerability" action if
it is available on this repository's Security tab. Otherwise open an issue
asking for a private contact method without including the vulnerability or
sensitive data. The project has no published response deadline or
supported-version policy.

For ordinary bugs and compatibility problems, use
[GitHub Issues](https://github.com/ChimeraGaming/PixelNavigator/issues).

## [03] Developer credentials

Developers should keep signing keys, passwords, local configuration and
captured game data outside the published folder. Use the unsigned build for
development unless you supply your own signing credentials. Never distribute
the production key.

If a credential enters Git history, revoke or rotate it. Removing it from a
current file does not remove earlier commits or copies. History changes
require coordination with the repository owner.

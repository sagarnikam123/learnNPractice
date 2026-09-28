# GitHub Badges Reference & Cheatsheet

<!-- markdownlint-disable MD013 -->

A comprehensive catalog of Markdown badges powered by [Shields.io](https://shields.io), GitHub, and official registries. Includes live examples and copy-paste markdown snippets across all major development domains.

---

## Table of Contents

### Part I: Badge Engine & Customization

- [Badge Anatomy & Advanced Styling](#badge-anatomy--advanced-styling)
- [Dynamic & Data-Driven Badges (Core API)](#dynamic--data-driven-badges-core-api)

### Part II: Engineering, Quality & Delivery

- [Build & CI/CD](#build--cicd)
- [Testing, Coverage & Quality](#testing-coverage--quality)
- [Security & Vulnerabilities](#security--vulnerabilities)
- [Dependencies & Supply Chain](#dependencies--supply-chain)
- [Size & Bundle Footprint](#size--bundle-footprint)

### Part III: Technology Stacks & Platforms

- [Languages & Runtimes](#languages--runtimes)
- [Platform & Environment Support](#platform--environment-support)
- [Cloud, Containers & Infrastructure](#cloud-containers--infrastructure)
- [Observability, Monitoring & Logging](#observability-monitoring--logging)
- [Databases & Storage](#databases--storage)

### Part IV: Distribution, Metrics & Marketplaces

- [Package Registries & Distribution](#package-registries--distribution)
- [Repository Analytics & Activity](#repository-analytics--activity)
- [Marketplace, Store & Ratings](#marketplace-store--ratings)

### Part V: Open Source & Governance

- [Licenses & Legal](#licenses--legal)
- [Community & Governance](#community--governance)

### Part VI: Identity, Outreach & Funding

- [Social & Community](#social--community)
  - [Developer & Professional Networks](#developer--professional-networks)
  - [Real-Time Chat & Communities](#real-time-chat--communities)
  - [Technical Blogging & Writing](#technical-blogging--writing)
  - [Creative, Design & Portfolios](#creative-design--portfolios)
  - [Photography & Visual Media](#photography--visual-media)
  - [Streaming & Audio](#streaming--audio)
  - [Learning & Reading](#learning--reading)
- [Funding & Sponsorship](#funding--sponsorship)
- [Scientific & Academic Profiles](#scientific--academic-profiles)

---

## Badge Anatomy & Advanced Styling

### 1. URL Structures

- **Standard Two-Part Badge (Label + Message)**:

  ```text
  https://img.shields.io/badge/<LABEL>-<MESSAGE>-<COLOR>
  ```

  Example: `https://img.shields.io/badge/build-passing-brightgreen` → ![build](https://img.shields.io/badge/build-passing-brightgreen)

- **Single-Part Badge (Message Only, No Label)**:

  ```text
  https://img.shields.io/badge/<MESSAGE>-<COLOR>
  ```

  Example: `https://img.shields.io/badge/just%20the%20message-8A2BE2` → ![single](https://img.shields.io/badge/just%20the%20message-8A2BE2)

### 2. URL Parameters Reference

| Parameter | Purpose | Example |
| :--- | :--- | :--- |
| `style` | Visual appearance (`flat`, `flat-square`, `plastic`, `for-the-badge`, `social`) | `?style=for-the-badge` |
| `logo` | Icon slug from [SimpleIcons](https://simpleicons.org) or Base64 data URI | `?logo=python` |
| `logoColor` | Logo fill color (Hex, CSS name, RGB, HSL) | `?logoColor=FF9900` |
| `logoWidth` | Custom width of the logo icon in pixels | `?logoWidth=18` |
| `labelColor` | Background color for the left-side label | `?labelColor=232F3E` |
| `color` | Background color for the right-side message | `?color=FF9900` |
| `cacheSeconds` | Cache duration in seconds (useful for endpoints) | `?cacheSeconds=3600` |

### 3. Custom Logos (Base64 Data URI)

You can embed any private, proprietary, or custom SVG logo directly without waiting for SimpleIcons approval by Base64 encoding it into a Data URI:

```text
logo=data:image/svg%2bxml;base64,<BASE64_STRING>
```

*Note: Ensure the `+` in `svg+xml` is URL-encoded as `%2b`.*

### 4. Available Badge Styles

| Style | Live Preview | Query Param |
| :--- | :--- | :--- |
| **Flat** *(default)* | ![flat](https://img.shields.io/badge/style-flat-blue?style=flat) | `?style=flat` |
| **Flat Square** | ![flat-square](https://img.shields.io/badge/style-flat--square-blue?style=flat-square) | `?style=flat-square` |
| **Plastic** | ![plastic](https://img.shields.io/badge/style-plastic-blue?style=plastic) | `?style=plastic` |
| **For The Badge** | ![for-the-badge](https://img.shields.io/badge/style-for--the--badge-blue?style=for-the-badge) | `?style=for-the-badge` |
| **Social** | ![social](https://img.shields.io/badge/style-social-blue?style=social) | `?style=social` |

---

## Dynamic & Data-Driven Badges (Core API)

Shields.io core endpoints generate dynamic live badges directly from arbitrary remote data sources using data queries (JSONPath, XPath, regex):

| Parser / Protocol | Preview | Markdown |
| :--- | :--- | :--- |
| **Dynamic JSON** | ![Dynamic JSON](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fapi.github.com%2Frepos%2Fsagarnikam123%2Fsuchi-chintan&query=%24.default_branch&label=default%20branch) | `[![Dynamic JSON](https://img.shields.io/badge/dynamic/json?url=<ENCODED_URL>&query=<JSONPATH>&label=<LABEL>)](<LINK>)` |
| **Dynamic YAML** | ![Dynamic YAML](https://img.shields.io/badge/dynamic/yaml?url=https%3A%2F%2Fraw.githubusercontent.com%2Factions%2Fcheckout%2Fmain%2Faction.yml&query=%24.name&label=action) | `[![Dynamic YAML](https://img.shields.io/badge/dynamic/yaml?url=<ENCODED_URL>&query=<YAMLPATH>&label=<LABEL>)](<LINK>)` |
| **Dynamic XML** | ![Dynamic XML](https://img.shields.io/badge/dynamic/xml?url=https%3A%2F%2Fservices.odata.org%2FV2%2FNorthwind%2FNorthwind.svc%2F%24metadata&query=%2F%2Fedmx%3AEdmx%2Fedmx%3ADataServices%2Fschema%2F%40Namespace&label=schema) | `[![Dynamic XML](https://img.shields.io/badge/dynamic/xml?url=<ENCODED_URL>&query=<XPATH>&label=<LABEL>)](<LINK>)` |
| **Dynamic TOML** | ![Dynamic TOML](https://img.shields.io/badge/dynamic/toml?url=https%3A%2F%2Fraw.githubusercontent.com%2FBurntSushi%2Fripgrep%2Fmaster%2FCargo.toml&query=%24.package.name&label=crate) | `[![Dynamic TOML](https://img.shields.io/badge/dynamic/toml?url=<ENCODED_URL>&query=<TOMLPATH>&label=<LABEL>)](<LINK>)` |
| **Custom Endpoint API** | ![Endpoint](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fastral-sh%2Fruff%2Fmain%2Fassets%2Fbadge%2Fv2.json) | `[![Endpoint](https://img.shields.io/endpoint?url=<ENCODED_API_URL>)](<LINK>)` |

---

## Build & CI/CD

| CI / CD Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **GitHub Actions CI** | ![GitHub Actions](https://img.shields.io/github/actions/workflow/status/sagarnikam123/suchi-chintan/ci.yml?branch=main&label=CI&logo=githubactions&logoColor=white) | `[![CI](https://img.shields.io/github/actions/workflow/status/<USER>/<REPO>/<WORKFLOW>.yml?branch=main&label=CI&logo=githubactions&logoColor=white)](https://github.com/<USER>/<REPO>/actions)` |
| **GitLab Pipeline** | ![GitLab CI](https://img.shields.io/gitlab/pipeline-status/gitlab-org/gitlab?branch=master&logo=gitlab&logoColor=white) | `[![GitLab](https://img.shields.io/gitlab/pipeline-status/<PROJECT_ID>?branch=main&logo=gitlab&logoColor=white)](https://gitlab.com)` |
| **CircleCI** | ![CircleCI](https://img.shields.io/circleci/build/github/reduxjs/redux/master?logo=circleci&logoColor=white) | `[![CircleCI](https://img.shields.io/circleci/build/github/<USER>/<REPO>/main?logo=circleci&logoColor=white)](https://circleci.com)` |
| **Travis CI** | ![Travis CI](https://img.shields.io/travis/com/iv-org/invidious?logo=travisci&logoColor=white) | `[![Travis CI](https://img.shields.io/travis/com/<USER>/<REPO>?logo=travisci&logoColor=white)](https://travis-ci.com)` |
| **Jenkins** | ![Jenkins](https://img.shields.io/badge/build-Jenkins-D24939.svg?logo=jenkins&logoColor=white) | `[![Jenkins](https://img.shields.io/badge/build-Jenkins-D24939.svg?logo=jenkins&logoColor=white)](https://jenkins.io)` |
| **Bitbucket Pipelines** | ![Bitbucket](https://img.shields.io/badge/pipelines-Bitbucket-0052CC.svg?logo=bitbucket&logoColor=white) | `[![Bitbucket](https://img.shields.io/badge/pipelines-Bitbucket-0052CC.svg?logo=bitbucket&logoColor=white)](https://bitbucket.org)` |
| **AWS CodeBuild** | ![AWS CodeBuild](https://img.shields.io/badge/build-AWS%20CodeBuild-FF9900.svg?logo=amazon-aws&logoColor=white) | `[![AWS CodeBuild](https://img.shields.io/badge/build-AWS%20CodeBuild-FF9900.svg?logo=amazon-aws&logoColor=white)](https://aws.amazon.com/codebuild/)` |
| **Azure Pipelines** | ![Azure](https://img.shields.io/azure-devops/build/vso-dev/1234/1?logo=azuredevops&logoColor=white) | `[![Azure](https://img.shields.io/azure-devops/build/<ORG>/<PROJECT_ID>/<DEFINITION_ID>?logo=azuredevops&logoColor=white)](https://dev.azure.com)` |
| **Drone CI** | ![Drone](https://img.shields.io/badge/CI-Drone-2196F3.svg?logo=drone&logoColor=white) | `[![Drone CI](https://img.shields.io/badge/CI-Drone-2196F3.svg?logo=drone&logoColor=white)](https://www.drone.io/)` |
| **Buildkite** | ![Buildkite](https://img.shields.io/badge/build-Buildkite-14FF98.svg?logo=buildkite&logoColor=black) | `[![Buildkite](https://img.shields.io/badge/build-Buildkite-14FF98.svg?logo=buildkite&logoColor=black)](https://buildkite.com)` |
| **AppVeyor** | ![AppVeyor](https://img.shields.io/appveyor/build/gruntjs/grunt?logo=appveyor&logoColor=white) | `[![AppVeyor](https://img.shields.io/appveyor/build/<USER>/<REPO>?logo=appveyor&logoColor=white)](https://ci.appveyor.com)` |
| **TeamCity** | ![TeamCity](https://img.shields.io/badge/CI-TeamCity-000000.svg?logo=teamcity&logoColor=white) | `[![TeamCity](https://img.shields.io/badge/CI-TeamCity-000000.svg?logo=teamcity&logoColor=white)](https://www.jetbrains.com/teamcity/)` |
| **Argo CD (GitOps)** | ![Argo CD](https://img.shields.io/badge/GitOps-Argo%20CD-EF7B4D.svg?logo=argo&logoColor=white) | `[![Argo CD](https://img.shields.io/badge/GitOps-Argo%20CD-EF7B4D.svg?logo=argo&logoColor=white)](https://argoproj.github.io/cd/)` |
| **Flux CD (GitOps)** | ![Flux](https://img.shields.io/badge/GitOps-Flux-5B9EE9.svg?logo=flux&logoColor=white) | `[![Flux CD](https://img.shields.io/badge/GitOps-Flux-5B9EE9.svg?logo=flux&logoColor=white)](https://fluxcd.io/)` |

---

## Testing, Coverage & Quality

| Tool / Framework | Preview | Markdown |
| :--- | :--- | :--- |
| **Pytest** | ![pytest](https://img.shields.io/badge/tested%20with-pytest-0A9EDC.svg?logo=pytest&logoColor=white) | `[![pytest](https://img.shields.io/badge/tested%20with-pytest-0A9EDC.svg?logo=pytest&logoColor=white)](https://docs.pytest.org/)` |
| **Jest** | ![Jest](https://img.shields.io/badge/tested%20with-jest-C21325.svg?logo=jest&logoColor=white) | `[![Jest](https://img.shields.io/badge/tested%20with-jest-C21325.svg?logo=jest&logoColor=white)](https://jestjs.io/)` |
| **Vitest** | ![Vitest](https://img.shields.io/badge/tested%20with-vitest-6E9F18.svg?logo=vitest&logoColor=white) | `[![Vitest](https://img.shields.io/badge/tested%20with-vitest-6E9F18.svg?logo=vitest&logoColor=white)](https://vitest.dev/)` |
| **JUnit 5** | ![JUnit 5](https://img.shields.io/badge/tested%20with-JUnit%205-25A162.svg?logo=junit5&logoColor=white) | `[![JUnit 5](https://img.shields.io/badge/tested%20with-JUnit%205-25A162.svg?logo=junit5&logoColor=white)](https://junit.org/junit5/)` |
| **Mocha** | ![Mocha](https://img.shields.io/badge/tested%20with-mocha-8D6748.svg?logo=mocha&logoColor=white) | `[![Mocha](https://img.shields.io/badge/tested%20with-mocha-8D6748.svg?logo=mocha&logoColor=white)](https://mochajs.org/)` |
| **Playwright** | ![Playwright](https://img.shields.io/badge/tested%20with-playwright-2EAD33.svg?logo=playwright&logoColor=white) | `[![Playwright](https://img.shields.io/badge/tested%20with-playwright-2EAD33.svg?logo=playwright&logoColor=white)](https://playwright.dev/)` |
| **Cypress** | ![Cypress](https://img.shields.io/badge/tested%20with-cypress-69D3A7.svg?logo=cypress&logoColor=white) | `[![Cypress](https://img.shields.io/badge/tested%20with-cypress-69D3A7.svg?logo=cypress&logoColor=white)](https://www.cypress.io/)` |
| **Test Suite Results** | ![Tests](https://img.shields.io/badge/tests-142%20passed%2C%200%20failed-brightgreen) | `[![Tests](https://img.shields.io/badge/tests-142%20passed%2C%200%20failed-brightgreen)](#)` |
| **k6 (Load Testing)** | ![k6](https://img.shields.io/badge/load%20testing-k6-7D64FF.svg?logo=k6&logoColor=white) | `[![k6](https://img.shields.io/badge/load%20testing-k6-7D64FF.svg?logo=k6&logoColor=white)](https://k6.io/)` |
| **Codecov** | ![Codecov](https://img.shields.io/codecov/c/github/psf/black?logo=codecov&logoColor=white) | `[![Codecov](https://img.shields.io/codecov/c/github/<USER>/<REPO>?logo=codecov&logoColor=white)](https://codecov.io/gh/<USER>/<REPO>)` |
| **Coveralls** | ![Coveralls](https://img.shields.io/coveralls/github/jekyll/jekyll?logo=coveralls&logoColor=white) | `[![Coveralls](https://img.shields.io/coveralls/github/<USER>/<REPO>?logo=coveralls&logoColor=white)](https://coveralls.io/github/<USER>/<REPO>)` |
| **SonarCloud Quality Gate** | ![SonarQube](https://img.shields.io/sonar/quality_gate/org.sonarqube%3Asonarqube?server=https%3A%2F%2Fsonarcloud.io&logo=sonarcloud&logoColor=white) | `[![Quality Gate](https://img.shields.io/sonar/quality_gate/<PROJECT_KEY>?server=https%3A%2F%2Fsonarcloud.io&logo=sonarcloud&logoColor=white)](https://sonarcloud.io)` |
| **Codacy Grade** | ![Codacy](https://img.shields.io/codacy/grade/e27821fb628943718f58219c7323e748?logo=codacy&logoColor=white) | `[![Codacy](https://img.shields.io/codacy/grade/<PROJECT_ID>?logo=codacy&logoColor=white)](https://app.codacy.com)` |
| **Code Climate** | ![Code Climate](https://img.shields.io/codeclimate/maintainability/expressjs/express?logo=codeclimate&logoColor=white) | `[![Maintainability](https://img.shields.io/codeclimate/maintainability/<USER>/<REPO>?logo=codeclimate&logoColor=white)](https://codeclimate.com)` |
| **Pre-commit** | ![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white) | `[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)` |
| **Ruff (Python)** | ![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json) | `[![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)` |
| **Black (Python)** | ![Code style: black](https://img.shields.io/badge/code%20style-black-000000.svg) | `[![Code style: black](https://img.shields.io/badge/code%20style-black-000000.svg)](https://github.com/psf/black)` |
| **ESLint** | ![ESLint](https://img.shields.io/badge/linter-ESLint-4B32C3.svg?logo=eslint&logoColor=white) | `[![ESLint](https://img.shields.io/badge/linter-ESLint-4B32C3.svg?logo=eslint&logoColor=white)](https://eslint.org/)` |
| **Prettier** | ![Prettier](https://img.shields.io/badge/code_style-prettier-ff69b4.svg?logo=prettier&logoColor=white) | `[![Prettier](https://img.shields.io/badge/code_style-prettier-ff69b4.svg?logo=prettier&logoColor=white)](https://prettier.io)` |
| **Biome** | ![Biome](https://img.shields.io/badge/formatter-Biome-60a5fa.svg?logo=biome&logoColor=white) | `[![Biome](https://img.shields.io/badge/formatter-Biome-60a5fa.svg?logo=biome&logoColor=white)](https://biomejs.dev/)` |
| **golangci-lint** | ![golangci-lint](https://img.shields.io/badge/linter-golangci--lint-blue.svg?logo=go&logoColor=white) | `[![golangci-lint](https://img.shields.io/badge/linter-golangci--lint-blue.svg?logo=go&logoColor=white)](https://golangci-lint.run/)` |

---

## Security & Vulnerabilities

| Security Tool / Policy | Preview | Markdown |
| :--- | :--- | :--- |
| **Snyk Vulnerabilities** | ![Snyk](https://img.shields.io/snyk/vulnerabilities/github/lodash/lodash?logo=snyk&logoColor=white) | `[![Snyk](https://img.shields.io/snyk/vulnerabilities/github/<USER>/<REPO>?logo=snyk&logoColor=white)](https://snyk.io)` |
| **OpenSSF Scorecard** | ![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/ossf/scorecard/badge) | `[![OpenSSF Scorecard](https://api.securityscorecards.dev/projects/github.com/<USER>/<REPO>/badge)](https://scorecard.dev)` |
| **OpenSSF Best Practices** | ![CII Best Practices](https://bestpractices.coreinfrastructure.org/projects/1/badge) | `[![CII Best Practices](https://bestpractices.coreinfrastructure.org/projects/<ID>/badge)](https://bestpractices.coreinfrastructure.org/)` |
| **GitHub CodeQL** | ![CodeQL](https://img.shields.io/badge/security-CodeQL-blue.svg?logo=github&logoColor=white) | `[![CodeQL](https://github.com/<USER>/<REPO>/actions/workflows/codeql.yml/badge.svg)](https://github.com/<USER>/<REPO>/actions/workflows/codeql.yml)` |
| **Trivy (Aqua Security)** | ![Trivy](https://img.shields.io/badge/vulnerability-Trivy-00A4E4.svg?logo=aquasecurity&logoColor=white) | `[![Trivy](https://img.shields.io/badge/vulnerability-Trivy-00A4E4.svg?logo=aquasecurity&logoColor=white)](https://trivy.dev/)` |
| **Semgrep (SAST)** | ![Semgrep](https://img.shields.io/badge/security-Semgrep-1B8543.svg?logo=semgrep&logoColor=white) | `[![Semgrep](https://img.shields.io/badge/security-Semgrep-1B8543.svg?logo=semgrep&logoColor=white)](https://semgrep.dev/)` |
| **Bandit (Python SAST)** | ![security: bandit](https://img.shields.io/badge/security-bandit-yellow.svg) | `[![security: bandit](https://img.shields.io/badge/security-bandit-yellow.svg)](https://github.com/PyCQA/bandit)` |
| **Gitleaks (Secrets)** | ![Gitleaks](https://img.shields.io/badge/protected%20by-Gitleaks-FF6B6B.svg) | `[![Gitleaks](https://img.shields.io/badge/protected%20by-Gitleaks-FF6B6B.svg)](https://gitleaks.io/)` |
| **TruffleHog (Secrets)** | ![TruffleHog](https://img.shields.io/badge/secrets-TruffleHog-F1502F.svg) | `[![TruffleHog](https://img.shields.io/badge/secrets-TruffleHog-F1502F.svg)](https://trufflesecurity.com/)` |
| **Checkov (IaC Security)** | ![Checkov](https://img.shields.io/badge/IaC%20Security-Checkov-2496ED.svg) | `[![Checkov](https://img.shields.io/badge/IaC%20Security-Checkov-2496ED.svg)](https://www.checkov.io/)` |
| **SonarCloud Security** | ![SonarCloud Security](https://img.shields.io/sonar/security_rating/org.sonarqube%3Asonarqube?server=https%3A%2F%2Fsonarcloud.io&logo=sonarcloud&logoColor=white) | `[![SonarCloud Security](https://img.shields.io/sonar/security_rating/<PROJECT_KEY>?server=https%3A%2F%2Fsonarcloud.io&logo=sonarcloud&logoColor=white)](https://sonarcloud.io)` |
| **Socket (Supply Chain)** | ![Socket Security](https://img.shields.io/badge/Supply%20Chain-Socket-5420E4.svg) | `[![Socket Security](https://img.shields.io/badge/Supply%20Chain-Socket-5420E4.svg)](https://socket.dev/)` |
| **OWASP Dependency-Check** | ![OWASP](https://img.shields.io/badge/security-OWASP%20Dep--Check-005B94.svg?logo=owasp&logoColor=white) | `[![OWASP](https://img.shields.io/badge/security-OWASP%20Dep--Check-005B94.svg?logo=owasp&logoColor=white)](https://owasp.org/www-project-dependency-check/)` |
| **Dependabot** | ![Dependabot](https://img.shields.io/badge/dependabot-enabled-blue.svg?logo=dependabot&logoColor=white) | `[![Dependabot](https://img.shields.io/badge/dependabot-enabled-blue.svg?logo=dependabot&logoColor=white)](https://github.com/dependabot)` |
| **Security Policy** | ![Security](https://img.shields.io/badge/security-policy-red.svg?logo=securityscorecard&logoColor=white) | `[![Security](https://img.shields.io/badge/security-policy-red.svg)](SECURITY.md)` |

---

## Dependencies & Supply Chain

| Tool / Registry | Preview | Markdown |
| :--- | :--- | :--- |
| **Libraries.io Dependencies** | ![Libraries.io](https://img.shields.io/librariesio/github/sagarnikam123/suchi-chintan) | `[![Libraries.io](https://img.shields.io/librariesio/github/<USER>/<REPO>)](https://libraries.io)` |
| **Libraries.io SourceRank** | ![SourceRank](https://img.shields.io/librariesio/sourcerank/github/sagarnikam123/suchi-chintan) | `[![SourceRank](https://img.shields.io/librariesio/sourcerank/github/<USER>/<REPO>)](https://libraries.io)` |
| **Renovate Bot** | ![Renovate](https://img.shields.io/badge/renovate-enabled-brightgreen.svg?logo=renovatebot&logoColor=white) | `[![Renovate](https://img.shields.io/badge/renovate-enabled-brightgreen.svg?logo=renovatebot&logoColor=white)](https://renovatebot.com)` |
| **Depfu** | ![Depfu](https://img.shields.io/depfu/dependencies/github/expressjs/express) | `[![Depfu](https://img.shields.io/depfu/dependencies/github/<USER>/<REPO>)](https://depfu.com)` |
| **Dependabot Alerts** | ![Dependabot](https://img.shields.io/badge/dependabot-active-blue.svg?logo=dependabot&logoColor=white) | `[![Dependabot](https://img.shields.io/badge/dependabot-active-blue.svg?logo=dependabot&logoColor=white)](https://github.com/<USER>/<REPO>/network/updates)` |

---

## Size & Bundle Footprint

Track bundle dimensions, minification gains, container weights, and compiled artifact footprints:

| Measurement | Preview | Markdown |
| :--- | :--- | :--- |
| **Bundlephobia (Minified)** | ![Bundlephobia Min](https://img.shields.io/bundlephobia/min/axios) | `[![Bundlephobia min](https://img.shields.io/bundlephobia/min/<PACKAGE>)](https://bundlephobia.com/package/<PACKAGE>)` |
| **Bundlephobia (Min + Gzipped)** | ![Bundlephobia Gzip](https://img.shields.io/bundlephobia/minzip/axios) | `[![Bundlephobia minzip](https://img.shields.io/bundlephobia/minzip/<PACKAGE>)](https://bundlephobia.com/package/<PACKAGE>)` |
| **Docker Compressed Image Size** | ![Docker Size](https://img.shields.io/docker/image-size/ubuntu/latest?logo=docker&logoColor=white) | `[![Docker Size](https://img.shields.io/docker/image-size/<USER>/<IMAGE>/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/<USER>/<IMAGE>)` |
| **GitHub Repository Size** | ![Repo Size](https://img.shields.io/github/repo-size/sagarnikam123/suchi-chintan) | `[![Repo Size](https://img.shields.io/github/repo-size/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **GitHub Raw Code Size** | ![Code Size](https://img.shields.io/github/languages/code-size/sagarnikam123/suchi-chintan) | `[![Code Size](https://img.shields.io/github/languages/code-size/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **Microbundle / Zero-Dep** | ![Microbundle](https://img.shields.io/badge/size-%3C%202kB-brightgreen.svg) | `[![Size](https://img.shields.io/badge/size-%3C%202kB-brightgreen.svg)](#)` |

---

## Languages & Runtimes

| Language / Runtime | Preview | Markdown |
| :--- | :--- | :--- |
| **Python** | ![Python](https://img.shields.io/badge/python-3.9+-3776AB.svg?logo=python&logoColor=white) | `[![Python](https://img.shields.io/badge/python-3.9+-3776AB.svg?logo=python&logoColor=white)](https://www.python.org/)` |
| **Go** | ![Go](https://img.shields.io/badge/go-%3E%3D1.21-00ADD8.svg?logo=go&logoColor=white) | `[![Go](https://img.shields.io/badge/go-%3E%3D1.21-00ADD8.svg?logo=go&logoColor=white)](https://go.dev/)` |
| **Rust** | ![Rust](https://img.shields.io/badge/rust-stable-DEA584.svg?logo=rust&logoColor=white) | `[![Rust](https://img.shields.io/badge/rust-stable-DEA584.svg?logo=rust&logoColor=white)](https://www.rust-lang.org/)` |
| **C** | ![C](https://img.shields.io/badge/c-%23A8B9CC.svg?logo=c&logoColor=white) | `[![C](https://img.shields.io/badge/c-%23A8B9CC.svg?logo=c&logoColor=white)](https://en.wikipedia.org/wiki/C_(programming_language))` |
| **C++** | ![C++](https://img.shields.io/badge/c++-%2300599C.svg?logo=c%2B%2B&logoColor=white) | `[![C++](https://img.shields.io/badge/c++-%2300599C.svg?logo=c%2B%2B&logoColor=white)](https://isocpp.org/)` |
| **C#** | ![C#](https://img.shields.io/badge/c%23-%23239120.svg?logo=csharp&logoColor=white) | `[![C#](https://img.shields.io/badge/c%23-%23239120.svg?logo=csharp&logoColor=white)](https://learn.microsoft.com/dotnet/csharp/)` |
| **Java** | ![Java](https://img.shields.io/badge/java-17%20%7C%2021-ED8B00.svg?logo=openjdk&logoColor=white) | `[![Java](https://img.shields.io/badge/java-17%20%7C%2021-ED8B00.svg?logo=openjdk&logoColor=white)](https://openjdk.org/)` |
| **Kotlin** | ![Kotlin](https://img.shields.io/badge/kotlin-%237F52FF.svg?logo=kotlin&logoColor=white) | `[![Kotlin](https://img.shields.io/badge/kotlin-%237F52FF.svg?logo=kotlin&logoColor=white)](https://kotlinlang.org/)` |
| **Scala** | ![Scala](https://img.shields.io/badge/scala-%23DC322F.svg?logo=scala&logoColor=white) | `[![Scala](https://img.shields.io/badge/scala-%23DC322F.svg?logo=scala&logoColor=white)](https://www.scala-lang.org/)` |
| **Swift** | ![Swift](https://img.shields.io/badge/swift-5.9+-F05138.svg?logo=swift&logoColor=white) | `[![Swift](https://img.shields.io/badge/swift-5.9+-F05138.svg?logo=swift&logoColor=white)](https://www.swift.org/)` |
| **TypeScript** | ![TypeScript](https://img.shields.io/badge/typescript-5.0+-3178C6.svg?logo=typescript&logoColor=white) | `[![TypeScript](https://img.shields.io/badge/typescript-5.0+-3178C6.svg?logo=typescript&logoColor=white)](https://www.typescriptlang.org/)` |
| **JavaScript** | ![JavaScript](https://img.shields.io/badge/javascript-ES2022-F7DF1E.svg?logo=javascript&logoColor=black) | `[![JavaScript](https://img.shields.io/badge/javascript-ES2022-F7DF1E.svg?logo=javascript&logoColor=black)](https://developer.mozilla.org/)` |
| **Node.js** | ![NodeJS](https://img.shields.io/badge/node.js-20.x%20%7C%2022.x-5FA04E.svg?logo=nodedotjs&logoColor=white) | `[![Node.js](https://img.shields.io/badge/node.js-20.x%20%7C%2022.x-5FA04E.svg?logo=nodedotjs&logoColor=white)](https://nodejs.org/)` |
| **Deno** | ![Deno](https://img.shields.io/badge/deno-1.40+-black.svg?logo=deno&logoColor=white) | `[![Deno](https://img.shields.io/badge/deno-1.40+-black.svg?logo=deno&logoColor=white)](https://deno.com/)` |
| **Bun** | ![Bun](https://img.shields.io/badge/bun-1.0+-000000.svg?logo=bun&logoColor=white) | `[![Bun](https://img.shields.io/badge/bun-1.0+-000000.svg?logo=bun&logoColor=white)](https://bun.sh/)` |
| **.NET** | ![.NET](https://img.shields.io/badge/.NET-8.0-512BD4.svg?logo=dotnet&logoColor=white) | `[![.NET](https://img.shields.io/badge/.NET-8.0-512BD4.svg?logo=dotnet&logoColor=white)](https://dotnet.microsoft.com/)` |
| **Ruby** | ![Ruby](https://img.shields.io/badge/ruby-3.x-CC342D.svg?logo=ruby&logoColor=white) | `[![Ruby](https://img.shields.io/badge/ruby-3.x-CC342D.svg?logo=ruby&logoColor=white)](https://www.ruby-lang.org/)` |
| **PHP** | ![PHP](https://img.shields.io/badge/php-8.x-777BB4.svg?logo=php&logoColor=white) | `[![PHP](https://img.shields.io/badge/php-8.x-777BB4.svg?logo=php&logoColor=white)](https://www.php.net/)` |
| **Bash** | ![Bash](https://img.shields.io/badge/bash-script-4EAA25.svg?logo=gnu-bash&logoColor=white) | `[![Bash](https://img.shields.io/badge/bash-script-4EAA25.svg?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)` |
| **PowerShell** | ![PowerShell](https://img.shields.io/badge/PowerShell-7+-5391FE.svg?logo=powershell&logoColor=white) | `[![PowerShell](https://img.shields.io/badge/PowerShell-7+-5391FE.svg?logo=powershell&logoColor=white)](https://microsoft.com/powershell)` |
| **Lua** | ![Lua](https://img.shields.io/badge/lua-5.4-2C2D72.svg?logo=lua&logoColor=white) | `[![Lua](https://img.shields.io/badge/lua-5.4-2C2D72.svg?logo=lua&logoColor=white)](https://www.lua.org/)` |
| **R** | ![R](https://img.shields.io/badge/r-%23276DC3.svg?logo=r&logoColor=white) | `[![R](https://img.shields.io/badge/r-%23276DC3.svg?logo=r&logoColor=white)](https://www.r-project.org/)` |
| **Julia** | ![Julia](https://img.shields.io/badge/julia-1.10+-9558B2.svg?logo=julia&logoColor=white) | `[![Julia](https://img.shields.io/badge/julia-1.10+-9558B2.svg?logo=julia&logoColor=white)](https://julialang.org/)` |
| **Dart** | ![Dart](https://img.shields.io/badge/dart-3.x-0175C2.svg?logo=dart&logoColor=white) | `[![Dart](https://img.shields.io/badge/dart-3.x-0175C2.svg?logo=dart&logoColor=white)](https://dart.dev/)` |
| **Elixir** | ![Elixir](https://img.shields.io/badge/elixir-1.16+-4B275F.svg?logo=elixir&logoColor=white) | `[![Elixir](https://img.shields.io/badge/elixir-1.16+-4B275F.svg?logo=elixir&logoColor=white)](https://elixir-lang.org/)` |
| **Zig** | ![Zig](https://img.shields.io/badge/zig-0.12+-F7A41D.svg?logo=zig&logoColor=white) | `[![Zig](https://img.shields.io/badge/zig-0.12+-F7A41D.svg?logo=zig&logoColor=white)](https://ziglang.org/)` |

---

## Platform & Environment Support

Declare engine requirements, target operating systems, minimum compiler versions, and browser matrices:

| Platform / Environment | Preview | Markdown |
| :--- | :--- | :--- |
| **Node.js Engine Support** | ![Node Version](https://img.shields.io/node/v/express?logo=nodedotjs&logoColor=white) | `[![Node Version](https://img.shields.io/node/v/<PACKAGE>?logo=nodedotjs&logoColor=white)](https://nodejs.org)` |
| **Python Supported Versions** | ![Python Versions](https://img.shields.io/pypi/pyversions/requests?logo=python&logoColor=white) | `[![Python Versions](https://img.shields.io/pypi/pyversions/<PACKAGE>?logo=python&logoColor=white)](https://pypi.org/project/<PACKAGE>/)` |
| **Rust MSRV (Compiler)** | ![Rust MSRV](https://img.shields.io/crates/msrv/tokio?logo=rust&logoColor=white) | `[![Rust MSRV](https://img.shields.io/crates/msrv/<CRATE>?logo=rust&logoColor=white)](https://crates.io/crates/<CRATE>)` |
| **Java JDK Support** | ![JDK](https://img.shields.io/badge/JDK-17%20%7C%2021-ED8B00.svg?logo=openjdk&logoColor=white) | `[![JDK](https://img.shields.io/badge/JDK-17%20%7C%2021-ED8B00.svg?logo=openjdk&logoColor=white)](https://openjdk.org/)` |
| **Cross-Platform OS Support** | ![OS](https://img.shields.io/badge/OS-Linux%20%7C%20macOS%20%7C%20Windows-0078D4.svg) | `[![OS](https://img.shields.io/badge/OS-Linux%20%7C%20macOS%20%7C%20Windows-0078D4.svg)](#)` |
| **Cross-Browser Compatibility** | ![Browsers](https://img.shields.io/badge/browsers-Chrome%20%7C%20Firefox%20%7C%20Safari%20%7C%20Edge-4285F4.svg) | `[![Browsers](https://img.shields.io/badge/browsers-Chrome%20%7C%20Firefox%20%7C%20Safari%20%7C%20Edge-4285F4.svg)](#)` |
| **Electron Version** | ![Electron](https://img.shields.io/badge/Electron-%3E%3D28.0.0-47848F.svg?logo=electron&logoColor=white) | `[![Electron](https://img.shields.io/badge/Electron-%3E%3D28.0.0-47848F.svg?logo=electron&logoColor=white)](https://www.electronjs.org/)` |
| **WordPress Tested Up To** | ![WordPress Tested](https://img.shields.io/wordpress/plugin/tested/akismet?logo=wordpress&logoColor=white) | `[![WordPress Tested](https://img.shields.io/wordpress/plugin/tested/<PLUGIN>?logo=wordpress&logoColor=white)](https://wordpress.org/plugins/<PLUGIN>/)` |

---

## Cloud, Containers & Infrastructure

| Technology | Preview | Markdown |
| :--- | :--- | :--- |
| **AWS (Official Brand Colors)** | ![AWS](https://img.shields.io/badge/platform-AWS-FF9900.svg?logo=data:image/svg%2bxml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjQgMjQiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik02Ljc2IDEwLjA0YzAgMC4zMC4wMzAuNTQwLjA5MC43MTAuMDYwLjE4MC4xNDAuMzcwLjI2MC41ODAuMDQwLjA2MC4wNjAuMTMwLjA2MC4xOCAwIDAuMDgtMC4wNTAuMTYtMC4xNTAuMjRsLTAuNTAuMzRhMC4zODAuMzggMCAwIDEtMC4yMTAuMDdjLTAuMDggMC0wLjE2LTAuMDQtMC4yNC0wLjExYTIuNDcgMi40NyAwIDAgMS0wLjI5LTAuMzggNi4xOCA2LjE4IDAgMCAxLTAuMjUtMC40N2MtMC42MjAuNzMtMS40MSAxLjEtMi4zNSAxLjEtMC42NyAwLTEuMjEtMC4xOS0xLjYtMC41Ny0wLjM5LTAuMzgtMC41OS0wLjg5LTAuNTktMS41MyAwLTAuNjgwLjI0LTEuMjMwLjczLTEuNjQwLjQ5LTAuNDEgMS4xMy0wLjYyIDEuOTYtMC42MjAuMjcgMCAwLjU1MC4wMjAuODUwLjA2MC4zMC4wNDAuNjAuMTAuOTIwLjE4di0wLjU4YzAtMC42MS0wLjEzLTEuMDMtMC4zOC0xLjI4LTAuMjYtMC4yNS0wLjY5LTAuMzctMS4zLTAuMzctMC4yOCAwLTAuNTcwLjAzLTAuODYwLjEtMC4yOTAuMDctMC41ODAuMTYtMC44NjAuMjdhMi4yOSAyLjI5IDAgMCAxLTAuMjgwLjEwLjQ5MC40OSAwIDAgMS0wLjEzMC4wMmMtMC4xMSAwLTAuMTctMC4wOC0wLjE3LTAuMjV2LTAuMzljMC0wLjEzMC4wMi0wLjIyMC4wNi0wLjI4YTAuNjAuNiAwIDAgMSAwLjIyLTAuMTdjMC4yOC0wLjE0MC42MS0wLjI2IDEtMC4zNmE0Ljg0IDQuODQgMCAwIDEgMS4yNS0wLjE1YzAuOTUgMCAxLjY0MC4yMiAyLjA5MC42NTAuNDQwLjQzMC42NiAxLjA4MC42NiAxLjk2djIuNTl6bS0zLjI0IDEuMjFjMC4yNiAwIDAuNTMtMC4wNTAuODItMC4xNDAuMjktMC4xMC41NC0wLjI3MC43Ni0wLjUxMC4xMy0wLjE1MC4yMi0wLjMyMC4yNy0wLjUxMC4wNS0wLjE5MC4wOC0wLjQyMC4wOC0wLjY5di0wLjM0YTYuNjYgNi42NiAwIDAgMC0wLjczLTAuMTQgNi4wMiA2LjAyIDAgMCAwLTAuNzUtMC4wNWMtMC41NCAwLTAuOTMwLjEtMS4xOTAuMzItMC4yNjAuMjEtMC4zOTAuNTItMC4zOTAuOTIgMCAwLjM4MC4xMC42NjAuMjkwLjg1MC4xOTAuMjAuNDcwLjMwLjg0MC4zem02LjQxMC44NmMtMC4xNCAwLTAuMjQtMC4wMi0wLjMtMC4wOC0wLjA2LTAuMDUtMC4xMi0wLjE2LTAuMTctMC4zMUw3LjU5IDUuNTVhMS40IDEuNCAwIDAgMS0wLjA3LTAuMzJjMC0wLjEzMC4wNi0wLjIwLjE5LTAuMmgwLjc4YzAuMTUgMCAwLjI2MC4wMzAuMzEwLjA4MC4wNzAuMDUwLjExMC4xNjAuMTYwLjMxbDEuMzQgNS4yOCAxLjI1LTUuMjhjMC4wNC0wLjE2MC4wOS0wLjI2MC4xNS0wLjMxYTAuNTUwLjU1IDAgMCAxIDAuMzItMC4wOGgwLjY0YzAuMTUgMCAwLjI2MC4wMzAuMzIwLjA4MC4wNjAuMDUwLjEyMC4xNjAuMTUwLjMxbDEuMjYgNS4zNSAxLjM4LTUuMzVjMC4wNS0wLjE2MC4xLTAuMjYwLjE2LTAuMzFhMC41MjAuNTIgMCAwIDEgMC4zMS0wLjA4aDAuNzRjMC4xMyAwIDAuMjAuMDcwLjIwLjIgMCAwLjA0LTAuMDEwLjA4LTAuMDIwLjEzYTEuMTQgMS4xNCAwIDAgMS0wLjA2MC4ybC0xLjkyIDYuMTdjLTAuMDUwLjE2LTAuMTAuMjYtMC4xNzAuMzFhMC41MTAuNTEgMCAwIDEtMC4zMC4wOGgtMC42OWMtMC4xNSAwLTAuMjYtMC4wMi0wLjMyLTAuMDgtMC4wNi0wLjA2LTAuMTItMC4xNi0wLjE1LTAuMzJsLTEuMjQtNS4xNS0xLjIzIDUuMTRjLTAuMDQwLjE2LTAuMDkwLjI2LTAuMTUwLjMyLTAuMDcwLjA2LTAuMTgwLjA4LTAuMzIwLjA4em0xMC4yNjAuMjFjLTAuNDEgMC0wLjgzLTAuMDUtMS4yMy0wLjE0LTAuNC0wLjEtMC43MS0wLjItMC45Mi0wLjMyLTAuMTMtMC4wNy0wLjIxLTAuMTUtMC4yNS0wLjIyYTAuNTYwLjU2IDAgMCAxLTAuMDUtMC4yMnYtMC40MWMwLTAuMTcwLjA2LTAuMjUwLjE4LTAuMjUwLjA1IDAgMC4xMC4wMTAuMTQwLjAyMC4wNTAuMDIwLjEyMC4wNTAuMjAuMDgwLjI3MC4xMjAuNTcwLjIxMC44ODAuMjgwLjMyMC4wNjAuNjMwLjEwLjk1MC4xMC41IDAgMC44OS0wLjA5IDEuMTctMC4yNmEwLjg2MC44NiAwIDAgMCAwLjQxLTAuNzYwLjc4MC43OCAwIDAgMC0wLjIxLTAuNTZjLTAuMTQtMC4xNS0wLjQyLTAuMjktMC44MS0wLjQxbC0xLjE2LTAuMzZjLTAuNTgtMC4xOC0xLjAxLTAuNDUtMS4yOC0wLjgxYTEuOSAxLjkgMCAwIDEtMC40LTEuMTZjMC0wLjM0MC4wNy0wLjYzMC4yMi0wLjg5MC4xNC0wLjI2MC4zNC0wLjQ4MC41Ny0wLjY1MC4yNC0wLjE4MC41MS0wLjMyMC44My0wLjQxMC4zMi0wLjEwLjY2LTAuMTQgMS4wMS0wLjE0MC4xNyAwIDAuMzYwLjAxMC41NDAuMDMwLjE4MC4wMjAuMzUwLjA2MC41MjAuMDkwLjE2MC4wNDAuMzEwLjA4MC40NjAuMTMwLjE0MC4wNTAuMjYwLjEwLjM0MC4xNGEwLjY5MC42OSAwIDAgMSAwLjI0MC4yMC40MzAuNDMgMCAwIDEgMC4wNzAuMjZ2MC4zOGMwIDAuMTctMC4wNjAuMjYtMC4xODAuMjZhMC44MzAuODMgMCAwIDEtMC4zLTAuMSAzLjY1IDMuNjUgMCAwIDAtMS41My0wLjMxYy0wLjQ2IDAtMC44MTAuMDctMS4wNjAuMjItMC4yNTAuMTUtMC4zODAuMzgtMC4zODAuNzEgMCAwLjIyMC4wODAuNDIwLjI0MC41NzAuMTYwLjE1MC40NTAuMzAuODgwLjQ0bDEuMTMwLjM2YzAuNTcwLjE4MC45OTAuNDQgMS4yNDAuNzcwLjI1MC4zMzAuMzcwLjcwLjM3IDEuMTIgMCAwLjM0LTAuMDcwLjY2LTAuMjEwLjkzLTAuMTQwLjI3LTAuMzQwLjUxLTAuNTgwLjctMC4yNTAuMi0wLjU0MC4zNC0wLjg5MC40NS0wLjM2MC4xMS0wLjczMC4xNy0xLjE0MC4xN3pNMjEuNyAxNi4yMWMtMi42MyAxLjk0LTYuNDQgMi45Ny05LjcyIDIuOTctNC42IDAtOC43NC0xLjctMTEuODctNC41My0wLjI1LTAuMjItMC4wMi0wLjUzMC4yNy0wLjM1IDMuMzggMS45NiA3LjU2IDMuMTUgMTEuODggMy4xNSAyLjkxIDAgNi4xMS0wLjYxIDkuMDYtMS44NTAuNDQtMC4yMC44MTAuMjkwLjM4MC42MXpNMjIuNzkgMTQuOTZjLTAuMzQtMC40My0yLjIyLTAuMjEtMy4wNy0wLjEtMC4yNjAuMDMtMC4yOS0wLjE5LTAuMDYtMC4zNiAxLjUtMS4wNSAzLjk3LTAuNzUgNC4yNS0wLjQwLjI5MC4zNi0wLjA4IDIuODMtMS40OSA0LjAxLTAuMjEwLjE4LTAuNDIwLjA5LTAuMzMtMC4xNTAuMzItMC43OSAxLjAzLTIuNTcwLjY5LTIuOTl6Ii8+PC9zdmc+) | `[![AWS](https://img.shields.io/badge/platform-AWS-FF9900.svg?logo=data:image/svg%2bxml;base64,PHN2ZyB2aWV3Qm94PSIwIDAgMjQgMjQiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHBhdGggZmlsbD0id2hpdGUiIGQ9Ik02Ljc2IDEwLjA0YzAgMC4zMC4wMzAuNTQwLjA5MC43MTAuMDYwLjE4MC4xNDAuMzcwLjI2MC41ODAuMDQwLjA2MC4wNjAuMTMwLjA2MC4xOCAwIDAuMDgtMC4wNTAuMTYtMC4xNTAuMjRsLTAuNTAuMzRhMC4zODAuMzggMCAwIDEtMC4yMTAuMDdjLTAuMDggMC0wLjE2LTAuMDQtMC4yNC0wLjExYTIuNDcgMi40NyAwIDAgMS0wLjI5LTAuMzggNi4xOCA2LjE4IDAgMCAxLTAuMjUtMC40N2MtMC42MjAuNzMtMS40MSAxLjEtMi4zNSAxLjEtMC42NyAwLTEuMjEtMC4xOS0xLjYtMC41Ny0wLjM5LTAuMzgtMC41OS0wLjg5LTAuNTktMS41MyAwLTAuNjgwLjI0LTEuMjMwLjczLTEuNjQwLjQ5LTAuNDEgMS4xMy0wLjYyIDEuOTYtMC42MjAuMjcgMCAwLjU1MC4wMjAuODUwLjA2MC4zMC4wNDAuNjAuMTAuOTIwLjE4di0wLjU4YzAtMC42MS0wLjEzLTEuMDMtMC4zOC0xLjI4LTAuMjYtMC4yNS0wLjY5LTAuMzctMS4zLTAuMzctMC4yOCAwLTAuNTcwLjAzLTAuODYwLjEtMC4yOTAuMDctMC41ODAuMTYtMC44NjAuMjdhMi4yOSAyLjI5IDAgMCAxLTAuMjgwLjEwLjQ5MC40OSAwIDAgMS0wLjEzMC4wMmMtMC4xMSAwLTAuMTctMC4wOC0wLjE3LTAuMjV2LTAuMzljMC0wLjEzMC4wMi0wLjIyMC4wNi0wLjI4YTAuNjAuNiAwIDAgMSAwLjIyLTAuMTdjMC4yOC0wLjE0MC42MS0wLjI2IDEtMC4zNmE0Ljg0IDQuODQgMCAwIDEgMS4yNS0wLjE1YzAuOTUgMCAxLjY0MC4yMiAyLjA5MC42NTAuNDQwLjQzMC42NiAxLjA4MC42NiAxLjk2djIuNTl6bS0zLjI0IDEuMjFjMC4yNiAwIDAuNTMtMC4wNTAuODItMC4xNDAuMjktMC4xMC41NC0wLjI3MC43Ni0wLjUxMC4xMy0wLjE1MC4yMi0wLjMyMC4yNy0wLjUxMC4wNS0wLjE5MC4wOC0wLjQyMC4wOC0wLjY5di0wLjM0YTYuNjYgNi42NiAwIDAgMC0wLjczLTAuMTQgNi4wMiA2LjAyIDAgMCAwLTAuNzUtMC4wNWMtMC41NCAwLTAuOTMwLjEtMS4xOTAuMzItMC4yNjAuMjEtMC4zOTAuNTItMC4zOTAuOTIgMCAwLjM4MC4xMC42NjAuMjkwLjg1MC4xOTAuMjAuNDcwLjMwLjg0MC4zem02LjQxMC44NmMtMC4xNCAwLTAuMjQtMC4wMi0wLjMtMC4wOC0wLjA2LTAuMDUtMC4xMi0wLjE2LTAuMTctMC4zMUw3LjU5IDUuNTVhMS40IDEuNCAwIDAgMS0wLjA3LTAuMzJjMC0wLjEzMC4wNi0wLjIwLjE5LTAuMmgwLjc4YzAuMTUgMCAwLjI2MC4wMzAuMzEwLjA4MC4wNzAuMDUwLjExMC4xNjAuMTYwLjMxbDEuMzQgNS4yOCAxLjI1LTUuMjhjMC4wNC0wLjE2MC4wOS0wLjI2MC4xNS0wLjMxYTAuNTUwLjU1IDAgMCAxIDAuMzItMC4wOGgwLjY0YzAuMTUgMCAwLjI2MC4wMzAuMzIwLjA4MC4wNjAuMDUwLjEyMC4xNjAuMTUwLjMxbDEuMjYgNS4zNSAxLjM4LTUuMzVjMC4wNS0wLjE2MC4xLTAuMjYwLjE2LTAuMzFhMC41MjAuNTIgMCAwIDEgMC4zMS0wLjA4aDAuNzRjMC4xMyAwIDAuMjAuMDcwLjIwLjIgMCAwLjA0LTAuMDEwLjA4LTAuMDIwLjEzYTEuMTQgMS4xNCAwIDAgMS0wLjA2MC4ybC0xLjkyIDYuMTdjLTAuMDUwLjE2LTAuMTAuMjYtMC4xNzAuMzFhMC41MTAuNTEgMCAwIDEtMC4zMC4wOGgtMC42OWMtMC4xNSAwLTAuMjYtMC4wMi0wLjMyLTAuMDgtMC4wNi0wLjA2LTAuMTItMC4xNi0wLjE1LTAuMzJsLTEuMjQtNS4xNS0xLjIzIDUuMTRjLTAuMDQwLjE2LTAuMDkwLjI2LTAuMTUwLjMyLTAuMDcwLjA2LTAuMTgwLjA4LTAuMzIwLjA4em0xMC4yNjAuMjFjLTAuNDEgMC0wLjgzLTAuMDUtMS4yMy0wLjE0LTAuNC0wLjEtMC43MS0wLjItMC45Mi0wLjMyLTAuMTMtMC4wNy0wLjIxLTAuMTUtMC4yNS0wLjIyYTAuNTYwLjU2IDAgMCAxLTAuMDUtMC4yMnYtMC40MWMwLTAuMTcwLjA2LTAuMjUwLjE4LTAuMjUwLjA1IDAgMC4xMC4wMTAuMTQwLjAyMC4wNTAuMDIwLjEyMC4wNTAuMjAuMDgwLjI3MC4xMjAuNTcwLjIxMC44ODAuMjgwLjMyMC4wNjAuNjMwLjEwLjk1MC4xMC41IDAgMC44OS0wLjA5IDEuMTctMC4yNmEwLjg2MC44NiAwIDAgMCAwLjQxLTAuNzYwLjc4MC43OCAwIDAgMC0wLjIxLTAuNTZjLTAuMTQtMC4xNS0wLjQyLTAuMjktMC44MS0wLjQxbC0xLjE2LTAuMzZjLTAuNTgtMC4xOC0xLjAxLTAuNDUtMS4yOC0wLjgxYTEuOSAxLjkgMCAwIDEtMC40LTEuMTZjMC0wLjM0MC4wNy0wLjYzMC4yMi0wLjg5MC4xNC0wLjI2MC4zNC0wLjQ4MC41Ny0wLjY1MC4yNC0wLjE4MC41MS0wLjMyMC44My0wLjQxMC4zMi0wLjEwLjY2LTAuMTQgMS4wMS0wLjE0MC4xNyAwIDAuMzYwLjAxMC41NDAuMDMwLjE4MC4wMjAuMzUwLjA2MC41MjAuMDkwLjE2MC4wNDAuMzEwLjA4MC40NjAuMTMwLjE0MC4wNTAuMjYwLjEwLjM0MC4xNGEwLjY5MC42OSAwIDAgMSAwLjI0MC4yMC40MzAuNDMgMCAwIDEgMC4wNzAuMjZ2MC4zOGMwIDAuMTctMC4wNjAuMjYtMC4xODAuMjZhMC44MzAuODMgMCAwIDEtMC4zLTAuMSAzLjY1IDMuNjUgMCAwIDAtMS41My0wLjMxYy0wLjQ2IDAtMC44MTAuMDctMS4wNjAuMjItMC4yNTAuMTUtMC4zODAuMzgtMC4zODAuNzEgMCAwLjIyMC4wODAuNDIwLjI0MC41NzAuMTYwLjE1MC40NTAuMzAuODgwLjQ0bDEuMTMwLjM2YzAuNTcwLjE4MC45OTAuNDQgMS4yNDAuNzcwLjI1MC4zMzAuMzcwLjcwLjM3IDEuMTIgMCAwLjM0LTAuMDcwLjY2LTAuMjEwLjkzLTAuMTQwLjI3LTAuMzQwLjUxLTAuNTgwLjctMC4yNTAuMi0wLjU0MC4zNC0wLjg5MC40NS0wLjM2MC4xMS0wLjczMC4xNy0xLjE0MC4xN3pNMjEuNyAxNi4yMWMtMi42MyAxLjk0LTYuNDQgMi45Ny05LjcyIDIuOTctNC42IDAtOC43NC0xLjctMTEuODctNC41My0wLjI1LTAuMjItMC4wMi0wLjUzMC4yNy0wLjM1IDMuMzggMS45NiA3LjU2IDMuMTUgMTEuODggMy4xNSAyLjkxIDAgNi4xMS0wLjYxIDkuMDYtMS44NTAuNDQtMC4yMC44MTAuMjkwLjM4MC42MXpNMjIuNzkgMTQuOTZjLTAuMzQtMC40My0yLjIyLTAuMjEtMy4wNy0wLjEtMC4yNjAuMDMtMC4yOS0wLjE5LTAuMDYtMC4zNiAxLjUtMS4wNSAzLjk3LTAuNzUgNC4yNS0wLjQwLjI5MC4zNi0wLjA4IDIuODMtMS40OSA0LjAxLTAuMjEwLjE4LTAuNDIwLjA5LTAuMzMtMC4xNTAuMzItMC43OSAxLjAzLTIuNTcwLjY5LTIuOTl6Ii8+PC9zdmc+)](https://aws.amazon.com/)` |
| **AWS Boto3 SDK** | ![Boto3](https://img.shields.io/badge/AWS%20SDK-boto3-FF9900.svg?logo=amazon-aws&logoColor=white) | `[![Boto3](https://img.shields.io/badge/AWS%20SDK-boto3-FF9900.svg?logo=amazon-aws&logoColor=white)](https://boto3.amazonaws.com/)` |
| **Google Cloud** | ![GCP](https://img.shields.io/badge/platform-GCP-4285F4.svg?logo=googlecloud&logoColor=white) | `[![GCP](https://img.shields.io/badge/platform-GCP-4285F4.svg?logo=googlecloud&logoColor=white)](https://cloud.google.com/)` |
| **Microsoft Azure** | ![Azure](https://img.shields.io/badge/platform-Azure-0078D4.svg?logo=microsoftazure&logoColor=white) | `[![Azure](https://img.shields.io/badge/platform-Azure-0078D4.svg?logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)` |
| **Docker** | ![Docker](https://img.shields.io/badge/container-Docker-2496ED.svg?logo=docker&logoColor=white) | `[![Docker](https://img.shields.io/badge/container-Docker-2496ED.svg?logo=docker&logoColor=white)](https://www.docker.com/)` |
| **Kubernetes** | ![Kubernetes](https://img.shields.io/badge/orchestration-Kubernetes-326CE5.svg?logo=kubernetes&logoColor=white) | `[![Kubernetes](https://img.shields.io/badge/orchestration-Kubernetes-326CE5.svg?logo=kubernetes&logoColor=white)](https://kubernetes.io/)` |
| **Terraform** | ![Terraform](https://img.shields.io/badge/IaC-Terraform-844FBA.svg?logo=terraform&logoColor=white) | `[![Terraform](https://img.shields.io/badge/IaC-Terraform-844FBA.svg?logo=terraform&logoColor=white)](https://www.terraform.io/)` |
| **Ansible** | ![Ansible](https://img.shields.io/badge/automation-Ansible-EE0000.svg?logo=ansible&logoColor=white) | `[![Ansible](https://img.shields.io/badge/automation-Ansible-EE0000.svg?logo=ansible&logoColor=white)](https://www.ansible.com/)` |

---

## Observability, Monitoring & Logging

| Component | Preview | Markdown |
| :--- | :--- | :--- |
| **Grafana** | ![Grafana](https://img.shields.io/badge/dashboards-Grafana-F46800.svg?logo=grafana&logoColor=white) | `[![Grafana](https://img.shields.io/badge/dashboards-Grafana-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/)` |
| **Prometheus** | ![Prometheus](https://img.shields.io/badge/metrics-Prometheus-E6522C.svg?logo=prometheus&logoColor=white) | `[![Prometheus](https://img.shields.io/badge/metrics-Prometheus-E6522C.svg?logo=prometheus&logoColor=white)](https://prometheus.io/)` |
| **OpenTelemetry** | ![OpenTelemetry](https://img.shields.io/badge/tracing-OpenTelemetry-000000.svg?logo=opentelemetry&logoColor=white) | `[![OTel](https://img.shields.io/badge/tracing-OpenTelemetry-000000.svg?logo=opentelemetry&logoColor=white)](https://opentelemetry.io/)` |
| **Grafana Loki** | ![Loki](https://img.shields.io/badge/logs-Grafana%20Loki-F46800.svg?logo=grafana&logoColor=white) | `[![Loki](https://img.shields.io/badge/logs-Grafana%20Loki-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/oss/loki/)` |
| **Grafana Tempo** | ![Tempo](https://img.shields.io/badge/tracing-Grafana%20Tempo-F46800.svg?logo=grafana&logoColor=white) | `[![Tempo](https://img.shields.io/badge/tracing-Grafana%20Tempo-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/oss/tempo/)` |
| **Grafana Mimir** | ![Mimir](https://img.shields.io/badge/metrics-Grafana%20Mimir-F46800.svg?logo=grafana&logoColor=white) | `[![Mimir](https://img.shields.io/badge/metrics-Grafana%20Mimir-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/oss/mimir/)` |
| **Grafana Pyroscope** | ![Pyroscope](https://img.shields.io/badge/profiling-Pyroscope-F46800.svg?logo=grafana&logoColor=white) | `[![Pyroscope](https://img.shields.io/badge/profiling-Pyroscope-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/oss/pyroscope/)` |
| **Grafana Beyla (eBPF)** | ![Beyla](https://img.shields.io/badge/eBPF-Grafana%20Beyla-F46800.svg?logo=grafana&logoColor=white) | `[![Beyla](https://img.shields.io/badge/eBPF-Grafana%20Beyla-F46800.svg?logo=grafana&logoColor=white)](https://grafana.com/oss/beyla/)` |
| **VictoriaMetrics** | ![VictoriaMetrics](https://img.shields.io/badge/storage-VictoriaMetrics-black.svg) | `[![VictoriaMetrics](https://img.shields.io/badge/storage-VictoriaMetrics-black.svg)](https://victoriametrics.com/)` |
| **VictoriaLogs** | ![VictoriaLogs](https://img.shields.io/badge/logs-VictoriaLogs-black.svg) | `[![VictoriaLogs](https://img.shields.io/badge/logs-VictoriaLogs-black.svg)](https://victoriametrics.com/products/victorialogs/)` |
| **Thanos** | ![Thanos](https://img.shields.io/badge/metrics-Thanos-008080.svg) | `[![Thanos](https://img.shields.io/badge/metrics-Thanos-008080.svg)](https://thanos.io/)` |
| **Jaeger Tracing** | ![Jaeger](https://img.shields.io/badge/tracing-Jaeger-60D0E4.svg?logo=jaeger&logoColor=white) | `[![Jaeger](https://img.shields.io/badge/tracing-Jaeger-60D0E4.svg?logo=jaeger&logoColor=white)](https://www.jaegertracing.io/)` |
| **SigNoz** | ![SigNoz](https://img.shields.io/badge/APM-SigNoz-007FFF.svg) | `[![SigNoz](https://img.shields.io/badge/APM-SigNoz-007FFF.svg)](https://signoz.io/)` |
| **Apache SkyWalking** | ![SkyWalking](https://img.shields.io/badge/APM-Apache%20SkyWalking-E97E25.svg) | `[![SkyWalking](https://img.shields.io/badge/APM-Apache%20SkyWalking-E97E25.svg)](https://skywalking.apache.org/)` |
| **Fluent Bit** | ![Fluent Bit](https://img.shields.io/badge/collector-Fluent%20Bit-4584B6.svg?logo=fluentbit&logoColor=white) | `[![Fluent Bit](https://img.shields.io/badge/collector-Fluent%20Bit-4584B6.svg?logo=fluentbit&logoColor=white)](https://fluentbit.io/)` |
| **Vector** | ![Vector](https://img.shields.io/badge/pipeline-Vector-111111.svg?logo=vector&logoColor=white) | `[![Vector](https://img.shields.io/badge/pipeline-Vector-111111.svg?logo=vector&logoColor=white)](https://vector.dev/)` |
| **Alertmanager** | ![Alertmanager](https://img.shields.io/badge/alerting-Alertmanager-E6522C.svg?logo=prometheus&logoColor=white) | `[![Alertmanager](https://img.shields.io/badge/alerting-Alertmanager-E6522C.svg?logo=prometheus&logoColor=white)](https://prometheus.io/docs/alerting/latest/alertmanager/)` |
| **Coroot (eBPF)** | ![Coroot](https://img.shields.io/badge/monitoring-Coroot-1F2937.svg) | `[![Coroot](https://img.shields.io/badge/monitoring-Coroot-1F2937.svg)](https://coroot.com/)` |
| **Elasticsearch** | ![Elastic](https://img.shields.io/badge/search-Elasticsearch-005571.svg?logo=elasticsearch&logoColor=white) | `[![Elasticsearch](https://img.shields.io/badge/search-Elasticsearch-005571.svg?logo=elasticsearch&logoColor=white)](https://www.elastic.co/)` |
| **OpenSearch** | ![OpenSearch](https://img.shields.io/badge/search-OpenSearch-005EB8.svg?logo=opensearch&logoColor=white) | `[![OpenSearch](https://img.shields.io/badge/search-OpenSearch-005EB8.svg?logo=opensearch&logoColor=white)](https://opensearch.org/)` |
| **Datadog** | ![Datadog](https://img.shields.io/badge/observability-Datadog-632CA6.svg?logo=datadog&logoColor=white) | `[![Datadog](https://img.shields.io/badge/observability-Datadog-632CA6.svg?logo=datadog&logoColor=white)](https://www.datadoghq.com/)` |
| **New Relic** | ![New Relic](https://img.shields.io/badge/observability-New%20Relic-008C99.svg?logo=newrelic&logoColor=white) | `[![New Relic](https://img.shields.io/badge/observability-New%20Relic-008C99.svg?logo=newrelic&logoColor=white)](https://newrelic.com/)` |
| **PagerDuty** | ![PagerDuty](https://img.shields.io/badge/on--call-PagerDuty-005222.svg?logo=pagerduty&logoColor=white) | `[![PagerDuty](https://img.shields.io/badge/on--call-PagerDuty-005222.svg?logo=pagerduty&logoColor=white)](https://www.pagerduty.com/)` |

---

## Databases & Storage

| Database / Storage | Preview | Markdown |
| :--- | :--- | :--- |
| **PostgreSQL** | ![Postgres](https://img.shields.io/badge/database-PostgreSQL-4169E1.svg?logo=postgresql&logoColor=white) | `[![Postgres](https://img.shields.io/badge/database-PostgreSQL-4169E1.svg?logo=postgresql&logoColor=white)](https://www.postgresql.org/)` |
| **MySQL** | ![MySQL](https://img.shields.io/badge/database-MySQL-4479A1.svg?logo=mysql&logoColor=white) | `[![MySQL](https://img.shields.io/badge/database-MySQL-4479A1.svg?logo=mysql&logoColor=white)](https://www.mysql.com/)` |
| **SQLite** | ![SQLite](https://img.shields.io/badge/database-SQLite-003B57.svg?logo=sqlite&logoColor=white) | `[![SQLite](https://img.shields.io/badge/database-SQLite-003B57.svg?logo=sqlite&logoColor=white)](https://www.sqlite.org/)` |
| **MariaDB** | ![MariaDB](https://img.shields.io/badge/database-MariaDB-003545.svg?logo=mariadb&logoColor=white) | `[![MariaDB](https://img.shields.io/badge/database-MariaDB-003545.svg?logo=mariadb&logoColor=white)](https://mariadb.org/)` |
| **Microsoft SQL Server** | ![SQL Server](https://img.shields.io/badge/database-MS%20SQL%20Server-CC292B.svg?logo=microsoftsqlserver&logoColor=white) | `[![SQL Server](https://img.shields.io/badge/database-MS%20SQL%20Server-CC292B.svg?logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/sql-server)` |
| **Oracle Database** | ![Oracle](https://img.shields.io/badge/database-Oracle-F80000.svg?logo=oracle&logoColor=white) | `[![Oracle](https://img.shields.io/badge/database-Oracle-F80000.svg?logo=oracle&logoColor=white)](https://www.oracle.com/database/)` |
| **Redis** | ![Redis](https://img.shields.io/badge/cache-Redis-DC382D.svg?logo=redis&logoColor=white) | `[![Redis](https://img.shields.io/badge/cache-Redis-DC382D.svg?logo=redis&logoColor=white)](https://redis.io/)` |
| **MongoDB** | ![MongoDB](https://img.shields.io/badge/database-MongoDB-47A248.svg?logo=mongodb&logoColor=white) | `[![MongoDB](https://img.shields.io/badge/database-MongoDB-47A248.svg?logo=mongodb&logoColor=white)](https://www.mongodb.com/)` |
| **Amazon DynamoDB** | ![DynamoDB](https://img.shields.io/badge/database-Amazon%20DynamoDB-4053D6.svg?logo=amazondynamodb&logoColor=white) | `[![DynamoDB](https://img.shields.io/badge/database-Amazon%20DynamoDB-4053D6.svg?logo=amazondynamodb&logoColor=white)](https://aws.amazon.com/dynamodb/)` |
| **Apache Cassandra** | ![Cassandra](https://img.shields.io/badge/database-Apache%20Cassandra-1287B1.svg?logo=apachecassandra&logoColor=white) | `[![Cassandra](https://img.shields.io/badge/database-Apache%20Cassandra-1287B1.svg?logo=apachecassandra&logoColor=white)](https://cassandra.apache.org/)` |
| **ClickHouse** | ![ClickHouse](https://img.shields.io/badge/database-ClickHouse-FFCC01.svg?logo=clickhouse&logoColor=black) | `[![ClickHouse](https://img.shields.io/badge/database-ClickHouse-FFCC01.svg?logo=clickhouse&logoColor=black)](https://clickhouse.com/)` |
| **DuckDB** | ![DuckDB](https://img.shields.io/badge/analytics-DuckDB-FFF000.svg?logo=duckdb&logoColor=black) | `[![DuckDB](https://img.shields.io/badge/analytics-DuckDB-FFF000.svg?logo=duckdb&logoColor=black)](https://duckdb.org/)` |
| **InfluxDB** | ![InfluxDB](https://img.shields.io/badge/time--series-InfluxDB-22ADF6.svg?logo=influxdb&logoColor=white) | `[![InfluxDB](https://img.shields.io/badge/time--series-InfluxDB-22ADF6.svg?logo=influxdb&logoColor=white)](https://www.influxdata.com/)` |
| **Neo4j (Graph)** | ![Neo4j](https://img.shields.io/badge/graph-Neo4j-008CC1.svg?logo=neo4j&logoColor=white) | `[![Neo4j](https://img.shields.io/badge/graph-Neo4j-008CC1.svg?logo=neo4j&logoColor=white)](https://neo4j.com/)` |
| **Qdrant (Vector)** | ![Qdrant](https://img.shields.io/badge/vector-Qdrant-DC2626.svg?logo=qdrant&logoColor=white) | `[![Qdrant](https://img.shields.io/badge/vector-Qdrant-DC2626.svg?logo=qdrant&logoColor=white)](https://qdrant.tech/)` |
| **Milvus (Vector)** | ![Milvus](https://img.shields.io/badge/vector-Milvus-00A1EA.svg?logo=milvus&logoColor=white) | `[![Milvus](https://img.shields.io/badge/vector-Milvus-00A1EA.svg?logo=milvus&logoColor=white)](https://milvus.io/)` |
| **Amazon S3** | ![Amazon S3](https://img.shields.io/badge/storage-Amazon%20S3-569A31.svg?logo=amazons3&logoColor=white) | `[![Amazon S3](https://img.shields.io/badge/storage-Amazon%20S3-569A31.svg?logo=amazons3&logoColor=white)](https://aws.amazon.com/s3/)` |
| **MinIO** | ![MinIO](https://img.shields.io/badge/storage-MinIO-C72C48.svg?logo=minio&logoColor=white) | `[![MinIO](https://img.shields.io/badge/storage-MinIO-C72C48.svg?logo=minio&logoColor=white)](https://min.io/)` |

---

## Package Registries & Distribution

| Registry | Preview | Markdown |
| :--- | :--- | :--- |
| **PyPI Version** | ![PyPI Version](https://img.shields.io/pypi/v/requests?logo=pypi&logoColor=white) | `[![PyPI](https://img.shields.io/pypi/v/<PACKAGE>?logo=pypi&logoColor=white)](https://pypi.org/project/<PACKAGE>/)` |
| **PyPI Downloads** | ![PyPI Downloads](https://img.shields.io/pypi/dm/requests?color=blue&logo=pypi&logoColor=white) | `[![PyPI Downloads](https://img.shields.io/pypi/dm/<PACKAGE>?color=blue&logo=pypi&logoColor=white)](https://pypi.org/project/<PACKAGE>/)` |
| **PyPI Python Versions** | ![PyPI Python](https://img.shields.io/pypi/pyversions/requests?logo=python&logoColor=white) | `[![Python](https://img.shields.io/pypi/pyversions/<PACKAGE>?logo=python&logoColor=white)](https://pypi.org/project/<PACKAGE>/)` |
| **npm Version** | ![npm Version](https://img.shields.io/npm/v/express?logo=npm&logoColor=white) | `[![npm](https://img.shields.io/npm/v/<PACKAGE>?logo=npm&logoColor=white)](https://www.npmjs.com/package/<PACKAGE>)` |
| **npm Monthly Downloads** | ![npm Downloads](https://img.shields.io/npm/dm/express?logo=npm&logoColor=white) | `[![npm Downloads](https://img.shields.io/npm/dm/<PACKAGE>?logo=npm&logoColor=white)](https://www.npmjs.com/package/<PACKAGE>)` |
| **Docker Pulls** | ![Docker Pulls](https://img.shields.io/docker/pulls/ubuntu?logo=docker&logoColor=white) | `[![Docker Pulls](https://img.shields.io/docker/pulls/<USER>/<IMAGE>?logo=docker&logoColor=white)](https://hub.docker.com/r/<USER>/<IMAGE>)` |
| **Docker Image Size** | ![Docker Size](https://img.shields.io/docker/image-size/ubuntu/latest?logo=docker&logoColor=white) | `[![Docker Size](https://img.shields.io/docker/image-size/<USER>/<IMAGE>/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/<USER>/<IMAGE>)` |
| **crates.io Version** | ![crates.io](https://img.shields.io/crates/v/ripgrep?logo=rust&logoColor=white) | `[![crates.io](https://img.shields.io/crates/v/<CRATE>?logo=rust&logoColor=white)](https://crates.io/crates/<CRATE>)` |
| **Homebrew** | ![Homebrew](https://img.shields.io/homebrew/v/ripgrep?logo=homebrew&logoColor=white) | `[![Homebrew](https://img.shields.io/homebrew/v/<FORMULA>?logo=homebrew&logoColor=white)](https://formulae.brew.sh/formula/<FORMULA>)` |

---

## Repository Analytics & Activity

| Metric | Preview | Markdown |
| :--- | :--- | :--- |
| **GitHub Stars** | ![Stars](https://img.shields.io/github/stars/sagarnikam123/suchi-chintan?style=flat&logo=github) | `[![Stars](https://img.shields.io/github/stars/<USER>/<REPO>?style=flat&logo=github)](https://github.com/<USER>/<REPO>/stargazers)` |
| **GitHub Forks** | ![Forks](https://img.shields.io/github/forks/sagarnikam123/suchi-chintan?style=flat&logo=github) | `[![Forks](https://img.shields.io/github/forks/<USER>/<REPO>?style=flat&logo=github)](https://github.com/<USER>/<REPO>/network/members)` |
| **Watchers / Subscribers** | ![Watchers](https://img.shields.io/github/watchers/sagarnikam123/suchi-chintan?logo=github) | `[![Watchers](https://img.shields.io/github/watchers/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/watchers)` |
| **Contributors Count** | ![Contributors](https://img.shields.io/github/contributors/sagarnikam123/suchi-chintan?logo=github) | `[![Contributors](https://img.shields.io/github/contributors/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/graphs/contributors)` |
| **Discussions** | ![Discussions](https://img.shields.io/github/discussions/vercel/next.js?logo=github) | `[![Discussions](https://img.shields.io/github/discussions/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/discussions)` |
| **Open Issues** | ![Open Issues](https://img.shields.io/github/issues/sagarnikam123/suchi-chintan?logo=github) | `[![Open Issues](https://img.shields.io/github/issues/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/issues)` |
| **Closed Issues** | ![Closed Issues](https://img.shields.io/github/issues-closed/sagarnikam123/suchi-chintan?logo=github) | `[![Closed Issues](https://img.shields.io/github/issues-closed/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/issues?q=is%3Aissue+is%3Aclosed)` |
| **Open Pull Requests** | ![Open PRs](https://img.shields.io/github/issues-pr/sagarnikam123/suchi-chintan?logo=github) | `[![Open PRs](https://img.shields.io/github/issues-pr/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/pulls)` |
| **Closed Pull Requests** | ![Closed PRs](https://img.shields.io/github/issues-pr-closed/sagarnikam123/suchi-chintan?logo=github) | `[![Closed PRs](https://img.shields.io/github/issues-pr-closed/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/pulls?q=is%3Apr+is%3Aclosed)` |
| **Latest Release Tag** | ![Release](https://img.shields.io/github/v/release/git/git?logo=github) | `[![Release](https://img.shields.io/github/v/release/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/releases)` |
| **Release Date** | ![Release Date](https://img.shields.io/github/release-date/git/git?logo=github) | `[![Release Date](https://img.shields.io/github/release-date/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/releases)` |
| **Release Downloads (Total)** | ![Release Downloads](https://img.shields.io/github/downloads/git/git/total?logo=github) | `[![Release Downloads](https://img.shields.io/github/downloads/<USER>/<REPO>/total?logo=github)](https://github.com/<USER>/<REPO>/releases)` |
| **Last Commit** | ![Last Commit](https://img.shields.io/github/last-commit/sagarnikam123/suchi-chintan?logo=github) | `[![Last Commit](https://img.shields.io/github/last-commit/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/commits)` |
| **Commit Activity (Year)** | ![Commit Activity](https://img.shields.io/github/commit-activity/y/sagarnikam123/suchi-chintan?logo=github) | `[![Commit Activity](https://img.shields.io/github/commit-activity/y/<USER>/<REPO>?logo=github)](https://github.com/<USER>/<REPO>/commits)` |
| **Commits Since Release** | ![Commits Since Release](https://img.shields.io/github/commits-since/git/git/latest?logo=github) | `[![Commits Since](https://img.shields.io/github/commits-since/<USER>/<REPO>/latest?logo=github)](https://github.com/<USER>/<REPO>/commits)` |
| **Repository Size** | ![Size](https://img.shields.io/github/repo-size/sagarnikam123/suchi-chintan) | `[![Repo Size](https://img.shields.io/github/repo-size/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **Code Size** | ![Code Size](https://img.shields.io/github/languages/code-size/sagarnikam123/suchi-chintan) | `[![Code Size](https://img.shields.io/github/languages/code-size/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **Top Language** | ![Top Language](https://img.shields.io/github/languages/top/sagarnikam123/suchi-chintan) | `[![Top Language](https://img.shields.io/github/languages/top/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **Language Count** | ![Languages Count](https://img.shields.io/github/languages/count/sagarnikam123/suchi-chintan) | `[![Language Count](https://img.shields.io/github/languages/count/<USER>/<REPO>)](https://github.com/<USER>/<REPO>)` |
| **Auto-Detected License** | ![GitHub License](https://img.shields.io/github/license/sagarnikam123/suchi-chintan) | `[![GitHub License](https://img.shields.io/github/license/<USER>/<REPO>)](LICENSE)` |

---

## Marketplace, Store & Ratings

Showcase public reviews, star ratings, and store standing across major extension marketplaces and app directories:

| Marketplace / Store | Preview | Markdown |
| :--- | :--- | :--- |
| **VS Code Marketplace Rating** | ![VS Code Rating](https://img.shields.io/visual-studio-marketplace/r/ms-python.python?logo=visualstudiocode&logoColor=white) | `[![VS Code Rating](https://img.shields.io/visual-studio-marketplace/r/<PUBLISHER>.<EXTENSION>?logo=visualstudiocode&logoColor=white)](https://marketplace.visualstudio.com/items?itemName=<PUBLISHER>.<EXTENSION>)` |
| **VS Code Marketplace Stars** | ![VS Code Stars](https://img.shields.io/visual-studio-marketplace/stars/ms-python.python?logo=visualstudiocode&logoColor=white) | `[![VS Code Stars](https://img.shields.io/visual-studio-marketplace/stars/<PUBLISHER>.<EXTENSION>?logo=visualstudiocode&logoColor=white)](https://marketplace.visualstudio.com/items?itemName=<PUBLISHER>.<EXTENSION>)` |
| **VS Code Marketplace Installs** | ![VS Code Installs](https://img.shields.io/visual-studio-marketplace/i/ms-python.python?logo=visualstudiocode&logoColor=white) | `[![VS Code Installs](https://img.shields.io/visual-studio-marketplace/i/<PUBLISHER>.<EXTENSION>?logo=visualstudiocode&logoColor=white)](https://marketplace.visualstudio.com/items?itemName=<PUBLISHER>.<EXTENSION>)` |
| **Chrome Web Store Rating** | ![Chrome Web Store Rating](https://img.shields.io/chrome-web-store/rating/nffaoalbilbmmfgbnbgppjihopabppdk?logo=googlechrome&logoColor=white) | `[![Chrome Rating](https://img.shields.io/chrome-web-store/rating/<EXTENSION_ID>?logo=googlechrome&logoColor=white)](https://chrome.google.com/webstore/detail/<EXTENSION_ID>)` |
| **Chrome Web Store Users** | ![Chrome Web Store Users](https://img.shields.io/chrome-web-store/users/nffaoalbilbmmfgbnbgppjihopabppdk?logo=googlechrome&logoColor=white) | `[![Chrome Users](https://img.shields.io/chrome-web-store/users/<EXTENSION_ID>?logo=googlechrome&logoColor=white)](https://chrome.google.com/webstore/detail/<EXTENSION_ID>)` |
| **Docker Hub Star Rating** | ![Docker Stars](https://img.shields.io/docker/stars/library/ubuntu?logo=docker&logoColor=white) | `[![Docker Stars](https://img.shields.io/docker/stars/<USER>/<IMAGE>?logo=docker&logoColor=white)](https://hub.docker.com/r/<USER>/<IMAGE>)` |
| **WordPress Plugin Rating** | ![WordPress Rating](https://img.shields.io/wordpress/plugin/rating/akismet?logo=wordpress&logoColor=white) | `[![WordPress Rating](https://img.shields.io/wordpress/plugin/rating/<PLUGIN>?logo=wordpress&logoColor=white)](https://wordpress.org/plugins/<PLUGIN>/)` |
| **Mozilla Add-on Rating (AMO)** | ![AMO Rating](https://img.shields.io/amo/rating/ublock-origin?logo=firefoxbrowser&logoColor=white) | `[![AMO Rating](https://img.shields.io/amo/rating/<ADDON>?logo=firefoxbrowser&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/<ADDON>/)` |
| **Mozilla Add-on Users** | ![AMO Users](https://img.shields.io/amo/users/ublock-origin?logo=firefoxbrowser&logoColor=white) | `[![AMO Users](https://img.shields.io/amo/users/<ADDON>?logo=firefoxbrowser&logoColor=white)](https://addons.mozilla.org/en-US/firefox/addon/<ADDON>/)` |

---

## Licenses & Legal

| License | Preview | Markdown |
| :--- | :--- | :--- |
| **MIT License** | ![MIT](https://img.shields.io/badge/License-MIT-yellow.svg) | `[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)` |
| **Apache 2.0** | ![Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg) | `[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)` |
| **GPL v3** | ![GPL 3](https://img.shields.io/badge/License-GPLv3-blue.svg) | `[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)` |
| **BSD 3-Clause** | ![BSD 3](https://img.shields.io/badge/License-BSD_3--Clause-blue.svg) | `[![License: BSD 3](https://img.shields.io/badge/License-BSD_3--Clause-blue.svg)](LICENSE)` |
| **Unlicense** | ![Unlicense](https://img.shields.io/badge/license-Unlicense-blue.svg) | `[![License: Unlicense](https://img.shields.io/badge/license-Unlicense-blue.svg)](LICENSE)` |

---

## Community & Governance

| Policy | Preview | Markdown |
| :--- | :--- | :--- |
| **PRs Welcome** | ![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg) | `[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)` |
| **Contributor Covenant** | ![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg) | `[![Contributor Covenant](https://img.shields.io/badge/Contributor%20Covenant-2.1-4baaaa.svg)](CODE_OF_CONDUCT.md)` |
| **Semantic Versioning** | ![SemVer](https://img.shields.io/badge/semver-2.0.0-blue) | `[![SemVer](https://img.shields.io/badge/semver-2.0.0-blue)](https://semver.org/)` |
| **Conventional Commits** | ![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white) | `[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)` |
| **Read-Only Safety** | ![Safety: Read-Only](https://img.shields.io/badge/safety-Read--Only%20Safe-2ea44f.svg) | `[![Safety](https://img.shields.io/badge/safety-Read--Only%20Safe-2ea44f.svg)](#)` |

---

## Social & Community

### Developer & Professional Networks

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **LinkedIn** | ![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2.svg?logo=linkedin&logoColor=white) | `[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2.svg?logo=linkedin&logoColor=white)](https://www.linkedin.com/in/<USER>/)` |
| **X / Twitter** | ![X](https://img.shields.io/badge/X-Follow-000000.svg?logo=x&logoColor=white) | `[![X](https://img.shields.io/badge/X-Follow-000000.svg?logo=x&logoColor=white)](https://x.com/<USER>)` |
| **Bluesky** | ![Bluesky](https://img.shields.io/badge/Bluesky-0285FF.svg?logo=bluesky&logoColor=white) | `[![Bluesky](https://img.shields.io/badge/Bluesky-0285FF.svg?logo=bluesky&logoColor=white)](https://bsky.app/profile/<USER>)` |
| **Mastodon** | ![Mastodon](https://img.shields.io/mastodon/follow/109312061266205777?domain=https%3A%2F%2Fmastodon.social&logo=mastodon&logoColor=white) | `[![Mastodon](https://img.shields.io/mastodon/follow/<ID>?domain=https%3A%2F%2F<INSTANCE>&logo=mastodon&logoColor=white)](https://<INSTANCE>/@<USER>)` |
| **Threads** | ![Threads](https://img.shields.io/badge/Threads-000000.svg?logo=threads&logoColor=white) | `[![Threads](https://img.shields.io/badge/Threads-000000.svg?logo=threads&logoColor=white)](https://www.threads.net/@<USER>)` |
| **Facebook** | ![Facebook](https://img.shields.io/badge/Facebook-1877F2.svg?logo=facebook&logoColor=white) | `[![Facebook](https://img.shields.io/badge/Facebook-1877F2.svg?logo=facebook&logoColor=white)](https://facebook.com/<USER>)` |
| **WhatsApp** | ![WhatsApp](https://img.shields.io/badge/WhatsApp-25D366.svg?logo=whatsapp&logoColor=white) | `[![WhatsApp](https://img.shields.io/badge/WhatsApp-25D366.svg?logo=whatsapp&logoColor=white)](https://wa.me/<PHONE>)` |
| **GitLab Profile** | ![GitLab](https://img.shields.io/badge/GitLab-FC6D26.svg?logo=gitlab&logoColor=white) | `[![GitLab](https://img.shields.io/badge/GitLab-FC6D26.svg?logo=gitlab&logoColor=white)](https://gitlab.com/<USER>)` |
| **Stack Overflow** | ![Stack Overflow](https://img.shields.io/stackexchange/stackoverflow/r/1?logo=stackoverflow&logoColor=white) | `[![Stack Overflow](https://img.shields.io/stackexchange/stackoverflow/r/<USER_ID>?logo=stackoverflow&logoColor=white)](https://stackoverflow.com/users/<USER_ID>)` |

### Real-Time Chat & Communities

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **Discord Community** | ![Discord](https://img.shields.io/discord/102860784329052160?logo=discord&logoColor=white) | `[![Discord](https://img.shields.io/discord/<SERVER_ID>?logo=discord&logoColor=white)](https://discord.gg/<INVITE>)` |
| **Slack Workspace** | ![Slack](https://img.shields.io/badge/slack-chat-4A154B.svg?logo=slack&logoColor=white) | `[![Slack](https://img.shields.io/badge/slack-chat-4A154B.svg?logo=slack&logoColor=white)](https://slack.com)` |
| **Telegram Channel** | ![Telegram](https://img.shields.io/badge/Telegram-Channel-2CA5E0.svg?logo=telegram&logoColor=white) | `[![Telegram](https://img.shields.io/badge/Telegram-Channel-2CA5E0.svg?logo=telegram&logoColor=white)](https://t.me/<CHANNEL>)` |
| **Matrix Room** | ![Matrix](https://img.shields.io/matrix/matrix:matrix.org?logo=matrix&logoColor=white) | `[![Matrix](https://img.shields.io/matrix/<ROOM>?logo=matrix&logoColor=white)](https://matrix.to/#/<ROOM>)` |
| **Reddit Community** | ![Reddit](https://img.shields.io/reddit/subreddit-subscribers/python?logo=reddit&logoColor=white) | `[![Reddit](https://img.shields.io/reddit/subreddit-subscribers/<SUBREDDIT>?logo=reddit&logoColor=white)](https://reddit.com/r/<SUBREDDIT>)` |

### Technical Blogging & Writing

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **Blog / Website** | ![Blog](https://img.shields.io/badge/Blog-sagarnikam123.github.io-0075ca.svg?logo=rss&logoColor=white) | `[![Blog](https://img.shields.io/badge/Blog-Website-0075ca.svg?logo=rss&logoColor=white)](https://yourwebsite.com)` |
| **RSS Feed** | ![RSS](https://img.shields.io/badge/RSS-Feed-FFA500.svg?logo=rss&logoColor=white) | `[![RSS](https://img.shields.io/badge/RSS-Feed-FFA500.svg?logo=rss&logoColor=white)](https://yourwebsite.com/feed.xml)` |
| **DEV Community** | ![DEV.to](https://img.shields.io/badge/DEV.to-%230A0A0A.svg?logo=devdotto&logoColor=white) | `[![DEV.to](https://img.shields.io/badge/DEV.to-%230A0A0A.svg?logo=devdotto&logoColor=white)](https://dev.to/<USER>)` |
| **Hashnode Blog** | ![Hashnode](https://img.shields.io/badge/Hashnode-2962FF.svg?logo=hashnode&logoColor=white) | `[![Hashnode](https://img.shields.io/badge/Hashnode-2962FF.svg?logo=hashnode&logoColor=white)](https://hashnode.com/@<USER>)` |
| **Medium Publication** | ![Medium](https://img.shields.io/badge/Medium-12100E.svg?logo=medium&logoColor=white) | `[![Medium](https://img.shields.io/badge/Medium-12100E.svg?logo=medium&logoColor=white)](https://medium.com/@<USER>)` |
| **SlideShare** | ![SlideShare](https://img.shields.io/badge/SlideShare-0077B5.svg?logo=slideshare&logoColor=white) | `[![SlideShare](https://img.shields.io/badge/SlideShare-0077B5.svg?logo=slideshare&logoColor=white)](https://www.slideshare.net/<USER>)` |
| **Quora** | ![Quora](https://img.shields.io/badge/Quora-B92B27.svg?logo=quora&logoColor=white) | `[![Quora](https://img.shields.io/badge/Quora-B92B27.svg?logo=quora&logoColor=white)](https://www.quora.com/profile/<USER>)` |

### Creative, Design & Portfolios

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **Behance** | ![Behance](https://img.shields.io/badge/Behance-1769FF.svg?logo=behance&logoColor=white) | `[![Behance](https://img.shields.io/badge/Behance-1769FF.svg?logo=behance&logoColor=white)](https://www.behance.net/<USER>)` |
| **Dribbble** | ![Dribbble](https://img.shields.io/badge/Dribbble-ea4c89.svg?logo=dribbble&logoColor=white) | `[![Dribbble](https://img.shields.io/badge/Dribbble-ea4c89.svg?logo=dribbble&logoColor=white)](https://dribbble.com/<USER>)` |
| **CodePen** | ![CodePen](https://img.shields.io/badge/CodePen-000000.svg?logo=codepen&logoColor=white) | `[![CodePen](https://img.shields.io/badge/CodePen-000000.svg?logo=codepen&logoColor=white)](https://codepen.io/<USER>)` |
| **ArtStation** | ![ArtStation](https://img.shields.io/badge/ArtStation-13aff0.svg?logo=artstation&logoColor=white) | `[![ArtStation](https://img.shields.io/badge/ArtStation-13aff0.svg?logo=artstation&logoColor=white)](https://artstation.com/<USER>)` |
| **DeviantArt** | ![DeviantArt](https://img.shields.io/badge/DeviantArt-05cc47.svg?logo=deviantart&logoColor=white) | `[![DeviantArt](https://img.shields.io/badge/DeviantArt-05cc47.svg?logo=deviantart&logoColor=white)](https://deviantart.com/<USER>)` |

### Photography & Visual Media

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **Flickr** | ![Flickr](https://img.shields.io/badge/Flickr-0063DC.svg?logo=flickr&logoColor=white) | `[![Flickr](https://img.shields.io/badge/Flickr-0063DC.svg?logo=flickr&logoColor=white)](https://www.flickr.com/photos/<USER>)` |
| **500px** | ![500px](https://img.shields.io/badge/500px-0099e5.svg?logo=500px&logoColor=white) | `[![500px](https://img.shields.io/badge/500px-0099e5.svg?logo=500px&logoColor=white)](https://500px.com/p/<USER>)` |
| **Unsplash** | ![Unsplash](https://img.shields.io/badge/Unsplash-000000.svg?logo=unsplash&logoColor=white) | `[![Unsplash](https://img.shields.io/badge/Unsplash-000000.svg?logo=unsplash&logoColor=white)](https://unsplash.com/@<USER>)` |
| **Pinterest** | ![Pinterest](https://img.shields.io/badge/Pinterest-bd081c.svg?logo=pinterest&logoColor=white) | `[![Pinterest](https://img.shields.io/badge/Pinterest-bd081c.svg?logo=pinterest&logoColor=white)](https://pinterest.com/<USER>)` |
| **VSCO** | ![VSCO](https://img.shields.io/badge/VSCO-000000.svg?logo=vsco&logoColor=white) | `[![VSCO](https://img.shields.io/badge/VSCO-000000.svg?logo=vsco&logoColor=white)](https://vsco.co/<USER>)` |
| **Instagram** | ![Instagram](https://img.shields.io/badge/Instagram-E4405F.svg?logo=instagram&logoColor=white) | `[![Instagram](https://img.shields.io/badge/Instagram-E4405F.svg?logo=instagram&logoColor=white)](https://instagram.com/<USER>)` |

### Streaming & Audio

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **YouTube Channel** | ![YouTube](https://img.shields.io/badge/YouTube-Sagar%20Nikam-FF0000.svg?logo=youtube&logoColor=white) | `[![YouTube](https://img.shields.io/badge/YouTube-Channel-FF0000.svg?logo=youtube&logoColor=white)](https://www.youtube.com/@channel)` |
| **Twitch Stream** | ![Twitch](https://img.shields.io/twitch/status/nasa?logo=twitch&logoColor=white) | `[![Twitch](https://img.shields.io/twitch/status/<CHANNEL>?logo=twitch&logoColor=white)](https://twitch.tv/<CHANNEL>)` |
| **Vimeo** | ![Vimeo](https://img.shields.io/badge/Vimeo-1AB7EA.svg?logo=vimeo&logoColor=white) | `[![Vimeo](https://img.shields.io/badge/Vimeo-1AB7EA.svg?logo=vimeo&logoColor=white)](https://vimeo.com/<USER>)` |
| **SoundCloud** | ![SoundCloud](https://img.shields.io/badge/SoundCloud-FF5500.svg?logo=soundcloud&logoColor=white) | `[![SoundCloud](https://img.shields.io/badge/SoundCloud-FF5500.svg?logo=soundcloud&logoColor=white)](https://soundcloud.com/<USER>)` |
| **Spotify** | ![Spotify](https://img.shields.io/badge/Spotify-1ED760.svg?logo=spotify&logoColor=white) | `[![Spotify](https://img.shields.io/badge/Spotify-1ED760.svg?logo=spotify&logoColor=white)](https://open.spotify.com/user/<USER>)` |
| **TikTok** | ![TikTok](https://img.shields.io/badge/TikTok-000000.svg?logo=tiktok&logoColor=white) | `[![TikTok](https://img.shields.io/badge/TikTok-000000.svg?logo=tiktok&logoColor=white)](https://tiktok.com/@<USER>)` |

### Learning & Reading

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **Goodreads** | ![Goodreads](https://img.shields.io/badge/Goodreads-372213.svg?logo=goodreads&logoColor=white) | `[![Goodreads](https://img.shields.io/badge/Goodreads-372213.svg?logo=goodreads&logoColor=white)](https://www.goodreads.com/user/show/<USER_ID>)` |
| **AWS Skill Builder** | ![AWS Skill Builder](https://img.shields.io/badge/AWS-Skill%20Builder-FF9900.svg?logo=amazon-aws&logoColor=white) | `[![AWS Skill Builder](https://img.shields.io/badge/AWS-Skill%20Builder-FF9900.svg?logo=amazon-aws&logoColor=white)](https://skillbuilder.aws/)` |

---

## Funding & Sponsorship

| Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **GitHub Sponsors** | ![GitHub Sponsors](https://img.shields.io/badge/sponsor-GitHub%20Sponsors-EA4AAA.svg?logo=githubsponsors&logoColor=white) | `[![GitHub Sponsors](https://img.shields.io/badge/sponsor-GitHub%20Sponsors-EA4AAA.svg?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/<USER>)` |
| **Buy Me a Coffee** | ![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Donate-FFDD00.svg?logo=buymeacoffee&logoColor=black) | `[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Donate-FFDD00.svg?logo=buymeacoffee&logoColor=black)](https://www.buymeacoffee.com/<USER>)` |
| **Ko-fi** | ![Ko-fi](https://img.shields.io/badge/Ko--fi-Donate-F16061.svg?logo=ko-fi&logoColor=white) | `[![Ko-fi](https://img.shields.io/badge/Ko--fi-Donate-F16061.svg?logo=ko-fi&logoColor=white)](https://ko-fi.com/<USER>)` |
| **Patreon** | ![Patreon](https://img.shields.io/badge/Patreon-Support-F96854.svg?logo=patreon&logoColor=white) | `[![Patreon](https://img.shields.io/badge/Patreon-Support-F96854.svg?logo=patreon&logoColor=white)](https://www.patreon.com/<USER>)` |
| **Open Collective** | ![Open Collective](https://img.shields.io/opencollective/all/webpack?logo=opencollective&logoColor=white) | `[![Open Collective](https://img.shields.io/opencollective/all/<COLLECTIVE>?logo=opencollective&logoColor=white)](https://opencollective.com/<COLLECTIVE>)` |
| **Liberapay** | ![Liberapay](https://img.shields.io/liberapay/receives/Mastodon?logo=liberapay&logoColor=white) | `[![Liberapay](https://img.shields.io/liberapay/receives/<USER>?logo=liberapay&logoColor=white)](https://liberapay.com/<USER>)` |
| **PayPal** | ![PayPal](https://img.shields.io/badge/PayPal-Donate-00457C.svg?logo=paypal&logoColor=white) | `[![PayPal](https://img.shields.io/badge/PayPal-Donate-00457C.svg?logo=paypal&logoColor=white)](https://paypal.me/<USER>)` |
| **Polar.sh** | ![Polar.sh](https://img.shields.io/badge/Polar.sh-Funding-000000.svg?logo=polar&logoColor=white) | `[![Polar.sh](https://img.shields.io/badge/Polar.sh-Funding-000000.svg?logo=polar&logoColor=white)](https://polar.sh/<USER>)` |
| **Tidelift** | ![Tidelift](https://img.shields.io/badge/Tidelift-Enterprise%20Support-F6914D.svg?logo=tidelift&logoColor=white) | `[![Tidelift](https://img.shields.io/badge/Tidelift-Enterprise%20Support-F6914D.svg?logo=tidelift&logoColor=white)](https://tidelift.com/subscription/pkg/<ECOSYSTEM>-<PACKAGE>)` |
| **thanks.dev** | ![thanks.dev](https://img.shields.io/badge/thanks.dev-donate-18A0FB.svg) | `[![thanks.dev](https://img.shields.io/badge/thanks.dev-donate-18A0FB.svg)](https://thanks.dev/)` |
| **IssueHunt** | ![IssueHunt](https://img.shields.io/badge/IssueHunt-Bounties-000000.svg) | `[![IssueHunt](https://img.shields.io/badge/IssueHunt-Bounties-000000.svg)](https://issuehunt.io/r/<USER>/<REPO>)` |
| **Bitcoin** | ![Bitcoin](https://img.shields.io/badge/Bitcoin-Donate-F7931A.svg?logo=bitcoin&logoColor=white) | `[![Bitcoin](https://img.shields.io/badge/Bitcoin-Donate-F7931A.svg?logo=bitcoin&logoColor=white)](#)` |
| **Ethereum** | ![Ethereum](https://img.shields.io/badge/Ethereum-Donate-3C3C3D.svg?logo=ethereum&logoColor=white) | `[![Ethereum](https://img.shields.io/badge/Ethereum-Donate-3C3C3D.svg?logo=ethereum&logoColor=white)](#)` |

---

## Scientific & Academic Profiles

| Organization / Platform | Preview | Markdown |
| :--- | :--- | :--- |
| **ORCID iD** | ![ORCID](https://img.shields.io/badge/ORCID-0000--0002--1825--0097-A6CE39.svg?logo=orcid&logoColor=white) | `[![ORCID](https://img.shields.io/badge/ORCID-<ORCID_ID>-A6CE39.svg?logo=orcid&logoColor=white)](https://orcid.org/<ORCID_ID>)` |
| **Google Scholar** | ![Google Scholar](https://img.shields.io/badge/Google%20Scholar-Citations-4285F4.svg?logo=googlescholar&logoColor=white) | `[![Google Scholar](https://img.shields.io/badge/Google%20Scholar-Profile-4285F4.svg?logo=googlescholar&logoColor=white)](https://scholar.google.com/citations?user=<USER_ID>)` |
| **ResearchGate** | ![ResearchGate](https://img.shields.io/badge/ResearchGate-Profile-00CCBB.svg?logo=researchgate&logoColor=white) | `[![ResearchGate](https://img.shields.io/badge/ResearchGate-Profile-00CCBB.svg?logo=researchgate&logoColor=white)](https://www.researchgate.net/profile/<USER>)` |
| **Semantic Scholar** | ![Semantic Scholar](https://img.shields.io/badge/Semantic%20Scholar-Author%20Page-1857B6.svg?logo=semanticscholar&logoColor=white) | `[![Semantic Scholar](https://img.shields.io/badge/Semantic%20Scholar-Profile-1857B6.svg?logo=semanticscholar&logoColor=white)](https://www.semanticscholar.org/author/<AUTHOR_ID>)` |
| **DOI (Digital Object Identifier)** | ![DOI](https://img.shields.io/badge/DOI-10.1000%2F182-blue.svg) | `[![DOI](https://img.shields.io/badge/DOI-<DOI_ENCODED>-blue.svg)](https://doi.org/<DOI>)` |
| **arXiv Preprint** | ![arXiv](https://img.shields.io/badge/arXiv-2303.08774-B31B1B.svg?logo=arxiv&logoColor=white) | `[![arXiv](https://img.shields.io/badge/arXiv-<PAPER_ID>-B31B1B.svg?logo=arxiv&logoColor=white)](https://arxiv.org/abs/<PAPER_ID>)` |
| **PubMed / NCBI** | ![PubMed](https://img.shields.io/badge/PubMed-NCBI-326599.svg?logo=pubmed&logoColor=white) | `[![PubMed](https://img.shields.io/badge/PubMed-PMID%3A<ID>-326599.svg?logo=pubmed&logoColor=white)](https://pubmed.ncbi.nlm.nih.gov/<ID>/)` |
| **bioRxiv** | ![bioRxiv](https://img.shields.io/badge/bioRxiv-Preprint-ED1C24.svg) | `[![bioRxiv](https://img.shields.io/badge/bioRxiv-Preprint-ED1C24.svg)](https://www.biorxiv.org/content/<DOI>)` |
| **medRxiv** | ![medRxiv](https://img.shields.io/badge/medRxiv-Preprint-0072CE.svg) | `[![medRxiv](https://img.shields.io/badge/medRxiv-Preprint-0072CE.svg)](https://medrxiv.org/content/<DOI>)` |
| **Zenodo Archive** | ![Zenodo](https://zenodo.org/badge/DOI/10.5281/zenodo.123456.svg) | `[![Zenodo DOI](https://zenodo.org/badge/DOI/<DOI>.svg)](https://doi.org/<DOI>)` |
| **IEEE Xplore** | ![IEEE](https://img.shields.io/badge/IEEE-Xplore-00629B.svg?logo=ieee&logoColor=white) | `[![IEEE](https://img.shields.io/badge/IEEE-Profile-00629B.svg?logo=ieee&logoColor=white)](https://ieeexplore.ieee.org/author/<AUTHOR_ID>)` |
| **Kaggle Data Science** | ![Kaggle](https://img.shields.io/badge/Kaggle-Profile-20BEFF.svg?logo=kaggle&logoColor=white) | `[![Kaggle](https://img.shields.io/badge/Kaggle-Profile-20BEFF.svg?logo=kaggle&logoColor=white)](https://www.kaggle.com/<USER>)` |
| **Crossref Metadata** | ![Crossref](https://img.shields.io/badge/Crossref-Cited%20By-EF3340.svg?logo=crossref&logoColor=white) | `[![Crossref](https://img.shields.io/badge/Crossref-Indexed-EF3340.svg?logo=crossref&logoColor=white)](https://crossref.org)` |

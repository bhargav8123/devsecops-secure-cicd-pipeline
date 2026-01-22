# DevSecOps Secure CI/CD Pipeline

This project demonstrates a modern, secure CI/CD workflow designed to catch vulnerabilities, hardcoded secrets, and Infrastructure as Code (IaC) misconfigurations early in the development lifecycle.

## 🎯 Goal
Implement a robust DevSecOps pipeline that automatically enforces security policies across application code, container images, and infrastructure code.

## 🛠️ Technology Stack
* **CI/CD Platform:** GitHub Actions
* **Secret Scanning:** [Gitleaks](https://github.com/gitleaks/gitleaks)
* **IaC Scanning:** [tfsec](https://github.com/aquasecurity/tfsec) (Terraform)
* **Container Scanning:** [Trivy](https://github.com/aquasecurity/trivy)
* **Infrastructure:** Terraform (AWS examples)
* **Application:** Node.js (Intentionally Vulnerable)

## 📁 Repository Structure
```
.
├── .github/workflows/
│   └── devsecops-pipeline.yml   # GitHub Actions pipeline definition
├── app/
│   ├── Dockerfile               # Vulnerable Dockerfile
│   ├── package.json             # App dependencies (outdated)
│   └── server.js                # Node app with hardcoded secrets
├── terraform/
│   └── main.tf                  # Insecure AWS infrastructure
└── README.md                    # Project documentation
```

## 🔒 Security Checks Performed
1. **Secret Scanning (Gitleaks):** Scans the repository for hardcoded AWS keys, database passwords, and other sensitive tokens.
2. **IaC Scanning (tfsec):** Analyzes Terraform files for security misconfigurations such as publicly accessible S3 buckets and open Security Groups.
3. **Container Image Scanning (Trivy):** Builds the application's Docker image and scans for OS packages and application dependencies with `CRITICAL` or `HIGH` vulnerabilities.
4. **Slack/Teams Notifications:** (Optional) Configurable step to notify teams of pipeline success or failure.

## 🚀 Pipeline Overview

When code is pushed or a PR is created against the `main` branch, the GitHub Actions pipeline kicks off automatically.

![GitHub Actions Pipeline Execution](file:///C:/Users/Admin/.gemini/antigravity/brain/52e5f39f-e9a1-42e7-826f-ab12ec34bbec/github_actions_pipeline_1776867240997.png)

### 📊 HTML Reporting

For both `tfsec` and `Trivy`, HTML reports are generated and uploaded as pipeline artifacts. This allows security teams and developers to easily view and prioritize the discovered vulnerabilities.

![Trivy Scan HTML Report](file:///C:/Users/Admin/.gemini/antigravity/brain/52e5f39f-e9a1-42e7-826f-ab12ec34bbec/trivy_scan_report_1776867258567.png)

## ⚙️ Configuration & Notifications
To enable real Slack or Microsoft Teams notifications:
1. Go to your repository settings on GitHub.
2. Navigate to **Secrets and variables > Actions**.
3. Create a new repository secret named `SLACK_WEBHOOK_URL` containing your webhook URI.
4. Uncomment the notification block in `.github/workflows/devsecops-pipeline.yml`.

## ⚠️ Disclaimer
This repository contains deliberately vulnerable code and infrastructure configurations for educational and demonstration purposes. Do not deploy this code to a production environment.

# GitHub Workflows

## Overview
This directory contains the GitHub Actions workflows for automating the CI/CD pipelines of the Asset Management Application. These workflows ensure code quality, automate testing, and deploy the application to the appropriate environments.

---

## Directory Structure
- `backend.yml`: Workflow for backend testing and deployment.
- `frontend.yml`: Workflow for frontend testing and deployment.

---

## Workflow Details

### Backend Workflow
- **Trigger**: Push to `main` branch.
- **Steps**:
  1. Checkout code.
  2. Set up PHP environment.
  3. Install dependencies.
  4. Run tests.
  5. Deploy to production.

### Frontend Workflow
- **Trigger**: Push to `main` branch.
- **Steps**:
  1. Checkout code.
  2. Set up Node.js environment.
  3. Install dependencies.
  4. Run tests.
  5. Build and deploy.

---

## Best Practices
- Use environment secrets for sensitive data.
- Keep workflows modular and reusable.
- Use caching to speed up builds.

---

## Contact
For any questions or issues, please contact the repository maintainers.
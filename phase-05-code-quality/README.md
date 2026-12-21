# Phase 05 — Code Quality

## Tools
- SonarQube Community Edition
- SonarScanner CLI
- Python 3.12, pip and pytest
- Maven (installed on EC2, not used to build this Flask application)

## Implementation
- SonarQube deployed using Docker with persistent volumes.
- SonarScanner CLI configured.
- Python Flask source analyzed by SonarQube.
- Quality Gate configured and verified.
- SonarQube analysis integrated with Jenkins.
- Python dependencies use pip; unit tests use pytest.

**Build clarification:** Maven is not used to build or package this Python/Flask app. Docker packages the application after Python dependency and test validation.

Project key: enterprise-devops-app  
Recorded Quality Gate: Passed.

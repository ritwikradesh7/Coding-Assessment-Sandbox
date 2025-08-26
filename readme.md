# Coding Assessment Sandbox using Redis+Celery
## 📌Overview
This project is a secure Docker-based sandbox for executing user-submitted code and automatically grading it. It is designed for online coding platforms, educational institutions, and interview assessments where code needs to be executed in isolation with predefined input/output checks.

The system ensures safe execution, prevents malicious code from affecting the host machine, and provides an automated grading mechanism against expected outputs.

## ⚙️Tech Stack
**Backend**: Python (grading, sandbox orchestration)  
**Containerization**: Docker (isolated execution environment)  
**Frontend**: React (for writing, submitting, and viewing code execution results)  
**Shell Scripts**: Bash (execution control inside containers)  

## 🛠️Methodology
User writes code in the Monaco Editor (React Frontend).  
Frontend sends code to backend API.  
Backend saves code as user_code.py and triggers Docker container.  
Docker container executes run_code.sh, feeding input.txt and capturing output.  
Grading system (grading.py) compares outputs and returns pass/fail with score.  
Frontend displays results (output, pass/fail, execution errors if any).  

## ✨Features
Secure isolated execution using Docker  
Automated grading with expected outputs  
Monaco Editor integration for real-time coding  
Error handling for runtime/compilation issues  
Scalable architecture for multiple users  

## 🚀Getting Started
1. **Clone the repository**  
```bash
git clone (git link)
cd (file location)
```

2. **Build the Docker image**
```bash
docker build -t code-sandbox .
```

3. **Run the container**
```bash
docker run --rm -v $(pwd):/app code-sandbox
```

4. **Frontend**
```bash
npm install
npm start
```

## 🤝Contributing
Contributions, issues, and feature requests are welcome!
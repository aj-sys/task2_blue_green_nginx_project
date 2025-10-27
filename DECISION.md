# Decision & Thought Process – Blue/Green Nginx Deployment

### 🎯 Objective
The goal was to build a lightweight Blue/Green deployment system using Nginx and Docker Compose that simulates real-world DevOps deployments with minimal configuration.

---

### 🧩 Key Decisions

1. **Containerization with Docker**
   - Used Docker Compose for managing multiple containers (Blue, Green, and Nginx) easily.
   - Ensured each app container runs independently and can be switched using Nginx upstreams.

2. **Nginx as Load Balancer**
   - Configured Nginx to route traffic to either Blue or Green environment.
   - Simplified switching with a single line in the `conf.template` file, ensuring zero downtime deployment.

3. **Environment Variables**
   - `.env.example` was used to manage configuration securely.
   - The real `.env` file is excluded from GitHub to protect credentials.

4. **Error Simulation**
   - Added a Chaos endpoint (`/chaos/start?mode=error`) to simulate app errors and test Blue/Green failover.

5. **Lightweight & Reproducible**
   - Avoided complex CI/CD tools (like Jenkins or GitLab CI) for this task.
   - Focused on a setup that can be built and run locally using simple commands.

---

### 🧠 Thought Process
The approach mirrors modern DevOps practices — emphasizing **automation**, **resilience**, and **simplicity**.  
By running both environments (Blue & Green) simultaneously, we can deploy updates with no service interruption and quickly roll back if needed.

---

### ✅ Outcome
- Successful setup of Blue/Green environments behind Nginx.
- Seamless switching between app versions.
- Simple command-based workflow that developers can easily reproduce.


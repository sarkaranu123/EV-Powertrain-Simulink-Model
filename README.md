# Forward-Looking Real-Time EV Powertrain Model (Nissan LEAF)

A real-time forward-looking simulation model of a **Nissan LEAF Permanent Magnet Synchronous Motor (PMSM)** electric vehicle powertrain built in **MATLAB & Simulink**, developed during my Summer Research Internship at the **SMART Lab, Department of Engineering Design, IIT Madras**.

---

### 🎯 Project Objectives
* Model longitudinal vehicle dynamics and powertrain energy flow in a forward-looking architecture.
* Implement closed-loop **PID speed control** to track standard and custom drive cycles.
* Evaluate motor torque, battery State of Charge (SoC), and energy consumption across **multi-gradient road profiles**.

---

### ⚙️ System Architecture
1. **Driver Model (PID Controller):** Computes accelerator and brake pedal commands from velocity tracking error ($v_{\text{ref}} - v_{\text{actual}}$).
2. **Powertrain & PMSM Drive:** Translates torque demands into motor torque-speed operating points subject to peak torque and power limits.
3. **Transmission & Final Drive:** Models single-speed gear reduction and driveline efficiency.
4. **Longitudinal Vehicle Dynamics:** Accounts for aerodynamic drag, rolling resistance, inertial acceleration, and road grade forces ($mg\sin\theta$).
5. **Battery Pack Subsystem:** Tracks terminal voltage, current draw, regenerative braking recovery, and State of Charge (SoC).

---

### 📂 Repository Structure
* `*.slx` — Main Simulink forward-looking EV powertrain model
* `*.m` — Vehicle parameters, motor efficiency maps, and drive-cycle initialization scripts
* `results/` — Simulation plots (velocity tracking, motor operating points, SoC vs. grade)

---

### 🚀 How to Run
1. Clone or download this repository to your local machine.
2. Open **MATLAB** and navigate to the project folder.
3. Run the initialization script (`*.m`) to load the Nissan LEAF vehicle and motor parameters into the workspace.
4. Open the `.slx` file in **Simulink** and click **Run**.

---

### 👨‍💻 Author
**Anubhab Sarkar**  
B.Tech Mechanical Engineering Undergraduate, IIEST Shibpur  
Summer Research Intern (May–June 2026), SMART Lab, IIT Madras

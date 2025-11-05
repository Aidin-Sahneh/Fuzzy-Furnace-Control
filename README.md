# Fuzzy Logic Control for an Electric Furnace

[![MATLAB](https://img.shields.io/badge/MATLAB-R2023a-blue?logo=mathworks)](https://www.mathworks.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A Mamdani-type Fuzzy Inference System (FIS) designed in MATLAB to control the temperature of a simulated electric furnace. This project was developed as the final exam project for an Introductory To Artificial Intelligence course.

![Furnace Temperature Response](Images/furnace_temperature_plot.png)

---

## Project Overview

This project implements a complete fuzzy logic control system to regulate the temperature of an electric furnace. The system is modeled by two first-order differential equations representing the temperature excess of the furnace jacket ($x_1$) and the interior ($x_2$).

The goal is to design a stable and robust controller that drives the system from a "cold" initial state ($x_1(0)=80^\circ C$, $x_2(0)=85^\circ C$) to a stable equilibrium setpoint.

### Solution Approach

The controller is a **Mamdani-type Fuzzy Inference System** implemented using the MATLAB Fuzzy Logic Toolbox.

* **Inputs:** `x1_Jacket` (Jacket Temp. Excess), `x2_Interior` (Interior Temp. Excess)
* **Output:** `u_Heat` (Control Heat Input)
* **Knowledge Base:** The controller uses 3 membership functions (Low, Medium, High) for each variable and a comprehensive **8-rule** knowledge base to map the system's state to a control action.
* **Inference & Defuzzification:** The system uses standard 'min' for AND, 'max' for Aggregation, and **'centroid'** for defuzzification.

---

## How to Run the Simulation

1.  **Requirements:**
    * MATLAB (tested on R2023a)
    * MATLAB Fuzzy Logic Toolbox™

2.  **Instructions:**
    1.  Clone or download this repository.
    2.  Open the `MATLAB_Code/` directory.
    3.  Ensure both `run_simulation.m` and `furnaceController.fis` are in the same path.
    4.  Run the `run_simulation.m` script from the MATLAB command window or editor.

---

## Simulation Results

Running the script will generate two figure windows showcasing the controller's performance:

1.  **Figure 1: Time-Domain, Control Input, and State-Space**
    * **Furnace Temperature Over Time:** Demonstrates the system's response. Both $x_1$ and $x_2$ rapidly converge to the stable equilibrium point (the implicit setpoint of $\approx 210^\circ C$) with minimal overshoot.
    * **Control Input Over Time:** Shows the controller's output $u(t)$. It begins with an aggressive heating action and settles into a stable "chatter" to maintain the setpoint, counteracting heat loss.
    * **State-Space Trajectory:** Visually confirms system stability, showing the trajectory from the initial state (80, 85) to the final equilibrium point, with no limit cycles.

2.  **Figure 2: Fuzzy Control Surface**
    * A 3D visualization of the controller's complete logic, mapping all possible $(x_1, x_2)$ inputs to a corresponding control output $u$. This surface's non-linear shape is a direct result of the fuzzy rule base.

---

## Repository Structure

```

Fuzzy-Furnace-Control/
│
├── MATLAB_Code/
│   ├── run_simulation.m
│   └── furnaceController.fis
│
├── Documentation/
│   ├── AidinSahneh-FinalProject-Solution.pdf  
│   ├── Final-Exam-Project.pdf                  
│
├── Images/
│   └── furnace_temperature_plot.png           
│
└── README.md
```

---

## License

This project is licensed under the MIT License - see the `LICENSE` file for details.

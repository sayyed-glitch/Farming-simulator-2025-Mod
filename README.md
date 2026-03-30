# Game Engine Logic & Physics Validator
**Lead Developer / QA Engineer:** [Sayyed Glitch](https://github.com/sayyed-glitch) (Zaid Sayyed)

## 🛠️ Overview
This project is a **Technical Demonstration** of game engine logic and physics manipulation. Originally developed for *Farming Simulator 2025*, this module serves as a case study in **Asynchronous State Persistence**, **Input Buffer Management**, and **Memory-Safe Physics Manipulation**.

This repository showcases my transition from **Pharmaceutical Quality Control (QC)** to **Game Quality Assurance (QA)**, applying high-stakes precision documentation to technical game systems.

---

## 🚀 Key Technical Features

### 1. Physics Constant Stress Testing (Anti-Gravity)
The module identifies and modifies the engine's internal **Gravity Constants** in real-time. This is used to validate engine stability under extreme values and to test collision detection in low-gravity "edge case" scenarios.

### 2. Precision Logic Injection
Hooks into the game's mission management system to inject or deduct currency values. It validates that the engine's internal memory pointers update correctly without causing state desynchronization.

### 3. Input Buffer & Throttle Management
To prevent overflow and race conditions, the tool implements a **100ms logic throttle**. This ensures that rapid user inputs are queued and processed safely by the engine's update cycle.

---

## 🕹️ Test Protocols (In-Game)
| Command | Action | Technical Validation |
| :--- | :--- | :--- |
| `CTRL + ALT + G` | **Physics Toggle** | Validates Gravity Constant Manipulation |
| `CTRL + ALT + 0` | **Credit Inject** | Validates +1M Memory Offset |
| `CTRL + ALT + 9` | **Debit Deduction** | Validates -1M Memory Offset |
| `Key Hold` | **Stress Test** | Validates 10Hz Input Throttling |

---

## 📁 Technical File Structure
- **[MoneyTool.lua](MoneyTool.lua)**: Core logic engine, featuring memory safety checks, physics hooks, and input protocol mapping.
- **[modDesc.xml](modDesc.xml)**: Metadata and metadata validation for mod loading.
- **[icon.dds](icon.dds)**: Custom graphical asset for UI identification.

---

## 🎓 Portfolio Context
This project demonstrates the "Hacker Spirit" mentioned in my resume:
- **Memory Manipulation:** Identifying and modifying hex values for currency and gravity.
- **Hardware/Engine Optimization:** Probing engine boundaries to find stability limits.
- **Documentation:** Providing clear, technical specifications for every line of code.

**Sayyed Glitch — Quality is not an act, it is a habit.**

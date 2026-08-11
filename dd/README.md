# Digital Door Lock Using Verilog HDL

## 1. Project Overview

The Digital Door Lock is a password-based electronic locking system designed using Verilog HDL.

The system allows a user to enter a predefined digital password. If the entered password matches the stored password, the door is unlocked. If the password is incorrect, the door remains locked.

The project also includes an attempt counter. After three consecutive incorrect password attempts, the system activates an alarm and temporarily locks the system.

The design is verified using a Verilog testbench and can be simulated using Icarus Verilog, ModelSim, QuestaSim, or other Verilog simulation tools.

---

## 2. Objectives

The main objectives of this project are:

* Design a digital door lock using Verilog HDL.
* Store a predefined password.
* Accept a user password.
* Compare the entered password with the stored password.
* Unlock the door when the password is correct.
* Keep the door locked when the password is incorrect.
* Count incorrect attempts.
* Activate an alarm after three incorrect attempts.
* Verify the design using a testbench.
* Generate simulation waveforms.

---

## 3. Features

The system provides:

* 4-bit password input
* 4-bit stored password
* Password comparison
* Door unlock output
* Door lock output
* Wrong password indication
* Attempt counter
* Alarm after three wrong attempts
* Reset functionality
* FSM-based control
* Simulation support

---

## 4. System Inputs

| Input      |  Width | Description                   |
| ---------- | -----: | ----------------------------- |
| `clk`      |  1 bit | System clock                  |
| `reset`    |  1 bit | Resets the lock               |
| `enter`    |  1 bit | Indicates password submission |
| `password` | 4 bits | User-entered password         |

---

## 5. System Outputs

| Output          | Width | Description                    |
| --------------- | ----: | ------------------------------ |
| `unlock`        | 1 bit | Indicates door is unlocked     |
| `alarm`         | 1 bit | Indicates three wrong attempts |
| `wrong_attempt` | 1 bit | Indicates incorrect password   |
| `locked`        | 1 bit | Indicates door is locked       |

---

## 6. Password

For this demonstration, the predefined password is:

```text
1010
```

Therefore:

```text
Correct password = 1010
```

If the user enters:

```text
1010
```

the door is unlocked.

If the user enters another value, the password is rejected.

---

## 7. Working Principle

The user enters a 4-bit password and activates the `enter` signal.

The controller compares the entered password with the stored password.

### Correct password

```text
password = 1010
```

Result:

```text
unlock = 1
locked = 0
alarm = 0
```

### Incorrect password

For example:

```text
password = 1100
```

Result:

```text
unlock = 0
locked = 1
wrong_attempt = 1
```

The incorrect attempt counter is increased.

### Three incorrect attempts

After three consecutive incorrect attempts:

```text
alarm = 1
```

The door remains locked.

---

## 8. Finite State Machine

The controller uses the following states:

```text
IDLE
CHECK
UNLOCK
ERROR
ALARM
```

### IDLE

The system waits for a password submission.

### CHECK

The entered password is compared with the stored password.

### UNLOCK

The password is correct and the door is unlocked.

### ERROR

The password is incorrect and the attempt counter is increased.

### ALARM

Three incorrect attempts have occurred, so the alarm is activated.

---

## 9. State Diagram

```text
                    +------+
                    | IDLE |
                    +--+---+
                       |
                    ENTER
                       |
                       v
                  +---------+
                  |  CHECK  |
                  +----+----+
                       |
              +--------+--------+
              |                 |
          Correct             Wrong
              |                 |
              v                 v
         +---------+        +---------+
         | UNLOCK  |        |  ERROR  |
         +---------+        +----+----+
                                 |
                           Attempts >= 3
                                 |
                                 v
                            +---------+
                            |  ALARM  |
                            +---------+

```

---

## 10. Block Diagram

```text
              +----------------+
              | Password Input |
              +-------+--------+
                      |
                      v
              +----------------+
              | Password       |
              | Comparator     |
              +-------+--------+
                      |
                      v
              +----------------+
              |      FSM       |
              | Door Controller|
              +---+--------+---+
                  |        |
                  v        v
             +---------+ +---------+
             |  Door   | |  Alarm  |
             | Unlock  | | Control |
             +---------+ +---------+
                  |
                  v
             +---------+
             |  Door   |
             |  Lock   |
             +---------+
```

---

## 11. Password Verification

The stored password is:

```text
1010
```

Example:

| Entered Password | Result |
| ---------------- | ------ |
| `1010`           | Unlock |
| `0000`           | Wrong  |
| `1111`           | Wrong  |
| `1100`           | Wrong  |
| `1001`           | Wrong  |

After three wrong attempts, the alarm becomes active.

---

## 12. Test Cases

| Test | Password | Expected Result |
| ---- | -------- | --------------- |
| 1    | `1010`   | Unlock          |
| 2    | `0000`   | Wrong           |
| 3    | `1111`   | Wrong           |
| 4    | `0101`   | Wrong + Alarm   |
| 5    | Reset    | Lock system     |

---

## 13. Simulation

The design can be simulated using:

* Icarus Verilog
* GTKWave
* ModelSim
* QuestaSim

Compile:

```bash
iverilog -o door_lock_sim src/digital_door_lock.v testbench/tb_digital_door_lock.v
```

Run:

```bash
vvp door_lock_sim
```

Open waveform:

```bash
gtkwave waveform.vcd
```

---

## 14. Expected Simulation

Example:

```text
RESET
Door Locked

PASSWORD = 1010
Correct Password
Door Unlocked

PASSWORD = 0000
Wrong Password
Door Locked

PASSWORD = 1111
Wrong Password
Door Locked

PASSWORD = 0101
Third Wrong Attempt
Alarm Activated
Door Locked
```

---

## 15. Applications

The concept can be used in:

* Home security systems
* Office doors
* Laboratory access systems
* Locker systems
* Server rooms
* Electronic cabinets
* Security gates
* Access-control systems

---

## 16. Advantages

* Simple digital design
* Password-based security
* Easy to simulate
* Low hardware complexity
* FSM-based implementation
* Easy to modify
* Suitable for FPGA implementation

---

## 17. Future Improvements

The project can be extended by adding:

* 4x4 keypad
* LCD display
* RFID authentication
* Fingerprint sensor
* One-time password
* Multiple users
* Password change facility
* Automatic lock after timeout
* Buzzer
* Real electronic lock
* FPGA implementation

---

## 18. Conclusion

The Digital Door Lock project demonstrates how Verilog HDL can be used to design a simple password-based security system.

The system compares a user-entered password with a predefined password. A correct password unlocks the door, while incorrect passwords keep the door locked. After three incorrect attempts, an alarm is activated.

The complete design is verified using a Verilog testbench and can be analyzed using simulation waveforms.

This project provides a basic foundation for developing a real FPGA-based electronic security system.

---

## 19. Author

**Digital Door Lock Using Verilog HDL**

Digital Hardware Design Project

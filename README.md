# Scalar V/f Induction Motor Drive for Electric Traction

A MATLAB/Simulink project exploring scalar voltage/frequency control of a squirrel-cage induction motor, with low-frequency voltage boost, PI speed feedback and three-phase sinusoidal PWM (SPWM). The model demonstrates a drive-control concept relevant to electric traction; it does not include a vehicle dynamics model or hardware validation.

**Authors:** Ghassen SAIDANE and Alaya CHOUAIEB
**Academic supervisor:** Prof. Adel Khedher

## Project files

- [`commande.slx`](commande.slx) — Simulink drive model.
- [`definitions.m`](definitions.m) — MATLAB workspace parameters used by model blocks.
- [`results/`](results/) — selected screenshots supplied with the project. They are visual records, not raw simulation data.

## System architecture

The model connects speed feedback to a scalar frequency reference, applies the U/f voltage law, generates three phase references, and compares them with a triangular carrier to form bridge gate pulses. A three-arm IGBT/diode bridge supplies the induction machine. The model exposes rotor speed, electromagnetic torque, stator currents, voltages and PWM signals through scopes.

![Overall Simulink system architecture](results/simulink-system-architecture.png)

## Control implementation

### Scalar V/f and low-frequency boos

The U/f subsystem combines a linear voltage/frequency term (`K_uf = Vn_pk / f_n`) with a scalar low-frequency compensation path. The boost gain is parameterized as `K_comp = Rs * sqrt(2) * I_boost`; saturation blocks limit compensation and modulation commands. This is scalar voltage boost, not vector `Rs*Is` compensation.

The saved `U0` Constant block has no explicit `Value` entry in the model XML. Confirm its effective value in MATLAB before interpreting the boost contribution. No low-speed flux or torque performance is claimed.

### PI speed feedback

A continuous-time PI block uses `Kp_PI = 0.025` and `Ki_PI = 0.2` from `definitions.m`. Its output participates in the frequency/slip-reference path. The saved PI block has no output saturation or anti-windup enabled, so the README does not characterize its transient performance quantitatively.

### Three-phase SPWM

Three sinusoidal references are separated by 120° and compared with a triangular carrier. The comparison signals form the bridge commands; complementary signals are generated for the other switch devices.

![Three-phase sinusoidal references](results/three-phase-reference-waveforms.png)

![SPWM gate-pulse waveforms](results/spwm-gate-pulses.png)

## Model parameters

Values are transcribed from `definitions.m` and the induction-machine mask in `commande.slx`.

| Parameter | Value |
|---|---:|
| DC link `Vdc` | 650 V |
| Machine rating | 18.45 kW, 400 V, 50 Hz |
| Carrier frequency `f_p` | 2 kHz |
| Carrier amplitude `V_p` | 10 |
| Modulation reference limit `V_ref` | 8 |
| Stator resistance `Rs` | 0.5968 Ω |
| Boost current parameter `I_boost` | 15 A |
| Rotor resistance / leakage inductance | 0.6258 Ω / 5.473 mH |
| Stator leakage inductance | 0.3495 mH |
| Magnetizing inductance | 35.4 mH |
| Pole pairs | 2 |
| Inertia `J` / friction `F` | 0.05 kg·m² / 0.005879 |
| PI gains `Kp_PI` / `Ki_PI` | 0.025 / 0.2 |

Saved simulation configuration: 0.6 s stop time, `ode15s` solver, maximum step `1e-6 s`, relative tolerance `1e-3`. The parameter script also defines `omega_ref`, `f_ref`, and derived speed values; not every script variable is necessarily consumed by an active block.

## Supplied simulation screenshots

The images below were selected from the source `resultat` folder and copied without alteration. They show the displayed traces only. No raw time-series data, metric extraction, or association to a specific saved model revision was supplied; no performance values are inferred from them.

### Speed reference and measured response

![Rotor speed and reference profile](results/speed-reference-tracking.png)

### Stator currents

![Three stator-current traces](results/stator-current-waveforms.png)

### Electromagnetic torque

![Electromagnetic torque trace](results/electromagnetic-torque.png)

## Reproduce the simulation

1. Use MATLAB/Simulink with Simscape Electrical Specialized Power Systems support for the model's `powergui`, Universal Bridge, machine and measurement blocks. The saved scope configuration indicates a MATLAB R2024a-era model; other releases may upgrade blocks or affect compatibility.
2. Set MATLAB's current folder to this repository root.
3. Run the parameter script and simulate the model:

   ```matlab
   run('definitions.m');
   open_system('commande.slx');
   sim('commande');
   ```

4. Review the model scopes for speed, torque, stator currents, voltages and PWM signals. The model's saved stop time and solver settings are listed above.

`definitions.m` is the external parameter dependency. The model also depends on the installed Simulink and Specialized Power Systems libraries. No separate result data files or generated code are included. This release was assembled without launching MATLAB; reproduction should be confirmed in the target MATLAB installation.

## Scope and limitations

- The model and parameter script are the release's sources of truth. Some ancillary source notes refer to other filenames and parameter sets and are not included.
- `commande.slx.original` has a different SHA-256 hash from `commande.slx`; it is an alternate/backup model and is not included.
- The result screenshots are qualitative, and their model revision is not identified.
- No hardware validation is documented. No license is included.

## Authors

- Ghassen SAIDANE
- Alaya CHOUAIEB

**Supervisor:** Prof. Adel Khedher

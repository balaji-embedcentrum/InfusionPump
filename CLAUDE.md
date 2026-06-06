# CLAUDE.md — Infusion Pump MBSE Project

This repository is a **Model-Based Systems Engineering (MBSE) digital twin** of an
electronic **infusion pump**, written entirely in **Sylang**. It is a medical-device example
developed to **IEC 62304 Safety Class C** with risk management per **ISO 14971** and
electrical safety / essential performance per **IEC 60601-1 / IEC 60601-2-24**.

It is one of a family of Sylang demo projects (automotive / aerospace / medical). The other
medical sibling is the `Ventilator` project; the automotive/aerospace siblings use ISO 26262 /
ARP4754A.

> **Safety levels:** Sylang's `safetylevel` enum supports `ASIL-A..D` and `SIL-1..4`. The IEC
> 62304 software safety class is mapped to SIL here: **Class C → SIL-3**, Class B → SIL-2. The
> actual class is carried in `compliance` and `tags`.

## How to read this project

Folders are numbered for top-to-bottom flow and named with the medical-device process areas:

| Folder | Area | Contents |
|---|---|---|
| `InfusionPumpProductLine.ple` (root) | — | Product-line root (one per project) |
| `01_PLE_ProductLine/` | — | Feature model, variants (ICU/ward/ambulatory), generated config |
| `02_UserNeeds_ClinicalRequirements/` | Design input | Clinical user needs + regulatory requirements, stakeholder use cases |
| `03_SystemRequirements/` | SYS | System requirements (refine the user needs / regulatory reqs) |
| `04_SystemArchitecture/` | SYS | Functions, system block, interfaces, use cases, operating states, spec |
| `05_ISO14971_RiskManagement/` | ISO 14971 | Intended use, hazard analysis, risk control objectives, risk control measures, system FMEA, fault trees, dashboard |
| `06_Subsystems/` | IEC 62304 / IEC 60601 | Seven subsystems; each with `.blk/.req/.ifc/.flr` and an `IEC62304.*` / `IEC60601.*` split |
| `07_Verification/` | V&V | System V&V + IEC 62304 software verification suites |
| `08_ProjectManagement/` | — | Agents + a brief sprint summary (snapshot — not maintained live) |
| `sylang-help/` | — | Sylang language reference (boilerplate) |

The seven subsystems are: **PumpController, SafetyMonitor, FluidSensors, PumpMechanism,
UserInterface, Communication, PowerManagement**. Subsystems with software (PumpController,
SafetyMonitor, UserInterface, Communication) carry `IEC62304.*` and `IEC60601.*` subfolders;
hardware-only subsystems carry only `IEC60601.*`.

## Requirement layers and traceability

```
User Needs + Regulatory (design input, reqtype stakeholder/compliance)
        │  refinedfrom
        ▼
System requirements (SYS)  ──implements──►  System functions
        │  refinedfrom                            │ allocatedto
        ▼                                         ▼
Subsystem requirements (06_Subsystems)       Subsystem blocks
        │  refinedfrom
        ▼
Software (IEC 62304) + Hardware (IEC 60601) requirements
        │  (verification)
        ▼
Test cases ── satisfies ──► requirements
```

The ISO 14971 thread: `InfusionPumpIntendedUse.itm` → `InfusionPumpHazards.haz` →
`InfusionPumpRiskControls.sgl` (risk control objectives) → safety requirements
(`meets ref safetygoal`) → `RiskControlMeasures.sam`, with the system FMEA + subsystem FMEAs
feeding the fault trees (`Overinfusion.fta`, `AirEmbolism.fta`).

## Key safety concept

A **two-channel** architecture: the PumpController is the delivery channel and the
**SafetyMonitor is an independent channel** that cross-checks delivered dose and can stop the
pump. Air embolism and free-flow are mitigated by **independent hardware/sensor barriers**
(air-in-line sensor, anti-free-flow mechanism). The drug library (DERS) prevents programming
errors. The common safe state is **stop infusion and alarm**. The fault trees show over-infusion
and air embolism require two independent failures (AND gates).

## Sylang conventions

- 2-space indentation, no tabs; one `hdef` per file with the identifier matching the filename stem.
- Every cross-file reference is `ref <type> <Name>` with a matching `use <type> <Name>`; identifiers are globally unique (note: the clinician-UI *feature* is `ClinicianUI` to avoid colliding with the `UserInterface` *block*).
- `.vcf` is generated from a `.vml` (here `SyringePump_ICU.vml`); in a `.blk` the only nested `def` is `def characteristic`.

See `sylang-help/SYLANG_COMPLETE_REFERENCE.md` for the full language reference.

## Validating

```
node packages/cli/dist/cli.js parse .   # symbol counts (parse check)
node packages/cli/dist/cli.js trace .   # traceability
```

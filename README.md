# Infusion Pump — Sylang MBSE Digital Twin

A complete **Model-Based Systems Engineering** model of an electronic **infusion pump**,
authored in [Sylang](https://github.com/balaji-embedcentrum/sylang). It demonstrates a full
medical-device development to **IEC 62304 Safety Class C** with risk management per **ISO 14971**
and **IEC 60601-1 / IEC 60601-2-24** essential performance — from clinical user needs down to
software/hardware requirements and verification — all cross-referenced into one connected
digital twin.

Part of a family of Sylang demo projects spanning **automotive, aerospace, and medical**
domains. (IEC 62304 Class C is mapped to Sylang's `SIL-3` safety level.)

## What's modeled

- **Product line** with three variants — ICU Syringe Pump (Class C, connected), Large-Volume
  Ward Pump (Class C), Ambulatory Pump (Class B, standalone).
- **Design-input layer** — clinical user needs and regulatory requirements (IEC 62304, ISO
  14971, IEC 60601-1/-2-24/-1-8, IEC 62366-1, FDA 21 CFR 820, EU MDR).
- **System layer** — system requirements, functions, the system block, interfaces, operating
  states, and use cases.
- **Risk management (ISO 14971)** — intended use, hazard analysis, five risk control
  objectives, risk control measures (independent dose monitor, air-in-line, anti-free-flow,
  alarms, safe-stop), system FMEA, and fault trees for over-infusion and air embolism.
- **Seven subsystems** — PumpController, SafetyMonitor, FluidSensors, PumpMechanism,
  UserInterface, Communication, PowerManagement — with an IEC 62304 software / IEC 60601
  hardware split where applicable.
- **Verification** — system V&V and IEC 62304 software verification suites.

## Structure

Organized by medical-device process area (`01_PLE_…`, `02_UserNeeds_…`, `05_ISO14971_…`, …). See
[CLAUDE.md](CLAUDE.md) for the full folder map, traceability flow, and Sylang conventions.

## Key safety concept

A two-channel architecture (delivery controller + independent safety monitor) with layered
independent barriers (air-in-line sensor, anti-free-flow mechanism, drug-library DERS). The safe
state is to stop infusion and alarm. The fault trees show the dominant hazards (over-infusion,
air embolism) require two independent failures.

## Tooling

Open the folder in **Sylang Studio**, or validate from the `sylang-core` CLI:

```
node packages/cli/dist/cli.js parse .
```

## License

Demonstration content for the Sylang MBSE toolchain.

hdef specification InfusionPumpSystemSpec
  name "Infusion Pump — System Specification"
  description """
    Reactive system specification for the infusion pump, generated from the Sylang MBSE model.
    Covers user needs, architecture, functions, traceability, and the ISO 14971 risk management.
    """
  owner "Systems Engineering Team"
  version "1.0"

  def section Overview
    name "1. System Overview"
    description "Architecture, states, and use cases"

    def spec ArchitectureOverview
      name "System Architecture"
      description "Decomposition into seven subsystems"
      source "InfusionPump.blk"

    def diagram SystemBlockDiagram
      name "System Block Diagram"
      description "Hierarchical block decomposition"
      source "InfusionPump.blk"

    def diagram StateDiagram
      name "Operating States"
      description "Operating-state machine"
      source "InfusionPumpStates.smd"

    def diagram UseCaseDiagram
      name "Operational Use Cases"
      description "Actors and use cases"
      source "InfusionPumpUseCases.ucd"

  def section UserNeeds
    name "2. User Needs and Regulatory Requirements"
    description "Clinical user needs and regulatory requirements"

    def table UserNeedsTable
      name "User Needs"
      description "Clinical user needs"
      source "../02_UserNeeds_ClinicalRequirements/UserNeeds.req"
      orderby identifier asc
      columns identifier, name, safetylevel, status

    def table RegTable
      name "Regulatory Requirements"
      description "Standards and regulatory requirements"
      source "../02_UserNeeds_ClinicalRequirements/RegulatoryRequirements.req"
      orderby identifier asc
      columns identifier, name, safetylevel, status

  def section SystemRequirements
    name "3. System Requirements"
    description "System requirements"

    def table FunctionalReqTable
      name "Functional Requirements"
      description "System functional requirements"
      source "../03_SystemRequirements/InfusionPumpSystemRequirements.req"
      where reqtype = functional
      orderby identifier asc
      columns identifier, name, description, status, safetylevel

    def table SafetyReqTable
      name "Safety Requirements (SIL-3)"
      description "Safety-critical requirements"
      source "../03_SystemRequirements/InfusionPumpSystemRequirements.req"
      where safetylevel = SIL-3
      orderby identifier asc
      columns identifier, name, description, safetylevel, verificationcriteria

  def section Architecture
    name "4. Functional Architecture"
    description "System functions and allocation"

    def table FunctionTable
      name "System Functions"
      description "Functional decomposition with allocation and safety level"
      source "InfusionPumpFunctions.fun"
      orderby identifier asc
      columns identifier, name, safetylevel, functiontype

    def spec InterfaceOverview
      name "System Interfaces"
      description "Signals, operations, datatypes, parameters"
      source "InfusionPumpInterfaces.ifc"

  def section RiskManagement
    name "5. Risk Management (ISO 14971)"
    description "Intended use, hazards, risk controls, FMEA, fault trees"

    def spec IntendedUse
      name "Intended Use / Item Definition"
      description "Device boundary and operating modes"
      source "../05_ISO14971_RiskManagement/InfusionPumpIntendedUse.itm"

    def table RiskControlTable
      name "Risk Control Objectives"
      description "Risk control objectives (safety goals) with SIL"
      source "../05_ISO14971_RiskManagement/InfusionPumpRiskControls.sgl"
      orderby identifier asc
      columns identifier, name, safetylevel

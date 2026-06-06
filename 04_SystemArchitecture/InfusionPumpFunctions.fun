use featureset InfusionPumpFeatures
use configset InfusionPumpFeatures_Config
use interfaceset InfusionPumpInterfaces
use block PumpController
use block SafetyMonitor
use block FluidSensors
use block PumpMechanism
use block UserInterface
use block Communication
use block PowerManagement

hdef functionset InfusionPumpFunctions
  name """Infusion Pump System Functions"""
  description """
    System-level functional decomposition of the infusion pump: dose/flow control, fluid-path
    monitoring (air-in-line, occlusion, flow), the independent dose-error monitor, alarm
    management, safe-state control, drug-library (DERS), the user interface, communication, and
    power. Each function is allocated to a subsystem, traced to features, and wired to interfaces.
  """
  owner """System Architecture Team"""
  safetylevel SIL-3
  tags "infusion-pump", "system-functions", "IEC-62304-Class-C"

  def function InfusionControl
    name """Infusion Control"""
    description """Core control of fluid delivery to the programmed dose/rate; arbitrates continuous and bolus delivery."""
    owner """Controls Team"""
    level system
    safetylevel SIL-3
    functiontype solution
    needs ref signal ProgrammedDose
    provides ref operation InfusionControlOp
    provides ref signal FlowRateCommand
    enables ref feature InfusionDelivery
    allocatedto ref block PumpController
    decomposesto ref function FlowRateControl

  def function FlowRateControl
    name """Flow Rate Control"""
    description """Closed-loop control of the pump motor to achieve the commanded flow rate."""
    owner """Controls Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal FlowRateCommand
    needs ref signal PumpPosition
    provides ref signal MotorCommand
    enables ref feature PumpingMechanism
    allocatedto ref block PumpController
    decomposedfrom ref function InfusionControl

  def function DoseRateCalculation
    name """Dose Rate Calculation"""
    description """Computes the flow rate from the programmed dose, concentration, and patient weight, within drug-library limits."""
    owner """Controls Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal DoseLimits
    provides ref signal ProgrammedDose
    enables ref feature InfusionDelivery
    allocatedto ref block PumpController

  def function AirInLineDetection
    name """Air-in-Line Detection"""
    description """Ultrasonic detection of air bubbles in the fluid line to prevent air embolism."""
    owner """Sensors Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal AirInLineStatus
    enables ref feature AirInLineSensor
    allocatedto ref block FluidSensors

  def function OcclusionDetection
    name """Occlusion Detection"""
    description """Upstream/downstream pressure-based detection of line occlusion."""
    owner """Sensors Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal OcclusionStatus
    enables ref feature OcclusionSensor
    allocatedto ref block FluidSensors

  def function FlowMonitoring
    name """Independent Flow Monitoring"""
    description """Independent measurement of actual flow for delivery confirmation and free-flow detection."""
    owner """Sensors Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal ActualFlowRate
    enables ref feature FlowSensor
    allocatedto ref block FluidSensors
    when ref config c_FlowSensor

  def function DoseErrorMonitoring
    name """Independent Dose-Error Monitoring"""
    description """Independent channel that verifies delivered volume/rate against the programmed value and requests safe state on deviation, preventing over/under-infusion."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal DeliveredVolume
    needs ref signal ProgrammedDose
    provides ref operation DoseMonitorOp
    detects ref failuremode FM_CTRL_RateError
    enables ref feature IndependentDoseMonitor
    allocatedto ref block SafetyMonitor

  def function AlarmManagement
    name """Alarm Management"""
    description """Prioritized alarm generation/annunciation per IEC 60601-1-8 for air, occlusion, dose, and technical alarms."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal AirInLineStatus
    needs ref signal OcclusionStatus
    provides ref operation AlarmOp
    provides ref signal AlarmSignal
    detects ref failuremode FM_SENS_OcclusionDetectFail
    enables ref feature AlarmSystem
    allocatedto ref block SafetyMonitor

  def function SafeStateControl
    name """Safe State Control"""
    description """Stops infusion (motor halt, clamp) and annunciates on any safety-relevant fault."""
    owner """Safety Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal AlarmSignal
    provides ref operation SafeStateOp
    provides ref signal SafetyStop
    enables ref feature SafetySystem
    allocatedto ref block SafetyMonitor

  def function DrugLibraryManagement
    name """Drug Library Management (DERS)"""
    description """Maintains the drug library with hard/soft dose limits and applies them at programming to reduce dose errors."""
    owner """Clinical Software Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref operation DrugLibraryOp
    provides ref signal DoseLimits
    enables ref feature DoseErrorReduction
    allocatedto ref block Communication

  def function NetworkCommunication
    name """Network Communication"""
    description """Secure connectivity to the hospital network/EHR for drug-library updates and auto-programming."""
    owner """Connectivity Team"""
    level system
    safetylevel SIL-2
    functiontype function
    needs ref signal PumpStatus
    enables ref feature Connectivity
    allocatedto ref block Communication
    when ref config c_Connectivity

  def function UserInputHandling
    name """User Input Handling"""
    description """Processes clinician input for programming, confirmation, and control."""
    owner """UI Team"""
    level system
    safetylevel SIL-2
    functiontype function
    provides ref signal UserInput
    enables ref feature ClinicianUI
    allocatedto ref block UserInterface

  def function DisplayManagement
    name """Display Management"""
    description """Presents infusion status, alarms, and programming on the display."""
    owner """UI Team"""
    level system
    safetylevel SIL-2
    functiontype function
    needs ref signal PumpStatus
    provides ref signal DisplayData
    enables ref feature ClinicianUI
    allocatedto ref block UserInterface

  def function PumpActuation
    name """Pump Actuation"""
    description """Mechanical actuation of the pumping element (peristaltic/syringe) and the anti-free-flow mechanism."""
    owner """Mechanical Team"""
    level system
    safetylevel SIL-3
    functiontype function
    needs ref signal MotorCommand
    provides ref signal PumpPosition
    provides ref signal DeliveredVolume
    enables ref feature PumpingMechanism
    allocatedto ref block PumpMechanism

  def function FreeFlowPrevention
    name """Free-Flow Prevention"""
    description """Anti-free-flow mechanism preventing uncontrolled gravity flow when the set is removed."""
    owner """Mechanical Team"""
    level system
    safetylevel SIL-3
    functiontype function
    provides ref signal PumpStatus
    enables ref feature FreeFlowProtection
    allocatedto ref block PumpMechanism

  def function PowerSupplyManagement
    name """Power Supply Management"""
    description """Manages mains and battery power with seamless transfer and battery monitoring."""
    owner """Power Team"""
    level system
    safetylevel SIL-2
    functiontype function
    provides ref signal PowerStatus
    enables ref feature Power
    allocatedto ref block PowerManagement

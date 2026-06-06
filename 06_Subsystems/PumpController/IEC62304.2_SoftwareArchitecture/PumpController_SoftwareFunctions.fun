use functionset InfusionPumpFunctions
use block PumpController_Software

hdef functionset PumpController_SoftwareFunctions
  name "Pump Controller Software Functions (IEC 62304 Design)"
  description """
    Software-level functional decomposition of the pump controller software, decomposing the
    system infusion/flow/dose functions into software units allocated to the control software.
    """
  owner "Controller Software Team"
  safetylevel SIL-3
  tags "controller", "software-functions", "IEC-62304-Class-C"

  def function CTRL_DoseCalcSW
    name "Dose Calculation Software"
    description "Computes rate from dose/concentration/weight within drug-library limits"
    owner "Controller Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function DoseRateCalculation
    allocatedto ref block PumpController_Software

  def function CTRL_FlowControlSW
    name "Flow Control Software"
    description "Closed-loop motor control to achieve the commanded flow rate"
    owner "Controller Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function FlowRateControl
    allocatedto ref block PumpController_Software

  def function CTRL_InfusionMgrSW
    name "Infusion Manager Software"
    description "Infusion sequencing (continuous/bolus), delivered-volume tracking, and self-test"
    owner "Controller Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function InfusionControl
    allocatedto ref block PumpController_Software

use functionset InfusionPumpFunctions
use block SM_MonitorSoftware

hdef functionset SM_SoftwareFunctions
  name "Safety Monitor Software Functions (IEC 62304 Design)"
  description """
    Software-level functional decomposition of the safety monitor software, decomposing the
    system dose-error monitoring, alarm management, and safe-state control functions into
    software units allocated to the monitor software block on the independent monitor MCU.
    """
  owner "Safety Software Team"
  safetylevel SIL-4
  tags "safety-monitor", "software-functions", "IEC-62304-Class-C", "independent-channel"

  def function SM_DoseCompareSW
    name "Dose Compare Software"
    description "Reads DeliveredVolume and ProgrammedDose; computes deviation every 200 ms; asserts MotorCutoffCommand on >+/-10% sustained deviation"
    owner "Safety Software Team"
    level module
    safetylevel SIL-4
    functiontype function
    decomposedfrom ref function DoseErrorMonitoring
    allocatedto ref block SM_MonitorSoftware

  def function SM_AlarmMgrSW
    name "Alarm Manager Software"
    description "IEC 60601-1-8 alarm state machine: classifies faults by priority, drives MonitorAlarmDrive to buzzer/LED, manages acknowledgement state"
    owner "Safety Software Team"
    level module
    safetylevel SIL-3
    functiontype function
    decomposedfrom ref function AlarmManagement
    allocatedto ref block SM_MonitorSoftware

  def function SM_SafeStateSW
    name "Safe State and Watchdog Software"
    description "Highest-priority RTOS task: kicks hardware watchdog <=50 ms; runs continuous background self-test; withholds kick on any failure, triggering hardware-enforced motor cutoff"
    owner "Safety Software Team"
    level module
    safetylevel SIL-4
    functiontype function
    decomposedfrom ref function SafeStateControl
    allocatedto ref block SM_MonitorSoftware

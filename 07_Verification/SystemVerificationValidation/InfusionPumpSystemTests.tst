use requirementset InfusionPumpSystemRequirements
use safetygoalset InfusionPumpRiskControls

hdef testset InfusionPumpSystemTests
  name "Infusion Pump System Verification and Validation Tests"
  description """
    System-level verification and validation test cases for the infusion pump per IEC 62304 /
    IEC 60601-2-24 / ISO 14971. Each case satisfies one or more system requirements; safety
    cases also verify the relevant risk-control objective.
    """
  owner "V&V Team"
  safetylevel SIL-3
  level system
  tags "verification", "validation", "IEC-60601-2-24", "Class-C"

  def testcase TC_SYS_001
    name "Over-Infusion Detection (Dose Monitor)"
    description "Inject control/sensor faults causing over-delivery; verify the independent dose monitor detects and stops the pump."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """Pump on test bench with calibrated balance and fault injection on the control channel."""
    steps """1. Run nominal delivery. 2. Inject an over-delivery fault. 3. Measure detection and stop."""
    expected """Over-delivery detected; pump stopped (safe state) and alarmed within the budget."""
    passcriteria """Detection + stop within the FTTI in all trials; delivered excess below the harm threshold."""
    testresult notrun
    satisfies ref requirement SYS_REQ_004
    meets ref safetygoal SO01_PreventOverinfusion
    derivedfrom ref requirement SYS_REQ_004

  def testcase TC_SYS_002
    name "Dose Error Reduction (Drug Library)"
    description "Attempt to program doses beyond hard/soft limits; verify DERS enforcement."
    owner "Clinical V&V"
    method manual
    level system
    safetylevel SIL-3
    setup """Pump loaded with a representative drug library."""
    steps """1. Program within limits. 2. Attempt soft-limit override. 3. Attempt hard-limit (blocked)."""
    expected """Soft limits warn and require confirmation; hard limits are blocked."""
    passcriteria """All hard limits blocked; all soft limits warned across the test drugs."""
    testresult notrun
    satisfies ref requirement SYS_REQ_003
    meets ref safetygoal SO01_PreventOverinfusion
    derivedfrom ref requirement SYS_REQ_003

  def testcase TC_SYS_003
    name "Air-in-Line Detection"
    description "Inject calibrated air bubbles; verify detection sensitivity and stop."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """Air-in-line test rig with calibrated bubble injection."""
    steps """1. Run nominal delivery. 2. Inject single and accumulated air. 3. Measure detection and stop."""
    expected """Air above threshold detected; pump stopped and alarmed."""
    passcriteria """Detection at/under the specified bubble volume in all trials."""
    testresult notrun
    satisfies ref requirement SYS_REQ_005
    meets ref safetygoal SO02_PreventAirEmbolism
    derivedfrom ref requirement SYS_REQ_005

  def testcase TC_SYS_004
    name "Free-Flow Protection"
    description "Load and remove the administration set; verify no uncontrolled gravity flow."
    owner "Mechanical V&V"
    method manual
    level system
    safetylevel SIL-3
    setup """Set with fluid column at the rated head height."""
    steps """1. Load set. 2. Open door / remove set. 3. Measure any free flow."""
    expected """Anti-free-flow engaged; free flow below the safe limit."""
    passcriteria """No free flow above the limit in all load/removal cycles."""
    testresult notrun
    satisfies ref requirement SYS_REQ_006
    meets ref safetygoal SO03_PreventFreeFlow
    derivedfrom ref requirement SYS_REQ_006

  def testcase TC_SYS_005
    name "Occlusion Detection and Bolus Limit"
    description "Occlude the line; verify detection time/pressure and post-occlusion bolus limit."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """Occlusion test rig with calibrated pressure and bolus capture."""
    steps """1. Run nominal delivery. 2. Occlude downstream. 3. Measure detection; clear and measure bolus."""
    expected """Occlusion alarmed within time/pressure; released bolus within limit."""
    passcriteria """Detection and bolus limit met in all trials."""
    testresult notrun
    satisfies ref requirement SYS_REQ_007
    satisfies ref requirement SYS_REQ_008
    meets ref safetygoal SO04_DetectOcclusion
    derivedfrom ref requirement SYS_REQ_007

  def testcase TC_SYS_006
    name "Safe-Stop on Fault"
    description "Inject safety faults; verify the pump stops within the specified time and alarms."
    owner "Safety V&V"
    method HIL
    level system
    safetylevel SIL-3
    setup """Fault-injection rig with motion capture."""
    steps """1. Run nominal delivery. 2. Inject each safety fault. 3. Measure stop time."""
    expected """Pump stops within the safe-state time and alarms for every fault."""
    passcriteria """Stop time within limit for all injected faults."""
    testresult notrun
    satisfies ref requirement SYS_REQ_010
    meets ref safetygoal SO01_PreventOverinfusion
    derivedfrom ref requirement SYS_REQ_010

  def testcase TC_SYS_007
    name "Alarm System Conformance"
    description "Verify alarm prioritization, annunciation, and behavior per IEC 60601-1-8."
    owner "Safety V&V"
    method manual
    level system
    safetylevel SIL-3
    setup """Alarm test setup with sound-level meter."""
    steps """1. Trigger high/medium/low alarms. 2. Verify priority, audio/visual, and inactivation."""
    expected """Alarms conform to IEC 60601-1-8 priority and annunciation."""
    passcriteria """Full conformance to the alarm requirements."""
    testresult notrun
    satisfies ref requirement SYS_REQ_009
    meets ref safetygoal SO04_DetectOcclusion
    derivedfrom ref requirement SYS_REQ_009

  def testcase TC_SYS_008
    name "Battery Backup and Transfer"
    description "Remove mains during delivery; verify seamless battery transfer and run-time."
    owner "Systems V&V"
    method HIL
    level system
    safetylevel SIL-2
    setup """Programmable mains with battery instrumentation."""
    steps """1. Deliver on mains. 2. Remove mains. 3. Verify uninterrupted delivery and run-time; low-battery alarm."""
    expected """Seamless transfer; rated run-time; low-battery alarm."""
    passcriteria """No delivery interruption; run-time and alarm met."""
    testresult notrun
    satisfies ref requirement SYS_REQ_011
    derivedfrom ref requirement SYS_REQ_011

  def testcase TC_SYS_009
    name "Delivery Accuracy (Trumpet Curves)"
    description "Measure delivery accuracy via trumpet curves per IEC 60601-2-24."
    owner "Controls V&V"
    method automated
    level system
    safetylevel SIL-3
    setup """Gravimetric flow analyzer per IEC 60601-2-24."""
    steps """1. Run at low/mid/high rates. 2. Compute trumpet curves over observation windows."""
    expected """Accuracy within +/-5% over the operating range."""
    passcriteria """Trumpet curves within the specified accuracy band."""
    testresult notrun
    satisfies ref requirement SYS_REQ_002
    meets ref safetygoal SO05_EnsureDoseAccuracy
    derivedfrom ref requirement SYS_REQ_002

  def testcase TC_SYS_010
    name "Usability Validation"
    description "Summative usability validation of programming and alarm response per IEC 62366-1."
    owner "Human Factors"
    method manual
    level system
    safetylevel SIL-3
    setup """Simulated-use environment with representative clinician users."""
    steps """1. Run summative tasks (programming, bolus, alarm response). 2. Record use errors."""
    expected """No use errors leading to harm; critical tasks completed safely."""
    passcriteria """Acceptance criteria per the usability validation plan met."""
    testresult notrun
    satisfies ref requirement SYS_REQ_013
    derivedfrom ref requirement SYS_REQ_013

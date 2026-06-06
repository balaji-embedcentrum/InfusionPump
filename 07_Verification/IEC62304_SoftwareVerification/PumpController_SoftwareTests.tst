use requirementset PumpController_SoftwareReqs

hdef testset PumpController_SoftwareTests
  name "Pump Controller Software Verification Tests (IEC 62304)"
  description """
    Software unit/integration verification cases for the pump controller software per IEC 62304
    Class C, supporting structural coverage objectives. Each case satisfies a software requirement.
    """
  owner "Controller Software V&V"
  safetylevel SIL-3
  level module
  tags "verification", "IEC-62304", "SIL"

  def testcase TC_SW_001
    name "Dose Calculation Verification"
    description "Verify dose-to-rate calculation and drug-library clamping against reference values."
    owner "Controller Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness with reference calculations and boundary cases."""
    steps """1. Apply representative orders. 2. Compare computed rate and clamping."""
    expected """Computed rate matches reference; clamping correct at boundaries."""
    passcriteria """All cases pass; coverage achieved."""
    testresult notrun
    satisfies ref requirement CTRL_SWREQ_001
    derivedfrom ref requirement CTRL_SWREQ_001

  def testcase TC_SW_002
    name "Flow Control Loop Verification"
    description "Verify the closed-loop flow control achieves the target accuracy in simulation."
    owner "Controller Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness with a pump plant model."""
    steps """1. Command rate profiles. 2. Measure tracking error."""
    expected """Tracking error within +/-5%."""
    passcriteria """Accuracy met for all profiles."""
    testresult notrun
    satisfies ref requirement CTRL_SWREQ_002
    derivedfrom ref requirement CTRL_SWREQ_002

  def testcase TC_SW_003
    name "Infusion Management and Volume Tracking"
    description "Verify continuous/bolus sequencing and delivered-volume reporting."
    owner "Controller Software V&V"
    method SIL
    level module
    safetylevel SIL-3
    setup """SIL harness exercising sequencing and reporting."""
    steps """1. Run continuous and bolus sequences. 2. Verify volume tracking accuracy."""
    expected """Correct sequencing and accurate delivered-volume reporting."""
    passcriteria """All sequences correct; reporting within tolerance."""
    testresult notrun
    satisfies ref requirement CTRL_SWREQ_003
    derivedfrom ref requirement CTRL_SWREQ_003

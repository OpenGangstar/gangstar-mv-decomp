/* _ZN21DrivingControlHandler19enableAccelerometerEv
 * DrivingControlHandler::enableAccelerometer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71624
 * Address: 0x002c16f1  Size: 0x6
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71624
 * Status: analysis listing
 */

002c16f0 <_ZN21DrivingControlHandler19enableAccelerometerEv>:
  2c16f0:	2301      	movs	r3, #1
  2c16f2:	7203      	strb	r3, [r0, #8]
  2c16f4:	4770      	bx	lr

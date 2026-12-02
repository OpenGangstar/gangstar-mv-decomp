/* _ZN11AnalogStick5resetEv
 * AnalogStick::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66438
 * Address: 0x002b8409  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66438
 * Status: analysis listing
 */

002b8408 <_ZN11AnalogStick5resetEv>:
  2b8408:	68c3      	ldr	r3, [r0, #12]
  2b840a:	2202      	movs	r2, #2
  2b840c:	4393      	bics	r3, r2
  2b840e:	60c3      	str	r3, [r0, #12]
  2b8410:	2300      	movs	r3, #0
  2b8412:	6603      	str	r3, [r0, #96]
  2b8414:	6683      	str	r3, [r0, #104]
  2b8416:	66c3      	str	r3, [r0, #108]
  2b8418:	6703      	str	r3, [r0, #112]
  2b841a:	4770      	bx	lr

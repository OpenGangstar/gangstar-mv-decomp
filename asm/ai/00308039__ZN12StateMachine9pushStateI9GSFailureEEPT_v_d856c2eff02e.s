/* _ZN12StateMachine9pushStateI9GSFailureEEPT_v
 * GSFailure* StateMachine::pushState<GSFailure>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49329
 * Address: 0x00308039  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:scripting
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49329
 * Status: analysis listing
 */

00308038 <_ZN12StateMachine9pushStateI9GSFailureEEPT_v>:
  308038:	b570      	push	{r4, r5, r6, lr}
  30803a:	4b09      	ldr	r3, [pc, #36]	(308060 <_ZN12StateMachine9pushStateI9GSFailureEEPT_v+0x28>)
  30803c:	4909      	ldr	r1, [pc, #36]	(308064 <_ZN12StateMachine9pushStateI9GSFailureEEPT_v+0x2c>)
  30803e:	1c05      	adds	r5, r0, #0
  308040:	447b      	add	r3, pc
  308042:	1859      	adds	r1, r3, r1
  308044:	225d      	movs	r2, #93
  308046:	2010      	movs	r0, #16
  308048:	2301      	movs	r3, #1
  30804a:	f779 fa69 	bl	281520 <_Z11CustomAllocjPKcii>
  30804e:	1c04      	adds	r4, r0, #0
  308050:	f791 fc4e 	bl	2998f0 <_ZN9GSFailureC1Ev>
  308054:	1c28      	adds	r0, r5, #0
  308056:	1c21      	adds	r1, r4, #0
  308058:	f786 f9fa 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  30805c:	1c20      	adds	r0, r4, #0
  30805e:	bd70      	pop	{r4, r5, r6, pc}
  308060:	0036bb44 	.word	0x0036bb44
  308064:	fff43b54 	.word	0xfff43b54

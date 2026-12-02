/* _ZN14ScriptCommands14VehicleSetLockD0Ev
 * ScriptCommands::VehicleSetLock::~VehicleSetLock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58752
 * Address: 0x002f924d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58752
 * Status: analysis listing
 */

002f924c <_ZN14ScriptCommands14VehicleSetLockD0Ev>:
  2f924c:	b510      	push	{r4, lr}
  2f924e:	4b0a      	ldr	r3, [pc, #40]	(2f9278 <_ZN14ScriptCommands14VehicleSetLockD0Ev+0x2c>)
  2f9250:	4a0a      	ldr	r2, [pc, #40]	(2f927c <_ZN14ScriptCommands14VehicleSetLockD0Ev+0x30>)
  2f9252:	1c04      	adds	r4, r0, #0
  2f9254:	447b      	add	r3, pc
  2f9256:	589a      	ldr	r2, [r3, r2]
  2f9258:	3208      	adds	r2, #8
  2f925a:	6002      	str	r2, [r0, #0]
  2f925c:	4a08      	ldr	r2, [pc, #32]	(2f9280 <_ZN14ScriptCommands14VehicleSetLockD0Ev+0x34>)
  2f925e:	589a      	ldr	r2, [r3, r2]
  2f9260:	3208      	adds	r2, #8
  2f9262:	6082      	str	r2, [r0, #8]
  2f9264:	6980      	ldr	r0, [r0, #24]
  2f9266:	2800      	cmp	r0, #0
  2f9268:	d001      	beq.n	2f926e <_ZN14ScriptCommands14VehicleSetLockD0Ev+0x22>
  2f926a:	f788 f8d5 	bl	281418 <_ZdaPv>
  2f926e:	1c20      	adds	r0, r4, #0
  2f9270:	f788 f8d8 	bl	281424 <_ZdlPv>
  2f9274:	1c20      	adds	r0, r4, #0
  2f9276:	bd10      	pop	{r4, pc}
  2f9278:	0037a930 	.word	0x0037a930
  2f927c:	00001194 	.word	0x00001194
  2f9280:	000035c4 	.word	0x000035c4

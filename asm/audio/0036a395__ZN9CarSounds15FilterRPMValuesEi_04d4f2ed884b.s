/* _ZN9CarSounds15FilterRPMValuesEi
 * CarSounds::FilterRPMValues(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52031
 * Address: 0x0036a395  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52031
 * Status: analysis listing
 */

0036a394 <_ZN9CarSounds15FilterRPMValuesEi>:
  36a394:	b570      	push	{r4, r5, r6, lr}
  36a396:	1c04      	adds	r4, r0, #0
  36a398:	1c08      	adds	r0, r1, #0
  36a39a:	f714 ecfa 	blx	27ed90 <_stack+0x1fed90>
  36a39e:	6c21      	ldr	r1, [r4, #64]
  36a3a0:	f714 eef4 	blx	27f18c <_stack+0x1ff18c>
  36a3a4:	6be1      	ldr	r1, [r4, #60]
  36a3a6:	1c05      	adds	r5, r0, #0
  36a3a8:	6c60      	ldr	r0, [r4, #68]
  36a3aa:	f714 eef0 	blx	27f18c <_stack+0x1ff18c>
  36a3ae:	1c01      	adds	r1, r0, #0
  36a3b0:	1c28      	adds	r0, r5, #0
  36a3b2:	f714 ea78 	blx	27e8a4 <_stack+0x1fe8a4>
  36a3b6:	63e0      	str	r0, [r4, #60]
  36a3b8:	f714 eaec 	blx	27e994 <_stack+0x1fe994>
  36a3bc:	bd70      	pop	{r4, r5, r6, pc}

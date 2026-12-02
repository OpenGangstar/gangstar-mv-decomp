/* _ZN16AccelerometerGlf5movedEfff
 * AccelerometerGlf::moved(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57393
 * Address: 0x0036889d  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57393
 * Status: analysis listing
 */

0036889c <_ZN16AccelerometerGlf5movedEfff>:
  36889c:	b510      	push	{r4, lr}
  36889e:	1c04      	adds	r4, r0, #0
  3688a0:	6cc0      	ldr	r0, [r0, #76]
  3688a2:	f1a9 fd9b 	bl	5123dc <_ZNK3glf12InputManager22IsAccelerometerEnabledEv>
  3688a6:	2800      	cmp	r0, #0
  3688a8:	d010      	beq.n	3688cc <_ZN16AccelerometerGlf5movedEfff+0x30>
  3688aa:	2100      	movs	r1, #0
  3688ac:	6ce0      	ldr	r0, [r4, #76]
  3688ae:	f1a9 fd83 	bl	5123b8 <_ZN3glf12InputManager10GetGamepadEj>
  3688b2:	6c01      	ldr	r1, [r0, #64]
  3688b4:	6c42      	ldr	r2, [r0, #68]
  3688b6:	2380      	movs	r3, #128
  3688b8:	061b      	lsls	r3, r3, #24
  3688ba:	18c9      	adds	r1, r1, r3
  3688bc:	18d2      	adds	r2, r2, r3
  3688be:	6c83      	ldr	r3, [r0, #72]
  3688c0:	2080      	movs	r0, #128
  3688c2:	0600      	lsls	r0, r0, #24
  3688c4:	181b      	adds	r3, r3, r0
  3688c6:	1c20      	adds	r0, r4, #0
  3688c8:	f7ff ff80 	bl	3687cc <_ZN17AccelerometerBase5movedEfff>
  3688cc:	bd10      	pop	{r4, pc}

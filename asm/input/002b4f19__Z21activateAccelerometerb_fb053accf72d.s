/* _Z21activateAccelerometerb
 * activateAccelerometer(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72293
 * Address: 0x002b4f19  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:activateAccelerometer; source-marker subsystem differs:hud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72293
 * Status: analysis listing
 */

002b4f18 <_Z21activateAccelerometerb>:
  2b4f18:	b510      	push	{r4, lr}
  2b4f1a:	1c04      	adds	r4, r0, #0
  2b4f1c:	f7cd fa74 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b4f20:	f260 f924 	bl	51516c <_ZN3glf3App11GetInputMgrEv>
  2b4f24:	1c21      	adds	r1, r4, #0
  2b4f26:	4a02      	ldr	r2, [pc, #8]	(2b4f30 <_Z21activateAccelerometerb+0x18>)
  2b4f28:	f25d fa4e 	bl	5123c8 <_ZN3glf12InputManager19EnableAccelerometerEbf>
  2b4f2c:	bd10      	pop	{r4, pc}
  2b4f2e:	46c0      	nop			(mov r8, r8)
  2b4f30:	3d088889 	.word	0x3d088889

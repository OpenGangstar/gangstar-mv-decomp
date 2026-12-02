/* _ZN7Vehicle12clearOnAlertEv
 * Vehicle::clearOnAlert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65514
 * Address: 0x0034c2c1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65514
 * Status: analysis listing
 */

0034c2c0 <_ZN7Vehicle12clearOnAlertEv>:
  34c2c0:	b510      	push	{r4, lr}
  34c2c2:	1c04      	adds	r4, r0, #0
  34c2c4:	f7ff ffd8 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34c2c8:	2300      	movs	r3, #0
  34c2ca:	6763      	str	r3, [r4, #116]
  34c2cc:	23c0      	movs	r3, #192
  34c2ce:	005b      	lsls	r3, r3, #1
  34c2d0:	58e1      	ldr	r1, [r4, r3]
  34c2d2:	4a02      	ldr	r2, [pc, #8]	(34c2dc <_ZN7Vehicle12clearOnAlertEv+0x1c>)
  34c2d4:	400a      	ands	r2, r1
  34c2d6:	50e2      	str	r2, [r4, r3]
  34c2d8:	bd10      	pop	{r4, pc}
  34c2da:	46c0      	nop			(mov r8, r8)
  34c2dc:	fffb8fff 	.word	0xfffb8fff

/* _ZN9HealthBarD2Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48925
 * Address: 0x002ba3d5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48925
 * Status: analysis listing
 */

002ba3d4 <_ZN9HealthBarD2Ev>:
  2ba3d4:	b510      	push	{r4, lr}
  2ba3d6:	4b08      	ldr	r3, [pc, #32]	(2ba3f8 <_ZN9HealthBarD2Ev+0x24>)
  2ba3d8:	4a08      	ldr	r2, [pc, #32]	(2ba3fc <_ZN9HealthBarD2Ev+0x28>)
  2ba3da:	1c04      	adds	r4, r0, #0
  2ba3dc:	447b      	add	r3, pc
  2ba3de:	589a      	ldr	r2, [r3, r2]
  2ba3e0:	1c13      	adds	r3, r2, #0
  2ba3e2:	3308      	adds	r3, #8
  2ba3e4:	3270      	adds	r2, #112
  2ba3e6:	6003      	str	r3, [r0, #0]
  2ba3e8:	334c      	adds	r3, #76
  2ba3ea:	6043      	str	r3, [r0, #4]
  2ba3ec:	6082      	str	r2, [r0, #8]
  2ba3ee:	f7ff fe81 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2ba3f2:	1c20      	adds	r0, r4, #0
  2ba3f4:	bd10      	pop	{r4, pc}
  2ba3f6:	46c0      	nop			(mov r8, r8)
  2ba3f8:	003b97a8 	.word	0x003b97a8
  2ba3fc:	00002c7c 	.word	0x00002c7c

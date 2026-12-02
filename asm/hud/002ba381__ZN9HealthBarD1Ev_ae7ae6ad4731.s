/* _ZN9HealthBarD1Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46604
 * Address: 0x002ba381  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46604
 * Status: analysis listing
 */

002ba380 <_ZN9HealthBarD1Ev>:
  2ba380:	b510      	push	{r4, lr}
  2ba382:	4b08      	ldr	r3, [pc, #32]	(2ba3a4 <_ZN9HealthBarD1Ev+0x24>)
  2ba384:	4a08      	ldr	r2, [pc, #32]	(2ba3a8 <_ZN9HealthBarD1Ev+0x28>)
  2ba386:	1c04      	adds	r4, r0, #0
  2ba388:	447b      	add	r3, pc
  2ba38a:	589a      	ldr	r2, [r3, r2]
  2ba38c:	1c13      	adds	r3, r2, #0
  2ba38e:	3308      	adds	r3, #8
  2ba390:	3270      	adds	r2, #112
  2ba392:	6003      	str	r3, [r0, #0]
  2ba394:	334c      	adds	r3, #76
  2ba396:	6043      	str	r3, [r0, #4]
  2ba398:	6082      	str	r2, [r0, #8]
  2ba39a:	f7ff feab 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2ba39e:	1c20      	adds	r0, r4, #0
  2ba3a0:	bd10      	pop	{r4, pc}
  2ba3a2:	46c0      	nop			(mov r8, r8)
  2ba3a4:	003b97fc 	.word	0x003b97fc
  2ba3a8:	00002c7c 	.word	0x00002c7c

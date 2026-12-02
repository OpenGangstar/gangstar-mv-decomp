/* _ZN10CCameraHudC2EP11CHudManager
 * CCameraHud::CCameraHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58740
 * Address: 0x002b48b9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: CCameraHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58740
 * Status: analysis listing
 */

002b48b8 <_ZN10CCameraHudC2EP11CHudManager>:
  2b48b8:	b510      	push	{r4, lr}
  2b48ba:	2200      	movs	r2, #0
  2b48bc:	4b08      	ldr	r3, [pc, #32]	(2b48e0 <_ZN10CCameraHudC2EP11CHudManager+0x28>)
  2b48be:	7102      	strb	r2, [r0, #4]
  2b48c0:	4a08      	ldr	r2, [pc, #32]	(2b48e4 <_ZN10CCameraHudC2EP11CHudManager+0x2c>)
  2b48c2:	447b      	add	r3, pc
  2b48c4:	6101      	str	r1, [r0, #16]
  2b48c6:	589a      	ldr	r2, [r3, r2]
  2b48c8:	4c04      	ldr	r4, [pc, #16]	(2b48dc <_ZN10CCameraHudC2EP11CHudManager+0x24>)
  2b48ca:	4b03      	ldr	r3, [pc, #12]	(2b48d8 <_ZN10CCameraHudC2EP11CHudManager+0x20>)
  2b48cc:	3208      	adds	r2, #8
  2b48ce:	6002      	str	r2, [r0, #0]
  2b48d0:	6083      	str	r3, [r0, #8]
  2b48d2:	60c4      	str	r4, [r0, #12]
  2b48d4:	bd10      	pop	{r4, pc}
  2b48d6:	46c0      	nop			(mov r8, r8)
  2b48d8:	a0001500 	.word	0xa0001500
  2b48dc:	00000000 	.word	0x00000000
  2b48e0:	003bf2c2 	.word	0x003bf2c2
  2b48e4:	00003584 	.word	0x00003584

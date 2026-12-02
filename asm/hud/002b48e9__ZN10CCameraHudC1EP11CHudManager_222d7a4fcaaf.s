/* _ZN10CCameraHudC1EP11CHudManager
 * CCameraHud::CCameraHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54988
 * Address: 0x002b48e9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: CCameraHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54988
 * Status: analysis listing
 */

002b48e8 <_ZN10CCameraHudC1EP11CHudManager>:
  2b48e8:	b510      	push	{r4, lr}
  2b48ea:	2200      	movs	r2, #0
  2b48ec:	4b08      	ldr	r3, [pc, #32]	(2b4910 <_ZN10CCameraHudC1EP11CHudManager+0x28>)
  2b48ee:	7102      	strb	r2, [r0, #4]
  2b48f0:	4a08      	ldr	r2, [pc, #32]	(2b4914 <_ZN10CCameraHudC1EP11CHudManager+0x2c>)
  2b48f2:	447b      	add	r3, pc
  2b48f4:	6101      	str	r1, [r0, #16]
  2b48f6:	589a      	ldr	r2, [r3, r2]
  2b48f8:	4c04      	ldr	r4, [pc, #16]	(2b490c <_ZN10CCameraHudC1EP11CHudManager+0x24>)
  2b48fa:	4b03      	ldr	r3, [pc, #12]	(2b4908 <_ZN10CCameraHudC1EP11CHudManager+0x20>)
  2b48fc:	3208      	adds	r2, #8
  2b48fe:	6002      	str	r2, [r0, #0]
  2b4900:	6083      	str	r3, [r0, #8]
  2b4902:	60c4      	str	r4, [r0, #12]
  2b4904:	bd10      	pop	{r4, pc}
  2b4906:	46c0      	nop			(mov r8, r8)
  2b4908:	a0001500 	.word	0xa0001500
  2b490c:	00000000 	.word	0x00000000
  2b4910:	003bf292 	.word	0x003bf292
  2b4914:	00003584 	.word	0x00003584

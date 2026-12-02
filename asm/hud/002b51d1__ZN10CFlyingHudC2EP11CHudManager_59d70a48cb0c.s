/* _ZN10CFlyingHudC2EP11CHudManager
 * CFlyingHud::CFlyingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59926
 * Address: 0x002b51d1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59926
 * Status: analysis listing
 */

002b51d0 <_ZN10CFlyingHudC2EP11CHudManager>:
  2b51d0:	b510      	push	{r4, lr}
  2b51d2:	2200      	movs	r2, #0
  2b51d4:	4b08      	ldr	r3, [pc, #32]	(2b51f8 <_ZN10CFlyingHudC2EP11CHudManager+0x28>)
  2b51d6:	7102      	strb	r2, [r0, #4]
  2b51d8:	4a08      	ldr	r2, [pc, #32]	(2b51fc <_ZN10CFlyingHudC2EP11CHudManager+0x2c>)
  2b51da:	447b      	add	r3, pc
  2b51dc:	6101      	str	r1, [r0, #16]
  2b51de:	589a      	ldr	r2, [r3, r2]
  2b51e0:	4c04      	ldr	r4, [pc, #16]	(2b51f4 <_ZN10CFlyingHudC2EP11CHudManager+0x24>)
  2b51e2:	4b03      	ldr	r3, [pc, #12]	(2b51f0 <_ZN10CFlyingHudC2EP11CHudManager+0x20>)
  2b51e4:	3208      	adds	r2, #8
  2b51e6:	6002      	str	r2, [r0, #0]
  2b51e8:	6083      	str	r3, [r0, #8]
  2b51ea:	60c4      	str	r4, [r0, #12]
  2b51ec:	bd10      	pop	{r4, pc}
  2b51ee:	46c0      	nop			(mov r8, r8)
  2b51f0:	190f3990 	.word	0x190f3990
  2b51f4:	00000000 	.word	0x00000000
  2b51f8:	003be9aa 	.word	0x003be9aa
  2b51fc:	00002974 	.word	0x00002974

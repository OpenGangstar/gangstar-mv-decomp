/* _ZN10CFlyingHudC1EP11CHudManager
 * CFlyingHud::CFlyingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65937
 * Address: 0x002b5201  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65937
 * Status: analysis listing
 */

002b5200 <_ZN10CFlyingHudC1EP11CHudManager>:
  2b5200:	b510      	push	{r4, lr}
  2b5202:	2200      	movs	r2, #0
  2b5204:	4b08      	ldr	r3, [pc, #32]	(2b5228 <_ZN10CFlyingHudC1EP11CHudManager+0x28>)
  2b5206:	7102      	strb	r2, [r0, #4]
  2b5208:	4a08      	ldr	r2, [pc, #32]	(2b522c <_ZN10CFlyingHudC1EP11CHudManager+0x2c>)
  2b520a:	447b      	add	r3, pc
  2b520c:	6101      	str	r1, [r0, #16]
  2b520e:	589a      	ldr	r2, [r3, r2]
  2b5210:	4c04      	ldr	r4, [pc, #16]	(2b5224 <_ZN10CFlyingHudC1EP11CHudManager+0x24>)
  2b5212:	4b03      	ldr	r3, [pc, #12]	(2b5220 <_ZN10CFlyingHudC1EP11CHudManager+0x20>)
  2b5214:	3208      	adds	r2, #8
  2b5216:	6002      	str	r2, [r0, #0]
  2b5218:	6083      	str	r3, [r0, #8]
  2b521a:	60c4      	str	r4, [r0, #12]
  2b521c:	bd10      	pop	{r4, pc}
  2b521e:	46c0      	nop			(mov r8, r8)
  2b5220:	190f3990 	.word	0x190f3990
  2b5224:	00000000 	.word	0x00000000
  2b5228:	003be97a 	.word	0x003be97a
  2b522c:	00002974 	.word	0x00002974

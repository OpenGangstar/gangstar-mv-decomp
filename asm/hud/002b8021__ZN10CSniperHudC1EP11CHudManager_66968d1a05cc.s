/* _ZN10CSniperHudC1EP11CHudManager
 * CSniperHud::CSniperHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71470
 * Address: 0x002b8021  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: SniperHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71470
 * Status: analysis listing
 */

002b8020 <_ZN10CSniperHudC1EP11CHudManager>:
  2b8020:	b510      	push	{r4, lr}
  2b8022:	2200      	movs	r2, #0
  2b8024:	4b08      	ldr	r3, [pc, #32]	(2b8048 <_ZN10CSniperHudC1EP11CHudManager+0x28>)
  2b8026:	7102      	strb	r2, [r0, #4]
  2b8028:	4a08      	ldr	r2, [pc, #32]	(2b804c <_ZN10CSniperHudC1EP11CHudManager+0x2c>)
  2b802a:	447b      	add	r3, pc
  2b802c:	6101      	str	r1, [r0, #16]
  2b802e:	589a      	ldr	r2, [r3, r2]
  2b8030:	4c04      	ldr	r4, [pc, #16]	(2b8044 <_ZN10CSniperHudC1EP11CHudManager+0x24>)
  2b8032:	4b03      	ldr	r3, [pc, #12]	(2b8040 <_ZN10CSniperHudC1EP11CHudManager+0x20>)
  2b8034:	3208      	adds	r2, #8
  2b8036:	6002      	str	r2, [r0, #0]
  2b8038:	6083      	str	r3, [r0, #8]
  2b803a:	60c4      	str	r4, [r0, #12]
  2b803c:	bd10      	pop	{r4, pc}
  2b803e:	46c0      	nop			(mov r8, r8)
  2b8040:	60001d00 	.word	0x60001d00
  2b8044:	00000000 	.word	0x00000000
  2b8048:	003bbb5a 	.word	0x003bbb5a
  2b804c:	00002614 	.word	0x00002614

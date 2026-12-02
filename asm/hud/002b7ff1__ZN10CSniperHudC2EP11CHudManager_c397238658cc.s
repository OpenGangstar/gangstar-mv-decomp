/* _ZN10CSniperHudC2EP11CHudManager
 * CSniperHud::CSniperHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62348
 * Address: 0x002b7ff1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: SniperHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62348
 * Status: analysis listing
 */

002b7ff0 <_ZN10CSniperHudC2EP11CHudManager>:
  2b7ff0:	b510      	push	{r4, lr}
  2b7ff2:	2200      	movs	r2, #0
  2b7ff4:	4b08      	ldr	r3, [pc, #32]	(2b8018 <_ZN10CSniperHudC2EP11CHudManager+0x28>)
  2b7ff6:	7102      	strb	r2, [r0, #4]
  2b7ff8:	4a08      	ldr	r2, [pc, #32]	(2b801c <_ZN10CSniperHudC2EP11CHudManager+0x2c>)
  2b7ffa:	447b      	add	r3, pc
  2b7ffc:	6101      	str	r1, [r0, #16]
  2b7ffe:	589a      	ldr	r2, [r3, r2]
  2b8000:	4c04      	ldr	r4, [pc, #16]	(2b8014 <_ZN10CSniperHudC2EP11CHudManager+0x24>)
  2b8002:	4b03      	ldr	r3, [pc, #12]	(2b8010 <_ZN10CSniperHudC2EP11CHudManager+0x20>)
  2b8004:	3208      	adds	r2, #8
  2b8006:	6002      	str	r2, [r0, #0]
  2b8008:	6083      	str	r3, [r0, #8]
  2b800a:	60c4      	str	r4, [r0, #12]
  2b800c:	bd10      	pop	{r4, pc}
  2b800e:	46c0      	nop			(mov r8, r8)
  2b8010:	60001d00 	.word	0x60001d00
  2b8014:	00000000 	.word	0x00000000
  2b8018:	003bbb8a 	.word	0x003bbb8a
  2b801c:	00002614 	.word	0x00002614

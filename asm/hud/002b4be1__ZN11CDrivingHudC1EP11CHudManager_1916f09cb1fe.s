/* _ZN11CDrivingHudC1EP11CHudManager
 * CDrivingHud::CDrivingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65121
 * Address: 0x002b4be1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65121
 * Status: analysis listing
 */

002b4be0 <_ZN11CDrivingHudC1EP11CHudManager>:
  2b4be0:	b510      	push	{r4, lr}
  2b4be2:	2200      	movs	r2, #0
  2b4be4:	4b08      	ldr	r3, [pc, #32]	(2b4c08 <_ZN11CDrivingHudC1EP11CHudManager+0x28>)
  2b4be6:	7102      	strb	r2, [r0, #4]
  2b4be8:	4a08      	ldr	r2, [pc, #32]	(2b4c0c <_ZN11CDrivingHudC1EP11CHudManager+0x2c>)
  2b4bea:	447b      	add	r3, pc
  2b4bec:	6101      	str	r1, [r0, #16]
  2b4bee:	589a      	ldr	r2, [r3, r2]
  2b4bf0:	4c04      	ldr	r4, [pc, #16]	(2b4c04 <_ZN11CDrivingHudC1EP11CHudManager+0x24>)
  2b4bf2:	4b03      	ldr	r3, [pc, #12]	(2b4c00 <_ZN11CDrivingHudC1EP11CHudManager+0x20>)
  2b4bf4:	3208      	adds	r2, #8
  2b4bf6:	6002      	str	r2, [r0, #0]
  2b4bf8:	6083      	str	r3, [r0, #8]
  2b4bfa:	60c4      	str	r4, [r0, #12]
  2b4bfc:	bd10      	pop	{r4, pc}
  2b4bfe:	46c0      	nop			(mov r8, r8)
  2b4c00:	19b03998 	.word	0x19b03998
  2b4c04:	00000000 	.word	0x00000000
  2b4c08:	003bef9a 	.word	0x003bef9a
  2b4c0c:	000030bc 	.word	0x000030bc

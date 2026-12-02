/* _ZN11CDrivingHudC2EP11CHudManager
 * CDrivingHud::CDrivingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58761
 * Address: 0x002b4bb1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58761
 * Status: analysis listing
 */

002b4bb0 <_ZN11CDrivingHudC2EP11CHudManager>:
  2b4bb0:	b510      	push	{r4, lr}
  2b4bb2:	2200      	movs	r2, #0
  2b4bb4:	4b08      	ldr	r3, [pc, #32]	(2b4bd8 <_ZN11CDrivingHudC2EP11CHudManager+0x28>)
  2b4bb6:	7102      	strb	r2, [r0, #4]
  2b4bb8:	4a08      	ldr	r2, [pc, #32]	(2b4bdc <_ZN11CDrivingHudC2EP11CHudManager+0x2c>)
  2b4bba:	447b      	add	r3, pc
  2b4bbc:	6101      	str	r1, [r0, #16]
  2b4bbe:	589a      	ldr	r2, [r3, r2]
  2b4bc0:	4c04      	ldr	r4, [pc, #16]	(2b4bd4 <_ZN11CDrivingHudC2EP11CHudManager+0x24>)
  2b4bc2:	4b03      	ldr	r3, [pc, #12]	(2b4bd0 <_ZN11CDrivingHudC2EP11CHudManager+0x20>)
  2b4bc4:	3208      	adds	r2, #8
  2b4bc6:	6002      	str	r2, [r0, #0]
  2b4bc8:	6083      	str	r3, [r0, #8]
  2b4bca:	60c4      	str	r4, [r0, #12]
  2b4bcc:	bd10      	pop	{r4, pc}
  2b4bce:	46c0      	nop			(mov r8, r8)
  2b4bd0:	19b03998 	.word	0x19b03998
  2b4bd4:	00000000 	.word	0x00000000
  2b4bd8:	003befca 	.word	0x003befca
  2b4bdc:	000030bc 	.word	0x000030bc

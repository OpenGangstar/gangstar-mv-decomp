/* _ZN11CWalkingHudC2EP11CHudManager
 * CWalkingHud::CWalkingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53389
 * Address: 0x002b7b19  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53389
 * Status: analysis listing
 */

002b7b18 <_ZN11CWalkingHudC2EP11CHudManager>:
  2b7b18:	b510      	push	{r4, lr}
  2b7b1a:	2200      	movs	r2, #0
  2b7b1c:	4b08      	ldr	r3, [pc, #32]	(2b7b40 <_ZN11CWalkingHudC2EP11CHudManager+0x28>)
  2b7b1e:	7102      	strb	r2, [r0, #4]
  2b7b20:	4a08      	ldr	r2, [pc, #32]	(2b7b44 <_ZN11CWalkingHudC2EP11CHudManager+0x2c>)
  2b7b22:	447b      	add	r3, pc
  2b7b24:	6101      	str	r1, [r0, #16]
  2b7b26:	589a      	ldr	r2, [r3, r2]
  2b7b28:	4c04      	ldr	r4, [pc, #16]	(2b7b3c <_ZN11CWalkingHudC2EP11CHudManager+0x24>)
  2b7b2a:	4b03      	ldr	r3, [pc, #12]	(2b7b38 <_ZN11CWalkingHudC2EP11CHudManager+0x20>)
  2b7b2c:	3208      	adds	r2, #8
  2b7b2e:	6002      	str	r2, [r0, #0]
  2b7b30:	6083      	str	r3, [r0, #8]
  2b7b32:	60c4      	str	r4, [r0, #12]
  2b7b34:	bd10      	pop	{r4, pc}
  2b7b36:	46c0      	nop			(mov r8, r8)
  2b7b38:	30003dc1 	.word	0x30003dc1
  2b7b3c:	00000002 	.word	0x00000002
  2b7b40:	003bc062 	.word	0x003bc062
  2b7b44:	000018a8 	.word	0x000018a8

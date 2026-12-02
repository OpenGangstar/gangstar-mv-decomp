/* _ZN11CWalkingHudC1EP11CHudManager
 * CWalkingHud::CWalkingHud(CHudManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67952
 * Address: 0x002b7b49  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67952
 * Status: analysis listing
 */

002b7b48 <_ZN11CWalkingHudC1EP11CHudManager>:
  2b7b48:	b510      	push	{r4, lr}
  2b7b4a:	2200      	movs	r2, #0
  2b7b4c:	4b08      	ldr	r3, [pc, #32]	(2b7b70 <_ZN11CWalkingHudC1EP11CHudManager+0x28>)
  2b7b4e:	7102      	strb	r2, [r0, #4]
  2b7b50:	4a08      	ldr	r2, [pc, #32]	(2b7b74 <_ZN11CWalkingHudC1EP11CHudManager+0x2c>)
  2b7b52:	447b      	add	r3, pc
  2b7b54:	6101      	str	r1, [r0, #16]
  2b7b56:	589a      	ldr	r2, [r3, r2]
  2b7b58:	4c04      	ldr	r4, [pc, #16]	(2b7b6c <_ZN11CWalkingHudC1EP11CHudManager+0x24>)
  2b7b5a:	4b03      	ldr	r3, [pc, #12]	(2b7b68 <_ZN11CWalkingHudC1EP11CHudManager+0x20>)
  2b7b5c:	3208      	adds	r2, #8
  2b7b5e:	6002      	str	r2, [r0, #0]
  2b7b60:	6083      	str	r3, [r0, #8]
  2b7b62:	60c4      	str	r4, [r0, #12]
  2b7b64:	bd10      	pop	{r4, pc}
  2b7b66:	46c0      	nop			(mov r8, r8)
  2b7b68:	30003dc1 	.word	0x30003dc1
  2b7b6c:	00000002 	.word	0x00000002
  2b7b70:	003bc032 	.word	0x003bc032
  2b7b74:	000018a8 	.word	0x000018a8

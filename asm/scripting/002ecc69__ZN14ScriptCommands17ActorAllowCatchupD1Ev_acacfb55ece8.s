/* _ZN14ScriptCommands17ActorAllowCatchupD1Ev
 * ScriptCommands::ActorAllowCatchup::~ActorAllowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65232
 * Address: 0x002ecc69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65232
 * Status: analysis listing
 */

002ecc68 <_ZN14ScriptCommands17ActorAllowCatchupD1Ev>:
  2ecc68:	b510      	push	{r4, lr}
  2ecc6a:	4b09      	ldr	r3, [pc, #36]	(2ecc90 <_ZN14ScriptCommands17ActorAllowCatchupD1Ev+0x28>)
  2ecc6c:	4a09      	ldr	r2, [pc, #36]	(2ecc94 <_ZN14ScriptCommands17ActorAllowCatchupD1Ev+0x2c>)
  2ecc6e:	1c04      	adds	r4, r0, #0
  2ecc70:	447b      	add	r3, pc
  2ecc72:	589a      	ldr	r2, [r3, r2]
  2ecc74:	3208      	adds	r2, #8
  2ecc76:	6002      	str	r2, [r0, #0]
  2ecc78:	4a07      	ldr	r2, [pc, #28]	(2ecc98 <_ZN14ScriptCommands17ActorAllowCatchupD1Ev+0x30>)
  2ecc7a:	589a      	ldr	r2, [r3, r2]
  2ecc7c:	3208      	adds	r2, #8
  2ecc7e:	6082      	str	r2, [r0, #8]
  2ecc80:	6940      	ldr	r0, [r0, #20]
  2ecc82:	2800      	cmp	r0, #0
  2ecc84:	d001      	beq.n	2ecc8a <_ZN14ScriptCommands17ActorAllowCatchupD1Ev+0x22>
  2ecc86:	f794 fbc7 	bl	281418 <_ZdaPv>
  2ecc8a:	1c20      	adds	r0, r4, #0
  2ecc8c:	bd10      	pop	{r4, pc}
  2ecc8e:	46c0      	nop			(mov r8, r8)
  2ecc90:	00386f14 	.word	0x00386f14
  2ecc94:	000024b4 	.word	0x000024b4
  2ecc98:	00002fbc 	.word	0x00002fbc

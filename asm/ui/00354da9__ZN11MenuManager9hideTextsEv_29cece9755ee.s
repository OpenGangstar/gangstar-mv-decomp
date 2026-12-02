/* _ZN11MenuManager9hideTextsEv
 * MenuManager::hideTexts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69816
 * Address: 0x00354da9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69816
 * Status: analysis listing
 */

00354da8 <_ZN11MenuManager9hideTextsEv>:
  354da8:	b510      	push	{r4, lr}
  354daa:	4b05      	ldr	r3, [pc, #20]	(354dc0 <_ZN11MenuManager9hideTextsEv+0x18>)
  354dac:	4905      	ldr	r1, [pc, #20]	(354dc4 <_ZN11MenuManager9hideTextsEv+0x1c>)
  354dae:	22b4      	movs	r2, #180
  354db0:	447b      	add	r3, pc
  354db2:	5880      	ldr	r0, [r0, r2]
  354db4:	1859      	adds	r1, r3, r1
  354db6:	2200      	movs	r2, #0
  354db8:	f05c fdbc 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  354dbc:	bd10      	pop	{r4, pc}
  354dbe:	46c0      	nop			(mov r8, r8)
  354dc0:	0031edd4 	.word	0x0031edd4
  354dc4:	fff4f500 	.word	0xfff4f500

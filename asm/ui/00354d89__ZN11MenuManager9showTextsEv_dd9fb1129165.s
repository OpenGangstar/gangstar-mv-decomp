/* _ZN11MenuManager9showTextsEv
 * MenuManager::showTexts()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51985
 * Address: 0x00354d89  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51985
 * Status: analysis listing
 */

00354d88 <_ZN11MenuManager9showTextsEv>:
  354d88:	b510      	push	{r4, lr}
  354d8a:	4b05      	ldr	r3, [pc, #20]	(354da0 <_ZN11MenuManager9showTextsEv+0x18>)
  354d8c:	4905      	ldr	r1, [pc, #20]	(354da4 <_ZN11MenuManager9showTextsEv+0x1c>)
  354d8e:	22b4      	movs	r2, #180
  354d90:	447b      	add	r3, pc
  354d92:	5880      	ldr	r0, [r0, r2]
  354d94:	1859      	adds	r1, r3, r1
  354d96:	2201      	movs	r2, #1
  354d98:	f05c fdcc 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  354d9c:	bd10      	pop	{r4, pc}
  354d9e:	46c0      	nop			(mov r8, r8)
  354da0:	0031edf4 	.word	0x0031edf4
  354da4:	fff4f500 	.word	0xfff4f500

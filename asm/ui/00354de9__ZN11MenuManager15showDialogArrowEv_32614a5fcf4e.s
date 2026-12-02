/* _ZN11MenuManager15showDialogArrowEv
 * MenuManager::showDialogArrow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46194
 * Address: 0x00354de9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46194
 * Status: analysis listing
 */

00354de8 <_ZN11MenuManager15showDialogArrowEv>:
  354de8:	b510      	push	{r4, lr}
  354dea:	4b05      	ldr	r3, [pc, #20]	(354e00 <_ZN11MenuManager15showDialogArrowEv+0x18>)
  354dec:	4905      	ldr	r1, [pc, #20]	(354e04 <_ZN11MenuManager15showDialogArrowEv+0x1c>)
  354dee:	22b4      	movs	r2, #180
  354df0:	447b      	add	r3, pc
  354df2:	5880      	ldr	r0, [r0, r2]
  354df4:	1859      	adds	r1, r3, r1
  354df6:	2201      	movs	r2, #1
  354df8:	f05c fd9c 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  354dfc:	bd10      	pop	{r4, pc}
  354dfe:	46c0      	nop			(mov r8, r8)
  354e00:	0031ed94 	.word	0x0031ed94
  354e04:	fff4f508 	.word	0xfff4f508

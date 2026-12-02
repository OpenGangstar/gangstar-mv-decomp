/* _ZN11MenuManager15hideDialogArrowEv
 * MenuManager::hideDialogArrow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61726
 * Address: 0x00354dc9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61726
 * Status: analysis listing
 */

00354dc8 <_ZN11MenuManager15hideDialogArrowEv>:
  354dc8:	b510      	push	{r4, lr}
  354dca:	4b05      	ldr	r3, [pc, #20]	(354de0 <_ZN11MenuManager15hideDialogArrowEv+0x18>)
  354dcc:	4905      	ldr	r1, [pc, #20]	(354de4 <_ZN11MenuManager15hideDialogArrowEv+0x1c>)
  354dce:	22b4      	movs	r2, #180
  354dd0:	447b      	add	r3, pc
  354dd2:	5880      	ldr	r0, [r0, r2]
  354dd4:	1859      	adds	r1, r3, r1
  354dd6:	2200      	movs	r2, #0
  354dd8:	f05c fdac 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  354ddc:	bd10      	pop	{r4, pc}
  354dde:	46c0      	nop			(mov r8, r8)
  354de0:	0031edb4 	.word	0x0031edb4
  354de4:	fff4f508 	.word	0xfff4f508

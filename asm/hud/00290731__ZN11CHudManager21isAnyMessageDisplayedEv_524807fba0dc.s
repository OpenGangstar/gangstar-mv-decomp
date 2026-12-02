/* _ZN11CHudManager21isAnyMessageDisplayedEv
 * CHudManager::isAnyMessageDisplayed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60597
 * Address: 0x00290731  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60597
 * Status: analysis listing
 */

00290730 <_ZN11CHudManager21isAnyMessageDisplayedEv>:
  290730:	b510      	push	{r4, lr}
  290732:	23c8      	movs	r3, #200
  290734:	1c04      	adds	r4, r0, #0
  290736:	58c0      	ldr	r0, [r0, r3]
  290738:	f02a fe36 	bl	2bb3a8 <_ZN7Message11isDisplayedEv>
  29073c:	2800      	cmp	r0, #0
  29073e:	d001      	beq.n	290744 <_ZN11CHudManager21isAnyMessageDisplayedEv+0x14>
  290740:	2001      	movs	r0, #1
  290742:	bd10      	pop	{r4, pc}
  290744:	23c4      	movs	r3, #196
  290746:	58e0      	ldr	r0, [r4, r3]
  290748:	f02a fe2e 	bl	2bb3a8 <_ZN7Message11isDisplayedEv>
  29074c:	2800      	cmp	r0, #0
  29074e:	d1f7      	bne.n	290740 <_ZN11CHudManager21isAnyMessageDisplayedEv+0x10>
  290750:	23cc      	movs	r3, #204
  290752:	58e0      	ldr	r0, [r4, r3]
  290754:	f02a fe28 	bl	2bb3a8 <_ZN7Message11isDisplayedEv>
  290758:	e7f3      	b.n	290742 <_ZN11CHudManager21isAnyMessageDisplayedEv+0x12>

/* _ZN17SceneAnimationSet22destroyColladaDatabaseEv
 * SceneAnimationSet::destroyColladaDatabase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49291
 * Address: 0x00335ba5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneAnimationSet
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49291
 * Status: analysis listing
 */

00335ba4 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv>:
  335ba4:	b570      	push	{r4, r5, r6, lr}
  335ba6:	4c0e      	ldr	r4, [pc, #56]	(335be0 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0x3c>)
  335ba8:	4d0e      	ldr	r5, [pc, #56]	(335be4 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0x40>)
  335baa:	447c      	add	r4, pc
  335bac:	5963      	ldr	r3, [r4, r5]
  335bae:	681e      	ldr	r6, [r3, #0]
  335bb0:	2e00      	cmp	r6, #0
  335bb2:	d005      	beq.n	335bc0 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0x1c>
  335bb4:	1c30      	adds	r0, r6, #0
  335bb6:	f13e fa77 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  335bba:	1c30      	adds	r0, r6, #0
  335bbc:	f74b fc32 	bl	281424 <_ZdlPv>
  335bc0:	5963      	ldr	r3, [r4, r5]
  335bc2:	2200      	movs	r2, #0
  335bc4:	685e      	ldr	r6, [r3, #4]
  335bc6:	601a      	str	r2, [r3, #0]
  335bc8:	2e00      	cmp	r6, #0
  335bca:	d005      	beq.n	335bd8 <_ZN17SceneAnimationSet22destroyColladaDatabaseEv+0x34>
  335bcc:	1c30      	adds	r0, r6, #0
  335bce:	f13e fa6b 	bl	4740a8 <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  335bd2:	1c30      	adds	r0, r6, #0
  335bd4:	f74b fc26 	bl	281424 <_ZdlPv>
  335bd8:	5963      	ldr	r3, [r4, r5]
  335bda:	2200      	movs	r2, #0
  335bdc:	605a      	str	r2, [r3, #4]
  335bde:	bd70      	pop	{r4, r5, r6, pc}
  335be0:	0033dfda 	.word	0x0033dfda
  335be4:	00002678 	.word	0x00002678

/* _ZN9Character10detachPropEv
 * Character::detachProp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66773
 * Address: 0x0030dd65  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66773
 * Status: analysis listing
 */

0030dd64 <_ZN9Character10detachPropEv>:
  30dd64:	b570      	push	{r4, r5, r6, lr}
  30dd66:	24ba      	movs	r4, #186
  30dd68:	00e4      	lsls	r4, r4, #3
  30dd6a:	5903      	ldr	r3, [r0, r4]
  30dd6c:	1c05      	adds	r5, r0, #0
  30dd6e:	2b00      	cmp	r3, #0
  30dd70:	d00b      	beq.n	30dd8a <_ZN9Character10detachPropEv+0x26>
  30dd72:	6899      	ldr	r1, [r3, #8]
  30dd74:	6900      	ldr	r0, [r0, #16]
  30dd76:	f0dc fcbd 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  30dd7a:	592b      	ldr	r3, [r5, r4]
  30dd7c:	1c01      	adds	r1, r0, #0
  30dd7e:	6818      	ldr	r0, [r3, #0]
  30dd80:	6803      	ldr	r3, [r0, #0]
  30dd82:	6ddb      	ldr	r3, [r3, #92]
  30dd84:	4798      	blx	r3
  30dd86:	2300      	movs	r3, #0
  30dd88:	512b      	str	r3, [r5, r4]
  30dd8a:	bd70      	pop	{r4, r5, r6, pc}

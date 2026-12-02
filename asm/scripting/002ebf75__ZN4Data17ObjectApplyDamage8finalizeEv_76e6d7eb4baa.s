/* _ZN4Data17ObjectApplyDamage8finalizeEv
 * Data::ObjectApplyDamage::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47651
 * Address: 0x002ebf75  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectApplyDamage
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47651
 * Status: analysis listing
 */

002ebf74 <_ZN4Data17ObjectApplyDamage8finalizeEv>:
  2ebf74:	b510      	push	{r4, lr}
  2ebf76:	1c04      	adds	r4, r0, #0
  2ebf78:	6940      	ldr	r0, [r0, #20]
  2ebf7a:	2800      	cmp	r0, #0
  2ebf7c:	d004      	beq.n	2ebf88 <_ZN4Data17ObjectApplyDamage8finalizeEv+0x14>
  2ebf7e:	f795 fa4b 	bl	281418 <_ZdaPv>
  2ebf82:	2300      	movs	r3, #0
  2ebf84:	6163      	str	r3, [r4, #20]
  2ebf86:	6123      	str	r3, [r4, #16]
  2ebf88:	bd10      	pop	{r4, pc}

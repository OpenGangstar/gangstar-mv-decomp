/* _ZN13StringManager10switchPackEj
 * StringManager::switchPack(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53222
 * Address: 0x00365e75  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53222
 * Status: analysis listing
 */

00365e74 <_ZN13StringManager10switchPackEj>:
  365e74:	b570      	push	{r4, r5, r6, lr}
  365e76:	1c04      	adds	r4, r0, #0
  365e78:	1c0d      	adds	r5, r1, #0
  365e7a:	f7ff ffd9 	bl	365e30 <_ZNK13StringManager12isPackLoadedEj>
  365e7e:	2300      	movs	r3, #0
  365e80:	2800      	cmp	r0, #0
  365e82:	d001      	beq.n	365e88 <_ZN13StringManager10switchPackEj+0x14>
  365e84:	6065      	str	r5, [r4, #4]
  365e86:	2301      	movs	r3, #1
  365e88:	1c18      	adds	r0, r3, #0
  365e8a:	bd70      	pop	{r4, r5, r6, pc}

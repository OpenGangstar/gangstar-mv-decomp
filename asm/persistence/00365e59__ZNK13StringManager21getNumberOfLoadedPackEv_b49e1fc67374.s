/* _ZNK13StringManager21getNumberOfLoadedPackEv
 * StringManager::getNumberOfLoadedPack() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49173
 * Address: 0x00365e59  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49173
 * Status: analysis listing
 */

00365e58 <_ZNK13StringManager21getNumberOfLoadedPackEv>:
  365e58:	b570      	push	{r4, r5, r6, lr}
  365e5a:	1c06      	adds	r6, r0, #0
  365e5c:	2400      	movs	r4, #0
  365e5e:	2500      	movs	r5, #0
  365e60:	1c21      	adds	r1, r4, #0
  365e62:	1c30      	adds	r0, r6, #0
  365e64:	f7ff ffe4 	bl	365e30 <_ZNK13StringManager12isPackLoadedEj>
  365e68:	3401      	adds	r4, #1
  365e6a:	182d      	adds	r5, r5, r0
  365e6c:	2c08      	cmp	r4, #8
  365e6e:	d1f7      	bne.n	365e60 <_ZNK13StringManager21getNumberOfLoadedPackEv+0x8>
  365e70:	1c28      	adds	r0, r5, #0
  365e72:	bd70      	pop	{r4, r5, r6, pc}

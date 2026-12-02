/* _ZN11Persistence5ResetEv
 * Persistence::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70079
 * Address: 0x002ca809  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70079
 * Status: analysis listing
 */

002ca808 <_ZN11Persistence5ResetEv>:
  2ca808:	b510      	push	{r4, lr}
  2ca80a:	6840      	ldr	r0, [r0, #4]
  2ca80c:	2800      	cmp	r0, #0
  2ca80e:	d002      	beq.n	2ca816 <_ZN11Persistence5ResetEv+0xe>
  2ca810:	7903      	ldrb	r3, [r0, #4]
  2ca812:	2b00      	cmp	r3, #0
  2ca814:	d101      	bne.n	2ca81a <_ZN11Persistence5ResetEv+0x12>
  2ca816:	2000      	movs	r0, #0
  2ca818:	bd10      	pop	{r4, pc}
  2ca81a:	6803      	ldr	r3, [r0, #0]
  2ca81c:	2100      	movs	r1, #0
  2ca81e:	2200      	movs	r2, #0
  2ca820:	695b      	ldr	r3, [r3, #20]
  2ca822:	4798      	blx	r3
  2ca824:	2001      	movs	r0, #1
  2ca826:	e7f7      	b.n	2ca818 <_ZN11Persistence5ResetEv+0x10>

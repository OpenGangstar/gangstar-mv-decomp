/* _ZNK13CameraManager11getPositionEv
 * CameraManager::getPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62210
 * Address: 0x0035080d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62210
 * Status: analysis listing
 */

0035080c <_ZNK13CameraManager11getPositionEv>:
  35080c:	b510      	push	{r4, lr}
  35080e:	6883      	ldr	r3, [r0, #8]
  350810:	2b00      	cmp	r3, #0
  350812:	d003      	beq.n	35081c <_ZNK13CameraManager11getPositionEv+0x10>
  350814:	1c18      	adds	r0, r3, #0
  350816:	f7ff fbbf 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  35081a:	bd10      	pop	{r4, pc}
  35081c:	6800      	ldr	r0, [r0, #0]
  35081e:	23a0      	movs	r3, #160
  350820:	6802      	ldr	r2, [r0, #0]
  350822:	58d3      	ldr	r3, [r2, r3]
  350824:	4798      	blx	r3
  350826:	e7f8      	b.n	35081a <_ZNK13CameraManager11getPositionEv+0xe>

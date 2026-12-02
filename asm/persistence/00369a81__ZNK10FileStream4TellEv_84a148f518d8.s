/* _ZNK10FileStream4TellEv
 * FileStream::Tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60857
 * Address: 0x00369a81  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60857
 * Status: analysis listing
 */

00369a80 <_ZNK10FileStream4TellEv>:
  369a80:	b510      	push	{r4, lr}
  369a82:	23ae      	movs	r3, #174
  369a84:	00db      	lsls	r3, r3, #3
  369a86:	58c2      	ldr	r2, [r0, r3]
  369a88:	2a00      	cmp	r2, #0
  369a8a:	d004      	beq.n	369a96 <_ZNK10FileStream4TellEv+0x16>
  369a8c:	6813      	ldr	r3, [r2, #0]
  369a8e:	1c10      	adds	r0, r2, #0
  369a90:	6a5b      	ldr	r3, [r3, #36]
  369a92:	4798      	blx	r3
  369a94:	bd10      	pop	{r4, pc}
  369a96:	3008      	adds	r0, #8
  369a98:	f1a9 f8a6 	bl	512be8 <_ZNK3glf10FileStream4TellEv>
  369a9c:	e7fa      	b.n	369a94 <_ZNK10FileStream4TellEv+0x14>

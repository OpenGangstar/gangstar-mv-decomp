/* _ZNK10FileStream7IsValidEv
 * FileStream::IsValid() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64099
 * Address: 0x00369a61  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64099
 * Status: analysis listing
 */

00369a60 <_ZNK10FileStream7IsValidEv>:
  369a60:	b510      	push	{r4, lr}
  369a62:	23ae      	movs	r3, #174
  369a64:	00db      	lsls	r3, r3, #3
  369a66:	58c2      	ldr	r2, [r0, r3]
  369a68:	2a00      	cmp	r2, #0
  369a6a:	d004      	beq.n	369a76 <_ZNK10FileStream7IsValidEv+0x16>
  369a6c:	6813      	ldr	r3, [r2, #0]
  369a6e:	1c10      	adds	r0, r2, #0
  369a70:	6bdb      	ldr	r3, [r3, #60]
  369a72:	4798      	blx	r3
  369a74:	bd10      	pop	{r4, pc}
  369a76:	3008      	adds	r0, #8
  369a78:	f1ab f9f2 	bl	514e60 <_ZNK3glf6Stream8IsOpenedEv>
  369a7c:	e7fa      	b.n	369a74 <_ZNK10FileStream7IsValidEv+0x14>

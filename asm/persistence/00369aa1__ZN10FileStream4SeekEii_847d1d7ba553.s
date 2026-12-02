/* _ZN10FileStream4SeekEii
 * FileStream::Seek(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46343
 * Address: 0x00369aa1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46343
 * Status: analysis listing
 */

00369aa0 <_ZN10FileStream4SeekEii>:
  369aa0:	b510      	push	{r4, lr}
  369aa2:	2a00      	cmp	r2, #0
  369aa4:	d005      	beq.n	369ab2 <_ZN10FileStream4SeekEii+0x12>
  369aa6:	2301      	movs	r3, #1
  369aa8:	2a01      	cmp	r2, #1
  369aaa:	d003      	beq.n	369ab4 <_ZN10FileStream4SeekEii+0x14>
  369aac:	2302      	movs	r3, #2
  369aae:	2a02      	cmp	r2, #2
  369ab0:	d000      	beq.n	369ab4 <_ZN10FileStream4SeekEii+0x14>
  369ab2:	2300      	movs	r3, #0
  369ab4:	22ae      	movs	r2, #174
  369ab6:	00d2      	lsls	r2, r2, #3
  369ab8:	5882      	ldr	r2, [r0, r2]
  369aba:	2a00      	cmp	r2, #0
  369abc:	d005      	beq.n	369aca <_ZN10FileStream4SeekEii+0x2a>
  369abe:	6813      	ldr	r3, [r2, #0]
  369ac0:	1c10      	adds	r0, r2, #0
  369ac2:	2200      	movs	r2, #0
  369ac4:	699b      	ldr	r3, [r3, #24]
  369ac6:	4798      	blx	r3
  369ac8:	bd10      	pop	{r4, pc}
  369aca:	1c1a      	adds	r2, r3, #0
  369acc:	3008      	adds	r0, #8
  369ace:	f1a9 f9c7 	bl	512e60 <_ZN3glf10FileStream4SeekEiNS_3ios4seekE>
  369ad2:	e7f9      	b.n	369ac8 <_ZN10FileStream4SeekEii+0x28>

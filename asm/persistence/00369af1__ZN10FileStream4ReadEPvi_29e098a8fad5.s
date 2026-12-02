/* _ZN10FileStream4ReadEPvi
 * FileStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60132
 * Address: 0x00369af1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60132
 * Status: analysis listing
 */

00369af0 <_ZN10FileStream4ReadEPvi>:
  369af0:	b510      	push	{r4, lr}
  369af2:	23ae      	movs	r3, #174
  369af4:	00db      	lsls	r3, r3, #3
  369af6:	58c4      	ldr	r4, [r0, r3]
  369af8:	2c00      	cmp	r4, #0
  369afa:	d004      	beq.n	369b06 <_ZN10FileStream4ReadEPvi+0x16>
  369afc:	6823      	ldr	r3, [r4, #0]
  369afe:	1c20      	adds	r0, r4, #0
  369b00:	68db      	ldr	r3, [r3, #12]
  369b02:	4798      	blx	r3
  369b04:	bd10      	pop	{r4, pc}
  369b06:	3008      	adds	r0, #8
  369b08:	f1a9 f97a 	bl	512e00 <_ZN3glf10FileStream4ReadEPvj>
  369b0c:	e7fa      	b.n	369b04 <_ZN10FileStream4ReadEPvi+0x14>

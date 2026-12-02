/* _ZN10FileStream6CreateEPKc
 * FileStream::Create(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68369
 * Address: 0x00369bfd  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68369
 * Status: analysis listing
 */

00369bfc <_ZN10FileStream6CreateEPKc>:
  369bfc:	b510      	push	{r4, lr}
  369bfe:	2220      	movs	r2, #32
  369c00:	1c04      	adds	r4, r0, #0
  369c02:	f7ff ff9b 	bl	369b3c <_ZN10FileStream4OpenEPKci>
  369c06:	2300      	movs	r3, #0
  369c08:	2800      	cmp	r0, #0
  369c0a:	d004      	beq.n	369c16 <_ZN10FileStream6CreateEPKc+0x1a>
  369c0c:	6823      	ldr	r3, [r4, #0]
  369c0e:	1c20      	adds	r0, r4, #0
  369c10:	689b      	ldr	r3, [r3, #8]
  369c12:	4798      	blx	r3
  369c14:	2301      	movs	r3, #1
  369c16:	1c18      	adds	r0, r3, #0
  369c18:	bd10      	pop	{r4, pc}

/* _ZN14CStreamTexture14setNightActiveEb
 * CStreamTexture::setNightActive(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55962
 * Address: 0x002dfcfd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55962
 * Status: analysis listing
 */

002dfcfc <_ZN14CStreamTexture14setNightActiveEb>:
  2dfcfc:	b510      	push	{r4, lr}
  2dfcfe:	2360      	movs	r3, #96
  2dfd00:	5cc2      	ldrb	r2, [r0, r3]
  2dfd02:	428a      	cmp	r2, r1
  2dfd04:	d003      	beq.n	2dfd0e <_ZN14CStreamTexture14setNightActiveEb+0x12>
  2dfd06:	54c1      	strb	r1, [r0, r3]
  2dfd08:	2100      	movs	r1, #0
  2dfd0a:	f7ff ff9d 	bl	2dfc48 <_ZN14CStreamTexture11resetStreamEb>
  2dfd0e:	bd10      	pop	{r4, pc}

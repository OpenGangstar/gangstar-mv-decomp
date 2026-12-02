/* _ZN14CStreamTexture6streamERi
 * CStreamTexture::stream(int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62812
 * Address: 0x002e03a9  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62812
 * Status: analysis listing
 */

002e03a8 <_ZN14CStreamTexture6streamERi>:
  2e03a8:	b510      	push	{r4, lr}
  2e03aa:	2300      	movs	r3, #0
  2e03ac:	63c3      	str	r3, [r0, #60]
  2e03ae:	1c04      	adds	r4, r0, #0
  2e03b0:	f7ff fd4a 	bl	2dfe48 <_ZN14CStreamTexture14loadPVRTextureERi>
  2e03b4:	2300      	movs	r3, #0
  2e03b6:	2801      	cmp	r0, #1
  2e03b8:	d101      	bne.n	2e03be <_ZN14CStreamTexture6streamERi+0x16>
  2e03ba:	63e0      	str	r0, [r4, #60]
  2e03bc:	2301      	movs	r3, #1
  2e03be:	1c18      	adds	r0, r3, #0
  2e03c0:	bd10      	pop	{r4, pc}

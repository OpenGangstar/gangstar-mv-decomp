/* _ZN14CStreamTexture15getPoolMaterialEv
 * CStreamTexture::getPoolMaterial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65259
 * Address: 0x002df991  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65259
 * Status: analysis listing
 */

002df990 <_ZN14CStreamTexture15getPoolMaterialEv>:
  2df990:	6d0b      	ldr	r3, [r1, #80]
  2df992:	6003      	str	r3, [r0, #0]
  2df994:	2b00      	cmp	r3, #0
  2df996:	d002      	beq.n	2df99e <_ZN14CStreamTexture15getPoolMaterialEv+0xe>
  2df998:	681a      	ldr	r2, [r3, #0]
  2df99a:	3201      	adds	r2, #1
  2df99c:	601a      	str	r2, [r3, #0]
  2df99e:	4770      	bx	lr

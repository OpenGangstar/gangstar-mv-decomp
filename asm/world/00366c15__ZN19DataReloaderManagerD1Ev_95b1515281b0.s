/* _ZN19DataReloaderManagerD1Ev
 * DataReloaderManager::~DataReloaderManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67822
 * Address: 0x00366c15  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DataReloaderManager
 * Source file candidate: DataReloaderManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67822
 * Status: analysis listing
 */

00366c14 <_ZN19DataReloaderManagerD1Ev>:
  366c14:	b570      	push	{r4, r5, r6, lr}
  366c16:	4b12      	ldr	r3, [pc, #72]	(366c60 <_ZN19DataReloaderManagerD1Ev+0x4c>)
  366c18:	4a12      	ldr	r2, [pc, #72]	(366c64 <_ZN19DataReloaderManagerD1Ev+0x50>)
  366c1a:	6844      	ldr	r4, [r0, #4]
  366c1c:	447b      	add	r3, pc
  366c1e:	589a      	ldr	r2, [r3, r2]
  366c20:	6883      	ldr	r3, [r0, #8]
  366c22:	1c06      	adds	r6, r0, #0
  366c24:	3208      	adds	r2, #8
  366c26:	6002      	str	r2, [r0, #0]
  366c28:	1c18      	adds	r0, r3, #0
  366c2a:	429c      	cmp	r4, r3
  366c2c:	d011      	beq.n	366c52 <_ZN19DataReloaderManagerD1Ev+0x3e>
  366c2e:	6825      	ldr	r5, [r4, #0]
  366c30:	2d00      	cmp	r5, #0
  366c32:	d00a      	beq.n	366c4a <_ZN19DataReloaderManagerD1Ev+0x36>
  366c34:	1c28      	adds	r0, r5, #0
  366c36:	301c      	adds	r0, #28
  366c38:	f71c ffd6 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  366c3c:	1d28      	adds	r0, r5, #4
  366c3e:	f71c ffd3 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  366c42:	1c28      	adds	r0, r5, #0
  366c44:	f71a fbee 	bl	281424 <_ZdlPv>
  366c48:	68b3      	ldr	r3, [r6, #8]
  366c4a:	3404      	adds	r4, #4
  366c4c:	429c      	cmp	r4, r3
  366c4e:	d1ee      	bne.n	366c2e <_ZN19DataReloaderManagerD1Ev+0x1a>
  366c50:	6870      	ldr	r0, [r6, #4]
  366c52:	2800      	cmp	r0, #0
  366c54:	d002      	beq.n	366c5c <_ZN19DataReloaderManagerD1Ev+0x48>
  366c56:	2100      	movs	r1, #0
  366c58:	f71a fbae 	bl	2813b8 <_Z10CustomFreePvi>
  366c5c:	1c30      	adds	r0, r6, #0
  366c5e:	bd70      	pop	{r4, r5, r6, pc}
  366c60:	0030cf68 	.word	0x0030cf68
  366c64:	000023b8 	.word	0x000023b8

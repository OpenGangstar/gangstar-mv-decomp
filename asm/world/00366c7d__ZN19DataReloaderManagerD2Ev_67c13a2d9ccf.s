/* _ZN19DataReloaderManagerD2Ev
 * DataReloaderManager::~DataReloaderManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59742
 * Address: 0x00366c7d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DataReloaderManager
 * Source file candidate: DataReloaderManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59742
 * Status: analysis listing
 */

00366c7c <_ZN19DataReloaderManagerD2Ev>:
  366c7c:	b570      	push	{r4, r5, r6, lr}
  366c7e:	4b12      	ldr	r3, [pc, #72]	(366cc8 <_ZN19DataReloaderManagerD2Ev+0x4c>)
  366c80:	4a12      	ldr	r2, [pc, #72]	(366ccc <_ZN19DataReloaderManagerD2Ev+0x50>)
  366c82:	6844      	ldr	r4, [r0, #4]
  366c84:	447b      	add	r3, pc
  366c86:	589a      	ldr	r2, [r3, r2]
  366c88:	6883      	ldr	r3, [r0, #8]
  366c8a:	1c06      	adds	r6, r0, #0
  366c8c:	3208      	adds	r2, #8
  366c8e:	6002      	str	r2, [r0, #0]
  366c90:	1c18      	adds	r0, r3, #0
  366c92:	429c      	cmp	r4, r3
  366c94:	d011      	beq.n	366cba <_ZN19DataReloaderManagerD2Ev+0x3e>
  366c96:	6825      	ldr	r5, [r4, #0]
  366c98:	2d00      	cmp	r5, #0
  366c9a:	d00a      	beq.n	366cb2 <_ZN19DataReloaderManagerD2Ev+0x36>
  366c9c:	1c28      	adds	r0, r5, #0
  366c9e:	301c      	adds	r0, #28
  366ca0:	f71c ffa2 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  366ca4:	1d28      	adds	r0, r5, #4
  366ca6:	f71c ff9f 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  366caa:	1c28      	adds	r0, r5, #0
  366cac:	f71a fbba 	bl	281424 <_ZdlPv>
  366cb0:	68b3      	ldr	r3, [r6, #8]
  366cb2:	3404      	adds	r4, #4
  366cb4:	429c      	cmp	r4, r3
  366cb6:	d1ee      	bne.n	366c96 <_ZN19DataReloaderManagerD2Ev+0x1a>
  366cb8:	6870      	ldr	r0, [r6, #4]
  366cba:	2800      	cmp	r0, #0
  366cbc:	d002      	beq.n	366cc4 <_ZN19DataReloaderManagerD2Ev+0x48>
  366cbe:	2100      	movs	r1, #0
  366cc0:	f71a fb7a 	bl	2813b8 <_Z10CustomFreePvi>
  366cc4:	1c30      	adds	r0, r6, #0
  366cc6:	bd70      	pop	{r4, r5, r6, pc}
  366cc8:	0030cf00 	.word	0x0030cf00
  366ccc:	000023b8 	.word	0x000023b8

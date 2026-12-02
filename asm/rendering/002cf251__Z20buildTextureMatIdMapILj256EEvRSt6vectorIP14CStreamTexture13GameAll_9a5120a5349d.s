/* _Z20buildTextureMatIdMapILj256EEvRSt6vectorIP14CStreamTexture13GameAllocatorIS2_EERAT__S2_
 * void buildTextureMatIdMap<256u>(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&, CStreamTexture* (&) [256u])
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72370
 * Address: 0x002cf251  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:buildTextureMatIdMap
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72370
 * Status: analysis listing
 */

002cf250 <_Z20buildTextureMatIdMapILj256EEvRSt6vectorIP14CStreamTexture13GameAllocatorIS2_EERAT__S2_>:
  2cf250:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cf252:	6803      	ldr	r3, [r0, #0]
  2cf254:	6842      	ldr	r2, [r0, #4]
  2cf256:	1c05      	adds	r5, r0, #0
  2cf258:	1c0f      	adds	r7, r1, #0
  2cf25a:	1ad2      	subs	r2, r2, r3
  2cf25c:	1092      	asrs	r2, r2, #2
  2cf25e:	2a00      	cmp	r2, #0
  2cf260:	d011      	beq.n	2cf286 <_Z20buildTextureMatIdMapILj256EEvRSt6vectorIP14CStreamTexture13GameAllocatorIS2_EERAT__S2_+0x36>
  2cf262:	2600      	movs	r6, #0
  2cf264:	2400      	movs	r4, #0
  2cf266:	00b6      	lsls	r6, r6, #2
  2cf268:	5998      	ldr	r0, [r3, r6]
  2cf26a:	f010 fb99 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2cf26e:	682b      	ldr	r3, [r5, #0]
  2cf270:	0080      	lsls	r0, r0, #2
  2cf272:	3401      	adds	r4, #1
  2cf274:	599b      	ldr	r3, [r3, r6]
  2cf276:	1c26      	adds	r6, r4, #0
  2cf278:	51c3      	str	r3, [r0, r7]
  2cf27a:	682b      	ldr	r3, [r5, #0]
  2cf27c:	686a      	ldr	r2, [r5, #4]
  2cf27e:	1ad2      	subs	r2, r2, r3
  2cf280:	1092      	asrs	r2, r2, #2
  2cf282:	42a2      	cmp	r2, r4
  2cf284:	d8ef      	bhi.n	2cf266 <_Z20buildTextureMatIdMapILj256EEvRSt6vectorIP14CStreamTexture13GameAllocatorIS2_EERAT__S2_+0x16>
  2cf286:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

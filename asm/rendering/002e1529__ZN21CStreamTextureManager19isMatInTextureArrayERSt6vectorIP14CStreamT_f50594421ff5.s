/* _ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE
 * CStreamTextureManager::isMatInTextureArray(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&, boost::intrusive_ptr<glitch::video::CMaterial>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67194
 * Address: 0x002e1529  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67194
 * Status: analysis listing
 */

002e1528 <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE>:
  2e1528:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e152a:	4657      	mov	r7, sl
  2e152c:	464e      	mov	r6, r9
  2e152e:	4645      	mov	r5, r8
  2e1530:	b4e0      	push	{r5, r6, r7}
  2e1532:	6803      	ldr	r3, [r0, #0]
  2e1534:	6842      	ldr	r2, [r0, #4]
  2e1536:	b082      	sub	sp, #8
  2e1538:	1c05      	adds	r5, r0, #0
  2e153a:	1ad2      	subs	r2, r2, r3
  2e153c:	1092      	asrs	r2, r2, #2
  2e153e:	4688      	mov	r8, r1
  2e1540:	2a00      	cmp	r2, #0
  2e1542:	d01e      	beq.n	2e1582 <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5a>
  2e1544:	2200      	movs	r2, #0
  2e1546:	2700      	movs	r7, #0
  2e1548:	ac01      	add	r4, sp, #4
  2e154a:	e007      	b.n	2e155c <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x34>
  2e154c:	682b      	ldr	r3, [r5, #0]
  2e154e:	6869      	ldr	r1, [r5, #4]
  2e1550:	3701      	adds	r7, #1
  2e1552:	1c3a      	adds	r2, r7, #0
  2e1554:	1ac9      	subs	r1, r1, r3
  2e1556:	1089      	asrs	r1, r1, #2
  2e1558:	42b9      	cmp	r1, r7
  2e155a:	d912      	bls.n	2e1582 <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5a>
  2e155c:	0092      	lsls	r2, r2, #2
  2e155e:	5899      	ldr	r1, [r3, r2]
  2e1560:	1c20      	adds	r0, r4, #0
  2e1562:	4692      	mov	sl, r2
  2e1564:	f7fe fa14 	bl	2df990 <_ZN14CStreamTexture15getPoolMaterialEv>
  2e1568:	6822      	ldr	r2, [r4, #0]
  2e156a:	4643      	mov	r3, r8
  2e156c:	681e      	ldr	r6, [r3, #0]
  2e156e:	4691      	mov	r9, r2
  2e1570:	1c20      	adds	r0, r4, #0
  2e1572:	f7a2 fb27 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2e1576:	45b1      	cmp	r9, r6
  2e1578:	d1e8      	bne.n	2e154c <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x24>
  2e157a:	682b      	ldr	r3, [r5, #0]
  2e157c:	4652      	mov	r2, sl
  2e157e:	5898      	ldr	r0, [r3, r2]
  2e1580:	e000      	b.n	2e1584 <_ZN21CStreamTextureManager19isMatInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEN5boost13intrusive_ptrIN6glitch5video9CMaterialEEE+0x5c>
  2e1582:	2000      	movs	r0, #0
  2e1584:	b002      	add	sp, #8
  2e1586:	bc1c      	pop	{r2, r3, r4}
  2e1588:	4690      	mov	r8, r2
  2e158a:	4699      	mov	r9, r3
  2e158c:	46a2      	mov	sl, r4
  2e158e:	bdf0      	pop	{r4, r5, r6, r7, pc}

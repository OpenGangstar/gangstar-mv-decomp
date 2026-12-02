/* _ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi
 * CStreamTextureManager::isMatIDInTextureArray(std::vector<CStreamTexture*, GameAllocator<CStreamTexture*> >&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59589
 * Address: 0x002e14e9  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59589
 * Status: analysis listing
 */

002e14e8 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi>:
  2e14e8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e14ea:	6803      	ldr	r3, [r0, #0]
  2e14ec:	6842      	ldr	r2, [r0, #4]
  2e14ee:	1c05      	adds	r5, r0, #0
  2e14f0:	1c0f      	adds	r7, r1, #0
  2e14f2:	1ad2      	subs	r2, r2, r3
  2e14f4:	1092      	asrs	r2, r2, #2
  2e14f6:	2a00      	cmp	r2, #0
  2e14f8:	d013      	beq.n	2e1522 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi+0x3a>
  2e14fa:	2600      	movs	r6, #0
  2e14fc:	2400      	movs	r4, #0
  2e14fe:	e007      	b.n	2e1510 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi+0x28>
  2e1500:	682b      	ldr	r3, [r5, #0]
  2e1502:	686a      	ldr	r2, [r5, #4]
  2e1504:	3401      	adds	r4, #1
  2e1506:	1c26      	adds	r6, r4, #0
  2e1508:	1ad2      	subs	r2, r2, r3
  2e150a:	1092      	asrs	r2, r2, #2
  2e150c:	4294      	cmp	r4, r2
  2e150e:	d208      	bcs.n	2e1522 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi+0x3a>
  2e1510:	00b6      	lsls	r6, r6, #2
  2e1512:	5998      	ldr	r0, [r3, r6]
  2e1514:	f7fe fa44 	bl	2df9a0 <_ZN14CStreamTexture17getPoolMaterialIDEv>
  2e1518:	42b8      	cmp	r0, r7
  2e151a:	d1f1      	bne.n	2e1500 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi+0x18>
  2e151c:	682b      	ldr	r3, [r5, #0]
  2e151e:	5998      	ldr	r0, [r3, r6]
  2e1520:	e000      	b.n	2e1524 <_ZN21CStreamTextureManager21isMatIDInTextureArrayERSt6vectorIP14CStreamTexture13GameAllocatorIS2_EEi+0x3c>
  2e1522:	2000      	movs	r0, #0
  2e1524:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

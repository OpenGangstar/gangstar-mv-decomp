/* _ZN21CStreamTextureManagerC1Ev
 * CStreamTextureManager::CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70651
 * Address: 0x002e17ad  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70651
 * Status: analysis listing
 */

002e17ac <_ZN21CStreamTextureManagerC1Ev>:
  2e17ac:	b510      	push	{r4, lr}
  2e17ae:	2300      	movs	r3, #0
  2e17b0:	1c04      	adds	r4, r0, #0
  2e17b2:	6003      	str	r3, [r0, #0]
  2e17b4:	6043      	str	r3, [r0, #4]
  2e17b6:	6083      	str	r3, [r0, #8]
  2e17b8:	60c3      	str	r3, [r0, #12]
  2e17ba:	6103      	str	r3, [r0, #16]
  2e17bc:	6143      	str	r3, [r0, #20]
  2e17be:	6183      	str	r3, [r0, #24]
  2e17c0:	61c3      	str	r3, [r0, #28]
  2e17c2:	6203      	str	r3, [r0, #32]
  2e17c4:	6243      	str	r3, [r0, #36]
  2e17c6:	f7ff ff87 	bl	2e16d8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE7reserveEj.clone.1>
  2e17ca:	1c20      	adds	r0, r4, #0
  2e17cc:	3018      	adds	r0, #24
  2e17ce:	f7ff ff83 	bl	2e16d8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE7reserveEj.clone.1>
  2e17d2:	1c20      	adds	r0, r4, #0
  2e17d4:	300c      	adds	r0, #12
  2e17d6:	f7ff ffa7 	bl	2e1728 <_ZNSt6vectorIP11PoolTexture13GameAllocatorIS1_EE7reserveEj.clone.2>
  2e17da:	1c20      	adds	r0, r4, #0
  2e17dc:	bd10      	pop	{r4, pc}

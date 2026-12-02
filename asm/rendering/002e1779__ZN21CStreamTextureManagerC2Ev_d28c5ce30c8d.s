/* _ZN21CStreamTextureManagerC2Ev
 * CStreamTextureManager::CStreamTextureManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61830
 * Address: 0x002e1779  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61830
 * Status: analysis listing
 */

002e1778 <_ZN21CStreamTextureManagerC2Ev>:
  2e1778:	b510      	push	{r4, lr}
  2e177a:	2300      	movs	r3, #0
  2e177c:	1c04      	adds	r4, r0, #0
  2e177e:	6003      	str	r3, [r0, #0]
  2e1780:	6043      	str	r3, [r0, #4]
  2e1782:	6083      	str	r3, [r0, #8]
  2e1784:	60c3      	str	r3, [r0, #12]
  2e1786:	6103      	str	r3, [r0, #16]
  2e1788:	6143      	str	r3, [r0, #20]
  2e178a:	6183      	str	r3, [r0, #24]
  2e178c:	61c3      	str	r3, [r0, #28]
  2e178e:	6203      	str	r3, [r0, #32]
  2e1790:	6243      	str	r3, [r0, #36]
  2e1792:	f7ff ffa1 	bl	2e16d8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE7reserveEj.clone.1>
  2e1796:	1c20      	adds	r0, r4, #0
  2e1798:	3018      	adds	r0, #24
  2e179a:	f7ff ff9d 	bl	2e16d8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE7reserveEj.clone.1>
  2e179e:	1c20      	adds	r0, r4, #0
  2e17a0:	300c      	adds	r0, #12
  2e17a2:	f7ff ffc1 	bl	2e1728 <_ZNSt6vectorIP11PoolTexture13GameAllocatorIS1_EE7reserveEj.clone.2>
  2e17a6:	1c20      	adds	r0, r4, #0
  2e17a8:	bd10      	pop	{r4, pc}

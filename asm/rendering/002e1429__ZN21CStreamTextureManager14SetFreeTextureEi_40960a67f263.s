/* _ZN21CStreamTextureManager14SetFreeTextureEi
 * CStreamTextureManager::SetFreeTexture(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60838
 * Address: 0x002e1429  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60838
 * Status: analysis listing
 */

002e1428 <_ZN21CStreamTextureManager14SetFreeTextureEi>:
  2e1428:	68c3      	ldr	r3, [r0, #12]
  2e142a:	0089      	lsls	r1, r1, #2
  2e142c:	2201      	movs	r2, #1
  2e142e:	58cb      	ldr	r3, [r1, r3]
  2e1430:	721a      	strb	r2, [r3, #8]
  2e1432:	4770      	bx	lr

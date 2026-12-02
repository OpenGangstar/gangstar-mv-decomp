/* _ZN16AnimationManager22getAnimationDescriptorEi
 * AnimationManager::getAnimationDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55937
 * Address: 0x0032fd59  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55937
 * Status: analysis listing
 */

0032fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>:
  32fd58:	4b04      	ldr	r3, [pc, #16]	(32fd6c <_ZN16AnimationManager22getAnimationDescriptorEi+0x14>)
  32fd5a:	4a05      	ldr	r2, [pc, #20]	(32fd70 <_ZN16AnimationManager22getAnimationDescriptorEi+0x18>)
  32fd5c:	447b      	add	r3, pc
  32fd5e:	589b      	ldr	r3, [r3, r2]
  32fd60:	00c2      	lsls	r2, r0, #3
  32fd62:	1a10      	subs	r0, r2, r0
  32fd64:	681b      	ldr	r3, [r3, #0]
  32fd66:	0080      	lsls	r0, r0, #2
  32fd68:	1818      	adds	r0, r3, r0
  32fd6a:	4770      	bx	lr
  32fd6c:	00343e28 	.word	0x00343e28
  32fd70:	00003358 	.word	0x00003358

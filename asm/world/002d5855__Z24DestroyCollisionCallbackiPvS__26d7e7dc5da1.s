/* _Z24DestroyCollisionCallbackiPvS_
 * DestroyCollisionCallback(int, void*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46018
 * Address: 0x002d5855  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestroyCollisionCallback; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46018
 * Status: analysis listing
 */

002d5854 <_Z24DestroyCollisionCallbackiPvS_>:
  2d5854:	b500      	push	{lr}
  2d5856:	4b0a      	ldr	r3, [pc, #40]	(2d5880 <_Z24DestroyCollisionCallbackiPvS_+0x2c>)
  2d5858:	4a0a      	ldr	r2, [pc, #40]	(2d5884 <_Z24DestroyCollisionCallbackiPvS_+0x30>)
  2d585a:	b083      	sub	sp, #12
  2d585c:	447b      	add	r3, pc
  2d585e:	5898      	ldr	r0, [r3, r2]
  2d5860:	9101      	str	r1, [sp, #4]
  2d5862:	6982      	ldr	r2, [r0, #24]
  2d5864:	6903      	ldr	r3, [r0, #16]
  2d5866:	3a04      	subs	r2, #4
  2d5868:	4293      	cmp	r3, r2
  2d586a:	d005      	beq.n	2d5878 <_Z24DestroyCollisionCallbackiPvS_+0x24>
  2d586c:	6019      	str	r1, [r3, #0]
  2d586e:	6903      	ldr	r3, [r0, #16]
  2d5870:	3304      	adds	r3, #4
  2d5872:	6103      	str	r3, [r0, #16]
  2d5874:	b003      	add	sp, #12
  2d5876:	bd00      	pop	{pc}
  2d5878:	a901      	add	r1, sp, #4
  2d587a:	f7ff fce1 	bl	2d5240 <_ZNSt5dequeIPvSaIS0_EE18_M_push_back_aux_vERKS0_>
  2d587e:	e7f9      	b.n	2d5874 <_Z24DestroyCollisionCallbackiPvS_+0x20>
  2d5880:	0039e328 	.word	0x0039e328
  2d5884:	00000750 	.word	0x00000750

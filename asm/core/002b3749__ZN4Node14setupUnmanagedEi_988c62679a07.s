/* _ZN4Node14setupUnmanagedEi
 * Node::setupUnmanaged(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68692
 * Address: 0x002b3749  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Node; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68692
 * Status: analysis listing
 */

002b3748 <_ZN4Node14setupUnmanagedEi>:
  2b3748:	b570      	push	{r4, r5, r6, lr}
  2b374a:	4b0b      	ldr	r3, [pc, #44]	(2b3778 <_ZN4Node14setupUnmanagedEi+0x30>)
  2b374c:	1c04      	adds	r4, r0, #0
  2b374e:	447b      	add	r3, pc
  2b3750:	2900      	cmp	r1, #0
  2b3752:	dd0f      	ble.n	2b3774 <_ZN4Node14setupUnmanagedEi+0x2c>
  2b3754:	6882      	ldr	r2, [r0, #8]
  2b3756:	2a00      	cmp	r2, #0
  2b3758:	d10c      	bne.n	2b3774 <_ZN4Node14setupUnmanagedEi+0x2c>
  2b375a:	008d      	lsls	r5, r1, #2
  2b375c:	4907      	ldr	r1, [pc, #28]	(2b377c <_ZN4Node14setupUnmanagedEi+0x34>)
  2b375e:	225e      	movs	r2, #94
  2b3760:	1c28      	adds	r0, r5, #0
  2b3762:	1859      	adds	r1, r3, r1
  2b3764:	2302      	movs	r3, #2
  2b3766:	f7cd fedb 	bl	281520 <_Z11CustomAllocjPKcii>
  2b376a:	2100      	movs	r1, #0
  2b376c:	60a0      	str	r0, [r4, #8]
  2b376e:	1c2a      	adds	r2, r5, #0
  2b3770:	f7cb e8f2 	blx	27e958 <_stack+0x1fe958>
  2b3774:	bd70      	pop	{r4, r5, r6, pc}
  2b3776:	46c0      	nop			(mov r8, r8)
  2b3778:	003c0436 	.word	0x003c0436
  2b377c:	fff45a00 	.word	0xfff45a00

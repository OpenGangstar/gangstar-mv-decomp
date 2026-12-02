/* _ZN16SceneNodeManager11getInstanceEv
 * SceneNodeManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68069
 * Address: 0x002b3929  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68069
 * Status: analysis listing
 */

002b3928 <_ZN16SceneNodeManager11getInstanceEv>:
  2b3928:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b392a:	4c10      	ldr	r4, [pc, #64]	(2b396c <_ZN16SceneNodeManager11getInstanceEv+0x44>)
  2b392c:	4d10      	ldr	r5, [pc, #64]	(2b3970 <_ZN16SceneNodeManager11getInstanceEv+0x48>)
  2b392e:	447c      	add	r4, pc
  2b3930:	1966      	adds	r6, r4, r5
  2b3932:	68f3      	ldr	r3, [r6, #12]
  2b3934:	07da      	lsls	r2, r3, #31
  2b3936:	d503      	bpl.n	2b3940 <_ZN16SceneNodeManager11getInstanceEv+0x18>
  2b3938:	1964      	adds	r4, r4, r5
  2b393a:	1c20      	adds	r0, r4, #0
  2b393c:	3010      	adds	r0, #16
  2b393e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b3940:	1c37      	adds	r7, r6, #0
  2b3942:	370c      	adds	r7, #12
  2b3944:	1c38      	adds	r0, r7, #0
  2b3946:	f7cb e964 	blx	27ec10 <_stack+0x1fec10>
  2b394a:	2800      	cmp	r0, #0
  2b394c:	d0f4      	beq.n	2b3938 <_ZN16SceneNodeManager11getInstanceEv+0x10>
  2b394e:	3610      	adds	r6, #16
  2b3950:	1c30      	adds	r0, r6, #0
  2b3952:	f7ff fd03 	bl	2b335c <_ZN16SceneNodeManagerC1Ev>
  2b3956:	1c38      	adds	r0, r7, #0
  2b3958:	f7cb ea7a 	blx	27ee50 <_stack+0x1fee50>
  2b395c:	4b05      	ldr	r3, [pc, #20]	(2b3974 <_ZN16SceneNodeManager11getInstanceEv+0x4c>)
  2b395e:	1c30      	adds	r0, r6, #0
  2b3960:	58e1      	ldr	r1, [r4, r3]
  2b3962:	4b05      	ldr	r3, [pc, #20]	(2b3978 <_ZN16SceneNodeManager11getInstanceEv+0x50>)
  2b3964:	58e2      	ldr	r2, [r4, r3]
  2b3966:	f7ca ef6e 	blx	27e844 <_stack+0x1fe844>
  2b396a:	e7e5      	b.n	2b3938 <_ZN16SceneNodeManager11getInstanceEv+0x10>
  2b396c:	003c0256 	.word	0x003c0256
  2b3970:	00430e84 	.word	0x00430e84
  2b3974:	0000146c 	.word	0x0000146c
  2b3978:	00001220 	.word	0x00001220

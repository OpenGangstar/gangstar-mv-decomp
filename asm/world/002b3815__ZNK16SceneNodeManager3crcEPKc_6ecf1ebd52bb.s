/* _ZNK16SceneNodeManager3crcEPKc
 * SceneNodeManager::crc(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65028
 * Address: 0x002b3815  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65028
 * Status: analysis listing
 */

002b3814 <_ZNK16SceneNodeManager3crcEPKc>:
  2b3814:	b570      	push	{r4, r5, r6, lr}
  2b3816:	1c04      	adds	r4, r0, #0
  2b3818:	1c08      	adds	r0, r1, #0
  2b381a:	1c0d      	adds	r5, r1, #0
  2b381c:	f7ca ee38 	blx	27e490 <_stack+0x1fe490>
  2b3820:	2300      	movs	r3, #0
  2b3822:	2800      	cmp	r0, #0
  2b3824:	dd10      	ble.n	2b3848 <_ZNK16SceneNodeManager3crcEPKc+0x34>
  2b3826:	2301      	movs	r3, #1
  2b3828:	182e      	adds	r6, r5, r0
  2b382a:	425b      	negs	r3, r3
  2b382c:	20ff      	movs	r0, #255
  2b382e:	7829      	ldrb	r1, [r5, #0]
  2b3830:	0a1a      	lsrs	r2, r3, #8
  2b3832:	4003      	ands	r3, r0
  2b3834:	404b      	eors	r3, r1
  2b3836:	3308      	adds	r3, #8
  2b3838:	009b      	lsls	r3, r3, #2
  2b383a:	18e3      	adds	r3, r4, r3
  2b383c:	685b      	ldr	r3, [r3, #4]
  2b383e:	3501      	adds	r5, #1
  2b3840:	4053      	eors	r3, r2
  2b3842:	42b5      	cmp	r5, r6
  2b3844:	d1f3      	bne.n	2b382e <_ZNK16SceneNodeManager3crcEPKc+0x1a>
  2b3846:	43db      	mvns	r3, r3
  2b3848:	1c18      	adds	r0, r3, #0
  2b384a:	bd70      	pop	{r4, r5, r6, pc}

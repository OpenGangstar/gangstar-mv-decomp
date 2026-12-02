/* _ZN12EventManager7_detachEiP14IEventReceiver
 * EventManager::_detach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58213
 * Address: 0x00370ef1  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58213
 * Status: analysis listing
 */

00370ef0 <_ZN12EventManager7_detachEiP14IEventReceiver>:
  370ef0:	b5f0      	push	{r4, r5, r6, r7, lr}
  370ef2:	4647      	mov	r7, r8
  370ef4:	b480      	push	{r7}
  370ef6:	6884      	ldr	r4, [r0, #8]
  370ef8:	1c07      	adds	r7, r0, #0
  370efa:	b082      	sub	sp, #8
  370efc:	4680      	mov	r8, r0
  370efe:	1c0d      	adds	r5, r1, #0
  370f00:	3704      	adds	r7, #4
  370f02:	2c00      	cmp	r4, #0
  370f04:	d023      	beq.n	370f4e <_ZN12EventManager7_detachEiP14IEventReceiver+0x5e>
  370f06:	1c39      	adds	r1, r7, #0
  370f08:	e004      	b.n	370f14 <_ZN12EventManager7_detachEiP14IEventReceiver+0x24>
  370f0a:	68a3      	ldr	r3, [r4, #8]
  370f0c:	2b00      	cmp	r3, #0
  370f0e:	d008      	beq.n	370f22 <_ZN12EventManager7_detachEiP14IEventReceiver+0x32>
  370f10:	1c21      	adds	r1, r4, #0
  370f12:	1c1c      	adds	r4, r3, #0
  370f14:	6923      	ldr	r3, [r4, #16]
  370f16:	42ab      	cmp	r3, r5
  370f18:	daf7      	bge.n	370f0a <_ZN12EventManager7_detachEiP14IEventReceiver+0x1a>
  370f1a:	68e3      	ldr	r3, [r4, #12]
  370f1c:	1c0c      	adds	r4, r1, #0
  370f1e:	2b00      	cmp	r3, #0
  370f20:	d1f6      	bne.n	370f10 <_ZN12EventManager7_detachEiP14IEventReceiver+0x20>
  370f22:	42a7      	cmp	r7, r4
  370f24:	d002      	beq.n	370f2c <_ZN12EventManager7_detachEiP14IEventReceiver+0x3c>
  370f26:	6923      	ldr	r3, [r4, #16]
  370f28:	42ab      	cmp	r3, r5
  370f2a:	dc10      	bgt.n	370f4e <_ZN12EventManager7_detachEiP14IEventReceiver+0x5e>
  370f2c:	42a7      	cmp	r7, r4
  370f2e:	d009      	beq.n	370f44 <_ZN12EventManager7_detachEiP14IEventReceiver+0x54>
  370f30:	1c26      	adds	r6, r4, #0
  370f32:	6960      	ldr	r0, [r4, #20]
  370f34:	3614      	adds	r6, #20
  370f36:	e003      	b.n	370f40 <_ZN12EventManager7_detachEiP14IEventReceiver+0x50>
  370f38:	6883      	ldr	r3, [r0, #8]
  370f3a:	4293      	cmp	r3, r2
  370f3c:	d009      	beq.n	370f52 <_ZN12EventManager7_detachEiP14IEventReceiver+0x62>
  370f3e:	6800      	ldr	r0, [r0, #0]
  370f40:	4286      	cmp	r6, r0
  370f42:	d1f9      	bne.n	370f38 <_ZN12EventManager7_detachEiP14IEventReceiver+0x48>
  370f44:	2000      	movs	r0, #0
  370f46:	b002      	add	sp, #8
  370f48:	bc04      	pop	{r2}
  370f4a:	4690      	mov	r8, r2
  370f4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  370f4e:	1c3c      	adds	r4, r7, #0
  370f50:	e7ec      	b.n	370f2c <_ZN12EventManager7_detachEiP14IEventReceiver+0x3c>
  370f52:	6803      	ldr	r3, [r0, #0]
  370f54:	6842      	ldr	r2, [r0, #4]
  370f56:	2100      	movs	r1, #0
  370f58:	6013      	str	r3, [r2, #0]
  370f5a:	605a      	str	r2, [r3, #4]
  370f5c:	f710 fa2c 	bl	2813b8 <_Z10CustomFreePvi>
  370f60:	6963      	ldr	r3, [r4, #20]
  370f62:	42b3      	cmp	r3, r6
  370f64:	d001      	beq.n	370f6a <_ZN12EventManager7_detachEiP14IEventReceiver+0x7a>
  370f66:	2001      	movs	r0, #1
  370f68:	e7ed      	b.n	370f46 <_ZN12EventManager7_detachEiP14IEventReceiver+0x56>
  370f6a:	4642      	mov	r2, r8
  370f6c:	6893      	ldr	r3, [r2, #8]
  370f6e:	2b00      	cmp	r3, #0
  370f70:	d0f9      	beq.n	370f66 <_ZN12EventManager7_detachEiP14IEventReceiver+0x76>
  370f72:	1c39      	adds	r1, r7, #0
  370f74:	e004      	b.n	370f80 <_ZN12EventManager7_detachEiP14IEventReceiver+0x90>
  370f76:	689a      	ldr	r2, [r3, #8]
  370f78:	2a00      	cmp	r2, #0
  370f7a:	d007      	beq.n	370f8c <_ZN12EventManager7_detachEiP14IEventReceiver+0x9c>
  370f7c:	1c19      	adds	r1, r3, #0
  370f7e:	1c13      	adds	r3, r2, #0
  370f80:	691a      	ldr	r2, [r3, #16]
  370f82:	42aa      	cmp	r2, r5
  370f84:	daf7      	bge.n	370f76 <_ZN12EventManager7_detachEiP14IEventReceiver+0x86>
  370f86:	68da      	ldr	r2, [r3, #12]
  370f88:	1c0b      	adds	r3, r1, #0
  370f8a:	e7f5      	b.n	370f78 <_ZN12EventManager7_detachEiP14IEventReceiver+0x88>
  370f8c:	429f      	cmp	r7, r3
  370f8e:	d0ea      	beq.n	370f66 <_ZN12EventManager7_detachEiP14IEventReceiver+0x76>
  370f90:	691a      	ldr	r2, [r3, #16]
  370f92:	42aa      	cmp	r2, r5
  370f94:	dce7      	bgt.n	370f66 <_ZN12EventManager7_detachEiP14IEventReceiver+0x76>
  370f96:	1c38      	adds	r0, r7, #0
  370f98:	a901      	add	r1, sp, #4
  370f9a:	9301      	str	r3, [sp, #4]
  370f9c:	f7ff ff86 	bl	370eac <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiSt4listIP14IEventReceiver13GameAllocatorIS7_EEENS_10_Select1stISB_EENS_11_MapTraitsTISB_EESaISB_EE5eraseENS_17_Rb_tree_iteratorISB_SF_EE>
  370fa0:	2001      	movs	r0, #1
  370fa2:	e7d0      	b.n	370f46 <_ZN12EventManager7_detachEiP14IEventReceiver+0x56>

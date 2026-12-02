/* _ZN13ScriptManager10findObjectEPKc
 * ScriptManager::findObject(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64466
 * Address: 0x00307fa1  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64466
 * Status: analysis listing
 */

00307fa0 <_ZN13ScriptManager10findObjectEPKc>:
  307fa0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  307fa2:	4c1e      	ldr	r4, [pc, #120]	(30801c <_ZN13ScriptManager10findObjectEPKc+0x7c>)
  307fa4:	491e      	ldr	r1, [pc, #120]	(308020 <_ZN13ScriptManager10findObjectEPKc+0x80>)
  307fa6:	1c06      	adds	r6, r0, #0
  307fa8:	447c      	add	r4, pc
  307faa:	1861      	adds	r1, r4, r1
  307fac:	f776 ec56 	blx	27e85c <_stack+0x1fe85c>
  307fb0:	2800      	cmp	r0, #0
  307fb2:	d109      	bne.n	307fc8 <_ZN13ScriptManager10findObjectEPKc+0x28>
  307fb4:	4b1b      	ldr	r3, [pc, #108]	(308024 <_ZN13ScriptManager10findObjectEPKc+0x84>)
  307fb6:	58e3      	ldr	r3, [r4, r3]
  307fb8:	681b      	ldr	r3, [r3, #0]
  307fba:	1d1d      	adds	r5, r3, #4
  307fbc:	1e5a      	subs	r2, r3, #1
  307fbe:	4193      	sbcs	r3, r2
  307fc0:	425b      	negs	r3, r3
  307fc2:	401d      	ands	r5, r3
  307fc4:	1c28      	adds	r0, r5, #0
  307fc6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  307fc8:	4917      	ldr	r1, [pc, #92]	(308028 <_ZN13ScriptManager10findObjectEPKc+0x88>)
  307fca:	1c30      	adds	r0, r6, #0
  307fcc:	1861      	adds	r1, r4, r1
  307fce:	f776 ec46 	blx	27e85c <_stack+0x1fe85c>
  307fd2:	2800      	cmp	r0, #0
  307fd4:	d103      	bne.n	307fde <_ZN13ScriptManager10findObjectEPKc+0x3e>
  307fd6:	4b15      	ldr	r3, [pc, #84]	(30802c <_ZN13ScriptManager10findObjectEPKc+0x8c>)
  307fd8:	58e3      	ldr	r3, [r4, r3]
  307fda:	681d      	ldr	r5, [r3, #0]
  307fdc:	e7f2      	b.n	307fc4 <_ZN13ScriptManager10findObjectEPKc+0x24>
  307fde:	4b14      	ldr	r3, [pc, #80]	(308030 <_ZN13ScriptManager10findObjectEPKc+0x90>)
  307fe0:	1c31      	adds	r1, r6, #0
  307fe2:	2200      	movs	r2, #0
  307fe4:	58e3      	ldr	r3, [r4, r3]
  307fe6:	6818      	ldr	r0, [r3, #0]
  307fe8:	f795 fd6e 	bl	29dac8 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  307fec:	1e05      	subs	r5, r0, #0
  307fee:	d1e9      	bne.n	307fc4 <_ZN13ScriptManager10findObjectEPKc+0x24>
  307ff0:	4b10      	ldr	r3, [pc, #64]	(308034 <_ZN13ScriptManager10findObjectEPKc+0x94>)
  307ff2:	1c31      	adds	r1, r6, #0
  307ff4:	58e3      	ldr	r3, [r4, r3]
  307ff6:	681f      	ldr	r7, [r3, #0]
  307ff8:	6a38      	ldr	r0, [r7, #32]
  307ffa:	f776 ec30 	blx	27e85c <_stack+0x1fe85c>
  307ffe:	2800      	cmp	r0, #0
  308000:	d101      	bne.n	308006 <_ZN13ScriptManager10findObjectEPKc+0x66>
  308002:	1d3d      	adds	r5, r7, #4
  308004:	e7de      	b.n	307fc4 <_ZN13ScriptManager10findObjectEPKc+0x24>
  308006:	4b07      	ldr	r3, [pc, #28]	(308024 <_ZN13ScriptManager10findObjectEPKc+0x84>)
  308008:	1c31      	adds	r1, r6, #0
  30800a:	58e3      	ldr	r3, [r4, r3]
  30800c:	681c      	ldr	r4, [r3, #0]
  30800e:	6a20      	ldr	r0, [r4, #32]
  308010:	f776 ec24 	blx	27e85c <_stack+0x1fe85c>
  308014:	2800      	cmp	r0, #0
  308016:	d1d5      	bne.n	307fc4 <_ZN13ScriptManager10findObjectEPKc+0x24>
  308018:	1d25      	adds	r5, r4, #4
  30801a:	e7d3      	b.n	307fc4 <_ZN13ScriptManager10findObjectEPKc+0x24>
  30801c:	0036bbdc 	.word	0x0036bbdc
  308020:	fff44194 	.word	0xfff44194
  308024:	00002844 	.word	0x00002844
  308028:	fff48e4c 	.word	0xfff48e4c
  30802c:	000009d4 	.word	0x000009d4
  308030:	000021ac 	.word	0x000021ac
  308034:	000032cc 	.word	0x000032cc

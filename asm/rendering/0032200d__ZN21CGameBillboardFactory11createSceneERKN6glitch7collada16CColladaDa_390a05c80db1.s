/* _ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE
 * CGameBillboardFactory::createScene(glitch::collada::CColladaDatabase const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71433
 * Address: 0x0032200d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CGameBillboardFactory; source-marker subsystem differs:meta
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71433
 * Status: analysis listing
 */

0032200c <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE>:
  32200c:	b570      	push	{r4, r5, r6, lr}
  32200e:	4b09      	ldr	r3, [pc, #36]	(322034 <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE+0x28>)
  322010:	1c0d      	adds	r5, r1, #0
  322012:	4909      	ldr	r1, [pc, #36]	(322038 <_ZN21CGameBillboardFactory11createSceneERKN6glitch7collada16CColladaDatabaseE+0x2c>)
  322014:	447b      	add	r3, pc
  322016:	20ec      	movs	r0, #236
  322018:	1859      	adds	r1, r3, r1
  32201a:	2230      	movs	r2, #48
  32201c:	0040      	lsls	r0, r0, #1
  32201e:	2301      	movs	r3, #1
  322020:	f75f fa7e 	bl	281520 <_Z11CustomAllocjPKcii>
  322024:	1c29      	adds	r1, r5, #0
  322026:	1c04      	adds	r4, r0, #0
  322028:	2200      	movs	r2, #0
  32202a:	f7b9 fcaf 	bl	2db98c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>
  32202e:	1c20      	adds	r0, r4, #0
  322030:	bd70      	pop	{r4, r5, r6, pc}
  322032:	46c0      	nop			(mov r8, r8)
  322034:	00351b70 	.word	0x00351b70
  322038:	fff49f2c 	.word	0xfff49f2c

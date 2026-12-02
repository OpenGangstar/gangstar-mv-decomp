/* _ZN8MyMenuFXD1Ev
 * MyMenuFX::~MyMenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64027
 * Address: 0x00356101  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMenuFX
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64027
 * Status: analysis listing
 */

00356100 <_ZN8MyMenuFXD1Ev>:
  356100:	b510      	push	{r4, lr}
  356102:	4b08      	ldr	r3, [pc, #32]	(356124 <_ZN8MyMenuFXD1Ev+0x24>)
  356104:	4a08      	ldr	r2, [pc, #32]	(356128 <_ZN8MyMenuFXD1Ev+0x28>)
  356106:	1c04      	adds	r4, r0, #0
  356108:	447b      	add	r3, pc
  35610a:	589a      	ldr	r2, [r3, r2]
  35610c:	1c13      	adds	r3, r2, #0
  35610e:	3308      	adds	r3, #8
  356110:	6003      	str	r3, [r0, #0]
  356112:	2380      	movs	r3, #128
  356114:	005b      	lsls	r3, r3, #1
  356116:	3244      	adds	r2, #68
  356118:	50c2      	str	r2, [r0, r3]
  35611a:	f05d fbab 	bl	3b3874 <_ZN6MenuFXD2Ev>
  35611e:	1c20      	adds	r0, r4, #0
  356120:	bd10      	pop	{r4, pc}
  356122:	46c0      	nop			(mov r8, r8)
  356124:	0031da7c 	.word	0x0031da7c
  356128:	00002588 	.word	0x00002588

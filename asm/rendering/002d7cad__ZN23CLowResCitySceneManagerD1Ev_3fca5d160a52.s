/* _ZN23CLowResCitySceneManagerD1Ev
 * CLowResCitySceneManager::~CLowResCitySceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63801
 * Address: 0x002d7cad  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63801
 * Status: analysis listing
 */

002d7cac <_ZN23CLowResCitySceneManagerD1Ev>:
  2d7cac:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2d7cae:	4d11      	ldr	r5, [pc, #68]	(2d7cf4 <_ZN23CLowResCitySceneManagerD1Ev+0x48>)
  2d7cb0:	4b11      	ldr	r3, [pc, #68]	(2d7cf8 <_ZN23CLowResCitySceneManagerD1Ev+0x4c>)
  2d7cb2:	27ae      	movs	r7, #174
  2d7cb4:	447d      	add	r5, pc
  2d7cb6:	58eb      	ldr	r3, [r5, r3]
  2d7cb8:	00bf      	lsls	r7, r7, #2
  2d7cba:	4e10      	ldr	r6, [pc, #64]	(2d7cfc <_ZN23CLowResCitySceneManagerD1Ev+0x50>)
  2d7cbc:	1c1a      	adds	r2, r3, #0
  2d7cbe:	321c      	adds	r2, #28
  2d7cc0:	33b4      	adds	r3, #180
  2d7cc2:	6002      	str	r2, [r0, #0]
  2d7cc4:	51c3      	str	r3, [r0, r7]
  2d7cc6:	23aa      	movs	r3, #170
  2d7cc8:	009b      	lsls	r3, r3, #2
  2d7cca:	1c04      	adds	r4, r0, #0
  2d7ccc:	18c0      	adds	r0, r0, r3
  2d7cce:	f7ff ffcd 	bl	2d7c6c <_ZNSt6vectorIN6glitch5scene13CSceneManager21STransparentNodeEntryENS0_4core10SAllocatorIS3_LNS0_6memory13E_MEMORY_HINTE0EEEED1Ev>
  2d7cd2:	59ae      	ldr	r6, [r5, r6]
  2d7cd4:	1c20      	adds	r0, r4, #0
  2d7cd6:	1d31      	adds	r1, r6, #4
  2d7cd8:	f7ff faa2 	bl	2d7220 <_ZN19CCustomSceneManagerD2Ev>
  2d7cdc:	6a73      	ldr	r3, [r6, #36]
  2d7cde:	6ab2      	ldr	r2, [r6, #40]
  2d7ce0:	1c20      	adds	r0, r4, #0
  2d7ce2:	6023      	str	r3, [r4, #0]
  2d7ce4:	3b0c      	subs	r3, #12
  2d7ce6:	681b      	ldr	r3, [r3, #0]
  2d7ce8:	50e2      	str	r2, [r4, r3]
  2d7cea:	4b05      	ldr	r3, [pc, #20]	(2d7d00 <_ZN23CLowResCitySceneManagerD1Ev+0x54>)
  2d7cec:	58eb      	ldr	r3, [r5, r3]
  2d7cee:	3308      	adds	r3, #8
  2d7cf0:	51e3      	str	r3, [r4, r7]
  2d7cf2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2d7cf4:	0039bed0 	.word	0x0039bed0
  2d7cf8:	00001eac 	.word	0x00001eac
  2d7cfc:	000033fc 	.word	0x000033fc
  2d7d00:	00001f2c 	.word	0x00001f2c

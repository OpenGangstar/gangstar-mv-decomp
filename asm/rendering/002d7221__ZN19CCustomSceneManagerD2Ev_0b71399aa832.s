/* _ZN19CCustomSceneManagerD2Ev
 * CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59464
 * Address: 0x002d7221  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59464
 * Status: analysis listing
 */

002d7220 <_ZN19CCustomSceneManagerD2Ev>:
  2d7220:	b570      	push	{r4, r5, r6, lr}
  2d7222:	680b      	ldr	r3, [r1, #0]
  2d7224:	25a3      	movs	r5, #163
  2d7226:	00ad      	lsls	r5, r5, #2
  2d7228:	6003      	str	r3, [r0, #0]
  2d722a:	3b1c      	subs	r3, #28
  2d722c:	681b      	ldr	r3, [r3, #0]
  2d722e:	690a      	ldr	r2, [r1, #16]
  2d7230:	1c04      	adds	r4, r0, #0
  2d7232:	1c0e      	adds	r6, r1, #0
  2d7234:	50c2      	str	r2, [r0, r3]
  2d7236:	6803      	ldr	r3, [r0, #0]
  2d7238:	694a      	ldr	r2, [r1, #20]
  2d723a:	3b0c      	subs	r3, #12
  2d723c:	681b      	ldr	r3, [r3, #0]
  2d723e:	50c2      	str	r2, [r0, r3]
  2d7240:	5943      	ldr	r3, [r0, r5]
  2d7242:	2b00      	cmp	r3, #0
  2d7244:	d00c      	beq.n	2d7260 <_ZN19CCustomSceneManagerD2Ev+0x40>
  2d7246:	6858      	ldr	r0, [r3, #4]
  2d7248:	6803      	ldr	r3, [r0, #0]
  2d724a:	6e5b      	ldr	r3, [r3, #100]
  2d724c:	4798      	blx	r3
  2d724e:	5963      	ldr	r3, [r4, r5]
  2d7250:	681a      	ldr	r2, [r3, #0]
  2d7252:	3a0c      	subs	r2, #12
  2d7254:	6810      	ldr	r0, [r2, #0]
  2d7256:	1818      	adds	r0, r3, r0
  2d7258:	f7aa ff48 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d725c:	2300      	movs	r3, #0
  2d725e:	5163      	str	r3, [r4, r5]
  2d7260:	1d31      	adds	r1, r6, #4
  2d7262:	1c20      	adds	r0, r4, #0
  2d7264:	f106 ff38 	bl	3de0d8 <_ZN6glitch5scene13CSceneManagerD2Ev>
  2d7268:	1c20      	adds	r0, r4, #0
  2d726a:	bd70      	pop	{r4, r5, r6, pc}

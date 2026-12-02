/* _ZN11MenuManagerD1Ev
 * MenuManager::~MenuManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48049
 * Address: 0x0035697d  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48049
 * Status: analysis listing
 */

0035697c <_ZN11MenuManagerD1Ev>:
  35697c:	b570      	push	{r4, r5, r6, lr}
  35697e:	4b14      	ldr	r3, [pc, #80]	(3569d0 <_ZN11MenuManagerD1Ev+0x54>)
  356980:	4a14      	ldr	r2, [pc, #80]	(3569d4 <_ZN11MenuManagerD1Ev+0x58>)
  356982:	1c04      	adds	r4, r0, #0
  356984:	447b      	add	r3, pc
  356986:	589a      	ldr	r2, [r3, r2]
  356988:	23f4      	movs	r3, #244
  35698a:	005b      	lsls	r3, r3, #1
  35698c:	3208      	adds	r2, #8
  35698e:	6002      	str	r2, [r0, #0]
  356990:	18c0      	adds	r0, r0, r3
  356992:	23f6      	movs	r3, #246
  356994:	005b      	lsls	r3, r3, #1
  356996:	58e3      	ldr	r3, [r4, r3]
  356998:	2b00      	cmp	r3, #0
  35699a:	dd0e      	ble.n	3569ba <_ZN11MenuManagerD1Ev+0x3e>
  35699c:	23f6      	movs	r3, #246
  35699e:	005b      	lsls	r3, r3, #1
  3569a0:	2200      	movs	r2, #0
  3569a2:	50e2      	str	r2, [r4, r3]
  3569a4:	2100      	movs	r1, #0
  3569a6:	f7ff f9eb 	bl	355d80 <_ZN7gameswf5arrayIP10MenuWidgetE7reserveEi>
  3569aa:	6d60      	ldr	r0, [r4, #84]
  3569ac:	2800      	cmp	r0, #0
  3569ae:	d002      	beq.n	3569b6 <_ZN11MenuManagerD1Ev+0x3a>
  3569b0:	2100      	movs	r1, #0
  3569b2:	f72a fd01 	bl	2813b8 <_Z10CustomFreePvi>
  3569b6:	1c20      	adds	r0, r4, #0
  3569b8:	bd70      	pop	{r4, r5, r6, pc}
  3569ba:	2b00      	cmp	r3, #0
  3569bc:	daee      	bge.n	35699c <_ZN11MenuManagerD1Ev+0x20>
  3569be:	009a      	lsls	r2, r3, #2
  3569c0:	2500      	movs	r5, #0
  3569c2:	6801      	ldr	r1, [r0, #0]
  3569c4:	3301      	adds	r3, #1
  3569c6:	508d      	str	r5, [r1, r2]
  3569c8:	3204      	adds	r2, #4
  3569ca:	2b00      	cmp	r3, #0
  3569cc:	d1f9      	bne.n	3569c2 <_ZN11MenuManagerD1Ev+0x46>
  3569ce:	e7e5      	b.n	35699c <_ZN11MenuManagerD1Ev+0x20>
  3569d0:	0031d200 	.word	0x0031d200
  3569d4:	00002a20 	.word	0x00002a20

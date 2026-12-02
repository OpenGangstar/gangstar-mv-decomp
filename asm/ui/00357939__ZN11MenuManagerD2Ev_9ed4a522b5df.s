/* _ZN11MenuManagerD2Ev
 * MenuManager::~MenuManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55869
 * Address: 0x00357939  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55869
 * Status: analysis listing
 */

00357938 <_ZN11MenuManagerD2Ev>:
  357938:	b570      	push	{r4, r5, r6, lr}
  35793a:	4b14      	ldr	r3, [pc, #80]	(35798c <_ZN11MenuManagerD2Ev+0x54>)
  35793c:	4a14      	ldr	r2, [pc, #80]	(357990 <_ZN11MenuManagerD2Ev+0x58>)
  35793e:	1c04      	adds	r4, r0, #0
  357940:	447b      	add	r3, pc
  357942:	589a      	ldr	r2, [r3, r2]
  357944:	23f4      	movs	r3, #244
  357946:	005b      	lsls	r3, r3, #1
  357948:	3208      	adds	r2, #8
  35794a:	6002      	str	r2, [r0, #0]
  35794c:	18c0      	adds	r0, r0, r3
  35794e:	23f6      	movs	r3, #246
  357950:	005b      	lsls	r3, r3, #1
  357952:	58e3      	ldr	r3, [r4, r3]
  357954:	2b00      	cmp	r3, #0
  357956:	dd0e      	ble.n	357976 <_ZN11MenuManagerD2Ev+0x3e>
  357958:	23f6      	movs	r3, #246
  35795a:	005b      	lsls	r3, r3, #1
  35795c:	2200      	movs	r2, #0
  35795e:	50e2      	str	r2, [r4, r3]
  357960:	2100      	movs	r1, #0
  357962:	f7fe fa0d 	bl	355d80 <_ZN7gameswf5arrayIP10MenuWidgetE7reserveEi>
  357966:	6d60      	ldr	r0, [r4, #84]
  357968:	2800      	cmp	r0, #0
  35796a:	d002      	beq.n	357972 <_ZN11MenuManagerD2Ev+0x3a>
  35796c:	2100      	movs	r1, #0
  35796e:	f729 fd23 	bl	2813b8 <_Z10CustomFreePvi>
  357972:	1c20      	adds	r0, r4, #0
  357974:	bd70      	pop	{r4, r5, r6, pc}
  357976:	2b00      	cmp	r3, #0
  357978:	daee      	bge.n	357958 <_ZN11MenuManagerD2Ev+0x20>
  35797a:	009a      	lsls	r2, r3, #2
  35797c:	2500      	movs	r5, #0
  35797e:	6801      	ldr	r1, [r0, #0]
  357980:	3301      	adds	r3, #1
  357982:	508d      	str	r5, [r1, r2]
  357984:	3204      	adds	r2, #4
  357986:	2b00      	cmp	r3, #0
  357988:	d1f9      	bne.n	35797e <_ZN11MenuManagerD2Ev+0x46>
  35798a:	e7e5      	b.n	357958 <_ZN11MenuManagerD2Ev+0x20>
  35798c:	0031c244 	.word	0x0031c244
  357990:	00002a20 	.word	0x00002a20

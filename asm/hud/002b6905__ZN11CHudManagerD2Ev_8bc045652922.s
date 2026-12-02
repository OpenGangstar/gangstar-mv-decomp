/* _ZN11CHudManagerD2Ev
 * CHudManager::~CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53860
 * Address: 0x002b6905  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53860
 * Status: analysis listing
 */

002b6904 <_ZN11CHudManagerD2Ev>:
  2b6904:	b570      	push	{r4, r5, r6, lr}
  2b6906:	4c0a      	ldr	r4, [pc, #40]	(2b6930 <_ZN11CHudManagerD2Ev+0x2c>)
  2b6908:	4b0a      	ldr	r3, [pc, #40]	(2b6934 <_ZN11CHudManagerD2Ev+0x30>)
  2b690a:	1c05      	adds	r5, r0, #0
  2b690c:	447c      	add	r4, pc
  2b690e:	58e3      	ldr	r3, [r4, r3]
  2b6910:	3308      	adds	r3, #8
  2b6912:	6003      	str	r3, [r0, #0]
  2b6914:	23d4      	movs	r3, #212
  2b6916:	58c0      	ldr	r0, [r0, r3]
  2b6918:	2800      	cmp	r0, #0
  2b691a:	d002      	beq.n	2b6922 <_ZN11CHudManagerD2Ev+0x1e>
  2b691c:	2100      	movs	r1, #0
  2b691e:	f7ca fd4b 	bl	2813b8 <_Z10CustomFreePvi>
  2b6922:	4b05      	ldr	r3, [pc, #20]	(2b6938 <_ZN11CHudManagerD2Ev+0x34>)
  2b6924:	1c28      	adds	r0, r5, #0
  2b6926:	58e3      	ldr	r3, [r4, r3]
  2b6928:	3308      	adds	r3, #8
  2b692a:	602b      	str	r3, [r5, #0]
  2b692c:	bd70      	pop	{r4, r5, r6, pc}
  2b692e:	46c0      	nop			(mov r8, r8)
  2b6930:	003bd278 	.word	0x003bd278
  2b6934:	0000109c 	.word	0x0000109c
  2b6938:	00001d04 	.word	0x00001d04

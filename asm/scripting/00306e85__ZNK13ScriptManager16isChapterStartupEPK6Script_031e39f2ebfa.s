/* _ZNK13ScriptManager16isChapterStartupEPK6Script
 * ScriptManager::isChapterStartup(Script const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65498
 * Address: 0x00306e85  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65498
 * Status: analysis listing
 */

00306e84 <_ZNK13ScriptManager16isChapterStartupEPK6Script>:
  306e84:	b530      	push	{r4, r5, lr}
  306e86:	23be      	movs	r3, #190
  306e88:	009b      	lsls	r3, r3, #2
  306e8a:	58c5      	ldr	r5, [r0, r3]
  306e8c:	2d00      	cmp	r5, #0
  306e8e:	dd26      	ble.n	306ede <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x5a>
  306e90:	23ba      	movs	r3, #186
  306e92:	009b      	lsls	r3, r3, #2
  306e94:	58c2      	ldr	r2, [r0, r3]
  306e96:	6813      	ldr	r3, [r2, #0]
  306e98:	428b      	cmp	r3, r1
  306e9a:	d020      	beq.n	306ede <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x5a>
  306e9c:	3204      	adds	r2, #4
  306e9e:	2300      	movs	r3, #0
  306ea0:	e002      	b.n	306ea8 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x24>
  306ea2:	ca10      	ldmia	r2!, {r4}
  306ea4:	428c      	cmp	r4, r1
  306ea6:	d002      	beq.n	306eae <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x2a>
  306ea8:	3301      	adds	r3, #1
  306eaa:	42ab      	cmp	r3, r5
  306eac:	dbf9      	blt.n	306ea2 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x1e>
  306eae:	22ec      	movs	r2, #236
  306eb0:	0092      	lsls	r2, r2, #2
  306eb2:	5884      	ldr	r4, [r0, r2]
  306eb4:	2c00      	cmp	r4, #0
  306eb6:	dd0e      	ble.n	306ed6 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x52>
  306eb8:	22ed      	movs	r2, #237
  306eba:	0092      	lsls	r2, r2, #2
  306ebc:	5881      	ldr	r1, [r0, r2]
  306ebe:	680a      	ldr	r2, [r1, #0]
  306ec0:	429a      	cmp	r2, r3
  306ec2:	d00a      	beq.n	306eda <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x56>
  306ec4:	3104      	adds	r1, #4
  306ec6:	2200      	movs	r2, #0
  306ec8:	e002      	b.n	306ed0 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x4c>
  306eca:	c901      	ldmia	r1!, {r0}
  306ecc:	4298      	cmp	r0, r3
  306ece:	d004      	beq.n	306eda <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x56>
  306ed0:	3201      	adds	r2, #1
  306ed2:	42a2      	cmp	r2, r4
  306ed4:	dbf9      	blt.n	306eca <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x46>
  306ed6:	2000      	movs	r0, #0
  306ed8:	bd30      	pop	{r4, r5, pc}
  306eda:	2001      	movs	r0, #1
  306edc:	e7fc      	b.n	306ed8 <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x54>
  306ede:	2300      	movs	r3, #0
  306ee0:	e7e5      	b.n	306eae <_ZNK13ScriptManager16isChapterStartupEPK6Script+0x2a>

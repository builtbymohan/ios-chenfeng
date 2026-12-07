
NpaDxe.efi:	file format coff-arm64

Disassembly of section .text:

0000000000001000 <.text>:
    1000: f100001f     	cmp	x0, #0x0
    1004: 540005c0     	b.eq	0x10bc <.text+0xbc>
    1008: a9bf0be3     	stp	x3, x2, [sp, #-0x10]!
    100c: a9bf03e1     	stp	x1, x0, [sp, #-0x10]!
    1010: a9bf23e9     	stp	x9, x8, [sp, #-0x10]!
    1014: a9bf77fe     	stp	x30, x29, [sp, #-0x10]!
    1018: f100003f     	cmp	x1, #0x0
    101c: 54000140     	b.eq	0x1044 <.text+0x44>
    1020: 39400028     	ldrb	w8, [x1]
    1024: 7101251f     	cmp	w8, #0x49
    1028: 540000e1     	b.ne	0x1044 <.text+0x44>
    102c: 39400428     	ldrb	w8, [x1, #0x1]
    1030: 7101091f     	cmp	w8, #0x42
    1034: 54000081     	b.ne	0x1044 <.text+0x44>
    1038: 39400828     	ldrb	w8, [x1, #0x2]
    103c: 7101251f     	cmp	w8, #0x49
    1040: 54000060     	b.eq	0x104c <.text+0x4c>
    1044: 9400002a     	bl	0x10ec <.text+0xec>
    1048: 14000019     	b	0x10ac <.text+0xac>
    104c: f9403422     	ldr	x2, [x1, #0x68]
    1050: f9403823     	ldr	x3, [x1, #0x70]
    1054: 58000369     	ldr	x9, 0x10c0 <.text+0xc0>
    1058: f9400129     	ldr	x9, [x9]
    105c: b4000142     	cbz	x2, 0x1084 <.text+0x84>
    1060: d1000442     	sub	x2, x2, #0x1
    1064: f8418468     	ldr	x8, [x3], #0x18
    1068: eb09011f     	cmp	x8, x9
    106c: 54ffff81     	b.ne	0x105c <.text+0x5c>
    1070: d1002063     	sub	x3, x3, #0x8
    1074: f9400063     	ldr	x3, [x3]
    1078: 58000281     	ldr	x1, 0x10c8 <.text+0xc8>
    107c: f9000023     	str	x3, [x1]
    1080: 1400000b     	b	0x10ac <.text+0xac>
    1084: a9bf03e1     	stp	x1, x0, [sp, #-0x10]!
    1088: 94000019     	bl	0x10ec <.text+0xec>
    108c: a8c103e1     	ldp	x1, x0, [sp], #0x10
    1090: 91018023     	add	x3, x1, #0x60
    1094: 5807fb61     	ldr	x1, 0x11000
    1098: 58000140     	ldr	x0, 0x10c0 <.text+0xc0>
    109c: f9400062     	ldr	x2, [x3]
    10a0: 91030042     	add	x2, x2, #0xc0
    10a4: f9400043     	ldr	x3, [x2]
    10a8: d63f0060     	blr	x3
    10ac: a8c177fe     	ldp	x30, x29, [sp], #0x10
    10b0: a8c123e9     	ldp	x9, x8, [sp], #0x10
    10b4: a8c103e1     	ldp	x1, x0, [sp], #0x10
    10b8: a8c10be3     	ldp	x3, x2, [sp], #0x10
    10bc: 14000023     	b	0x1148 <.text+0x148>
    10c0: 00011008     	<unknown>
    10c4: 00000000     	udf	#0x0
    10c8: 00011000     	<unknown>
    10cc: 00000000     	udf	#0x0
    10d0: d10043ff     	sub	sp, sp, #0x10
    10d4: 52800028     	mov	w8, #0x1                // =1
    10d8: b9000fe8     	str	w8, [sp, #0xc]
    10dc: b9400fe8     	ldr	w8, [sp, #0xc]
    10e0: 35ffffe8     	cbnz	w8, 0x10dc <.text+0xdc>
    10e4: 910043ff     	add	sp, sp, #0x10
    10e8: d65f03c0     	ret
    10ec: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    10f0: 910003fd     	mov	x29, sp
    10f4: 94000005     	bl	0x1108 <.text+0x108>
    10f8: 90000088     	adrp	x8, 0x11000
    10fc: f9000100     	str	x0, [x8]
    1100: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1104: d65f03c0     	ret
    1108: 140004a1     	b	0x238c <.text+0x138c>
    110c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1110: a9014ff4     	stp	x20, x19, [sp, #0x10]
    1114: 910003fd     	mov	x29, sp
    1118: aa0003f4     	mov	x20, x0
    111c: 940000b2     	bl	0x13e4 <.text+0x3e4>
    1120: aa0003f3     	mov	x19, x0
    1124: b7f800a0     	tbnz	x0, #0x3f, 0x1138 <.text+0x138>
    1128: 90000088     	adrp	x8, 0x11000
    112c: aa1403e0     	mov	x0, x20
    1130: f9440501     	ldr	x1, [x8, #0x808]
    1134: 940000aa     	bl	0x13dc <.text+0x3dc>
    1138: aa1303e0     	mov	x0, x19
    113c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    1140: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1144: d65f03c0     	ret
    1148: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    114c: f9000bf5     	str	x21, [sp, #0x10]
    1150: a9024ff4     	stp	x20, x19, [sp, #0x20]
    1154: 910003fd     	mov	x29, sp
    1158: 90000068     	adrp	x8, 0xd000 <.text+0xc000>
    115c: aa0103f3     	mov	x19, x1
    1160: aa0003f4     	mov	x20, x0
    1164: b94bc508     	ldr	w8, [x8, #0xbc4]
    1168: 340000e8     	cbz	w8, 0x1184 <.text+0x184>
    116c: b9400a69     	ldr	w9, [x19, #0x8]
    1170: 6b08013f     	cmp	w9, w8
    1174: 54000082     	b.hs	0x1184 <.text+0x184>
    1178: d2800335     	mov	x21, #0x19              // =25
    117c: f2f00015     	movk	x21, #0x8000, lsl #48
    1180: 14000027     	b	0x121c <.text+0x21c>
    1184: aa1403e0     	mov	x0, x20
    1188: aa1303e1     	mov	x1, x19
    118c: 94000029     	bl	0x1230 <.text+0x230>
    1190: 90000068     	adrp	x8, 0xd000 <.text+0xc000>
    1194: 396f2108     	ldrb	w8, [x8, #0xbc8]
    1198: 34000328     	cbz	w8, 0x11fc <.text+0x1fc>
    119c: 90000088     	adrp	x8, 0x11000
    11a0: 90000081     	adrp	x1, 0x11000
    11a4: 9102a021     	add	x1, x1, #0xa8
    11a8: 910063a2     	add	x2, x29, #0x18
    11ac: aa1403e0     	mov	x0, x20
    11b0: f9440908     	ldr	x8, [x8, #0x810]
    11b4: f9404d08     	ldr	x8, [x8, #0x98]
    11b8: d63f0100     	blr	x8
    11bc: b6f80180     	tbz	x0, #0x3f, 0x11ec <.text+0x1ec>
    11c0: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    11c4: aa0003e2     	mov	x2, x0
    11c8: 912d7021     	add	x1, x1, #0xb5c
    11cc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    11d0: 9400024a     	bl	0x1af8 <.text+0xaf8>
    11d4: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    11d8: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    11dc: 912df400     	add	x0, x0, #0xb7d
    11e0: 52800e81     	mov	w1, #0x74               // =116
    11e4: 912e4042     	add	x2, x2, #0xb90
    11e8: 94000284     	bl	0x1bf8 <.text+0xbf8>
    11ec: f9400fa8     	ldr	x8, [x29, #0x18]
    11f0: 90000009     	adrp	x9, 0x1000 <.text>
    11f4: 91043129     	add	x9, x9, #0x10c
    11f8: f9002d09     	str	x9, [x8, #0x58]
    11fc: aa1403e0     	mov	x0, x20
    1200: aa1303e1     	mov	x1, x19
    1204: 94000077     	bl	0x13e0 <.text+0x3e0>
    1208: aa0003f5     	mov	x21, x0
    120c: b6f80080     	tbz	x0, #0x3f, 0x121c <.text+0x21c>
    1210: aa1403e0     	mov	x0, x20
    1214: aa1303e1     	mov	x1, x19
    1218: 94000071     	bl	0x13dc <.text+0x3dc>
    121c: aa1503e0     	mov	x0, x21
    1220: f9400bf5     	ldr	x21, [sp, #0x10]
    1224: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    1228: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    122c: d65f03c0     	ret
    1230: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1234: a9014ff4     	stp	x20, x19, [sp, #0x10]
    1238: 910003fd     	mov	x29, sp
    123c: aa0103f3     	mov	x19, x1
    1240: aa0003f4     	mov	x20, x0
    1244: 940002a5     	bl	0x1cd8 <.text+0xcd8>
    1248: b6f80180     	tbz	x0, #0x3f, 0x1278 <.text+0x278>
    124c: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1250: aa0003e2     	mov	x2, x0
    1254: 912d7021     	add	x1, x1, #0xb5c
    1258: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    125c: 94000227     	bl	0x1af8 <.text+0xaf8>
    1260: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1264: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1268: 912eac00     	add	x0, x0, #0xbab
    126c: 52802bc1     	mov	w1, #0x15e              // =350
    1270: 912e4042     	add	x2, x2, #0xb90
    1274: 94000261     	bl	0x1bf8 <.text+0xbf8>
    1278: aa1403e0     	mov	x0, x20
    127c: aa1303e1     	mov	x1, x19
    1280: 940002a6     	bl	0x1d18 <.text+0xd18>
    1284: b6f80180     	tbz	x0, #0x3f, 0x12b4 <.text+0x2b4>
    1288: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    128c: aa0003e2     	mov	x2, x0
    1290: 912d7021     	add	x1, x1, #0xb5c
    1294: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1298: 94000218     	bl	0x1af8 <.text+0xaf8>
    129c: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    12a0: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    12a4: 912eac00     	add	x0, x0, #0xbab
    12a8: 52802c21     	mov	w1, #0x161              // =353
    12ac: 912e4042     	add	x2, x2, #0xb90
    12b0: 94000252     	bl	0x1bf8 <.text+0xbf8>
    12b4: aa1403e0     	mov	x0, x20
    12b8: aa1303e1     	mov	x1, x19
    12bc: 940002bb     	bl	0x1da8 <.text+0xda8>
    12c0: b6f80180     	tbz	x0, #0x3f, 0x12f0 <.text+0x2f0>
    12c4: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    12c8: aa0003e2     	mov	x2, x0
    12cc: 912d7021     	add	x1, x1, #0xb5c
    12d0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    12d4: 94000209     	bl	0x1af8 <.text+0xaf8>
    12d8: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    12dc: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    12e0: 912eac00     	add	x0, x0, #0xbab
    12e4: 52802c81     	mov	w1, #0x164              // =356
    12e8: 912e4042     	add	x2, x2, #0xb90
    12ec: 94000243     	bl	0x1bf8 <.text+0xbf8>
    12f0: aa1403e0     	mov	x0, x20
    12f4: aa1303e1     	mov	x1, x19
    12f8: 94000308     	bl	0x1f18 <.text+0xf18>
    12fc: b6f80180     	tbz	x0, #0x3f, 0x132c <.text+0x32c>
    1300: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1304: aa0003e2     	mov	x2, x0
    1308: 912d7021     	add	x1, x1, #0xb5c
    130c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1310: 940001fa     	bl	0x1af8 <.text+0xaf8>
    1314: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1318: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    131c: 912eac00     	add	x0, x0, #0xbab
    1320: 52802ce1     	mov	w1, #0x167              // =359
    1324: 912e4042     	add	x2, x2, #0xb90
    1328: 94000234     	bl	0x1bf8 <.text+0xbf8>
    132c: 94000339     	bl	0x2010 <.text+0x1010>
    1330: b6f80180     	tbz	x0, #0x3f, 0x1360 <.text+0x360>
    1334: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1338: aa0003e2     	mov	x2, x0
    133c: 912d7021     	add	x1, x1, #0xb5c
    1340: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1344: 940001ed     	bl	0x1af8 <.text+0xaf8>
    1348: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    134c: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1350: 912eac00     	add	x0, x0, #0xbab
    1354: 52802d41     	mov	w1, #0x16a              // =362
    1358: 912e4042     	add	x2, x2, #0xb90
    135c: 94000227     	bl	0x1bf8 <.text+0xbf8>
    1360: 9400037f     	bl	0x215c <.text+0x115c>
    1364: b6f80180     	tbz	x0, #0x3f, 0x1394 <.text+0x394>
    1368: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    136c: aa0003e2     	mov	x2, x0
    1370: 912d7021     	add	x1, x1, #0xb5c
    1374: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1378: 940001e0     	bl	0x1af8 <.text+0xaf8>
    137c: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1380: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1384: 912eac00     	add	x0, x0, #0xbab
    1388: 52802da1     	mov	w1, #0x16d              // =365
    138c: 912e4042     	add	x2, x2, #0xb90
    1390: 9400021a     	bl	0x1bf8 <.text+0xbf8>
    1394: 940003bf     	bl	0x2290 <.text+0x1290>
    1398: b7f80080     	tbnz	x0, #0x3f, 0x13a8 <.text+0x3a8>
    139c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    13a0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    13a4: d65f03c0     	ret
    13a8: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    13ac: aa0003e2     	mov	x2, x0
    13b0: 912d7021     	add	x1, x1, #0xb5c
    13b4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    13b8: 940001d0     	bl	0x1af8 <.text+0xaf8>
    13bc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    13c0: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    13c4: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    13c8: 912eac00     	add	x0, x0, #0xbab
    13cc: 52802e01     	mov	w1, #0x170              // =368
    13d0: 912e4042     	add	x2, x2, #0xb90
    13d4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    13d8: 14000208     	b	0x1bf8 <.text+0xbf8>
    13dc: d65f03c0     	ret
    13e0: 14000003     	b	0x13ec <.text+0x3ec>
    13e4: aa1f03e0     	mov	x0, xzr
    13e8: d65f03c0     	ret
    13ec: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    13f0: 910003fd     	mov	x29, sp
    13f4: 94000424     	bl	0x2484 <.text+0x1484>
    13f8: 90000088     	adrp	x8, 0x11000
    13fc: 90000080     	adrp	x0, 0x11000
    1400: 90000081     	adrp	x1, 0x11000
    1404: 90000082     	adrp	x2, 0x11000
    1408: 911fc000     	add	x0, x0, #0x7f0
    140c: 91016021     	add	x1, x1, #0x58
    1410: f9440908     	ldr	x8, [x8, #0x810]
    1414: 9102e042     	add	x2, x2, #0xb8
    1418: aa1f03e3     	mov	x3, xzr
    141c: f940a504     	ldr	x4, [x8, #0x148]
    1420: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1424: d61f0080     	br	x4
    1428: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    142c: 910003fd     	mov	x29, sp
    1430: 94000415     	bl	0x2484 <.text+0x1484>
    1434: aa1f03e0     	mov	x0, xzr
    1438: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    143c: d65f03c0     	ret
    1440: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1444: f9000bf3     	str	x19, [sp, #0x10]
    1448: 910003fd     	mov	x29, sp
    144c: aa0503f3     	mov	x19, x5
    1450: 940005bd     	bl	0x2b44 <.text+0x1b44>
    1454: aa0003e8     	mov	x8, x0
    1458: aa1f03e0     	mov	x0, xzr
    145c: f9000268     	str	x8, [x19]
    1460: f9400bf3     	ldr	x19, [sp, #0x10]
    1464: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1468: d65f03c0     	ret
    146c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1470: 910003fd     	mov	x29, sp
    1474: 9400091a     	bl	0x38dc <.text+0x28dc>
    1478: aa1f03e0     	mov	x0, xzr
    147c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1480: d65f03c0     	ret
    1484: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1488: 910003fd     	mov	x29, sp
    148c: 94001640     	bl	0x6d8c <.text+0x5d8c>
    1490: aa1f03e0     	mov	x0, xzr
    1494: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1498: d65f03c0     	ret
    149c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    14a0: 910003fd     	mov	x29, sp
    14a4: 940007ba     	bl	0x338c <.text+0x238c>
    14a8: aa1f03e0     	mov	x0, xzr
    14ac: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    14b0: d65f03c0     	ret
    14b4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    14b8: 910003fd     	mov	x29, sp
    14bc: 940014fd     	bl	0x68b0 <.text+0x58b0>
    14c0: aa1f03e0     	mov	x0, xzr
    14c4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    14c8: d65f03c0     	ret
    14cc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    14d0: 910003fd     	mov	x29, sp
    14d4: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    14d8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    14dc: 912f2421     	add	x1, x1, #0xbc9
    14e0: 94000186     	bl	0x1af8 <.text+0xaf8>
    14e4: aa1f03e0     	mov	x0, xzr
    14e8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    14ec: d65f03c0     	ret
    14f0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    14f4: 910003fd     	mov	x29, sp
    14f8: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    14fc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1500: 912f2421     	add	x1, x1, #0xbc9
    1504: 9400017d     	bl	0x1af8 <.text+0xaf8>
    1508: aa1f03e0     	mov	x0, xzr
    150c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1510: d65f03c0     	ret
    1514: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1518: 910003fd     	mov	x29, sp
    151c: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1520: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1524: 912f2421     	add	x1, x1, #0xbc9
    1528: 94000174     	bl	0x1af8 <.text+0xaf8>
    152c: aa1f03e0     	mov	x0, xzr
    1530: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1534: d65f03c0     	ret
    1538: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    153c: 910003fd     	mov	x29, sp
    1540: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1544: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1548: 912f2421     	add	x1, x1, #0xbc9
    154c: 9400016b     	bl	0x1af8 <.text+0xaf8>
    1550: aa1f03e0     	mov	x0, xzr
    1554: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1558: d65f03c0     	ret
    155c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1560: 910003fd     	mov	x29, sp
    1564: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1568: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    156c: 912f2421     	add	x1, x1, #0xbc9
    1570: 94000162     	bl	0x1af8 <.text+0xaf8>
    1574: aa1f03e0     	mov	x0, xzr
    1578: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    157c: d65f03c0     	ret
    1580: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1584: 910003fd     	mov	x29, sp
    1588: 940004bf     	bl	0x2884 <.text+0x1884>
    158c: aa1f03e0     	mov	x0, xzr
    1590: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1594: d65f03c0     	ret
    1598: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    159c: 910003fd     	mov	x29, sp
    15a0: 94001b8b     	bl	0x83cc <.text+0x73cc>
    15a4: aa1f03e0     	mov	x0, xzr
    15a8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    15ac: d65f03c0     	ret
    15b0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    15b4: f9000bf3     	str	x19, [sp, #0x10]
    15b8: 910003fd     	mov	x29, sp
    15bc: aa0103f3     	mov	x19, x1
    15c0: 94001fd0     	bl	0x9500 <.text+0x8500>
    15c4: 2a0003e8     	mov	w8, w0
    15c8: aa1f03e0     	mov	x0, xzr
    15cc: b9000268     	str	w8, [x19]
    15d0: f9400bf3     	ldr	x19, [sp, #0x10]
    15d4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    15d8: d65f03c0     	ret
    15dc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    15e0: 910003fd     	mov	x29, sp
    15e4: 94000918     	bl	0x3a44 <.text+0x2a44>
    15e8: aa1f03e0     	mov	x0, xzr
    15ec: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    15f0: d65f03c0     	ret
    15f4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    15f8: 910003fd     	mov	x29, sp
    15fc: 940007a1     	bl	0x3480 <.text+0x2480>
    1600: aa1f03e0     	mov	x0, xzr
    1604: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1608: d65f03c0     	ret
    160c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1610: 910003fd     	mov	x29, sp
    1614: 940007d1     	bl	0x3558 <.text+0x2558>
    1618: aa1f03e0     	mov	x0, xzr
    161c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1620: d65f03c0     	ret
    1624: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1628: 910003fd     	mov	x29, sp
    162c: 940007fd     	bl	0x3620 <.text+0x2620>
    1630: aa1f03e0     	mov	x0, xzr
    1634: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1638: d65f03c0     	ret
    163c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1640: f9000bf3     	str	x19, [sp, #0x10]
    1644: 910003fd     	mov	x29, sp
    1648: aa0103f3     	mov	x19, x1
    164c: 94001ee5     	bl	0x91e0 <.text+0x81e0>
    1650: aa0003e8     	mov	x8, x0
    1654: aa1f03e0     	mov	x0, xzr
    1658: f9000268     	str	x8, [x19]
    165c: f9400bf3     	ldr	x19, [sp, #0x10]
    1660: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1664: d65f03c0     	ret
    1668: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    166c: 910003fd     	mov	x29, sp
    1670: 94001ee6     	bl	0x9208 <.text+0x8208>
    1674: aa1f03e0     	mov	x0, xzr
    1678: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    167c: d65f03c0     	ret
    1680: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1684: f9000bf3     	str	x19, [sp, #0x10]
    1688: 910003fd     	mov	x29, sp
    168c: aa0303f3     	mov	x19, x3
    1690: 94001f2c     	bl	0x9340 <.text+0x8340>
    1694: 2a0003e8     	mov	w8, w0
    1698: aa1f03e0     	mov	x0, xzr
    169c: b9000268     	str	w8, [x19]
    16a0: f9400bf3     	ldr	x19, [sp, #0x10]
    16a4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    16a8: d65f03c0     	ret
    16ac: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    16b0: f9000bf3     	str	x19, [sp, #0x10]
    16b4: 910003fd     	mov	x29, sp
    16b8: aa0303f3     	mov	x19, x3
    16bc: 94001f4b     	bl	0x93e8 <.text+0x83e8>
    16c0: 2a0003e8     	mov	w8, w0
    16c4: aa1f03e0     	mov	x0, xzr
    16c8: b9000268     	str	w8, [x19]
    16cc: f9400bf3     	ldr	x19, [sp, #0x10]
    16d0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    16d4: d65f03c0     	ret
    16d8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    16dc: f9000bf3     	str	x19, [sp, #0x10]
    16e0: 910003fd     	mov	x29, sp
    16e4: aa0303f3     	mov	x19, x3
    16e8: 94001f50     	bl	0x9428 <.text+0x8428>
    16ec: 2a0003e8     	mov	w8, w0
    16f0: aa1f03e0     	mov	x0, xzr
    16f4: b9000268     	str	w8, [x19]
    16f8: f9400bf3     	ldr	x19, [sp, #0x10]
    16fc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1700: d65f03c0     	ret
    1704: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1708: f9000bf3     	str	x19, [sp, #0x10]
    170c: 910003fd     	mov	x29, sp
    1710: aa0303f3     	mov	x19, x3
    1714: 94001f65     	bl	0x94a8 <.text+0x84a8>
    1718: 2a0003e8     	mov	w8, w0
    171c: aa1f03e0     	mov	x0, xzr
    1720: b9000268     	str	w8, [x19]
    1724: f9400bf3     	ldr	x19, [sp, #0x10]
    1728: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    172c: d65f03c0     	ret
    1730: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1734: f9000bf3     	str	x19, [sp, #0x10]
    1738: 910003fd     	mov	x29, sp
    173c: aa0503f3     	mov	x19, x5
    1740: 94000db8     	bl	0x4e20 <.text+0x3e20>
    1744: aa0003e8     	mov	x8, x0
    1748: aa1f03e0     	mov	x0, xzr
    174c: f9000268     	str	x8, [x19]
    1750: f9400bf3     	ldr	x19, [sp, #0x10]
    1754: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1758: d65f03c0     	ret
    175c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1760: 910003fd     	mov	x29, sp
    1764: 94000ebd     	bl	0x5258 <.text+0x4258>
    1768: aa1f03e0     	mov	x0, xzr
    176c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1770: d65f03c0     	ret
    1774: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1778: 910003fd     	mov	x29, sp
    177c: 94000fcb     	bl	0x56a8 <.text+0x46a8>
    1780: aa1f03e0     	mov	x0, xzr
    1784: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1788: d65f03c0     	ret
    178c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1790: 910003fd     	mov	x29, sp
    1794: 94000da4     	bl	0x4e24 <.text+0x3e24>
    1798: aa1f03e0     	mov	x0, xzr
    179c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    17a0: d65f03c0     	ret
    17a4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    17a8: 910003fd     	mov	x29, sp
    17ac: 9400086d     	bl	0x3960 <.text+0x2960>
    17b0: aa1f03e0     	mov	x0, xzr
    17b4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    17b8: d65f03c0     	ret
    17bc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    17c0: 910003fd     	mov	x29, sp
    17c4: 94001bb8     	bl	0x86a4 <.text+0x76a4>
    17c8: aa1f03e0     	mov	x0, xzr
    17cc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    17d0: d65f03c0     	ret
    17d4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    17d8: f9000bf3     	str	x19, [sp, #0x10]
    17dc: 910003fd     	mov	x29, sp
    17e0: aa0103f3     	mov	x19, x1
    17e4: 94001bb1     	bl	0x86a8 <.text+0x76a8>
    17e8: 2a0003e8     	mov	w8, w0
    17ec: aa1f03e0     	mov	x0, xzr
    17f0: b9000268     	str	w8, [x19]
    17f4: f9400bf3     	ldr	x19, [sp, #0x10]
    17f8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    17fc: d65f03c0     	ret
    1800: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1804: 910003fd     	mov	x29, sp
    1808: 94001bac     	bl	0x86b8 <.text+0x76b8>
    180c: aa1f03e0     	mov	x0, xzr
    1810: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1814: d65f03c0     	ret
    1818: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    181c: 910003fd     	mov	x29, sp
    1820: 94000926     	bl	0x3cb8 <.text+0x2cb8>
    1824: aa1f03e0     	mov	x0, xzr
    1828: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    182c: d65f03c0     	ret
    1830: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1834: f9000bf3     	str	x19, [sp, #0x10]
    1838: 910003fd     	mov	x29, sp
    183c: aa0703f3     	mov	x19, x7
    1840: 940005ce     	bl	0x2f78 <.text+0x1f78>
    1844: aa0003e8     	mov	x8, x0
    1848: aa1f03e0     	mov	x0, xzr
    184c: f9000268     	str	x8, [x19]
    1850: f9400bf3     	ldr	x19, [sp, #0x10]
    1854: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1858: d65f03c0     	ret
    185c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1860: 910003fd     	mov	x29, sp
    1864: 9400075f     	bl	0x35e0 <.text+0x25e0>
    1868: aa1f03e0     	mov	x0, xzr
    186c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1870: d65f03c0     	ret
    1874: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1878: 910003fd     	mov	x29, sp
    187c: 9400063c     	bl	0x316c <.text+0x216c>
    1880: aa1f03e0     	mov	x0, xzr
    1884: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1888: d65f03c0     	ret
    188c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1890: 910003fd     	mov	x29, sp
    1894: 9400163a     	bl	0x717c <.text+0x617c>
    1898: aa1f03e0     	mov	x0, xzr
    189c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    18a0: d65f03c0     	ret
    18a4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    18a8: 910003fd     	mov	x29, sp
    18ac: 94001a09     	bl	0x80d0 <.text+0x70d0>
    18b0: aa1f03e0     	mov	x0, xzr
    18b4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    18b8: d65f03c0     	ret
    18bc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    18c0: 910003fd     	mov	x29, sp
    18c4: 94001a32     	bl	0x818c <.text+0x718c>
    18c8: aa1f03e0     	mov	x0, xzr
    18cc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    18d0: d65f03c0     	ret
    18d4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    18d8: 910003fd     	mov	x29, sp
    18dc: 9400228d     	bl	0xa310 <.text+0x9310>
    18e0: aa1f03e0     	mov	x0, xzr
    18e4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    18e8: d65f03c0     	ret
    18ec: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    18f0: f9000bf3     	str	x19, [sp, #0x10]
    18f4: 910003fd     	mov	x29, sp
    18f8: aa0103f3     	mov	x19, x1
    18fc: 94001eff     	bl	0x94f8 <.text+0x84f8>
    1900: aa0003e8     	mov	x8, x0
    1904: aa1f03e0     	mov	x0, xzr
    1908: f9000268     	str	x8, [x19]
    190c: f9400bf3     	ldr	x19, [sp, #0x10]
    1910: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1914: d65f03c0     	ret
    1918: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    191c: 910003fd     	mov	x29, sp
    1920: 940016c6     	bl	0x7438 <.text+0x6438>
    1924: aa1f03e0     	mov	x0, xzr
    1928: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    192c: d65f03c0     	ret
    1930: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1934: 910003fd     	mov	x29, sp
    1938: 94001898     	bl	0x7b98 <.text+0x6b98>
    193c: aa1f03e0     	mov	x0, xzr
    1940: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1944: d65f03c0     	ret
    1948: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    194c: f9000bf3     	str	x19, [sp, #0x10]
    1950: 910003fd     	mov	x29, sp
    1954: aa0303f3     	mov	x19, x3
    1958: 94001b56     	bl	0x86b0 <.text+0x76b0>
    195c: aa0003e8     	mov	x8, x0
    1960: aa1f03e0     	mov	x0, xzr
    1964: f9000268     	str	x8, [x19]
    1968: f9400bf3     	ldr	x19, [sp, #0x10]
    196c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1970: d65f03c0     	ret
    1974: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1978: 910003fd     	mov	x29, sp
    197c: 940022c2     	bl	0xa484 <.text+0x9484>
    1980: aa1f03e0     	mov	x0, xzr
    1984: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1988: d65f03c0     	ret
    198c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1990: 910003fd     	mov	x29, sp
    1994: 940022e2     	bl	0xa51c <.text+0x951c>
    1998: aa1f03e0     	mov	x0, xzr
    199c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    19a0: d65f03c0     	ret
    19a4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    19a8: f9000bf3     	str	x19, [sp, #0x10]
    19ac: 910003fd     	mov	x29, sp
    19b0: aa0203f3     	mov	x19, x2
    19b4: 94002121     	bl	0x9e38 <.text+0x8e38>
    19b8: 2a0003e8     	mov	w8, w0
    19bc: aa1f03e0     	mov	x0, xzr
    19c0: b9000268     	str	w8, [x19]
    19c4: f9400bf3     	ldr	x19, [sp, #0x10]
    19c8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    19cc: d65f03c0     	ret
    19d0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    19d4: f9000bf3     	str	x19, [sp, #0x10]
    19d8: 910003fd     	mov	x29, sp
    19dc: aa0103f3     	mov	x19, x1
    19e0: 94002295     	bl	0xa434 <.text+0x9434>
    19e4: 2a0003e8     	mov	w8, w0
    19e8: aa1f03e0     	mov	x0, xzr
    19ec: b9000268     	str	w8, [x19]
    19f0: f9400bf3     	ldr	x19, [sp, #0x10]
    19f4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    19f8: d65f03c0     	ret
    19fc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1a00: 910003fd     	mov	x29, sp
    1a04: 94002122     	bl	0x9e8c <.text+0x8e8c>
    1a08: aa1f03e0     	mov	x0, xzr
    1a0c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1a10: d65f03c0     	ret
    1a14: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1a18: 910003fd     	mov	x29, sp
    1a1c: 9400078e     	bl	0x3854 <.text+0x2854>
    1a20: aa1f03e0     	mov	x0, xzr
    1a24: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1a28: d65f03c0     	ret
    1a2c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1a30: f9000bf3     	str	x19, [sp, #0x10]
    1a34: 910003fd     	mov	x29, sp
    1a38: aa0303f3     	mov	x19, x3
    1a3c: 940010da     	bl	0x5da4 <.text+0x4da4>
    1a40: 2a0003e8     	mov	w8, w0
    1a44: aa1f03e0     	mov	x0, xzr
    1a48: b9000268     	str	w8, [x19]
    1a4c: f9400bf3     	ldr	x19, [sp, #0x10]
    1a50: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1a54: d65f03c0     	ret
    1a58: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1a5c: f9000bf3     	str	x19, [sp, #0x10]
    1a60: 910003fd     	mov	x29, sp
    1a64: aa0303f3     	mov	x19, x3
    1a68: 940010da     	bl	0x5dd0 <.text+0x4dd0>
    1a6c: 2a0003e8     	mov	w8, w0
    1a70: aa1f03e0     	mov	x0, xzr
    1a74: b9000268     	str	w8, [x19]
    1a78: f9400bf3     	ldr	x19, [sp, #0x10]
    1a7c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1a80: d65f03c0     	ret
    1a84: 90000088     	adrp	x8, 0x11000
    1a88: 90000089     	adrp	x9, 0x11000
    1a8c: 90000081     	adrp	x1, 0x11000
    1a90: 90000082     	adrp	x2, 0x11000
    1a94: 91016021     	add	x1, x1, #0x58
    1a98: 9102e042     	add	x2, x2, #0xb8
    1a9c: f9440908     	ldr	x8, [x8, #0x810]
    1aa0: aa1f03e3     	mov	x3, xzr
    1aa4: f943f920     	ldr	x0, [x9, #0x7f0]
    1aa8: f940a904     	ldr	x4, [x8, #0x150]
    1aac: d61f0080     	br	x4
    1ab0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1ab4: 910003fd     	mov	x29, sp
    1ab8: 94000a20     	bl	0x4338 <.text+0x3338>
    1abc: aa1f03e0     	mov	x0, xzr
    1ac0: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1ac4: d65f03c0     	ret
    1ac8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1acc: 910003fd     	mov	x29, sp
    1ad0: 940008a0     	bl	0x3d50 <.text+0x2d50>
    1ad4: aa1f03e0     	mov	x0, xzr
    1ad8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1adc: d65f03c0     	ret
    1ae0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1ae4: 910003fd     	mov	x29, sp
    1ae8: 94000977     	bl	0x40c4 <.text+0x30c4>
    1aec: aa1f03e0     	mov	x0, xzr
    1af0: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1af4: d65f03c0     	ret
    1af8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1afc: a9014ffc     	stp	x28, x19, [sp, #0x10]
    1b00: 910003fd     	mov	x29, sp
    1b04: d10c03ff     	sub	sp, sp, #0x300
    1b08: 90000089     	adrp	x9, 0x11000
    1b0c: a90913e3     	stp	x3, x4, [sp, #0x90]
    1b10: f90047e2     	str	x2, [sp, #0x88]
    1b14: a90a1be5     	stp	x5, x6, [sp, #0xa0]
    1b18: f9400129     	ldr	x9, [x9]
    1b1c: f9005be7     	str	x7, [sp, #0xb0]
    1b20: ad0007e0     	stp	q0, q1, [sp]
    1b24: ad010fe2     	stp	q2, q3, [sp, #0x20]
    1b28: ad0217e4     	stp	q4, q5, [sp, #0x40]
    1b2c: ad031fe6     	stp	q6, q7, [sp, #0x60]
    1b30: f81f83a9     	stur	x9, [x29, #-0x8]
    1b34: b4000521     	cbz	x1, 0x1bd8 <.text+0xbd8>
    1b38: 90000069     	adrp	x9, 0xd000 <.text+0xc000>
    1b3c: aa0003f3     	mov	x19, x0
    1b40: b94bc129     	ldr	w9, [x9, #0xbc0]
    1b44: ea00013f     	tst	x9, x0
    1b48: 54000360     	b.eq	0x1bb4 <.text+0xbb4>
    1b4c: aa0103e8     	mov	x8, x1
    1b50: 928005e9     	mov	x9, #-0x30              // =-48
    1b54: 910003ea     	mov	x10, sp
    1b58: 910223ec     	add	x12, sp, #0x88
    1b5c: f2dff009     	movk	x9, #0xff80, lsl #32
    1b60: 9102014a     	add	x10, x10, #0x80
    1b64: 910083ab     	add	x11, x29, #0x20
    1b68: 9100c18c     	add	x12, x12, #0x30
    1b6c: 9103e3e0     	add	x0, sp, #0xf8
    1b70: 9102e3e3     	add	x3, sp, #0xb8
    1b74: 52804001     	mov	w1, #0x200              // =512
    1b78: aa0803e2     	mov	x2, x8
    1b7c: a90ea7ea     	stp	x10, x9, [sp, #0xe8]
    1b80: a90db3eb     	stp	x11, x12, [sp, #0xd8]
    1b84: a90bb3eb     	stp	x11, x12, [sp, #0xb8]
    1b88: a90ca7ea     	stp	x10, x9, [sp, #0xc8]
    1b8c: 940024e1     	bl	0xaf10 <.text+0x9f10>
    1b90: 52808048     	mov	w8, #0x402              // =1026
    1b94: 72b00008     	movk	w8, #0x8000, lsl #16
    1b98: ea08027f     	tst	x19, x8
    1b9c: 540000c0     	b.eq	0x1bb4 <.text+0xbb4>
    1ba0: 9103e3e0     	add	x0, sp, #0xf8
    1ba4: 94002456     	bl	0xacfc <.text+0x9cfc>
    1ba8: aa0003e1     	mov	x1, x0
    1bac: 9103e3e0     	add	x0, sp, #0xf8
    1bb0: 94002a06     	bl	0xc3c8 <.text+0xb3c8>
    1bb4: 90000089     	adrp	x9, 0x11000
    1bb8: f85f83a8     	ldur	x8, [x29, #-0x8]
    1bbc: f9400129     	ldr	x9, [x9]
    1bc0: eb08013f     	cmp	x9, x8
    1bc4: 54000181     	b.ne	0x1bf4 <.text+0xbf4>
    1bc8: 910c03ff     	add	sp, sp, #0x300
    1bcc: a9414ffc     	ldp	x28, x19, [sp, #0x10]
    1bd0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1bd4: d65f03c0     	ret
    1bd8: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1bdc: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1be0: 912fa400     	add	x0, x0, #0xbe9
    1be4: 528009c1     	mov	w1, #0x4e               // =78
    1be8: 912fd042     	add	x2, x2, #0xbf4
    1bec: 94000003     	bl	0x1bf8 <.text+0xbf8>
    1bf0: 14000000     	b	0x1bf0 <.text+0xbf0>
    1bf4: 97fffd37     	bl	0x10d0 <.text+0xd0>
    1bf8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    1bfc: a90157fc     	stp	x28, x21, [sp, #0x10]
    1c00: a9024ff4     	stp	x20, x19, [sp, #0x20]
    1c04: 910003fd     	mov	x29, sp
    1c08: d10843ff     	sub	sp, sp, #0x210
    1c0c: 90000088     	adrp	x8, 0x11000
    1c10: aa0203f3     	mov	x19, x2
    1c14: aa0103f4     	mov	x20, x1
    1c18: aa0003f5     	mov	x21, x0
    1c1c: f9400108     	ldr	x8, [x8]
    1c20: f81f83a8     	stur	x8, [x29, #-0x8]
    1c24: 9400235a     	bl	0xa98c <.text+0x998c>
    1c28: 9400235d     	bl	0xa99c <.text+0x999c>
    1c2c: 72001c1f     	tst	w0, #0xff
    1c30: 540000e0     	b.eq	0x1c4c <.text+0xc4c>
    1c34: 52800040     	mov	w0, #0x2                // =2
    1c38: 528000e1     	mov	w1, #0x7                // =7
    1c3c: 72b20000     	movk	w0, #0x9000, lsl #16
    1c40: 72a06001     	movk	w1, #0x300, lsl #16
    1c44: 9400235e     	bl	0xa9bc <.text+0x99bc>
    1c48: 14000002     	b	0x1c50 <.text+0xc50>
    1c4c: 94002358     	bl	0xa9ac <.text+0x99ac>
    1c50: 94002a0e     	bl	0xc488 <.text+0xb488>
    1c54: 94002a1e     	bl	0xc4cc <.text+0xb4cc>
    1c58: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1c5c: 910023e0     	add	x0, sp, #0x8
    1c60: 91302c42     	add	x2, x2, #0xc0b
    1c64: 52804001     	mov	w1, #0x200              // =512
    1c68: aa1503e3     	mov	x3, x21
    1c6c: aa1403e4     	mov	x4, x20
    1c70: aa1303e5     	mov	x5, x19
    1c74: 940024b7     	bl	0xaf50 <.text+0x9f50>
    1c78: 910023e0     	add	x0, sp, #0x8
    1c7c: 94002420     	bl	0xacfc <.text+0x9cfc>
    1c80: aa0003e1     	mov	x1, x0
    1c84: 910023e0     	add	x0, sp, #0x8
    1c88: 940029d0     	bl	0xc3c8 <.text+0xb3c8>
    1c8c: 940029ff     	bl	0xc488 <.text+0xb488>
    1c90: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1c94: 52800021     	mov	w1, #0x1                // =1
    1c98: 91307800     	add	x0, x0, #0xc1e
    1c9c: 940029cb     	bl	0xc3c8 <.text+0xb3c8>
    1ca0: 940029fa     	bl	0xc488 <.text+0xb488>
    1ca4: 9400238d     	bl	0xaad8 <.text+0x9ad8>
    1ca8: 940023d9     	bl	0xac0c <.text+0x9c0c>
    1cac: 90000089     	adrp	x9, 0x11000
    1cb0: f85f83a8     	ldur	x8, [x29, #-0x8]
    1cb4: f9400129     	ldr	x9, [x9]
    1cb8: eb08013f     	cmp	x9, x8
    1cbc: 540000c1     	b.ne	0x1cd4 <.text+0xcd4>
    1cc0: 910843ff     	add	sp, sp, #0x210
    1cc4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    1cc8: a94157fc     	ldp	x28, x21, [sp, #0x10]
    1ccc: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    1cd0: d65f03c0     	ret
    1cd4: 97fffcff     	bl	0x10d0 <.text+0xd0>
    1cd8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1cdc: 910003fd     	mov	x29, sp
    1ce0: f9402c28     	ldr	x8, [x1, #0x58]
    1ce4: 90000089     	adrp	x9, 0x11000
    1ce8: f903fd28     	str	x8, [x9, #0x7f8]
    1cec: b4000088     	cbz	x8, 0x1cfc <.text+0xcfc>
    1cf0: aa1f03e0     	mov	x0, xzr
    1cf4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1cf8: d65f03c0     	ret
    1cfc: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1d00: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1d04: 9130dc00     	add	x0, x0, #0xc37
    1d08: 52800521     	mov	w1, #0x29               // =41
    1d0c: 91315442     	add	x2, x2, #0xc55
    1d10: 97ffffba     	bl	0x1bf8 <.text+0xbf8>
    1d14: 14000000     	b	0x1d14 <.text+0xd14>
    1d18: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1d1c: 910003fd     	mov	x29, sp
    1d20: 90000088     	adrp	x8, 0x11000
    1d24: f9040100     	str	x0, [x8, #0x800]
    1d28: b4000160     	cbz	x0, 0x1d54 <.text+0xd54>
    1d2c: 90000088     	adrp	x8, 0x11000
    1d30: f9040501     	str	x1, [x8, #0x808]
    1d34: b40001e1     	cbz	x1, 0x1d70 <.text+0xd70>
    1d38: f9403028     	ldr	x8, [x1, #0x60]
    1d3c: 90000089     	adrp	x9, 0x11000
    1d40: f9040928     	str	x8, [x9, #0x810]
    1d44: b4000248     	cbz	x8, 0x1d8c <.text+0xd8c>
    1d48: aa1f03e0     	mov	x0, xzr
    1d4c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1d50: d65f03c0     	ret
    1d54: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1d58: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1d5c: 9131a400     	add	x0, x0, #0xc69
    1d60: 52800581     	mov	w1, #0x2c               // =44
    1d64: 91321042     	add	x2, x2, #0xc84
    1d68: 97ffffa4     	bl	0x1bf8 <.text+0xbf8>
    1d6c: 14000000     	b	0x1d6c <.text+0xd6c>
    1d70: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1d74: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1d78: 9131a400     	add	x0, x0, #0xc69
    1d7c: 52800641     	mov	w1, #0x32               // =50
    1d80: 91328442     	add	x2, x2, #0xca1
    1d84: 97ffff9d     	bl	0x1bf8 <.text+0xbf8>
    1d88: 14000000     	b	0x1d88 <.text+0xd88>
    1d8c: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1d90: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1d94: 9131a400     	add	x0, x0, #0xc69
    1d98: 9132d442     	add	x2, x2, #0xcb5
    1d9c: 52800701     	mov	w1, #0x38               // =56
    1da0: 97ffff96     	bl	0x1bf8 <.text+0xbf8>
    1da4: 14000000     	b	0x1da4 <.text+0xda4>
    1da8: aa1f03e0     	mov	x0, xzr
    1dac: d65f03c0     	ret
    1db0: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    1db4: a9015ff8     	stp	x24, x23, [sp, #0x10]
    1db8: a90257f6     	stp	x22, x21, [sp, #0x20]
    1dbc: a9034ff4     	stp	x20, x19, [sp, #0x30]
    1dc0: 910003fd     	mov	x29, sp
    1dc4: b4000340     	cbz	x0, 0x1e2c <.text+0xe2c>
    1dc8: aa0103f3     	mov	x19, x1
    1dcc: b40003e1     	cbz	x1, 0x1e48 <.text+0xe48>
    1dd0: 90000088     	adrp	x8, 0x11000
    1dd4: d28001d5     	mov	x21, #0xe               // =14
    1dd8: f2f00015     	movk	x21, #0x8000, lsl #48
    1ddc: f9440516     	ldr	x22, [x8, #0x808]
    1de0: f900027f     	str	xzr, [x19]
    1de4: f94036c8     	ldr	x8, [x22, #0x68]
    1de8: b4000468     	cbz	x8, 0x1e74 <.text+0xe74>
    1dec: aa0003f4     	mov	x20, x0
    1df0: aa1f03f7     	mov	x23, xzr
    1df4: 52800218     	mov	w24, #0x10              // =16
    1df8: f9403ac8     	ldr	x8, [x22, #0x70]
    1dfc: aa1403e0     	mov	x0, x20
    1e00: 8b180108     	add	x8, x8, x24
    1e04: d1004101     	sub	x1, x8, #0x10
    1e08: 940028e2     	bl	0xc190 <.text+0xb190>
    1e0c: 72001c1f     	tst	w0, #0xff
    1e10: 540002a1     	b.ne	0x1e64 <.text+0xe64>
    1e14: f94036c8     	ldr	x8, [x22, #0x68]
    1e18: 910006f7     	add	x23, x23, #0x1
    1e1c: 91006318     	add	x24, x24, #0x18
    1e20: eb0802ff     	cmp	x23, x8
    1e24: 54fffea3     	b.lo	0x1df8 <.text+0xdf8>
    1e28: 14000013     	b	0x1e74 <.text+0xe74>
    1e2c: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1e30: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1e34: 91332400     	add	x0, x0, #0xcc9
    1e38: 52800b41     	mov	w1, #0x5a               // =90
    1e3c: 91334c42     	add	x2, x2, #0xcd3
    1e40: 97ffff6e     	bl	0x1bf8 <.text+0xbf8>
    1e44: 14000000     	b	0x1e44 <.text+0xe44>
    1e48: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1e4c: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1e50: 91332400     	add	x0, x0, #0xcc9
    1e54: 52800b61     	mov	w1, #0x5b               // =91
    1e58: 9133b442     	add	x2, x2, #0xced
    1e5c: 97ffff67     	bl	0x1bf8 <.text+0xbf8>
    1e60: 14000000     	b	0x1e60 <.text+0xe60>
    1e64: f9403ac8     	ldr	x8, [x22, #0x70]
    1e68: aa1f03f5     	mov	x21, xzr
    1e6c: f8786908     	ldr	x8, [x8, x24]
    1e70: f9000268     	str	x8, [x19]
    1e74: aa1503e0     	mov	x0, x21
    1e78: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    1e7c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    1e80: a9415ff8     	ldp	x24, x23, [sp, #0x10]
    1e84: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    1e88: d65f03c0     	ret
    1e8c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1e90: f9000bf3     	str	x19, [sp, #0x10]
    1e94: 910003fd     	mov	x29, sp
    1e98: 90000093     	adrp	x19, 0x11000
    1e9c: f9440e60     	ldr	x0, [x19, #0x818]
    1ea0: b5000280     	cbnz	x0, 0x1ef0 <.text+0xef0>
    1ea4: 90000080     	adrp	x0, 0x11000
    1ea8: 90000081     	adrp	x1, 0x11000
    1eac: 91012000     	add	x0, x0, #0x48
    1eb0: 91206021     	add	x1, x1, #0x818
    1eb4: 97ffffbf     	bl	0x1db0 <.text+0xdb0>
    1eb8: b6f80180     	tbz	x0, #0x3f, 0x1ee8 <.text+0xee8>
    1ebc: 90000061     	adrp	x1, 0xd000 <.text+0xc000>
    1ec0: aa0003e2     	mov	x2, x0
    1ec4: 912d7021     	add	x1, x1, #0xb5c
    1ec8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    1ecc: 97ffff0b     	bl	0x1af8 <.text+0xaf8>
    1ed0: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1ed4: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1ed8: 913a1000     	add	x0, x0, #0xe84
    1edc: 912e4042     	add	x2, x2, #0xb90
    1ee0: 52800601     	mov	w1, #0x30               // =48
    1ee4: 97ffff45     	bl	0x1bf8 <.text+0xbf8>
    1ee8: f9440e60     	ldr	x0, [x19, #0x818]
    1eec: b4000080     	cbz	x0, 0x1efc <.text+0xefc>
    1ef0: f9400bf3     	ldr	x19, [sp, #0x10]
    1ef4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1ef8: d65f03c0     	ret
    1efc: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1f00: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1f04: 913a1000     	add	x0, x0, #0xe84
    1f08: 52800621     	mov	w1, #0x31               // =49
    1f0c: 913a3442     	add	x2, x2, #0xe8d
    1f10: 97ffff3a     	bl	0x1bf8 <.text+0xbf8>
    1f14: 14000000     	b	0x1f14 <.text+0xf14>
    1f18: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1f1c: 910003fd     	mov	x29, sp
    1f20: 97ffffdb     	bl	0x1e8c <.text+0xe8c>
    1f24: aa1f03e0     	mov	x0, xzr
    1f28: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1f2c: d65f03c0     	ret
    1f30: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1f34: 910003fd     	mov	x29, sp
    1f38: b4000221     	cbz	x1, 0x1f7c <.text+0xf7c>
    1f3c: 7940002a     	ldrh	w10, [x1]
    1f40: 529fffe8     	mov	w8, #0xffff             // =65535
    1f44: 6b08015f     	cmp	w10, w8
    1f48: 54000120     	b.eq	0x1f6c <.text+0xf6c>
    1f4c: 12003c09     	and	w9, w0, #0xffff
    1f50: 6b09015f     	cmp	w10, w9
    1f54: 540000e0     	b.eq	0x1f70 <.text+0xf70>
    1f58: 7940042a     	ldrh	w10, [x1, #0x2]
    1f5c: 8b0a0021     	add	x1, x1, x10
    1f60: 7940002a     	ldrh	w10, [x1]
    1f64: 6b08015f     	cmp	w10, w8
    1f68: 54ffff41     	b.ne	0x1f50 <.text+0xf50>
    1f6c: aa1f03e1     	mov	x1, xzr
    1f70: aa0103e0     	mov	x0, x1
    1f74: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1f78: d65f03c0     	ret
    1f7c: 90000060     	adrp	x0, 0xd000 <.text+0xc000>
    1f80: 90000062     	adrp	x2, 0xd000 <.text+0xc000>
    1f84: 913a1000     	add	x0, x0, #0xe84
    1f88: 52800ce1     	mov	w1, #0x67               // =103
    1f8c: 913a9842     	add	x2, x2, #0xea6
    1f90: 97ffff1a     	bl	0x1bf8 <.text+0xbf8>
    1f94: 14000000     	b	0x1f94 <.text+0xf94>
    1f98: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1f9c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    1fa0: 910003fd     	mov	x29, sp
    1fa4: aa0003f3     	mov	x19, x0
    1fa8: 52800080     	mov	w0, #0x4                // =4
    1fac: 97ffffe1     	bl	0x1f30 <.text+0xf30>
    1fb0: aa0003f4     	mov	x20, x0
    1fb4: b4000120     	cbz	x0, 0x1fd8 <.text+0xfd8>
    1fb8: 91002281     	add	x1, x20, #0x8
    1fbc: aa1303e0     	mov	x0, x19
    1fc0: 94002874     	bl	0xc190 <.text+0xb190>
    1fc4: 72001c1f     	tst	w0, #0xff
    1fc8: 54000081     	b.ne	0x1fd8 <.text+0xfd8>
    1fcc: 79400688     	ldrh	w8, [x20, #0x2]
    1fd0: 8b080281     	add	x1, x20, x8
    1fd4: 17fffff5     	b	0x1fa8 <.text+0xfa8>
    1fd8: aa1403e0     	mov	x0, x20
    1fdc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    1fe0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1fe4: d65f03c0     	ret
    1fe8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1fec: f9000bf3     	str	x19, [sp, #0x10]
    1ff0: 910003fd     	mov	x29, sp
    1ff4: aa0003f3     	mov	x19, x0
    1ff8: 97ffffa5     	bl	0x1e8c <.text+0xe8c>
    1ffc: aa0003e1     	mov	x1, x0
    2000: aa1303e0     	mov	x0, x19
    2004: f9400bf3     	ldr	x19, [sp, #0x10]
    2008: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    200c: 17ffffe3     	b	0x1f98 <.text+0xf98>
    2010: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2014: 910003fd     	mov	x29, sp
    2018: 9400293a     	bl	0xc500 <.text+0xb500>
    201c: b40000c0     	cbz	x0, 0x2034 <.text+0x1034>
    2020: 9400294f     	bl	0xc55c <.text+0xb55c>
    2024: b40001e0     	cbz	x0, 0x2060 <.text+0x1060>
    2028: aa1f03e0     	mov	x0, xzr
    202c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2030: d65f03c0     	ret
    2034: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2038: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    203c: 913c1c21     	add	x1, x1, #0xf07
    2040: 97fffeae     	bl	0x1af8 <.text+0xaf8>
    2044: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2048: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    204c: 913b4400     	add	x0, x0, #0xed1
    2050: 528009a1     	mov	w1, #0x4d               // =77
    2054: 913d8042     	add	x2, x2, #0xf60
    2058: 97fffee8     	bl	0x1bf8 <.text+0xbf8>
    205c: 14000000     	b	0x205c <.text+0x105c>
    2060: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2064: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2068: 913b4400     	add	x0, x0, #0xed1
    206c: 52800941     	mov	w1, #0x4a               // =74
    2070: 913b8c42     	add	x2, x2, #0xee3
    2074: 97fffee1     	bl	0x1bf8 <.text+0xbf8>
    2078: 14000000     	b	0x2078 <.text+0x1078>
    207c: 14002939     	b	0xc560 <.text+0xb560>
    2080: f0000068     	adrp	x8, 0x11000
    2084: f9441108     	ldr	x8, [x8, #0x820]
    2088: b4000088     	cbz	x8, 0x2098 <.text+0x1098>
    208c: f9401508     	ldr	x8, [x8, #0x28]
    2090: f9400901     	ldr	x1, [x8, #0x10]
    2094: d61f0020     	br	x1
    2098: 12800040     	mov	w0, #-0x3               // =-3
    209c: d65f03c0     	ret
    20a0: f0000068     	adrp	x8, 0x11000
    20a4: f9441108     	ldr	x8, [x8, #0x820]
    20a8: b4000088     	cbz	x8, 0x20b8 <.text+0x10b8>
    20ac: f9401508     	ldr	x8, [x8, #0x28]
    20b0: f9401101     	ldr	x1, [x8, #0x20]
    20b4: d61f0020     	br	x1
    20b8: 12800040     	mov	w0, #-0x3               // =-3
    20bc: d65f03c0     	ret
    20c0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    20c4: 910003fd     	mov	x29, sp
    20c8: f0000068     	adrp	x8, 0x11000
    20cc: f9441108     	ldr	x8, [x8, #0x820]
    20d0: b40000c8     	cbz	x8, 0x20e8 <.text+0x10e8>
    20d4: f9401508     	ldr	x8, [x8, #0x28]
    20d8: f9401508     	ldr	x8, [x8, #0x28]
    20dc: d63f0100     	blr	x8
    20e0: 12000000     	and	w0, w0, #0x1
    20e4: 14000002     	b	0x20ec <.text+0x10ec>
    20e8: 2a1f03e0     	mov	w0, wzr
    20ec: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    20f0: d65f03c0     	ret
    20f4: f0000068     	adrp	x8, 0x11000
    20f8: f9441108     	ldr	x8, [x8, #0x820]
    20fc: b4000128     	cbz	x8, 0x2120 <.text+0x1120>
    2100: f9400109     	ldr	x9, [x8]
    2104: 528000aa     	mov	w10, #0x5               // =5
    2108: 72a0002a     	movk	w10, #0x1, lsl #16
    210c: eb0a013f     	cmp	x9, x10
    2110: 540000a3     	b.lo	0x2124 <.text+0x1124>
    2114: f9402d08     	ldr	x8, [x8, #0x58]
    2118: f9400d01     	ldr	x1, [x8, #0x18]
    211c: d61f0020     	br	x1
    2120: d65f03c0     	ret
    2124: 14002910     	b	0xc564 <.text+0xb564>
    2128: f0000068     	adrp	x8, 0x11000
    212c: f9441108     	ldr	x8, [x8, #0x820]
    2130: b4000128     	cbz	x8, 0x2154 <.text+0x1154>
    2134: f9400109     	ldr	x9, [x8]
    2138: 528000aa     	mov	w10, #0x5               // =5
    213c: 72a0002a     	movk	w10, #0x1, lsl #16
    2140: eb0a013f     	cmp	x9, x10
    2144: 540000a3     	b.lo	0x2158 <.text+0x1158>
    2148: f9402d08     	ldr	x8, [x8, #0x58]
    214c: f9401101     	ldr	x1, [x8, #0x20]
    2150: d61f0020     	br	x1
    2154: d65f03c0     	ret
    2158: 14002928     	b	0xc5f8 <.text+0xb5f8>
    215c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2160: f9000bf3     	str	x19, [sp, #0x10]
    2164: 910003fd     	mov	x29, sp
    2168: f0000068     	adrp	x8, 0x11000
    216c: f9441108     	ldr	x8, [x8, #0x820]
    2170: b5000508     	cbnz	x8, 0x2210 <.text+0x1210>
    2174: f0000068     	adrp	x8, 0x11000
    2178: f0000073     	adrp	x19, 0x11000
    217c: f0000060     	adrp	x0, 0x11000
    2180: 91208273     	add	x19, x19, #0x820
    2184: 9101e000     	add	x0, x0, #0x78
    2188: aa1f03e1     	mov	x1, xzr
    218c: f9440908     	ldr	x8, [x8, #0x810]
    2190: aa1303e2     	mov	x2, x19
    2194: f940a108     	ldr	x8, [x8, #0x140]
    2198: d63f0100     	blr	x8
    219c: f9400268     	ldr	x8, [x19]
    21a0: f100001f     	cmp	x0, #0x0
    21a4: fa400904     	ccmp	x8, #0x0, #0x4, eq
    21a8: 54000061     	b.ne	0x21b4 <.text+0x11b4>
    21ac: 9400001d     	bl	0x2220 <.text+0x1220>
    21b0: 14000018     	b	0x2210 <.text+0x1210>
    21b4: a940ad09     	ldp	x9, x11, [x8, #0x8]
    21b8: f000006a     	adrp	x10, 0x11000
    21bc: f000006c     	adrp	x12, 0x11000
    21c0: f000006e     	adrp	x14, 0x11000
    21c4: f9041549     	str	x9, [x10, #0x828]
    21c8: f000006a     	adrp	x10, 0x11000
    21cc: a941b509     	ldp	x9, x13, [x8, #0x18]
    21d0: f904198b     	str	x11, [x12, #0x830]
    21d4: f000006b     	adrp	x11, 0x11000
    21d8: f9041d49     	str	x9, [x10, #0x838]
    21dc: f0000069     	adrp	x9, 0x11000
    21e0: a942a90c     	ldp	x12, x10, [x8, #0x28]
    21e4: f904216d     	str	x13, [x11, #0x840]
    21e8: a943b50b     	ldp	x11, x13, [x8, #0x38]
    21ec: f904252c     	str	x12, [x9, #0x848]
    21f0: f0000069     	adrp	x9, 0x11000
    21f4: f9402d08     	ldr	x8, [x8, #0x58]
    21f8: f000006c     	adrp	x12, 0x11000
    21fc: f90431cd     	str	x13, [x14, #0x860]
    2200: f904292a     	str	x10, [x9, #0x850]
    2204: f0000069     	adrp	x9, 0x11000
    2208: f9042d8b     	str	x11, [x12, #0x858]
    220c: f9043528     	str	x8, [x9, #0x868]
    2210: f9400bf3     	ldr	x19, [sp, #0x10]
    2214: aa1f03e0     	mov	x0, xzr
    2218: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    221c: d65f03c0     	ret
    2220: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2224: f9000bf3     	str	x19, [sp, #0x10]
    2228: 910003fd     	mov	x29, sp
    222c: f0000073     	adrp	x19, 0x11000
    2230: f9441268     	ldr	x8, [x19, #0x820]
    2234: b5000128     	cbnz	x8, 0x2258 <.text+0x1258>
    2238: f0000060     	adrp	x0, 0x11000
    223c: 910a0000     	add	x0, x0, #0x280
    2240: 97ffff6a     	bl	0x1fe8 <.text+0xfe8>
    2244: b4000060     	cbz	x0, 0x2250 <.text+0x1250>
    2248: f9400c08     	ldr	x8, [x0, #0x18]
    224c: 14000002     	b	0x2254 <.text+0x1254>
    2250: aa1f03e8     	mov	x8, xzr
    2254: f9041268     	str	x8, [x19, #0x820]
    2258: f9400bf3     	ldr	x19, [sp, #0x10]
    225c: f100011f     	cmp	x8, #0x0
    2260: 1a9f07e0     	cset	w0, ne
    2264: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2268: d65f03c0     	ret
    226c: f0000068     	adrp	x8, 0x11000
    2270: f9441100     	ldr	x0, [x8, #0x820]
    2274: d65f03c0     	ret
    2278: f0000068     	adrp	x8, 0x11000
    227c: f9443908     	ldr	x8, [x8, #0x870]
    2280: b4000068     	cbz	x8, 0x228c <.text+0x128c>
    2284: f9401100     	ldr	x0, [x8, #0x20]
    2288: d61f0000     	br	x0
    228c: d65f03c0     	ret
    2290: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2294: f9000bf3     	str	x19, [sp, #0x10]
    2298: 910003fd     	mov	x29, sp
    229c: f0000073     	adrp	x19, 0x11000
    22a0: f9443a68     	ldr	x8, [x19, #0x870]
    22a4: b4000068     	cbz	x8, 0x22b0 <.text+0x12b0>
    22a8: aa1f03e0     	mov	x0, xzr
    22ac: 14000009     	b	0x22d0 <.text+0x12d0>
    22b0: 97ffffef     	bl	0x226c <.text+0x126c>
    22b4: b40000a0     	cbz	x0, 0x22c8 <.text+0x12c8>
    22b8: f9402408     	ldr	x8, [x0, #0x48]
    22bc: aa1f03e0     	mov	x0, xzr
    22c0: f9043a68     	str	x8, [x19, #0x870]
    22c4: 14000003     	b	0x22d0 <.text+0x12d0>
    22c8: d28001c0     	mov	x0, #0xe                // =14
    22cc: f2f00000     	movk	x0, #0x8000, lsl #48
    22d0: f9400bf3     	ldr	x19, [sp, #0x10]
    22d4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    22d8: d65f03c0     	ret
    22dc: 00000000     	udf	#0x0
    22e0: 58000900     	ldr	x0, 0x2400 <.text+0x1400>
    22e4: f900001f     	str	xzr, [x0]
    22e8: 9400287e     	bl	0xc4e0 <.text+0xb4e0>
    22ec: d5033f9f     	dsb	sy
    22f0: d5033fdf     	isb
    22f4: 580008a0     	ldr	x0, 0x2408 <.text+0x1408>
    22f8: 58000842     	ldr	x2, 0x2400 <.text+0x1400>
    22fc: d2800103     	mov	x3, #0x8                // =8
    2300: d4000003     	smc	#0
    2304: 7100001f     	cmp	w0, #0x0
    2308: 54ffffcc     	b.gt	0x2300 <.text+0x1300>
    230c: 7100001f     	cmp	w0, #0x0
    2310: 540000e1     	b.ne	0x232c <.text+0x132c>
    2314: 58000760     	ldr	x0, 0x2400 <.text+0x1400>
    2318: 94002870     	bl	0xc4d8 <.text+0xb4d8>
    231c: d5033f9f     	dsb	sy
    2320: d5033fdf     	isb
    2324: 580006e1     	ldr	x1, 0x2400 <.text+0x1400>
    2328: f9400020     	ldr	x0, [x1]
    232c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2330: d65f03c0     	ret
    2334: 58000660     	ldr	x0, 0x2400 <.text+0x1400>
    2338: f900001f     	str	xzr, [x0]
    233c: 94002869     	bl	0xc4e0 <.text+0xb4e0>
    2340: d5033f9f     	dsb	sy
    2344: d5033fdf     	isb
    2348: 58000640     	ldr	x0, 0x2410 <.text+0x1410>
    234c: d2800441     	mov	x1, #0x22               // =34
    2350: 58000582     	ldr	x2, 0x2400 <.text+0x1400>
    2354: d2800103     	mov	x3, #0x8                // =8
    2358: d4000003     	smc	#0
    235c: 7100001f     	cmp	w0, #0x0
    2360: 54ffffcc     	b.gt	0x2358 <.text+0x1358>
    2364: 7100001f     	cmp	w0, #0x0
    2368: 540000e1     	b.ne	0x2384 <.text+0x1384>
    236c: 580004a0     	ldr	x0, 0x2400 <.text+0x1400>
    2370: 9400285a     	bl	0xc4d8 <.text+0xb4d8>
    2374: d5033f9f     	dsb	sy
    2378: d5033fdf     	isb
    237c: 58000421     	ldr	x1, 0x2400 <.text+0x1400>
    2380: f9400020     	ldr	x0, [x1]
    2384: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2388: d65f03c0     	ret
    238c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2390: 910003fd     	mov	x29, sp
    2394: 58000420     	ldr	x0, 0x2418 <.text+0x1418>
    2398: f9400000     	ldr	x0, [x0]
    239c: 10000061     	adr	x1, 0x23a8 <.text+0x13a8>
    23a0: f8606822     	ldr	x2, [x1, x0]
    23a4: d61f0040     	br	x2
    23a8: 000023c0     	udf	#0x23c0
    23ac: 00000000     	udf	#0x0
    23b0: 000022e0     	udf	#0x22e0
    23b4: 00000000     	udf	#0x0
    23b8: 00002334     	udf	#0x2334
    23bc: 00000000     	udf	#0x0
    23c0: 58000300     	ldr	x0, 0x2420 <.text+0x1420>
    23c4: d2800021     	mov	x1, #0x1                // =1
    23c8: 58000302     	ldr	x2, 0x2428 <.text+0x1428>
    23cc: d4000003     	smc	#0
    23d0: 7100001f     	cmp	w0, #0x0
    23d4: 54ffffcc     	b.gt	0x23cc <.text+0x13cc>
    23d8: 7100001f     	cmp	w0, #0x0
    23dc: 580001e1     	ldr	x1, 0x2418 <.text+0x1418>
    23e0: 54000081     	b.ne	0x23f0 <.text+0x13f0>
    23e4: d2800200     	mov	x0, #0x10               // =16
    23e8: f9000020     	str	x0, [x1]
    23ec: 17ffffd2     	b	0x2334 <.text+0x1334>
    23f0: d2800100     	mov	x0, #0x8                // =8
    23f4: f9000020     	str	x0, [x1]
    23f8: 17ffffba     	b	0x22e0 <.text+0x12e0>
    23fc: 00000000     	udf	#0x0
    2400: 000112c0     	<unknown>
    2404: 00000000     	udf	#0x0
    2408: 02801202     	<unknown>
    240c: 00000000     	udf	#0x0
    2410: 02000a01     	<unknown>
    2414: 00000000     	udf	#0x0
    2418: 000112c8     	<unknown>
    241c: 00000000     	udf	#0x0
    2420: 02000601     	<unknown>
    2424: 00000000     	udf	#0x0
    2428: 02000602     	<unknown>
    242c: 00000000     	udf	#0x0
    2430: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2434: f9000bf3     	str	x19, [sp, #0x10]
    2438: 910003fd     	mov	x29, sp
    243c: 2a0203f3     	mov	w19, w2
    2440: 350000e2     	cbnz	w2, 0x245c <.text+0x145c>
    2444: b9403028     	ldr	w8, [x1, #0x30]
    2448: 7100051f     	cmp	w8, #0x1
    244c: 54000080     	b.eq	0x245c <.text+0x145c>
    2450: f0000068     	adrp	x8, 0x11000
    2454: f9451900     	ldr	x0, [x8, #0xa30]
    2458: 94002b2a     	bl	0xd100 <.text+0xc100>
    245c: 2a1303e0     	mov	w0, w19
    2460: f9400bf3     	ldr	x19, [sp, #0x10]
    2464: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2468: d65f03c0     	ret
    246c: f0000068     	adrp	x8, 0x11000
    2470: f0000069     	adrp	x9, 0x11000
    2474: f941a908     	ldr	x8, [x8, #0x350]
    2478: f9402108     	ldr	x8, [x8, #0x40]
    247c: f9052128     	str	x8, [x9, #0xa40]
    2480: d65f03c0     	ret
    2484: d101c3ff     	sub	sp, sp, #0x70
    2488: a9037bfd     	stp	x29, x30, [sp, #0x30]
    248c: f90023f7     	str	x23, [sp, #0x40]
    2490: a90557f6     	stp	x22, x21, [sp, #0x50]
    2494: a9064ff4     	stp	x20, x19, [sp, #0x60]
    2498: 9100c3fd     	add	x29, sp, #0x30
    249c: f0000068     	adrp	x8, 0x11000
    24a0: f9450d08     	ldr	x8, [x8, #0xa18]
    24a4: b40000e8     	cbz	x8, 0x24c0 <.text+0x14c0>
    24a8: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    24ac: a94557f6     	ldp	x22, x21, [sp, #0x50]
    24b0: f94023f7     	ldr	x23, [sp, #0x40]
    24b4: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    24b8: 9101c3ff     	add	sp, sp, #0x70
    24bc: d65f03c0     	ret
    24c0: 910003e0     	mov	x0, sp
    24c4: 2a1f03e1     	mov	w1, wzr
    24c8: 52800402     	mov	w2, #0x20               // =32
    24cc: 940020ba     	bl	0xa7b4 <.text+0x97b4>
    24d0: b0000068     	adrp	x8, 0xf000 <.text+0xe000>
    24d4: 913c4108     	add	x8, x8, #0xf10
    24d8: f9402d09     	ldr	x9, [x8, #0x58]
    24dc: eb08013f     	cmp	x9, x8
    24e0: 540001e0     	b.eq	0x251c <.text+0x151c>
    24e4: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    24e8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    24ec: 913db821     	add	x1, x1, #0xf6e
    24f0: 2a1f03e2     	mov	w2, wzr
    24f4: 2a1f03e3     	mov	w3, wzr
    24f8: 2a1f03e4     	mov	w4, wzr
    24fc: 97fffd7f     	bl	0x1af8 <.text+0xaf8>
    2500: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2504: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2508: 913dbc00     	add	x0, x0, #0xf6f
    250c: 528018a1     	mov	w1, #0xc5               // =197
    2510: 913d8042     	add	x2, x2, #0xf60
    2514: 97fffdb9     	bl	0x1bf8 <.text+0xbf8>
    2518: 14000000     	b	0x2518 <.text+0x1518>
    251c: 910003e0     	mov	x0, sp
    2520: 94002ce5     	bl	0xd8b4 <.text+0xc8b4>
    2524: 2a1f03e0     	mov	w0, wzr
    2528: 2a1f03e1     	mov	w1, wzr
    252c: 94002a0e     	bl	0xcd64 <.text+0xbd64>
    2530: f0000068     	adrp	x8, 0x11000
    2534: f9050500     	str	x0, [x8, #0xa08]
    2538: b4000480     	cbz	x0, 0x25c8 <.text+0x15c8>
    253c: 2a1f03e0     	mov	w0, wzr
    2540: 2a1f03e1     	mov	w1, wzr
    2544: 94002a08     	bl	0xcd64 <.text+0xbd64>
    2548: f0000068     	adrp	x8, 0x11000
    254c: f9050900     	str	x0, [x8, #0xa10]
    2550: b4000580     	cbz	x0, 0x2600 <.text+0x1600>
    2554: b0000068     	adrp	x8, 0xf000 <.text+0xe000>
    2558: f0000060     	adrp	x0, 0x11000
    255c: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2560: 52806023     	mov	w3, #0x301              // =769
    2564: 91286000     	add	x0, x0, #0xa18
    2568: 913dd421     	add	x1, x1, #0xf75
    256c: b94f1113     	ldr	w19, [x8, #0xf10]
    2570: 72a00023     	movk	w3, #0x1, lsl #16
    2574: 52800024     	mov	w4, #0x1                // =1
    2578: 2a1303e2     	mov	w2, w19
    257c: 94002c40     	bl	0xd67c <.text+0xc67c>
    2580: 340005c0     	cbz	w0, 0x2638 <.text+0x1638>
    2584: 71001c1f     	cmp	w0, #0x7
    2588: 54000041     	b.ne	0x2590 <.text+0x1590>
    258c: 34000573     	cbz	w19, 0x2638 <.text+0x1638>
    2590: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2594: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2598: 913db821     	add	x1, x1, #0xf6e
    259c: 2a1f03e2     	mov	w2, wzr
    25a0: 2a1f03e3     	mov	w3, wzr
    25a4: 2a1f03e4     	mov	w4, wzr
    25a8: 97fffd54     	bl	0x1af8 <.text+0xaf8>
    25ac: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    25b0: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    25b4: 913dbc00     	add	x0, x0, #0xf6f
    25b8: 52802c41     	mov	w1, #0x162              // =354
    25bc: 913d8042     	add	x2, x2, #0xf60
    25c0: 97fffd8e     	bl	0x1bf8 <.text+0xbf8>
    25c4: 14000000     	b	0x25c4 <.text+0x15c4>
    25c8: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    25cc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    25d0: 913db821     	add	x1, x1, #0xf6e
    25d4: 2a1f03e2     	mov	w2, wzr
    25d8: 2a1f03e3     	mov	w3, wzr
    25dc: 2a1f03e4     	mov	w4, wzr
    25e0: 97fffd46     	bl	0x1af8 <.text+0xaf8>
    25e4: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    25e8: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    25ec: 913dbc00     	add	x0, x0, #0xf6f
    25f0: 52802aa1     	mov	w1, #0x155              // =341
    25f4: 913d8042     	add	x2, x2, #0xf60
    25f8: 97fffd80     	bl	0x1bf8 <.text+0xbf8>
    25fc: 14000000     	b	0x25fc <.text+0x15fc>
    2600: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2604: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2608: 913db821     	add	x1, x1, #0xf6e
    260c: 2a1f03e2     	mov	w2, wzr
    2610: 2a1f03e3     	mov	w3, wzr
    2614: 2a1f03e4     	mov	w4, wzr
    2618: 97fffd38     	bl	0x1af8 <.text+0xaf8>
    261c: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2620: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2624: 913dbc00     	add	x0, x0, #0xf6f
    2628: 52802ae1     	mov	w1, #0x157              // =343
    262c: 913d8042     	add	x2, x2, #0xf60
    2630: 97fffd72     	bl	0x1bf8 <.text+0xbf8>
    2634: 14000000     	b	0x2634 <.text+0x1634>
    2638: b0000074     	adrp	x20, 0xf000 <.text+0xe000>
    263c: f0000073     	adrp	x19, 0x11000
    2640: 913c5294     	add	x20, x20, #0xf14
    2644: 9121e273     	add	x19, x19, #0x878
    2648: 52801608     	mov	w8, #0xb0               // =176
    264c: d10043a1     	sub	x1, x29, #0x10
    2650: aa1303e0     	mov	x0, x19
    2654: 29405a95     	ldp	w21, w22, [x20]
    2658: 293e57a8     	stp	w8, w21, [x29, #-0x10]
    265c: b81f83b6     	stur	w22, [x29, #-0x8]
    2660: 940028f8     	bl	0xca40 <.text+0xba40>
    2664: 52800417     	mov	w23, #0x20              // =32
    2668: 9100c260     	add	x0, x19, #0x30
    266c: d10043a1     	sub	x1, x29, #0x10
    2670: b81f83b6     	stur	w22, [x29, #-0x8]
    2674: 293e57b7     	stp	w23, w21, [x29, #-0x10]
    2678: 940028f2     	bl	0xca40 <.text+0xba40>
    267c: 29412289     	ldp	w9, w8, [x20, #0x8]
    2680: 5280130a     	mov	w10, #0x98              // =152
    2684: 91018260     	add	x0, x19, #0x60
    2688: d10043a1     	sub	x1, x29, #0x10
    268c: 293ea3a9     	stp	w9, w8, [x29, #-0xc]
    2690: b81f03aa     	stur	w10, [x29, #-0x10]
    2694: 940028eb     	bl	0xca40 <.text+0xba40>
    2698: 29422289     	ldp	w9, w8, [x20, #0x10]
    269c: 5280090a     	mov	w10, #0x48              // =72
    26a0: 91024260     	add	x0, x19, #0x90
    26a4: d10043a1     	sub	x1, x29, #0x10
    26a8: 293ea3a9     	stp	w9, w8, [x29, #-0xc]
    26ac: b81f03aa     	stur	w10, [x29, #-0x10]
    26b0: 940028e4     	bl	0xca40 <.text+0xba40>
    26b4: 29432289     	ldp	w9, w8, [x20, #0x18]
    26b8: 91030260     	add	x0, x19, #0xc0
    26bc: d10043a1     	sub	x1, x29, #0x10
    26c0: b81f03b7     	stur	w23, [x29, #-0x10]
    26c4: 293ea3a9     	stp	w9, w8, [x29, #-0xc]
    26c8: 940028de     	bl	0xca40 <.text+0xba40>
    26cc: 29462289     	ldp	w9, w8, [x20, #0x30]
    26d0: 5280020a     	mov	w10, #0x10              // =16
    26d4: 91048260     	add	x0, x19, #0x120
    26d8: d10043a1     	sub	x1, x29, #0x10
    26dc: 293ea3a9     	stp	w9, w8, [x29, #-0xc]
    26e0: b81f03aa     	stur	w10, [x29, #-0x10]
    26e4: 940028d7     	bl	0xca40 <.text+0xba40>
    26e8: 29472289     	ldp	w9, w8, [x20, #0x38]
    26ec: 5280050a     	mov	w10, #0x28              // =40
    26f0: 91054260     	add	x0, x19, #0x150
    26f4: d10043a1     	sub	x1, x29, #0x10
    26f8: 293ea3a9     	stp	w9, w8, [x29, #-0xc]
    26fc: b81f03aa     	stur	w10, [x29, #-0x10]
    2700: 940028d0     	bl	0xca40 <.text+0xba40>
    2704: 9100a280     	add	x0, x20, #0x28
    2708: 940017f4     	bl	0x86d8 <.text+0x76d8>
    270c: 94001fa9     	bl	0xa5b0 <.text+0x95b0>
    2710: f0000060     	adrp	x0, 0x11000
    2714: aa1f03e1     	mov	x1, xzr
    2718: 91184000     	add	x0, x0, #0x610
    271c: aa1f03e2     	mov	x2, xzr
    2720: aa1f03e3     	mov	x3, xzr
    2724: 9400119a     	bl	0x6d8c <.text+0x5d8c>
    2728: f0000073     	adrp	x19, 0x11000
    272c: aa1f03e1     	mov	x1, xzr
    2730: 911c6273     	add	x19, x19, #0x718
    2734: aa1f03e2     	mov	x2, xzr
    2738: aa1303e0     	mov	x0, x19
    273c: aa1f03e3     	mov	x3, xzr
    2740: 94001193     	bl	0x6d8c <.text+0x5d8c>
    2744: f9401e68     	ldr	x8, [x19, #0x38]
    2748: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    274c: 913dd400     	add	x0, x0, #0xf75
    2750: f9402101     	ldr	x1, [x8, #0x40]
    2754: 9400185a     	bl	0x88bc <.text+0x78bc>
    2758: 340001e0     	cbz	w0, 0x2794 <.text+0x1794>
    275c: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2760: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2764: 913db821     	add	x1, x1, #0xf6e
    2768: 2a1f03e2     	mov	w2, wzr
    276c: 2a1f03e3     	mov	w3, wzr
    2770: 2a1f03e4     	mov	w4, wzr
    2774: 97fffce1     	bl	0x1af8 <.text+0xaf8>
    2778: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    277c: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2780: 913dbc00     	add	x0, x0, #0xf6f
    2784: 52803281     	mov	w1, #0x194              // =404
    2788: 913d8042     	add	x2, x2, #0xf60
    278c: 97fffd1b     	bl	0x1bf8 <.text+0xbf8>
    2790: 14000000     	b	0x2790 <.text+0x1790>
    2794: f0000060     	adrp	x0, 0x11000
    2798: 90000002     	adrp	x2, 0x2000 <.text+0x1000>
    279c: 910c6000     	add	x0, x0, #0x318
    27a0: 9111b042     	add	x2, x2, #0x46c
    27a4: aa1f03e1     	mov	x1, xzr
    27a8: aa1f03e3     	mov	x3, xzr
    27ac: 94001178     	bl	0x6d8c <.text+0x5d8c>
    27b0: 94002000     	bl	0xa7b0 <.text+0x97b0>
    27b4: 17ffff3d     	b	0x24a8 <.text+0x14a8>
    27b8: cb000020     	sub	x0, x1, x0
    27bc: b4000122     	cbz	x2, 0x27e0 <.text+0x17e0>
    27c0: f9400048     	ldr	x8, [x2]
    27c4: eb08001f     	cmp	x0, x8
    27c8: 54000043     	b.lo	0x27d0 <.text+0x17d0>
    27cc: f9000040     	str	x0, [x2]
    27d0: a940a448     	ldp	x8, x9, [x2, #0x8]
    27d4: 91000508     	add	x8, x8, #0x1
    27d8: 8b000129     	add	x9, x9, x0
    27dc: a900a448     	stp	x8, x9, [x2, #0x8]
    27e0: d65f03c0     	ret
    27e4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    27e8: f9000bf5     	str	x21, [sp, #0x10]
    27ec: a9024ff4     	stp	x20, x19, [sp, #0x20]
    27f0: 910003fd     	mov	x29, sp
    27f4: aa0003f4     	mov	x20, x0
    27f8: f0000060     	adrp	x0, 0x11000
    27fc: 91242000     	add	x0, x0, #0x908
    2800: aa0103f3     	mov	x19, x1
    2804: 940028c0     	bl	0xcb04 <.text+0xbb04>
    2808: b4000160     	cbz	x0, 0x2834 <.text+0x1834>
    280c: 2a1f03e1     	mov	w1, wzr
    2810: 52800402     	mov	w2, #0x20               // =32
    2814: aa0003f5     	mov	x21, x0
    2818: 94001fe7     	bl	0xa7b4 <.text+0x97b4>
    281c: aa1503e0     	mov	x0, x21
    2820: a9004eb4     	stp	x20, x19, [x21]
    2824: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    2828: f9400bf5     	ldr	x21, [sp, #0x10]
    282c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    2830: d65f03c0     	ret
    2834: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2838: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    283c: 913db821     	add	x1, x1, #0xf6e
    2840: 2a1f03e2     	mov	w2, wzr
    2844: 2a1f03e3     	mov	w3, wzr
    2848: 2a1f03e4     	mov	w4, wzr
    284c: 97fffcab     	bl	0x1af8 <.text+0xaf8>
    2850: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2854: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2858: 913dbc00     	add	x0, x0, #0xf6f
    285c: 52803a21     	mov	w1, #0x1d1              // =465
    2860: 913d8042     	add	x2, x2, #0xf60
    2864: 97fffce5     	bl	0x1bf8 <.text+0xbf8>
    2868: 14000000     	b	0x2868 <.text+0x1868>
    286c: b40000a0     	cbz	x0, 0x2880 <.text+0x1880>
    2870: aa0003e1     	mov	x1, x0
    2874: f0000060     	adrp	x0, 0x11000
    2878: 91242000     	add	x0, x0, #0x908
    287c: 140028d9     	b	0xcbe0 <.text+0xbbe0>
    2880: d65f03c0     	ret
    2884: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2888: 910003fd     	mov	x29, sp
    288c: b40002a0     	cbz	x0, 0x28e0 <.text+0x18e0>
    2890: 2a0303e4     	mov	w4, w3
    2894: aa0203e3     	mov	x3, x2
    2898: 2a0103e2     	mov	w2, w1
    289c: 52802001     	mov	w1, #0x100              // =256
    28a0: 94002c5f     	bl	0xda1c <.text+0xca1c>
    28a4: 340003a0     	cbz	w0, 0x2918 <.text+0x1918>
    28a8: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    28ac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    28b0: 913db821     	add	x1, x1, #0xf6e
    28b4: 2a1f03e2     	mov	w2, wzr
    28b8: 2a1f03e3     	mov	w3, wzr
    28bc: 2a1f03e4     	mov	w4, wzr
    28c0: 97fffc8e     	bl	0x1af8 <.text+0xaf8>
    28c4: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    28c8: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    28cc: 913dbc00     	add	x0, x0, #0xf6f
    28d0: 52804361     	mov	w1, #0x21b              // =539
    28d4: 913d8042     	add	x2, x2, #0xf60
    28d8: 97fffcc8     	bl	0x1bf8 <.text+0xbf8>
    28dc: 14000000     	b	0x28dc <.text+0x18dc>
    28e0: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    28e4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    28e8: 913db821     	add	x1, x1, #0xf6e
    28ec: 2a1f03e2     	mov	w2, wzr
    28f0: 2a1f03e3     	mov	w3, wzr
    28f4: 2a1f03e4     	mov	w4, wzr
    28f8: 97fffc80     	bl	0x1af8 <.text+0xaf8>
    28fc: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2900: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2904: 913dbc00     	add	x0, x0, #0xf6f
    2908: 528042c1     	mov	w1, #0x216              // =534
    290c: 913d8042     	add	x2, x2, #0xf60
    2910: 97fffcba     	bl	0x1bf8 <.text+0xbf8>
    2914: 14000000     	b	0x2914 <.text+0x1914>
    2918: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    291c: d65f03c0     	ret
    2920: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2924: a9014ff4     	stp	x20, x19, [sp, #0x10]
    2928: 910003fd     	mov	x29, sp
    292c: b9406c08     	ldr	w8, [x0, #0x6c]
    2930: aa0003f3     	mov	x19, x0
    2934: 34000168     	cbz	w8, 0x2960 <.text+0x1960>
    2938: 2a0103f4     	mov	w20, w1
    293c: aa1303e0     	mov	x0, x19
    2940: 52800021     	mov	w1, #0x1                // =1
    2944: 94001d3d     	bl	0x9e38 <.text+0x8e38>
    2948: 340000c0     	cbz	w0, 0x2960 <.text+0x1960>
    294c: aa1303e0     	mov	x0, x19
    2950: 2a1403e1     	mov	w1, w20
    2954: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    2958: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    295c: 14001d73     	b	0x9f28 <.text+0x8f28>
    2960: aa1303e0     	mov	x0, x19
    2964: 52800021     	mov	w1, #0x1                // =1
    2968: 94001d70     	bl	0x9f28 <.text+0x8f28>
    296c: f0000028     	adrp	x8, 0x9000 <.text+0x8000>
    2970: 913ca108     	add	x8, x8, #0xf28
    2974: f9004668     	str	x8, [x19, #0x88]
    2978: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    297c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2980: d65f03c0     	ret
    2984: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2988: a9014ff4     	stp	x20, x19, [sp, #0x10]
    298c: 910003fd     	mov	x29, sp
    2990: b9406c08     	ldr	w8, [x0, #0x6c]
    2994: aa0003f3     	mov	x19, x0
    2998: 34000168     	cbz	w8, 0x29c4 <.text+0x19c4>
    299c: 2a0103f4     	mov	w20, w1
    29a0: aa1303e0     	mov	x0, x19
    29a4: 52800021     	mov	w1, #0x1                // =1
    29a8: 94001d24     	bl	0x9e38 <.text+0x8e38>
    29ac: 340000c0     	cbz	w0, 0x29c4 <.text+0x19c4>
    29b0: aa1303e0     	mov	x0, x19
    29b4: 2a1403e1     	mov	w1, w20
    29b8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    29bc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    29c0: 14001dd9     	b	0xa124 <.text+0x9124>
    29c4: aa1303e0     	mov	x0, x19
    29c8: 52800021     	mov	w1, #0x1                // =1
    29cc: 94001dd6     	bl	0xa124 <.text+0x9124>
    29d0: 90000048     	adrp	x8, 0xa000 <.text+0x9000>
    29d4: 91049108     	add	x8, x8, #0x124
    29d8: f9004668     	str	x8, [x19, #0x88]
    29dc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    29e0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    29e4: d65f03c0     	ret
    29e8: 7103fc1f     	cmp	w0, #0xff
    29ec: 5400022c     	b.gt	0x2a30 <.text+0x1a30>
    29f0: 71003c1f     	cmp	w0, #0xf
    29f4: 5400036c     	b.gt	0x2a60 <.text+0x1a60>
    29f8: 51000408     	sub	w8, w0, #0x1
    29fc: 71001d1f     	cmp	w8, #0x7
    2a00: 540009e8     	b.hi	0x2b3c <.text+0x1b3c>
    2a04: f0000049     	adrp	x9, 0xd000 <.text+0xc000>
    2a08: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2a0c: 913e7d29     	add	x9, x9, #0xf9f
    2a10: 913e9c00     	add	x0, x0, #0xfa7
    2a14: 1000008a     	adr	x10, 0x2a24 <.text+0x1a24>
    2a18: 3868692b     	ldrb	w11, [x9, x8]
    2a1c: 8b0b094a     	add	x10, x10, x11, lsl #2
    2a20: d61f0140     	br	x10
    2a24: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2a28: 913ef000     	add	x0, x0, #0xfbc
    2a2c: d65f03c0     	ret
    2a30: 711ffc1f     	cmp	w0, #0x7ff
    2a34: 5400028d     	b.le	0x2a84 <.text+0x1a84>
    2a38: 7140081f     	cmp	w0, #0x2, lsl #12       // =0x2000
    2a3c: 5400036a     	b.ge	0x2aa8 <.text+0x1aa8>
    2a40: 7120001f     	cmp	w0, #0x800
    2a44: 54000580     	b.eq	0x2af4 <.text+0x1af4>
    2a48: 52828008     	mov	w8, #0x1400             // =5120
    2a4c: 6b08001f     	cmp	w0, w8
    2a50: 54000761     	b.ne	0x2b3c <.text+0x1b3c>
    2a54: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2a58: 91030000     	add	x0, x0, #0xc0
    2a5c: d65f03c0     	ret
    2a60: 7100fc1f     	cmp	w0, #0x3f
    2a64: 540002ec     	b.gt	0x2ac0 <.text+0x1ac0>
    2a68: 7100401f     	cmp	w0, #0x10
    2a6c: 540004a0     	b.eq	0x2b00 <.text+0x1b00>
    2a70: 7100801f     	cmp	w0, #0x20
    2a74: 54000641     	b.ne	0x2b3c <.text+0x1b3c>
    2a78: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2a7c: 91002800     	add	x0, x0, #0xa
    2a80: d65f03c0     	ret
    2a84: 7104001f     	cmp	w0, #0x100
    2a88: 54000420     	b.eq	0x2b0c <.text+0x1b0c>
    2a8c: 7108001f     	cmp	w0, #0x200
    2a90: 54000440     	b.eq	0x2b18 <.text+0x1b18>
    2a94: 7110001f     	cmp	w0, #0x400
    2a98: 54000521     	b.ne	0x2b3c <.text+0x1b3c>
    2a9c: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2aa0: 91025800     	add	x0, x0, #0x96
    2aa4: d65f03c0     	ret
    2aa8: 540003e0     	b.eq	0x2b24 <.text+0x1b24>
    2aac: 7140101f     	cmp	w0, #0x4, lsl #12       // =0x4000
    2ab0: 54000461     	b.ne	0x2b3c <.text+0x1b3c>
    2ab4: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2ab8: 9100c000     	add	x0, x0, #0x30
    2abc: d65f03c0     	ret
    2ac0: 7101001f     	cmp	w0, #0x40
    2ac4: 54000360     	b.eq	0x2b30 <.text+0x1b30>
    2ac8: 7102001f     	cmp	w0, #0x80
    2acc: 54000381     	b.ne	0x2b3c <.text+0x1b3c>
    2ad0: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2ad4: 91015c00     	add	x0, x0, #0x57
    2ad8: d65f03c0     	ret
    2adc: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2ae0: 913f4400     	add	x0, x0, #0xfd1
    2ae4: d65f03c0     	ret
    2ae8: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2aec: 913f9000     	add	x0, x0, #0xfe4
    2af0: d65f03c0     	ret
    2af4: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2af8: 9102a000     	add	x0, x0, #0xa8
    2afc: d65f03c0     	ret
    2b00: f0000040     	adrp	x0, 0xd000 <.text+0xc000>
    2b04: 913fdc00     	add	x0, x0, #0xff7
    2b08: d65f03c0     	ret
    2b0c: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2b10: 9101b800     	add	x0, x0, #0x6e
    2b14: d65f03c0     	ret
    2b18: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2b1c: 91020400     	add	x0, x0, #0x81
    2b20: d65f03c0     	ret
    2b24: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2b28: 91007400     	add	x0, x0, #0x1d
    2b2c: d65f03c0     	ret
    2b30: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2b34: 91010c00     	add	x0, x0, #0x43
    2b38: d65f03c0     	ret
    2b3c: aa1f03e0     	mov	x0, xzr
    2b40: d65f03c0     	ret
    2b44: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    2b48: a90167fa     	stp	x26, x25, [sp, #0x10]
    2b4c: a9025ff8     	stp	x24, x23, [sp, #0x20]
    2b50: a90357f6     	stp	x22, x21, [sp, #0x30]
    2b54: a9044ff4     	stp	x20, x19, [sp, #0x40]
    2b58: 910003fd     	mov	x29, sp
    2b5c: f000007a     	adrp	x26, 0x11000
    2b60: aa0003f5     	mov	x21, x0
    2b64: 2a0203e0     	mov	w0, w2
    2b68: aa0403f6     	mov	x22, x4
    2b6c: 2a0303f7     	mov	w23, w3
    2b70: 2a0203f8     	mov	w24, w2
    2b74: f9450f59     	ldr	x25, [x26, #0xa18]
    2b78: aa0103f4     	mov	x20, x1
    2b7c: 97ffff9b     	bl	0x29e8 <.text+0x19e8>
    2b80: aa0003f3     	mov	x19, x0
    2b84: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2b88: 91037c63     	add	x3, x3, #0xdf
    2b8c: aa1903e0     	mov	x0, x25
    2b90: 52800061     	mov	w1, #0x3                // =3
    2b94: 528000e2     	mov	w2, #0x7                // =7
    2b98: aa1503e4     	mov	x4, x21
    2b9c: aa1403e5     	mov	x5, x20
    2ba0: aa1303e6     	mov	x6, x19
    2ba4: 94002b0f     	bl	0xd7e0 <.text+0xc7e0>
    2ba8: 90000005     	adrp	x5, 0x2000 <.text+0x1000>
    2bac: aa1503e0     	mov	x0, x21
    2bb0: 912480a5     	add	x5, x5, #0x920
    2bb4: aa1403e1     	mov	x1, x20
    2bb8: 2a1803e2     	mov	w2, w24
    2bbc: 2a1703e3     	mov	w3, w23
    2bc0: aa1603e4     	mov	x4, x22
    2bc4: 9400001c     	bl	0x2c34 <.text+0x1c34>
    2bc8: aa0003f6     	mov	x22, x0
    2bcc: f9450f40     	ldr	x0, [x26, #0xa18]
    2bd0: b4000156     	cbz	x22, 0x2bf8 <.text+0x1bf8>
    2bd4: a94116c6     	ldp	x6, x5, [x22, #0x10]
    2bd8: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2bdc: 52800081     	mov	w1, #0x4                // =4
    2be0: 9104a063     	add	x3, x3, #0x128
    2be4: 528001e2     	mov	w2, #0xf                // =15
    2be8: aa1603e4     	mov	x4, x22
    2bec: aa1303e7     	mov	x7, x19
    2bf0: 94002afc     	bl	0xd7e0 <.text+0xc7e0>
    2bf4: 14000009     	b	0x2c18 <.text+0x1c18>
    2bf8: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2bfc: 52800061     	mov	w1, #0x3                // =3
    2c00: 91061863     	add	x3, x3, #0x186
    2c04: 528000e2     	mov	w2, #0x7                // =7
    2c08: aa1503e4     	mov	x4, x21
    2c0c: aa1403e5     	mov	x5, x20
    2c10: aa1303e6     	mov	x6, x19
    2c14: 94002af3     	bl	0xd7e0 <.text+0xc7e0>
    2c18: aa1603e0     	mov	x0, x22
    2c1c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    2c20: a94357f6     	ldp	x22, x21, [sp, #0x30]
    2c24: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    2c28: a94167fa     	ldp	x26, x25, [sp, #0x10]
    2c2c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    2c30: d65f03c0     	ret
    2c34: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    2c38: f9000bfb     	str	x27, [sp, #0x10]
    2c3c: a90267fa     	stp	x26, x25, [sp, #0x20]
    2c40: a9035ff8     	stp	x24, x23, [sp, #0x30]
    2c44: a90457f6     	stp	x22, x21, [sp, #0x40]
    2c48: a9054ff4     	stp	x20, x19, [sp, #0x50]
    2c4c: 910003fd     	mov	x29, sp
    2c50: b4000321     	cbz	x1, 0x2cb4 <.text+0x1cb4>
    2c54: aa0003f3     	mov	x19, x0
    2c58: aa0103e0     	mov	x0, x1
    2c5c: aa0503fa     	mov	x26, x5
    2c60: aa0403f5     	mov	x21, x4
    2c64: aa0103f4     	mov	x20, x1
    2c68: 2a0303f6     	mov	w22, w3
    2c6c: 2a0203f9     	mov	w25, w2
    2c70: 94001ed7     	bl	0xa7cc <.text+0x97cc>
    2c74: f101001f     	cmp	x0, #0x40
    2c78: 540003a3     	b.lo	0x2cec <.text+0x1cec>
    2c7c: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2c80: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2c84: 913db821     	add	x1, x1, #0xf6e
    2c88: 2a1f03e2     	mov	w2, wzr
    2c8c: 2a1f03e3     	mov	w3, wzr
    2c90: 2a1f03e4     	mov	w4, wzr
    2c94: 97fffb99     	bl	0x1af8 <.text+0xaf8>
    2c98: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2c9c: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2ca0: 910aa800     	add	x0, x0, #0x2aa
    2ca4: 52801101     	mov	w1, #0x88               // =136
    2ca8: 913d8042     	add	x2, x2, #0xf60
    2cac: 97fffbd3     	bl	0x1bf8 <.text+0xbf8>
    2cb0: 14000000     	b	0x2cb0 <.text+0x1cb0>
    2cb4: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2cb8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2cbc: 913db821     	add	x1, x1, #0xf6e
    2cc0: 2a1f03e2     	mov	w2, wzr
    2cc4: 2a1f03e3     	mov	w3, wzr
    2cc8: 2a1f03e4     	mov	w4, wzr
    2ccc: 97fffb8b     	bl	0x1af8 <.text+0xaf8>
    2cd0: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2cd4: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2cd8: 910aa800     	add	x0, x0, #0x2aa
    2cdc: 528010e1     	mov	w1, #0x87               // =135
    2ce0: 913d8042     	add	x2, x2, #0xf60
    2ce4: 97fffbc5     	bl	0x1bf8 <.text+0xbf8>
    2ce8: 14000000     	b	0x2ce8 <.text+0x1ce8>
    2cec: 2a1903e0     	mov	w0, w25
    2cf0: 97ffff3e     	bl	0x29e8 <.text+0x19e8>
    2cf4: b4000a60     	cbz	x0, 0x2e40 <.text+0x1e40>
    2cf8: aa0003f8     	mov	x24, x0
    2cfc: aa1303e0     	mov	x0, x19
    2d00: 94000c74     	bl	0x5ed0 <.text+0x4ed0>
    2d04: b40008c0     	cbz	x0, 0x2e1c <.text+0x1e1c>
    2d08: f9400c1b     	ldr	x27, [x0, #0x18]
    2d0c: b400089b     	cbz	x27, 0x2e1c <.text+0x1e1c>
    2d10: f9400368     	ldr	x8, [x27]
    2d14: b4000848     	cbz	x8, 0x2e1c <.text+0x1e1c>
    2d18: f9401768     	ldr	x8, [x27, #0x28]
    2d1c: f9400817     	ldr	x23, [x0, #0x10]
    2d20: b9400908     	ldr	w8, [x8, #0x8]
    2d24: 6a28033f     	bics	wzr, w25, w8
    2d28: 540009e1     	b.ne	0x2e64 <.text+0x1e64>
    2d2c: f0000060     	adrp	x0, 0x11000
    2d30: 91236000     	add	x0, x0, #0x8d8
    2d34: 94002774     	bl	0xcb04 <.text+0xbb04>
    2d38: b4000ac0     	cbz	x0, 0x2e90 <.text+0x1e90>
    2d3c: 52801302     	mov	w2, #0x98               // =152
    2d40: 2a1f03e1     	mov	w1, wzr
    2d44: aa0003f3     	mov	x19, x0
    2d48: 94001e9b     	bl	0xa7b4 <.text+0x97b4>
    2d4c: a9015e74     	stp	x20, x23, [x19, #0x10]
    2d50: f900127b     	str	x27, [x19, #0x20]
    2d54: b9003279     	str	w25, [x19, #0x30]
    2d58: f9405368     	ldr	x8, [x27, #0xa0]
    2d5c: f900467a     	str	x26, [x19, #0x88]
    2d60: f9003e68     	str	x8, [x19, #0x78]
    2d64: 375000b9     	tbnz	w25, #0xa, 0x2d78 <.text+0x1d78>
    2d68: 90000008     	adrp	x8, 0x2000 <.text+0x1000>
    2d6c: 91261108     	add	x8, x8, #0x984
    2d70: eb08035f     	cmp	x26, x8
    2d74: 540000c1     	b.ne	0x2d8c <.text+0x1d8c>
    2d78: aa1f03e0     	mov	x0, xzr
    2d7c: aa1f03e1     	mov	x1, xzr
    2d80: 97fffe99     	bl	0x27e4 <.text+0x17e4>
    2d84: f9003a60     	str	x0, [x19, #0x70]
    2d88: b4000ee0     	cbz	x0, 0x2f64 <.text+0x1f64>
    2d8c: f000007a     	adrp	x26, 0x11000
    2d90: b94a9b48     	ldr	w8, [x26, #0xa98]
    2d94: 350000a8     	cbnz	w8, 0x2da8 <.text+0x1da8>
    2d98: f9403f68     	ldr	x8, [x27, #0x78]
    2d9c: a9402500     	ldp	x0, x9, [x8]
    2da0: f9400128     	ldr	x8, [x9]
    2da4: d63f0100     	blr	x8
    2da8: f9400368     	ldr	x8, [x27]
    2dac: 39408108     	ldrb	w8, [x8, #0x20]
    2db0: 36080108     	tbz	w8, #0x1, 0x2dd0 <.text+0x1dd0>
    2db4: f9400f68     	ldr	x8, [x27, #0x18]
    2db8: b40000c8     	cbz	x8, 0x2dd0 <.text+0x1dd0>
    2dbc: b9403109     	ldr	w9, [x8, #0x30]
    2dc0: 6b19013f     	cmp	w9, w25
    2dc4: 54000ac0     	b.eq	0x2f1c <.text+0x1f1c>
    2dc8: f9400508     	ldr	x8, [x8, #0x8]
    2dcc: b5ffff88     	cbnz	x8, 0x2dbc <.text+0x1dbc>
    2dd0: f9401769     	ldr	x9, [x27, #0x28]
    2dd4: f9401128     	ldr	x8, [x9, #0x20]
    2dd8: b4000788     	cbz	x8, 0x2ec8 <.text+0x1ec8>
    2ddc: aa1303e0     	mov	x0, x19
    2de0: 2a1603e1     	mov	w1, w22
    2de4: aa1503e2     	mov	x2, x21
    2de8: d63f0100     	blr	x8
    2dec: 340007e0     	cbz	w0, 0x2ee8 <.text+0x1ee8>
    2df0: f0000068     	adrp	x8, 0x11000
    2df4: 2a0003e6     	mov	w6, w0
    2df8: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2dfc: 52800061     	mov	w1, #0x3                // =3
    2e00: 91312063     	add	x3, x3, #0xc48
    2e04: 52800062     	mov	w2, #0x3                // =3
    2e08: f9450d00     	ldr	x0, [x8, #0xa18]
    2e0c: aa1403e4     	mov	x4, x20
    2e10: aa1703e5     	mov	x5, x23
    2e14: 94002a73     	bl	0xd7e0 <.text+0xc7e0>
    2e18: 1400004b     	b	0x2f44 <.text+0x1f44>
    2e1c: f0000068     	adrp	x8, 0x11000
    2e20: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2e24: 912d4863     	add	x3, x3, #0xb52
    2e28: 52800041     	mov	w1, #0x2                // =2
    2e2c: 52800062     	mov	w2, #0x3                // =3
    2e30: aa1403e4     	mov	x4, x20
    2e34: f9450d00     	ldr	x0, [x8, #0xa18]
    2e38: aa1303e5     	mov	x5, x19
    2e3c: 94002a69     	bl	0xd7e0 <.text+0xc7e0>
    2e40: aa1f03f3     	mov	x19, xzr
    2e44: aa1303e0     	mov	x0, x19
    2e48: f9400bfb     	ldr	x27, [sp, #0x10]
    2e4c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    2e50: a94457f6     	ldp	x22, x21, [sp, #0x40]
    2e54: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    2e58: a94267fa     	ldp	x26, x25, [sp, #0x20]
    2e5c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    2e60: d65f03c0     	ret
    2e64: f0000068     	adrp	x8, 0x11000
    2e68: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2e6c: 912e3063     	add	x3, x3, #0xb8c
    2e70: 52800061     	mov	w1, #0x3                // =3
    2e74: 528000e2     	mov	w2, #0x7                // =7
    2e78: aa1403e4     	mov	x4, x20
    2e7c: f9450d00     	ldr	x0, [x8, #0xa18]
    2e80: aa1703e5     	mov	x5, x23
    2e84: aa1803e6     	mov	x6, x24
    2e88: 94002a56     	bl	0xd7e0 <.text+0xc7e0>
    2e8c: 17ffffed     	b	0x2e40 <.text+0x1e40>
    2e90: f0000041     	adrp	x1, 0xd000 <.text+0xc000>
    2e94: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    2e98: 913db821     	add	x1, x1, #0xf6e
    2e9c: 2a1f03e2     	mov	w2, wzr
    2ea0: 2a1f03e3     	mov	w3, wzr
    2ea4: 2a1f03e4     	mov	w4, wzr
    2ea8: 97fffb14     	bl	0x1af8 <.text+0xaf8>
    2eac: 90000060     	adrp	x0, 0xe000 <.text+0xd000>
    2eb0: f0000042     	adrp	x2, 0xd000 <.text+0xc000>
    2eb4: 910aa800     	add	x0, x0, #0x2aa
    2eb8: 52801581     	mov	w1, #0xac               // =172
    2ebc: 913d8042     	add	x2, x2, #0xf60
    2ec0: 97fffb4e     	bl	0x1bf8 <.text+0xbf8>
    2ec4: 14000000     	b	0x2ec4 <.text+0x1ec4>
    2ec8: f9400928     	ldr	x8, [x9, #0x10]
    2ecc: b40000e8     	cbz	x8, 0x2ee8 <.text+0x1ee8>
    2ed0: f9401268     	ldr	x8, [x19, #0x20]
    2ed4: aa1303e0     	mov	x0, x19
    2ed8: f9400108     	ldr	x8, [x8]
    2edc: f9400d08     	ldr	x8, [x8, #0x18]
    2ee0: f9400908     	ldr	x8, [x8, #0x10]
    2ee4: d63f0100     	blr	x8
    2ee8: f9400f68     	ldr	x8, [x27, #0x18]
    2eec: f9000668     	str	x8, [x19, #0x8]
    2ef0: f9400f68     	ldr	x8, [x27, #0x18]
    2ef4: b4000048     	cbz	x8, 0x2efc <.text+0x1efc>
    2ef8: f9000113     	str	x19, [x8]
    2efc: b94a9b48     	ldr	w8, [x26, #0xa98]
    2f00: f9000f73     	str	x19, [x27, #0x18]
    2f04: 35fffa08     	cbnz	w8, 0x2e44 <.text+0x1e44>
    2f08: f9403f68     	ldr	x8, [x27, #0x78]
    2f0c: a9402500     	ldp	x0, x9, [x8]
    2f10: f9400528     	ldr	x8, [x9, #0x8]
    2f14: d63f0100     	blr	x8
    2f18: 17ffffcb     	b	0x2e44 <.text+0x1e44>
    2f1c: f0000068     	adrp	x8, 0x11000
    2f20: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2f24: 912f5463     	add	x3, x3, #0xbd5
    2f28: 52800061     	mov	w1, #0x3                // =3
    2f2c: 528000e2     	mov	w2, #0x7                // =7
    2f30: aa1403e4     	mov	x4, x20
    2f34: f9450d00     	ldr	x0, [x8, #0xa18]
    2f38: aa1703e5     	mov	x5, x23
    2f3c: aa1803e6     	mov	x6, x24
    2f40: 94002a28     	bl	0xd7e0 <.text+0xc7e0>
    2f44: b94a9b48     	ldr	w8, [x26, #0xa98]
    2f48: 350000a8     	cbnz	w8, 0x2f5c <.text+0x1f5c>
    2f4c: f9403f68     	ldr	x8, [x27, #0x78]
    2f50: a9402500     	ldp	x0, x9, [x8]
    2f54: f9400528     	ldr	x8, [x9, #0x8]
    2f58: d63f0100     	blr	x8
    2f5c: f9403a60     	ldr	x0, [x19, #0x70]
    2f60: 97fffe43     	bl	0x286c <.text+0x186c>
    2f64: f0000060     	adrp	x0, 0x11000
    2f68: aa1303e1     	mov	x1, x19
    2f6c: 91236000     	add	x0, x0, #0x8d8
    2f70: 9400271c     	bl	0xcbe0 <.text+0xbbe0>
    2f74: 17ffffb3     	b	0x2e40 <.text+0x1e40>
    2f78: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    2f7c: a9016ffc     	stp	x28, x27, [sp, #0x10]
    2f80: a90267fa     	stp	x26, x25, [sp, #0x20]
    2f84: a9035ff8     	stp	x24, x23, [sp, #0x30]
    2f88: a90457f6     	stp	x22, x21, [sp, #0x40]
    2f8c: a9054ff4     	stp	x20, x19, [sp, #0x50]
    2f90: 910003fd     	mov	x29, sp
    2f94: f0000068     	adrp	x8, 0x11000
    2f98: aa0003f8     	mov	x24, x0
    2f9c: 91286108     	add	x8, x8, #0xa18
    2fa0: 2a0203e0     	mov	w0, w2
    2fa4: aa0603f6     	mov	x22, x6
    2fa8: 2a0503f9     	mov	w25, w5
    2fac: aa0403f4     	mov	x20, x4
    2fb0: aa0303f5     	mov	x21, x3
    2fb4: a940711b     	ldp	x27, x28, [x8]
    2fb8: 2a0203fa     	mov	w26, w2
    2fbc: aa0103f7     	mov	x23, x1
    2fc0: 97fffe8a     	bl	0x29e8 <.text+0x19e8>
    2fc4: aa0003f3     	mov	x19, x0
    2fc8: b400053c     	cbz	x28, 0x306c <.text+0x206c>
    2fcc: 90000063     	adrp	x3, 0xe000 <.text+0xd000>
    2fd0: aa1b03e0     	mov	x0, x27
    2fd4: 91098063     	add	x3, x3, #0x260
    2fd8: 52800061     	mov	w1, #0x3                // =3
    2fdc: 528000e2     	mov	w2, #0x7                // =7
    2fe0: aa1803e4     	mov	x4, x24
    2fe4: aa1703e5     	mov	x5, x23
    2fe8: aa1303e6     	mov	x6, x19
    2fec: 940029fd     	bl	0xd7e0 <.text+0xc7e0>
    2ff0: 90000005     	adrp	x5, 0x2000 <.text+0x1000>
    2ff4: aa1803e0     	mov	x0, x24
    2ff8: 912610a5     	add	x5, x5, #0x984
    2ffc: aa1703e1     	mov	x1, x23
    3000: 2a1a03e2     	mov	w2, w26
    3004: 2a1903e3     	mov	w3, w25
    3008: aa1603e4     	mov	x4, x22
    300c: 97ffff0a     	bl	0x2c34 <.text+0x1c34>
    3010: aa0003f6     	mov	x22, x0
    3014: b4000420     	cbz	x0, 0x3098 <.text+0x2098>
    3018: f9403ad8     	ldr	x24, [x22, #0x70]
    301c: 52800200     	mov	w0, #0x10               // =16
    3020: aa1f03e2     	mov	x2, xzr
    3024: 91004317     	add	x23, x24, #0x10
    3028: aa1703e1     	mov	x1, x23
    302c: 94002a75     	bl	0xda00 <.text+0xca00>
    3030: 340004a0     	cbz	w0, 0x30c4 <.text+0x20c4>
    3034: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3038: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    303c: 913db821     	add	x1, x1, #0xf6e
    3040: 2a1f03e2     	mov	w2, wzr
    3044: 2a1f03e3     	mov	w3, wzr
    3048: 2a1f03e4     	mov	w4, wzr
    304c: 97fffaab     	bl	0x1af8 <.text+0xaf8>
    3050: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3054: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3058: 910aa800     	add	x0, x0, #0x2aa
    305c: 52803de1     	mov	w1, #0x1ef              // =495
    3060: 913d8042     	add	x2, x2, #0xf60
    3064: 97fffae5     	bl	0x1bf8 <.text+0xbf8>
    3068: 14000000     	b	0x3068 <.text+0x2068>
    306c: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3070: aa1b03e0     	mov	x0, x27
    3074: 91075c63     	add	x3, x3, #0x1d7
    3078: 52800061     	mov	w1, #0x3                // =3
    307c: 528000e2     	mov	w2, #0x7                // =7
    3080: aa1803e4     	mov	x4, x24
    3084: aa1703e5     	mov	x5, x23
    3088: aa1303e6     	mov	x6, x19
    308c: 940029d5     	bl	0xd7e0 <.text+0xc7e0>
    3090: aa1f03f6     	mov	x22, xzr
    3094: 1400002e     	b	0x314c <.text+0x214c>
    3098: d0000068     	adrp	x8, 0x11000
    309c: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    30a0: 910c5863     	add	x3, x3, #0x316
    30a4: 52800061     	mov	w1, #0x3                // =3
    30a8: 528000e2     	mov	w2, #0x7                // =7
    30ac: aa1803e4     	mov	x4, x24
    30b0: f9450d00     	ldr	x0, [x8, #0xa18]
    30b4: aa1703e5     	mov	x5, x23
    30b8: aa1303e6     	mov	x6, x19
    30bc: 940029c9     	bl	0xd7e0 <.text+0xc7e0>
    30c0: 14000023     	b	0x314c <.text+0x214c>
    30c4: d0000068     	adrp	x8, 0x11000
    30c8: f94002e3     	ldr	x3, [x23]
    30cc: f0000021     	adrp	x1, 0xa000 <.text+0x9000>
    30d0: aa1603e2     	mov	x2, x22
    30d4: 91042021     	add	x1, x1, #0x108
    30d8: aa1f03e4     	mov	x4, xzr
    30dc: f9451100     	ldr	x0, [x8, #0xa20]
    30e0: 940029e9     	bl	0xd884 <.text+0xc884>
    30e4: 340001e0     	cbz	w0, 0x3120 <.text+0x2120>
    30e8: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    30ec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    30f0: 913db821     	add	x1, x1, #0xf6e
    30f4: 2a1f03e2     	mov	w2, wzr
    30f8: 2a1f03e3     	mov	w3, wzr
    30fc: 2a1f03e4     	mov	w4, wzr
    3100: 97fffa7e     	bl	0x1af8 <.text+0xaf8>
    3104: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3108: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    310c: 910aa800     	add	x0, x0, #0x2aa
    3110: 52803ec1     	mov	w1, #0x1f6              // =502
    3114: 913d8042     	add	x2, x2, #0xf60
    3118: 97fffab8     	bl	0x1bf8 <.text+0xbf8>
    311c: 14000000     	b	0x311c <.text+0x211c>
    3120: d0000068     	adrp	x8, 0x11000
    3124: a9005315     	stp	x21, x20, [x24]
    3128: a94116c6     	ldp	x6, x5, [x22, #0x10]
    312c: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3130: 52800081     	mov	w1, #0x4                // =4
    3134: f9450d00     	ldr	x0, [x8, #0xa18]
    3138: 910adc63     	add	x3, x3, #0x2b7
    313c: 528001e2     	mov	w2, #0xf                // =15
    3140: aa1603e4     	mov	x4, x22
    3144: aa1303e7     	mov	x7, x19
    3148: 940029a6     	bl	0xd7e0 <.text+0xc7e0>
    314c: aa1603e0     	mov	x0, x22
    3150: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    3154: a94457f6     	ldp	x22, x21, [sp, #0x40]
    3158: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    315c: a94267fa     	ldp	x26, x25, [sp, #0x20]
    3160: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    3164: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    3168: d65f03c0     	ret
    316c: d10143ff     	sub	sp, sp, #0x50
    3170: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3174: f90013f7     	str	x23, [sp, #0x20]
    3178: a90357f6     	stp	x22, x21, [sp, #0x30]
    317c: a9044ff4     	stp	x20, x19, [sp, #0x40]
    3180: 910043fd     	add	x29, sp, #0x10
    3184: b4000380     	cbz	x0, 0x31f4 <.text+0x21f4>
    3188: b9403008     	ldr	w8, [x0, #0x30]
    318c: aa0003f3     	mov	x19, x0
    3190: 7108011f     	cmp	w8, #0x200
    3194: 540004c1     	b.ne	0x322c <.text+0x222c>
    3198: f9401276     	ldr	x22, [x19, #0x20]
    319c: b4000656     	cbz	x22, 0x3264 <.text+0x2264>
    31a0: b9406a68     	ldr	w8, [x19, #0x68]
    31a4: 52800309     	mov	w9, #0x18               // =24
    31a8: f94002ca     	ldr	x10, [x22]
    31ac: d0000077     	adrp	x23, 0x11000
    31b0: 2a0103f4     	mov	w20, w1
    31b4: d2400108     	eor	x8, x8, #0x1
    31b8: b9401155     	ldr	w21, [x10, #0x10]
    31bc: 9b094d08     	madd	x8, x8, x9, x19
    31c0: b9003901     	str	w1, [x8, #0x38]
    31c4: b94a9ae8     	ldr	w8, [x23, #0xa98]
    31c8: 350000a8     	cbnz	w8, 0x31dc <.text+0x21dc>
    31cc: f9403ec8     	ldr	x8, [x22, #0x78]
    31d0: a9402500     	ldp	x0, x9, [x8]
    31d4: f9400128     	ldr	x8, [x9]
    31d8: d63f0100     	blr	x8
    31dc: b9406ac8     	ldr	w8, [x22, #0x68]
    31e0: 340005f4     	cbz	w20, 0x329c <.text+0x229c>
    31e4: 6b14011f     	cmp	w8, w20
    31e8: 540005a9     	b.ls	0x329c <.text+0x229c>
    31ec: b9006ad4     	str	w20, [x22, #0x68]
    31f0: 14000043     	b	0x32fc <.text+0x22fc>
    31f4: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    31f8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    31fc: 913db821     	add	x1, x1, #0xf6e
    3200: 2a1f03e2     	mov	w2, wzr
    3204: 2a1f03e3     	mov	w3, wzr
    3208: 2a1f03e4     	mov	w4, wzr
    320c: 97fffa3b     	bl	0x1af8 <.text+0xaf8>
    3210: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3214: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3218: 910aa800     	add	x0, x0, #0x2aa
    321c: 52804541     	mov	w1, #0x22a              // =554
    3220: 913d8042     	add	x2, x2, #0xf60
    3224: 97fffa75     	bl	0x1bf8 <.text+0xbf8>
    3228: 14000000     	b	0x3228 <.text+0x2228>
    322c: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3230: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3234: 913db821     	add	x1, x1, #0xf6e
    3238: 2a1f03e2     	mov	w2, wzr
    323c: 2a1f03e3     	mov	w3, wzr
    3240: 2a1f03e4     	mov	w4, wzr
    3244: 97fffa2d     	bl	0x1af8 <.text+0xaf8>
    3248: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    324c: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3250: 910aa800     	add	x0, x0, #0x2aa
    3254: 528045a1     	mov	w1, #0x22d              // =557
    3258: 913d8042     	add	x2, x2, #0xf60
    325c: 97fffa67     	bl	0x1bf8 <.text+0xbf8>
    3260: 14000000     	b	0x3260 <.text+0x2260>
    3264: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3268: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    326c: 913db821     	add	x1, x1, #0xf6e
    3270: 2a1f03e2     	mov	w2, wzr
    3274: 2a1f03e3     	mov	w3, wzr
    3278: 2a1f03e4     	mov	w4, wzr
    327c: 97fffa1f     	bl	0x1af8 <.text+0xaf8>
    3280: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3284: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3288: 910aa800     	add	x0, x0, #0x2aa
    328c: 52804601     	mov	w1, #0x230              // =560
    3290: 913d8042     	add	x2, x2, #0xf60
    3294: 97fffa59     	bl	0x1bf8 <.text+0xbf8>
    3298: 14000000     	b	0x3298 <.text+0x2298>
    329c: b9406a69     	ldr	w9, [x19, #0x68]
    32a0: 5280030a     	mov	w10, #0x18              // =24
    32a4: 9b0a4d29     	madd	x9, x9, x10, x19
    32a8: b9403929     	ldr	w9, [x9, #0x38]
    32ac: 6b08013f     	cmp	w9, w8
    32b0: 54000261     	b.ne	0x32fc <.text+0x22fc>
    32b4: f9400ec8     	ldr	x8, [x22, #0x18]
    32b8: b4000208     	cbz	x8, 0x32f8 <.text+0x22f8>
    32bc: 52800309     	mov	w9, #0x18               // =24
    32c0: b940310a     	ldr	w10, [x8, #0x30]
    32c4: 7108015f     	cmp	w10, #0x200
    32c8: 54000141     	b.ne	0x32f0 <.text+0x22f0>
    32cc: 2a1403ea     	mov	w10, w20
    32d0: eb13011f     	cmp	x8, x19
    32d4: 54000080     	b.eq	0x32e4 <.text+0x22e4>
    32d8: b940690a     	ldr	w10, [x8, #0x68]
    32dc: 9b09214a     	madd	x10, x10, x9, x8
    32e0: b940394a     	ldr	w10, [x10, #0x38]
    32e4: 6b15015f     	cmp	w10, w21
    32e8: 7a403944     	ccmp	w10, #0x0, #0x4, lo
    32ec: 1a951155     	csel	w21, w10, w21, ne
    32f0: f9400508     	ldr	x8, [x8, #0x8]
    32f4: b5fffe68     	cbnz	x8, 0x32c0 <.text+0x22c0>
    32f8: b9006ad5     	str	w21, [x22, #0x68]
    32fc: b94a9ae8     	ldr	w8, [x23, #0xa98]
    3300: 350000a8     	cbnz	w8, 0x3314 <.text+0x2314>
    3304: f9403ec8     	ldr	x8, [x22, #0x78]
    3308: a9402500     	ldp	x0, x9, [x8]
    330c: f9400528     	ldr	x8, [x9, #0x8]
    3310: d63f0100     	blr	x8
    3314: f94002c8     	ldr	x8, [x22]
    3318: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    331c: f9403e60     	ldr	x0, [x19, #0x78]
    3320: 528000a1     	mov	w1, #0x5                // =5
    3324: f9400a65     	ldr	x5, [x19, #0x10]
    3328: 52800162     	mov	w2, #0xb                // =11
    332c: 910da063     	add	x3, x3, #0x368
    3330: aa1303e4     	mov	x4, x19
    3334: f9400107     	ldr	x7, [x8]
    3338: 2a1403e6     	mov	w6, w20
    333c: b90003f5     	str	w21, [sp]
    3340: 94002928     	bl	0xd7e0 <.text+0xc7e0>
    3344: b9406a68     	ldr	w8, [x19, #0x68]
    3348: 52800309     	mov	w9, #0x18               // =24
    334c: 9100e26b     	add	x11, x19, #0x38
    3350: f9404662     	ldr	x2, [x19, #0x88]
    3354: aa1303e0     	mov	x0, x19
    3358: f94013f7     	ldr	x23, [sp, #0x20]
    335c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    3360: d240010a     	eor	x10, x8, #0x1
    3364: 9b097d08     	mul	x8, x8, x9
    3368: a94357f6     	ldp	x22, x21, [sp, #0x30]
    336c: 9b097d4a     	mul	x10, x10, x9
    3370: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    3374: b8686968     	ldr	w8, [x11, x8]
    3378: b86a6969     	ldr	w9, [x11, x10]
    337c: 6b08013f     	cmp	w9, w8
    3380: 1a9f07e1     	cset	w1, ne
    3384: 910143ff     	add	sp, sp, #0x50
    3388: d61f0040     	br	x2
    338c: d100c3ff     	sub	sp, sp, #0x30
    3390: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3394: a9024ff4     	stp	x20, x19, [sp, #0x20]
    3398: 910043fd     	add	x29, sp, #0x10
    339c: b4000560     	cbz	x0, 0x3448 <.text+0x2448>
    33a0: b9403008     	ldr	w8, [x0, #0x30]
    33a4: aa0003f3     	mov	x19, x0
    33a8: f0000049     	adrp	x9, 0xe000 <.text+0xd000>
    33ac: f000004a     	adrp	x10, 0xe000 <.text+0xd000>
    33b0: 910f3929     	add	x9, x9, #0x3ce
    33b4: 910f794a     	add	x10, x10, #0x3de
    33b8: f000004b     	adrp	x11, 0xe000 <.text+0xd000>
    33bc: 2a0103f4     	mov	w20, w1
    33c0: 7120011f     	cmp	w8, #0x800
    33c4: 910f556b     	add	x11, x11, #0x3d5
    33c8: f9403c00     	ldr	x0, [x0, #0x78]
    33cc: 9a890149     	csel	x9, x10, x9, eq
    33d0: a9413266     	ldp	x6, x12, [x19, #0x10]
    33d4: 7101011f     	cmp	w8, #0x40
    33d8: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    33dc: b9408268     	ldr	w8, [x19, #0x80]
    33e0: 9a890164     	csel	x4, x11, x9, eq
    33e4: 910fac63     	add	x3, x3, #0x3eb
    33e8: 528002e2     	mov	w2, #0x17               // =23
    33ec: 528000c1     	mov	w1, #0x6                // =6
    33f0: aa1303e5     	mov	x5, x19
    33f4: 2a1403e7     	mov	w7, w20
    33f8: f90003ec     	str	x12, [sp]
    33fc: b9000be8     	str	w8, [sp, #0x8]
    3400: 940028f8     	bl	0xd7e0 <.text+0xc7e0>
    3404: b9406a68     	ldr	w8, [x19, #0x68]
    3408: 52800309     	mov	w9, #0x18               // =24
    340c: 9100e26a     	add	x10, x19, #0x38
    3410: f9404662     	ldr	x2, [x19, #0x88]
    3414: aa1303e0     	mov	x0, x19
    3418: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    341c: d2400108     	eor	x8, x8, #0x1
    3420: 9b097d08     	mul	x8, x8, x9
    3424: b8286954     	str	w20, [x10, x8]
    3428: b9406a68     	ldr	w8, [x19, #0x68]
    342c: 9b097d08     	mul	x8, x8, x9
    3430: b8686948     	ldr	w8, [x10, x8]
    3434: 6b14011f     	cmp	w8, w20
    3438: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    343c: 1a9f07e1     	cset	w1, ne
    3440: 9100c3ff     	add	sp, sp, #0x30
    3444: d61f0040     	br	x2
    3448: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    344c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3450: 913db821     	add	x1, x1, #0xf6e
    3454: 2a1f03e2     	mov	w2, wzr
    3458: 2a1f03e3     	mov	w3, wzr
    345c: 2a1f03e4     	mov	w4, wzr
    3460: 97fff9a6     	bl	0x1af8 <.text+0xaf8>
    3464: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3468: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    346c: 910aa800     	add	x0, x0, #0x2aa
    3470: 52804f81     	mov	w1, #0x27c              // =636
    3474: 913d8042     	add	x2, x2, #0xf60
    3478: 97fff9e0     	bl	0x1bf8 <.text+0xbf8>
    347c: 14000000     	b	0x347c <.text+0x247c>
    3480: d100c3ff     	sub	sp, sp, #0x30
    3484: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3488: a9024ff4     	stp	x20, x19, [sp, #0x20]
    348c: 910043fd     	add	x29, sp, #0x10
    3490: b4000480     	cbz	x0, 0x3520 <.text+0x2520>
    3494: aa0003f3     	mov	x19, x0
    3498: 2a0103f4     	mov	w20, w1
    349c: f9403c00     	ldr	x0, [x0, #0x78]
    34a0: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    34a4: 528000a1     	mov	w1, #0x5                // =5
    34a8: 52800162     	mov	w2, #0xb                // =11
    34ac: a9411e65     	ldp	x5, x7, [x19, #0x10]
    34b0: 9112ec63     	add	x3, x3, #0x4bb
    34b4: aa1303e4     	mov	x4, x19
    34b8: b9408268     	ldr	w8, [x19, #0x80]
    34bc: 2a1403e6     	mov	w6, w20
    34c0: b90003e8     	str	w8, [sp]
    34c4: 940028c7     	bl	0xd7e0 <.text+0xc7e0>
    34c8: b9406a68     	ldr	w8, [x19, #0x68]
    34cc: 52800309     	mov	w9, #0x18               // =24
    34d0: 9100e26b     	add	x11, x19, #0x38
    34d4: 1280000c     	mov	w12, #-0x1              // =-1
    34d8: f9404662     	ldr	x2, [x19, #0x88]
    34dc: aa1303e0     	mov	x0, x19
    34e0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    34e4: 9b097d0a     	mul	x10, x8, x9
    34e8: d2400108     	eor	x8, x8, #0x1
    34ec: 9b097d08     	mul	x8, x8, x9
    34f0: b86a696a     	ldr	w10, [x11, x10]
    34f4: 8b34c14a     	add	x10, x10, w20, sxtw
    34f8: eb0c015f     	cmp	x10, x12
    34fc: 9a8cb14a     	csel	x10, x10, x12, lt
    3500: f100015f     	cmp	x10, #0x0
    3504: 9a9fc14a     	csel	x10, x10, xzr, gt
    3508: 7100029f     	cmp	w20, #0x0
    350c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    3510: 1a9f07e1     	cset	w1, ne
    3514: b828696a     	str	w10, [x11, x8]
    3518: 9100c3ff     	add	sp, sp, #0x30
    351c: d61f0040     	br	x2
    3520: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3524: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3528: 913db821     	add	x1, x1, #0xf6e
    352c: 2a1f03e2     	mov	w2, wzr
    3530: 2a1f03e3     	mov	w3, wzr
    3534: 2a1f03e4     	mov	w4, wzr
    3538: 97fff970     	bl	0x1af8 <.text+0xaf8>
    353c: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3540: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3544: 910aa800     	add	x0, x0, #0x2aa
    3548: 52805b21     	mov	w1, #0x2d9              // =729
    354c: 913d8042     	add	x2, x2, #0xf60
    3550: 97fff9aa     	bl	0x1bf8 <.text+0xbf8>
    3554: 14000000     	b	0x3554 <.text+0x2554>
    3558: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    355c: f9000bf3     	str	x19, [sp, #0x10]
    3560: 910003fd     	mov	x29, sp
    3564: b4000220     	cbz	x0, 0x35a8 <.text+0x25a8>
    3568: aa0003f3     	mov	x19, x0
    356c: f9403c00     	ldr	x0, [x0, #0x78]
    3570: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3574: 52800081     	mov	w1, #0x4                // =4
    3578: 91146063     	add	x3, x3, #0x518
    357c: 528000e2     	mov	w2, #0x7                // =7
    3580: a9411a65     	ldp	x5, x6, [x19, #0x10]
    3584: aa1303e4     	mov	x4, x19
    3588: b9408267     	ldr	w7, [x19, #0x80]
    358c: 94002895     	bl	0xd7e0 <.text+0xc7e0>
    3590: f9404662     	ldr	x2, [x19, #0x88]
    3594: aa1303e0     	mov	x0, x19
    3598: f9400bf3     	ldr	x19, [sp, #0x10]
    359c: 52800021     	mov	w1, #0x1                // =1
    35a0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    35a4: d61f0040     	br	x2
    35a8: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    35ac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    35b0: 913db821     	add	x1, x1, #0xf6e
    35b4: 2a1f03e2     	mov	w2, wzr
    35b8: 2a1f03e3     	mov	w3, wzr
    35bc: 2a1f03e4     	mov	w4, wzr
    35c0: 97fff94e     	bl	0x1af8 <.text+0xaf8>
    35c4: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    35c8: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    35cc: 910aa800     	add	x0, x0, #0x2aa
    35d0: 52806061     	mov	w1, #0x303              // =771
    35d4: 913d8042     	add	x2, x2, #0xf60
    35d8: 97fff988     	bl	0x1bf8 <.text+0xbf8>
    35dc: 14000000     	b	0x35dc <.text+0x25dc>
    35e0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    35e4: 910003fd     	mov	x29, sp
    35e8: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    35ec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    35f0: 913db821     	add	x1, x1, #0xf6e
    35f4: 2a1f03e2     	mov	w2, wzr
    35f8: 2a1f03e3     	mov	w3, wzr
    35fc: 2a1f03e4     	mov	w4, wzr
    3600: 97fff93e     	bl	0x1af8 <.text+0xaf8>
    3604: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3608: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    360c: 910aa800     	add	x0, x0, #0x2aa
    3610: 528064a1     	mov	w1, #0x325              // =805
    3614: 913d8042     	add	x2, x2, #0xf60
    3618: 97fff978     	bl	0x1bf8 <.text+0xbf8>
    361c: 14000000     	b	0x361c <.text+0x261c>
    3620: d10183ff     	sub	sp, sp, #0x60
    3624: a9027bfd     	stp	x29, x30, [sp, #0x20]
    3628: f9001bf7     	str	x23, [sp, #0x30]
    362c: a90457f6     	stp	x22, x21, [sp, #0x40]
    3630: a9054ff4     	stp	x20, x19, [sp, #0x50]
    3634: 910083fd     	add	x29, sp, #0x20
    3638: b4000600     	cbz	x0, 0x36f8 <.text+0x26f8>
    363c: aa0203f4     	mov	x20, x2
    3640: b4000782     	cbz	x2, 0x3730 <.text+0x2730>
    3644: f9403808     	ldr	x8, [x0, #0x70]
    3648: aa0003f3     	mov	x19, x0
    364c: b40008e8     	cbz	x8, 0x3768 <.text+0x2768>
    3650: b9403269     	ldr	w9, [x19, #0x30]
    3654: d0000068     	adrp	x8, 0x11000
    3658: f000004a     	adrp	x10, 0xe000 <.text+0xd000>
    365c: f000004b     	adrp	x11, 0xe000 <.text+0xd000>
    3660: 5282800c     	mov	w12, #0x1400            // =5120
    3664: 9115c14a     	add	x10, x10, #0x570
    3668: 9117696b     	add	x11, x11, #0x5da
    366c: f000004d     	adrp	x13, 0xe000 <.text+0xd000>
    3670: 6b0c013f     	cmp	w9, w12
    3674: 911761ad     	add	x13, x13, #0x5d8
    3678: b94a4908     	ldr	w8, [x8, #0xa48]
    367c: 9a8a016a     	csel	x10, x11, x10, eq
    3680: 7110013f     	cmp	w9, #0x400
    3684: 2a0103f5     	mov	w21, w1
    3688: 9a8a01b6     	csel	x22, x13, x10, eq
    368c: 34000a48     	cbz	w8, 0x37d4 <.text+0x27d4>
    3690: f9403e60     	ldr	x0, [x19, #0x78]
    3694: 6b15011f     	cmp	w8, w21
    3698: 1a953117     	csel	w23, w8, w21, lo
    369c: 9400283a     	bl	0xd784 <.text+0xc784>
    36a0: f9403e60     	ldr	x0, [x19, #0x78]
    36a4: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    36a8: a9411e66     	ldp	x6, x7, [x19, #0x10]
    36ac: 9117a463     	add	x3, x3, #0x5e9
    36b0: 528000c1     	mov	w1, #0x6                // =6
    36b4: b9408268     	ldr	w8, [x19, #0x80]
    36b8: 528001e2     	mov	w2, #0xf                // =15
    36bc: aa1603e4     	mov	x4, x22
    36c0: aa1303e5     	mov	x5, x19
    36c4: b9000bf5     	str	w21, [sp, #0x8]
    36c8: b90003e8     	str	w8, [sp]
    36cc: 94002845     	bl	0xd7e0 <.text+0xc7e0>
    36d0: f9403e60     	ldr	x0, [x19, #0x78]
    36d4: f0000041     	adrp	x1, 0xe000 <.text+0xd000>
    36d8: 91194421     	add	x1, x1, #0x651
    36dc: 52800082     	mov	w2, #0x4                // =4
    36e0: 2a1703e3     	mov	w3, w23
    36e4: aa1403e4     	mov	x4, x20
    36e8: 94002812     	bl	0xd730 <.text+0xc730>
    36ec: f9403e60     	ldr	x0, [x19, #0x78]
    36f0: 94002836     	bl	0xd7c8 <.text+0xc7c8>
    36f4: 14000045     	b	0x3808 <.text+0x2808>
    36f8: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    36fc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3700: 913db821     	add	x1, x1, #0xf6e
    3704: 2a1f03e2     	mov	w2, wzr
    3708: 2a1f03e3     	mov	w3, wzr
    370c: 2a1f03e4     	mov	w4, wzr
    3710: 97fff8fa     	bl	0x1af8 <.text+0xaf8>
    3714: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3718: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    371c: 910aa800     	add	x0, x0, #0x2aa
    3720: 52806941     	mov	w1, #0x34a              // =842
    3724: 913d8042     	add	x2, x2, #0xf60
    3728: 97fff934     	bl	0x1bf8 <.text+0xbf8>
    372c: 14000000     	b	0x372c <.text+0x272c>
    3730: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3734: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3738: 913db821     	add	x1, x1, #0xf6e
    373c: 2a1f03e2     	mov	w2, wzr
    3740: 2a1f03e3     	mov	w3, wzr
    3744: 2a1f03e4     	mov	w4, wzr
    3748: 97fff8ec     	bl	0x1af8 <.text+0xaf8>
    374c: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3750: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3754: 910aa800     	add	x0, x0, #0x2aa
    3758: 52806961     	mov	w1, #0x34b              // =843
    375c: 913d8042     	add	x2, x2, #0xf60
    3760: 97fff926     	bl	0x1bf8 <.text+0xbf8>
    3764: 14000000     	b	0x3764 <.text+0x2764>
    3768: d0000068     	adrp	x8, 0x11000
    376c: b9403260     	ldr	w0, [x19, #0x30]
    3770: f9450d14     	ldr	x20, [x8, #0xa18]
    3774: 97fffc9d     	bl	0x29e8 <.text+0x19e8>
    3778: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    377c: aa0003e5     	mov	x5, x0
    3780: 9115e463     	add	x3, x3, #0x579
    3784: aa1403e0     	mov	x0, x20
    3788: 52800061     	mov	w1, #0x3                // =3
    378c: 528000e2     	mov	w2, #0x7                // =7
    3790: aa1303e4     	mov	x4, x19
    3794: aa1f03e6     	mov	x6, xzr
    3798: 94002812     	bl	0xd7e0 <.text+0xc7e0>
    379c: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    37a0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    37a4: 913db821     	add	x1, x1, #0xf6e
    37a8: 2a1f03e2     	mov	w2, wzr
    37ac: 2a1f03e3     	mov	w3, wzr
    37b0: 2a1f03e4     	mov	w4, wzr
    37b4: 97fff8d1     	bl	0x1af8 <.text+0xaf8>
    37b8: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    37bc: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    37c0: 910aa800     	add	x0, x0, #0x2aa
    37c4: 52806a41     	mov	w1, #0x352              // =850
    37c8: 913d8042     	add	x2, x2, #0xf60
    37cc: 97fff90b     	bl	0x1bf8 <.text+0xbf8>
    37d0: 14000000     	b	0x37d0 <.text+0x27d0>
    37d4: f9403e60     	ldr	x0, [x19, #0x78]
    37d8: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    37dc: a9411e66     	ldp	x6, x7, [x19, #0x10]
    37e0: 91196463     	add	x3, x3, #0x659
    37e4: 528009e2     	mov	w2, #0x4f               // =79
    37e8: b9408268     	ldr	w8, [x19, #0x80]
    37ec: 528000e1     	mov	w1, #0x7                // =7
    37f0: aa1603e4     	mov	x4, x22
    37f4: aa1303e5     	mov	x5, x19
    37f8: f9000bf4     	str	x20, [sp, #0x10]
    37fc: b9000bf5     	str	w21, [sp, #0x8]
    3800: b90003e8     	str	w8, [sp]
    3804: 940027f7     	bl	0xd7e0 <.text+0xc7e0>
    3808: b9406a68     	ldr	w8, [x19, #0x68]
    380c: 52800309     	mov	w9, #0x18               // =24
    3810: 9100e26a     	add	x10, x19, #0x38
    3814: aa1303e0     	mov	x0, x19
    3818: f9401bf7     	ldr	x23, [sp, #0x30]
    381c: 52800021     	mov	w1, #0x1                // =1
    3820: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    3824: d2400108     	eor	x8, x8, #0x1
    3828: 9b097d08     	mul	x8, x8, x9
    382c: b8286955     	str	w21, [x10, x8]
    3830: b9406a68     	ldr	w8, [x19, #0x68]
    3834: a94457f6     	ldp	x22, x21, [sp, #0x40]
    3838: d2400108     	eor	x8, x8, #0x1
    383c: 9b092908     	madd	x8, x8, x9, x10
    3840: f9000514     	str	x20, [x8, #0x8]
    3844: f9404662     	ldr	x2, [x19, #0x88]
    3848: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    384c: 910183ff     	add	sp, sp, #0x60
    3850: d61f0040     	br	x2
    3854: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    3858: f9000bf3     	str	x19, [sp, #0x10]
    385c: 910003fd     	mov	x29, sp
    3860: b4000220     	cbz	x0, 0x38a4 <.text+0x28a4>
    3864: aa0003f3     	mov	x19, x0
    3868: f9403c00     	ldr	x0, [x0, #0x78]
    386c: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3870: 52800081     	mov	w1, #0x4                // =4
    3874: 911b3063     	add	x3, x3, #0x6cc
    3878: 528000e2     	mov	w2, #0x7                // =7
    387c: a9411a65     	ldp	x5, x6, [x19, #0x10]
    3880: aa1303e4     	mov	x4, x19
    3884: b9408267     	ldr	w7, [x19, #0x80]
    3888: 940027d6     	bl	0xd7e0 <.text+0xc7e0>
    388c: f9404662     	ldr	x2, [x19, #0x88]
    3890: aa1303e0     	mov	x0, x19
    3894: f9400bf3     	ldr	x19, [sp, #0x10]
    3898: 52800021     	mov	w1, #0x1                // =1
    389c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    38a0: d61f0040     	br	x2
    38a4: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    38a8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    38ac: 913db821     	add	x1, x1, #0xf6e
    38b0: 2a1f03e2     	mov	w2, wzr
    38b4: 2a1f03e3     	mov	w3, wzr
    38b8: 2a1f03e4     	mov	w4, wzr
    38bc: 97fff88f     	bl	0x1af8 <.text+0xaf8>
    38c0: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    38c4: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    38c8: 910aa800     	add	x0, x0, #0x2aa
    38cc: 52807341     	mov	w1, #0x39a              // =922
    38d0: 913d8042     	add	x2, x2, #0xf60
    38d4: 97fff8c9     	bl	0x1bf8 <.text+0xbf8>
    38d8: 14000000     	b	0x38d8 <.text+0x28d8>
    38dc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    38e0: f9000bf3     	str	x19, [sp, #0x10]
    38e4: 910003fd     	mov	x29, sp
    38e8: b4000200     	cbz	x0, 0x3928 <.text+0x2928>
    38ec: aa0003f3     	mov	x19, x0
    38f0: b9408008     	ldr	w8, [x0, #0x80]
    38f4: f9403c00     	ldr	x0, [x0, #0x78]
    38f8: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    38fc: 911c9463     	add	x3, x3, #0x725
    3900: 52800081     	mov	w1, #0x4                // =4
    3904: a9411a65     	ldp	x5, x6, [x19, #0x10]
    3908: 32000107     	orr	w7, w8, #0x1
    390c: 528000e2     	mov	w2, #0x7                // =7
    3910: aa1303e4     	mov	x4, x19
    3914: 940027b3     	bl	0xd7e0 <.text+0xc7e0>
    3918: aa1303e0     	mov	x0, x19
    391c: f9400bf3     	ldr	x19, [sp, #0x10]
    3920: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    3924: 14001a20     	b	0xa1a4 <.text+0x91a4>
    3928: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    392c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3930: 913db821     	add	x1, x1, #0xf6e
    3934: 2a1f03e2     	mov	w2, wzr
    3938: 2a1f03e3     	mov	w3, wzr
    393c: 2a1f03e4     	mov	w4, wzr
    3940: 97fff86e     	bl	0x1af8 <.text+0xaf8>
    3944: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3948: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    394c: 910aa800     	add	x0, x0, #0x2aa
    3950: 528076e1     	mov	w1, #0x3b7              // =951
    3954: 913d8042     	add	x2, x2, #0xf60
    3958: 97fff8a8     	bl	0x1bf8 <.text+0xbf8>
    395c: 14000000     	b	0x395c <.text+0x295c>
    3960: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    3964: a9014ff4     	stp	x20, x19, [sp, #0x10]
    3968: 910003fd     	mov	x29, sp
    396c: b4000420     	cbz	x0, 0x39f0 <.text+0x29f0>
    3970: aa0003f3     	mov	x19, x0
    3974: b9408008     	ldr	w8, [x0, #0x80]
    3978: f9403c00     	ldr	x0, [x0, #0x78]
    397c: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3980: 911de063     	add	x3, x3, #0x778
    3984: 52800081     	mov	w1, #0x4                // =4
    3988: a9411a65     	ldp	x5, x6, [x19, #0x10]
    398c: 32000107     	orr	w7, w8, #0x1
    3990: 528000e2     	mov	w2, #0x7                // =7
    3994: aa1303e4     	mov	x4, x19
    3998: 94002792     	bl	0xd7e0 <.text+0xc7e0>
    399c: aa1303e0     	mov	x0, x19
    39a0: 94001a01     	bl	0xa1a4 <.text+0x91a4>
    39a4: d0000074     	adrp	x20, 0x11000
    39a8: b94a9a88     	ldr	w8, [x20, #0xa98]
    39ac: 350000c8     	cbnz	w8, 0x39c4 <.text+0x29c4>
    39b0: f9401268     	ldr	x8, [x19, #0x20]
    39b4: f9403d08     	ldr	x8, [x8, #0x78]
    39b8: a9402500     	ldp	x0, x9, [x8]
    39bc: f9400128     	ldr	x8, [x9]
    39c0: d63f0100     	blr	x8
    39c4: f9401268     	ldr	x8, [x19, #0x20]
    39c8: f9401508     	ldr	x8, [x8, #0x28]
    39cc: f9401508     	ldr	x8, [x8, #0x28]
    39d0: b4000068     	cbz	x8, 0x39dc <.text+0x29dc>
    39d4: aa1303e0     	mov	x0, x19
    39d8: d63f0100     	blr	x8
    39dc: b94a9a88     	ldr	w8, [x20, #0xa98]
    39e0: 34000248     	cbz	w8, 0x3a28 <.text+0x2a28>
    39e4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    39e8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    39ec: d65f03c0     	ret
    39f0: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    39f4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    39f8: 913db821     	add	x1, x1, #0xf6e
    39fc: 2a1f03e2     	mov	w2, wzr
    3a00: 2a1f03e3     	mov	w3, wzr
    3a04: 2a1f03e4     	mov	w4, wzr
    3a08: 97fff83c     	bl	0x1af8 <.text+0xaf8>
    3a0c: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3a10: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3a14: 910aa800     	add	x0, x0, #0x2aa
    3a18: 52807ae1     	mov	w1, #0x3d7              // =983
    3a1c: 913d8042     	add	x2, x2, #0xf60
    3a20: 97fff876     	bl	0x1bf8 <.text+0xbf8>
    3a24: 14000000     	b	0x3a24 <.text+0x2a24>
    3a28: f9401268     	ldr	x8, [x19, #0x20]
    3a2c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    3a30: f9403d08     	ldr	x8, [x8, #0x78]
    3a34: a9402500     	ldp	x0, x9, [x8]
    3a38: f9400521     	ldr	x1, [x9, #0x8]
    3a3c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    3a40: d61f0020     	br	x1
    3a44: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    3a48: f9000bf9     	str	x25, [sp, #0x10]
    3a4c: a9025ff8     	stp	x24, x23, [sp, #0x20]
    3a50: a90357f6     	stp	x22, x21, [sp, #0x30]
    3a54: a9044ff4     	stp	x20, x19, [sp, #0x40]
    3a58: 910003fd     	mov	x29, sp
    3a5c: b4000740     	cbz	x0, 0x3b44 <.text+0x2b44>
    3a60: f9401018     	ldr	x24, [x0, #0x20]
    3a64: aa0003f3     	mov	x19, x0
    3a68: b40007b8     	cbz	x24, 0x3b5c <.text+0x2b5c>
    3a6c: d0000068     	adrp	x8, 0x11000
    3a70: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3a74: a9415275     	ldp	x21, x20, [x19, #0x10]
    3a78: 911f2463     	add	x3, x3, #0x7c9
    3a7c: 52800061     	mov	w1, #0x3                // =3
    3a80: f9450d00     	ldr	x0, [x8, #0xa18]
    3a84: 528000e2     	mov	w2, #0x7                // =7
    3a88: aa1303e4     	mov	x4, x19
    3a8c: aa1503e5     	mov	x5, x21
    3a90: aa1403e6     	mov	x6, x20
    3a94: 94002753     	bl	0xd7e0 <.text+0xc7e0>
    3a98: d0000028     	adrp	x8, 0x9000 <.text+0x8000>
    3a9c: aa1303e0     	mov	x0, x19
    3aa0: 913ca108     	add	x8, x8, #0xf28
    3aa4: f9004668     	str	x8, [x19, #0x88]
    3aa8: 97ffff8d     	bl	0x38dc <.text+0x28dc>
    3aac: d0000079     	adrp	x25, 0x11000
    3ab0: b94a9b28     	ldr	w8, [x25, #0xa98]
    3ab4: 350000a8     	cbnz	w8, 0x3ac8 <.text+0x2ac8>
    3ab8: f9403f08     	ldr	x8, [x24, #0x78]
    3abc: a9402500     	ldp	x0, x9, [x8]
    3ac0: f9400128     	ldr	x8, [x9]
    3ac4: d63f0100     	blr	x8
    3ac8: f9400668     	ldr	x8, [x19, #0x8]
    3acc: b4000068     	cbz	x8, 0x3ad8 <.text+0x2ad8>
    3ad0: f9400269     	ldr	x9, [x19]
    3ad4: f9000109     	str	x9, [x8]
    3ad8: f9400268     	ldr	x8, [x19]
    3adc: b40005c8     	cbz	x8, 0x3b94 <.text+0x2b94>
    3ae0: f9400669     	ldr	x9, [x19, #0x8]
    3ae4: f9000509     	str	x9, [x8, #0x8]
    3ae8: f9403a76     	ldr	x22, [x19, #0x70]
    3aec: b4000a36     	cbz	x22, 0x3c30 <.text+0x2c30>
    3af0: f9400ad7     	ldr	x23, [x22, #0x10]
    3af4: b40009b7     	cbz	x23, 0x3c28 <.text+0x2c28>
    3af8: d0000068     	adrp	x8, 0x11000
    3afc: aa1703e1     	mov	x1, x23
    3b00: f9451100     	ldr	x0, [x8, #0xa20]
    3b04: 94002762     	bl	0xd88c <.text+0xc88c>
    3b08: 340006e0     	cbz	w0, 0x3be4 <.text+0x2be4>
    3b0c: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3b10: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3b14: 913db821     	add	x1, x1, #0xf6e
    3b18: 2a1f03e2     	mov	w2, wzr
    3b1c: 2a1f03e3     	mov	w3, wzr
    3b20: 2a1f03e4     	mov	w4, wzr
    3b24: 97fff7f5     	bl	0x1af8 <.text+0xaf8>
    3b28: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3b2c: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3b30: 910aa800     	add	x0, x0, #0x2aa
    3b34: 52808641     	mov	w1, #0x432              // =1074
    3b38: 913d8042     	add	x2, x2, #0xf60
    3b3c: 97fff82f     	bl	0x1bf8 <.text+0xbf8>
    3b40: 14000000     	b	0x3b40 <.text+0x2b40>
    3b44: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    3b48: a94357f6     	ldp	x22, x21, [sp, #0x30]
    3b4c: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    3b50: f9400bf9     	ldr	x25, [sp, #0x10]
    3b54: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    3b58: d65f03c0     	ret
    3b5c: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3b60: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3b64: 913db821     	add	x1, x1, #0xf6e
    3b68: 2a1f03e2     	mov	w2, wzr
    3b6c: 2a1f03e3     	mov	w3, wzr
    3b70: 2a1f03e4     	mov	w4, wzr
    3b74: 97fff7e1     	bl	0x1af8 <.text+0xaf8>
    3b78: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3b7c: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3b80: 910aa800     	add	x0, x0, #0x2aa
    3b84: 52808061     	mov	w1, #0x403              // =1027
    3b88: 913d8042     	add	x2, x2, #0xf60
    3b8c: 97fff81b     	bl	0x1bf8 <.text+0xbf8>
    3b90: 14000000     	b	0x3b90 <.text+0x2b90>
    3b94: f9400f08     	ldr	x8, [x24, #0x18]
    3b98: eb13011f     	cmp	x8, x19
    3b9c: 540001e0     	b.eq	0x3bd8 <.text+0x2bd8>
    3ba0: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3ba4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3ba8: 913db821     	add	x1, x1, #0xf6e
    3bac: 2a1f03e2     	mov	w2, wzr
    3bb0: 2a1f03e3     	mov	w3, wzr
    3bb4: 2a1f03e4     	mov	w4, wzr
    3bb8: 97fff7d0     	bl	0x1af8 <.text+0xaf8>
    3bbc: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3bc0: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3bc4: 910aa800     	add	x0, x0, #0x2aa
    3bc8: 52808421     	mov	w1, #0x421              // =1057
    3bcc: 913d8042     	add	x2, x2, #0xf60
    3bd0: 97fff80a     	bl	0x1bf8 <.text+0xbf8>
    3bd4: 14000000     	b	0x3bd4 <.text+0x2bd4>
    3bd8: f9400668     	ldr	x8, [x19, #0x8]
    3bdc: f9000f08     	str	x8, [x24, #0x18]
    3be0: 17ffffc2     	b	0x3ae8 <.text+0x2ae8>
    3be4: aa1703e0     	mov	x0, x23
    3be8: 94002725     	bl	0xd87c <.text+0xc87c>
    3bec: 340001e0     	cbz	w0, 0x3c28 <.text+0x2c28>
    3bf0: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3bf4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3bf8: 913db821     	add	x1, x1, #0xf6e
    3bfc: 2a1f03e2     	mov	w2, wzr
    3c00: 2a1f03e3     	mov	w3, wzr
    3c04: 2a1f03e4     	mov	w4, wzr
    3c08: 97fff7bc     	bl	0x1af8 <.text+0xaf8>
    3c0c: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3c10: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3c14: 910aa800     	add	x0, x0, #0x2aa
    3c18: 52808661     	mov	w1, #0x433              // =1075
    3c1c: 913d8042     	add	x2, x2, #0xf60
    3c20: 97fff7f6     	bl	0x1bf8 <.text+0xbf8>
    3c24: 14000000     	b	0x3c24 <.text+0x2c24>
    3c28: aa1603e0     	mov	x0, x22
    3c2c: 97fffb10     	bl	0x286c <.text+0x186c>
    3c30: f9401708     	ldr	x8, [x24, #0x28]
    3c34: f9400d08     	ldr	x8, [x8, #0x18]
    3c38: b4000068     	cbz	x8, 0x3c44 <.text+0x2c44>
    3c3c: aa1303e0     	mov	x0, x19
    3c40: d63f0100     	blr	x8
    3c44: 52801302     	mov	w2, #0x98               // =152
    3c48: aa1303e0     	mov	x0, x19
    3c4c: 2a1f03e1     	mov	w1, wzr
    3c50: 94001ad9     	bl	0xa7b4 <.text+0x97b4>
    3c54: b94a9b28     	ldr	w8, [x25, #0xa98]
    3c58: 350000a8     	cbnz	w8, 0x3c6c <.text+0x2c6c>
    3c5c: f9403f08     	ldr	x8, [x24, #0x78]
    3c60: a9402500     	ldp	x0, x9, [x8]
    3c64: f9400528     	ldr	x8, [x9, #0x8]
    3c68: d63f0100     	blr	x8
    3c6c: d0000076     	adrp	x22, 0x11000
    3c70: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3c74: 912362d6     	add	x22, x22, #0x8d8
    3c78: 91202c63     	add	x3, x3, #0x80b
    3c7c: 52800061     	mov	w1, #0x3                // =3
    3c80: 528000e2     	mov	w2, #0x7                // =7
    3c84: aa1303e4     	mov	x4, x19
    3c88: aa1503e5     	mov	x5, x21
    3c8c: f940a2c0     	ldr	x0, [x22, #0x140]
    3c90: aa1403e6     	mov	x6, x20
    3c94: 940026d3     	bl	0xd7e0 <.text+0xc7e0>
    3c98: aa1603e0     	mov	x0, x22
    3c9c: aa1303e1     	mov	x1, x19
    3ca0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    3ca4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    3ca8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    3cac: f9400bf9     	ldr	x25, [sp, #0x10]
    3cb0: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    3cb4: 140023cb     	b	0xcbe0 <.text+0xbbe0>
    3cb8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    3cbc: 910003fd     	mov	x29, sp
    3cc0: b4000220     	cbz	x0, 0x3d04 <.text+0x2d04>
    3cc4: 7104003f     	cmp	w1, #0x100
    3cc8: 540003a3     	b.lo	0x3d3c <.text+0x2d3c>
    3ccc: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3cd0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3cd4: 913db821     	add	x1, x1, #0xf6e
    3cd8: 2a1f03e2     	mov	w2, wzr
    3cdc: 2a1f03e3     	mov	w3, wzr
    3ce0: 2a1f03e4     	mov	w4, wzr
    3ce4: 97fff785     	bl	0x1af8 <.text+0xaf8>
    3ce8: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3cec: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3cf0: 910aa800     	add	x0, x0, #0x2aa
    3cf4: 52808b41     	mov	w1, #0x45a              // =1114
    3cf8: 913d8042     	add	x2, x2, #0xf60
    3cfc: 97fff7bf     	bl	0x1bf8 <.text+0xbf8>
    3d00: 14000000     	b	0x3d00 <.text+0x2d00>
    3d04: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3d08: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3d0c: 913db821     	add	x1, x1, #0xf6e
    3d10: 2a1f03e2     	mov	w2, wzr
    3d14: 2a1f03e3     	mov	w3, wzr
    3d18: 2a1f03e4     	mov	w4, wzr
    3d1c: 97fff777     	bl	0x1af8 <.text+0xaf8>
    3d20: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3d24: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3d28: 910aa800     	add	x0, x0, #0x2aa
    3d2c: 52808b21     	mov	w1, #0x459              // =1113
    3d30: 913d8042     	add	x2, x2, #0xf60
    3d34: 97fff7b1     	bl	0x1bf8 <.text+0xbf8>
    3d38: 14000000     	b	0x3d38 <.text+0x2d38>
    3d3c: b9408008     	ldr	w8, [x0, #0x80]
    3d40: 2a010108     	orr	w8, w8, w1
    3d44: b9008008     	str	w8, [x0, #0x80]
    3d48: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    3d4c: d65f03c0     	ret
    3d50: d10143ff     	sub	sp, sp, #0x50
    3d54: a9027bfd     	stp	x29, x30, [sp, #0x20]
    3d58: a90357f6     	stp	x22, x21, [sp, #0x30]
    3d5c: a9044ff4     	stp	x20, x19, [sp, #0x40]
    3d60: 910083fd     	add	x29, sp, #0x20
    3d64: b4000220     	cbz	x0, 0x3da8 <.text+0x2da8>
    3d68: aa0103f3     	mov	x19, x1
    3d6c: b40003a1     	cbz	x1, 0x3de0 <.text+0x2de0>
    3d70: f9401268     	ldr	x8, [x19, #0x20]
    3d74: b4000528     	cbz	x8, 0x3e18 <.text+0x2e18>
    3d78: b9403269     	ldr	w9, [x19, #0x30]
    3d7c: 2a0203f5     	mov	w21, w2
    3d80: aa0003f4     	mov	x20, x0
    3d84: 7101013f     	cmp	w9, #0x40
    3d88: 54000640     	b.eq	0x3e50 <.text+0x2e50>
    3d8c: 7120013f     	cmp	w9, #0x800
    3d90: 54000660     	b.eq	0x3e5c <.text+0x2e5c>
    3d94: 7140213f     	cmp	w9, #0x8, lsl #12       // =0x8000
    3d98: 54000681     	b.ne	0x3e68 <.text+0x2e68>
    3d9c: f0000056     	adrp	x22, 0xe000 <.text+0xd000>
    3da0: 9123bed6     	add	x22, x22, #0x8ef
    3da4: 14000033     	b	0x3e70 <.text+0x2e70>
    3da8: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3dac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3db0: 913db821     	add	x1, x1, #0xf6e
    3db4: 2a1f03e2     	mov	w2, wzr
    3db8: 2a1f03e3     	mov	w3, wzr
    3dbc: 2a1f03e4     	mov	w4, wzr
    3dc0: 97fff74e     	bl	0x1af8 <.text+0xaf8>
    3dc4: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3dc8: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3dcc: 910aa800     	add	x0, x0, #0x2aa
    3dd0: 5280a821     	mov	w1, #0x541              // =1345
    3dd4: 913d8042     	add	x2, x2, #0xf60
    3dd8: 97fff788     	bl	0x1bf8 <.text+0xbf8>
    3ddc: 14000000     	b	0x3ddc <.text+0x2ddc>
    3de0: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3de4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3de8: 913db821     	add	x1, x1, #0xf6e
    3dec: 2a1f03e2     	mov	w2, wzr
    3df0: 2a1f03e3     	mov	w3, wzr
    3df4: 2a1f03e4     	mov	w4, wzr
    3df8: 97fff740     	bl	0x1af8 <.text+0xaf8>
    3dfc: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3e00: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3e04: 910aa800     	add	x0, x0, #0x2aa
    3e08: 5280a841     	mov	w1, #0x542              // =1346
    3e0c: 913d8042     	add	x2, x2, #0xf60
    3e10: 97fff77a     	bl	0x1bf8 <.text+0xbf8>
    3e14: 14000000     	b	0x3e14 <.text+0x2e14>
    3e18: d0000041     	adrp	x1, 0xd000 <.text+0xc000>
    3e1c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    3e20: 913db821     	add	x1, x1, #0xf6e
    3e24: 2a1f03e2     	mov	w2, wzr
    3e28: 2a1f03e3     	mov	w3, wzr
    3e2c: 2a1f03e4     	mov	w4, wzr
    3e30: 97fff732     	bl	0x1af8 <.text+0xaf8>
    3e34: f0000040     	adrp	x0, 0xe000 <.text+0xd000>
    3e38: d0000042     	adrp	x2, 0xd000 <.text+0xc000>
    3e3c: 910aa800     	add	x0, x0, #0x2aa
    3e40: 5280a861     	mov	w1, #0x543              // =1347
    3e44: 913d8042     	add	x2, x2, #0xf60
    3e48: 97fff76c     	bl	0x1bf8 <.text+0xbf8>
    3e4c: 14000000     	b	0x3e4c <.text+0x2e4c>
    3e50: f0000056     	adrp	x22, 0xe000 <.text+0xd000>
    3e54: 910f56d6     	add	x22, x22, #0x3d5
    3e58: 14000006     	b	0x3e70 <.text+0x2e70>
    3e5c: f0000056     	adrp	x22, 0xe000 <.text+0xd000>
    3e60: 910f7ad6     	add	x22, x22, #0x3de
    3e64: 14000003     	b	0x3e70 <.text+0x2e70>
    3e68: f0000056     	adrp	x22, 0xe000 <.text+0xd000>
    3e6c: 910f3ad6     	add	x22, x22, #0x3ce
    3e70: f9401508     	ldr	x8, [x8, #0x28]
    3e74: f9401908     	ldr	x8, [x8, #0x30]
    3e78: b4000388     	cbz	x8, 0x3ee8 <.text+0x2ee8>
    3e7c: aa1303e0     	mov	x0, x19
    3e80: 2a1503e1     	mov	w1, w21
    3e84: d63f0100     	blr	x8
    3e88: b9406a68     	ldr	w8, [x19, #0x68]
    3e8c: 52800309     	mov	w9, #0x18               // =24
    3e90: 9100e26a     	add	x10, x19, #0x38
    3e94: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3e98: 9123f463     	add	x3, x3, #0x8fd
    3e9c: 528004e2     	mov	w2, #0x27               // =39
    3ea0: 528000e1     	mov	w1, #0x7                // =7
    3ea4: aa1603e4     	mov	x4, x22
    3ea8: d2400108     	eor	x8, x8, #0x1
    3eac: aa1303e5     	mov	x5, x19
    3eb0: 2a1503e7     	mov	w7, w21
    3eb4: 9b097d08     	mul	x8, x8, x9
    3eb8: b8286940     	str	w0, [x10, x8]
    3ebc: b9406a68     	ldr	w8, [x19, #0x68]
    3ec0: f9403e60     	ldr	x0, [x19, #0x78]
    3ec4: d2400108     	eor	x8, x8, #0x1
    3ec8: 9b097d08     	mul	x8, x8, x9
    3ecc: a9412666     	ldp	x6, x9, [x19, #0x10]
    3ed0: b8686948     	ldr	w8, [x10, x8]
    3ed4: b940826a     	ldr	w10, [x19, #0x80]
    3ed8: f90007e9     	str	x9, [sp, #0x8]
    3edc: b90003e8     	str	w8, [sp]
    3ee0: b90013ea     	str	w10, [sp, #0x10]
    3ee4: 14000012     	b	0x3f2c <.text+0x2f2c>
    3ee8: b9406a68     	ldr	w8, [x19, #0x68]
    3eec: 52800309     	mov	w9, #0x18               // =24
    3ef0: f9403e60     	ldr	x0, [x19, #0x78]
    3ef4: f0000043     	adrp	x3, 0xe000 <.text+0xd000>
    3ef8: 9125fc63     	add	x3, x3, #0x97f
    3efc: 528002e2     	mov	w2, #0x17               // =23
    3f00: 528000c1     	mov	w1, #0x6                // =6
    3f04: aa1603e4     	mov	x4, x22
    3f08: d2400108     	eor	x8, x8, #0x1
    3f0c: aa1303e5     	mov	x5, x19
    3f10: 2a1503e7     	mov	w7, w21
    3f14: 9b094d08     	madd	x8, x8, x9, x19
    3f18: b9003915     	str	w21, [x8, #0x38]
    3f1c: a9412266     	ldp	x6, x8, [x19, #0x10]
    3f20: b9408269     	ldr	w9, [x19, #0x80]
    3f24: f90003e8     	str	x8, [sp]
    3f28: b9000be9     	str	w9, [sp, #0x8]
    3f2c: 9400262d     	bl	0xd7e0 <.text+0xc7e0>
    3f30: b9406a68     	ldr	w8, [x19, #0x68]
    3f34: 52800309     	mov	w9, #0x18               // =24
    3f38: 9100e26b     	add	x11, x19, #0x38
    3f3c: d240010a     	eor	x10, x8, #0x1
    3f40: 9b097d08     	mul	x8, x8, x9
    3f44: 9b097d4a     	mul	x10, x10, x9
    3f48: b8686968     	ldr	w8, [x11, x8]
    3f4c: b86a6969     	ldr	w9, [x11, x10]
    3f50: 6b08013f     	cmp	w9, w8
    3f54: 54000141     	b.ne	0x3f7c <.text+0x2f7c>
    3f58: b9406e68     	ldr	w8, [x19, #0x6c]
    3f5c: aa1303e0     	mov	x0, x19
    3f60: a94357f6     	ldp	x22, x21, [sp, #0x30]
    3f64: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    3f68: 32000108     	orr	w8, w8, #0x1
    3f6c: b9006e68     	str	w8, [x19, #0x6c]
    3f70: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    3f74: 910143ff     	add	sp, sp, #0x50
    3f78: 140015d1     	b	0x96bc <.text+0x86bc>
    3f7c: aa1403e0     	mov	x0, x20
    3f80: aa1303e1     	mov	x1, x19
    3f84: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    3f88: a94357f6     	ldp	x22, x21, [sp, #0x30]
    3f8c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    3f90: 910143ff     	add	sp, sp, #0x50
    3f94: 14000001     	b	0x3f98 <.text+0x2f98>
    3f98: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    3f9c: f9000bf5     	str	x21, [sp, #0x10]
    3fa0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    3fa4: 910003fd     	mov	x29, sp
    3fa8: b40003a0     	cbz	x0, 0x401c <.text+0x301c>
    3fac: aa0103f3     	mov	x19, x1
    3fb0: b4000521     	cbz	x1, 0x4054 <.text+0x3054>
    3fb4: f9400015     	ldr	x21, [x0]
    3fb8: aa0003f4     	mov	x20, x0
    3fbc: b40001f5     	cbz	x21, 0x3ff8 <.text+0x2ff8>
    3fc0: f94002a8     	ldr	x8, [x21]
    3fc4: b4000648     	cbz	x8, 0x408c <.text+0x308c>
    3fc8: f9401109     	ldr	x9, [x8, #0x20]
    3fcc: f9401268     	ldr	x8, [x19, #0x20]
    3fd0: eb08013f     	cmp	x9, x8
    3fd4: 54000122     	b.hs	0x3ff8 <.text+0x2ff8>
    3fd8: aa1503e9     	mov	x9, x21
    3fdc: f94006b5     	ldr	x21, [x21, #0x8]
    3fe0: b40000b5     	cbz	x21, 0x3ff4 <.text+0x2ff4>
    3fe4: f94002aa     	ldr	x10, [x21]
    3fe8: f940114a     	ldr	x10, [x10, #0x20]
    3fec: eb08015f     	cmp	x10, x8
    3ff0: 54ffff43     	b.lo	0x3fd8 <.text+0x2fd8>
    3ff4: 91002134     	add	x20, x9, #0x8
    3ff8: d0000060     	adrp	x0, 0x11000
    3ffc: 91266000     	add	x0, x0, #0x998
    4000: 940022c1     	bl	0xcb04 <.text+0xbb04>
    4004: a9005413     	stp	x19, x21, [x0]
    4008: f9000280     	str	x0, [x20]
    400c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    4010: f9400bf5     	ldr	x21, [sp, #0x10]
    4014: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    4018: d65f03c0     	ret
    401c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4020: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4024: 913db821     	add	x1, x1, #0xf6e
    4028: 2a1f03e2     	mov	w2, wzr
    402c: 2a1f03e3     	mov	w3, wzr
    4030: 2a1f03e4     	mov	w4, wzr
    4034: 97fff6b1     	bl	0x1af8 <.text+0xaf8>
    4038: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    403c: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4040: 910aa800     	add	x0, x0, #0x2aa
    4044: 5280a081     	mov	w1, #0x504              // =1284
    4048: 913d8042     	add	x2, x2, #0xf60
    404c: 97fff6eb     	bl	0x1bf8 <.text+0xbf8>
    4050: 14000000     	b	0x4050 <.text+0x3050>
    4054: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4058: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    405c: 913db821     	add	x1, x1, #0xf6e
    4060: 2a1f03e2     	mov	w2, wzr
    4064: 2a1f03e3     	mov	w3, wzr
    4068: 2a1f03e4     	mov	w4, wzr
    406c: 97fff6a3     	bl	0x1af8 <.text+0xaf8>
    4070: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4074: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4078: 910aa800     	add	x0, x0, #0x2aa
    407c: 5280a0a1     	mov	w1, #0x505              // =1285
    4080: 913d8042     	add	x2, x2, #0xf60
    4084: 97fff6dd     	bl	0x1bf8 <.text+0xbf8>
    4088: 14000000     	b	0x4088 <.text+0x3088>
    408c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4090: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4094: 913db821     	add	x1, x1, #0xf6e
    4098: 2a1f03e2     	mov	w2, wzr
    409c: 2a1f03e3     	mov	w3, wzr
    40a0: 2a1f03e4     	mov	w4, wzr
    40a4: 97fff695     	bl	0x1af8 <.text+0xaf8>
    40a8: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    40ac: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    40b0: 910aa800     	add	x0, x0, #0x2aa
    40b4: 5280a281     	mov	w1, #0x514              // =1300
    40b8: 913d8042     	add	x2, x2, #0xf60
    40bc: 97fff6cf     	bl	0x1bf8 <.text+0xbf8>
    40c0: 14000000     	b	0x40c0 <.text+0x30c0>
    40c4: d10183ff     	sub	sp, sp, #0x60
    40c8: a9027bfd     	stp	x29, x30, [sp, #0x20]
    40cc: a9035ff8     	stp	x24, x23, [sp, #0x30]
    40d0: a90457f6     	stp	x22, x21, [sp, #0x40]
    40d4: a9054ff4     	stp	x20, x19, [sp, #0x50]
    40d8: 910083fd     	add	x29, sp, #0x20
    40dc: b4000280     	cbz	x0, 0x412c <.text+0x312c>
    40e0: aa0103f5     	mov	x21, x1
    40e4: b4000401     	cbz	x1, 0x4164 <.text+0x3164>
    40e8: f94012a8     	ldr	x8, [x21, #0x20]
    40ec: b4000588     	cbz	x8, 0x419c <.text+0x319c>
    40f0: aa0303f3     	mov	x19, x3
    40f4: b4000703     	cbz	x3, 0x41d4 <.text+0x31d4>
    40f8: b94032a8     	ldr	w8, [x21, #0x30]
    40fc: 2a0203f4     	mov	w20, w2
    4100: aa0003f6     	mov	x22, x0
    4104: 7110011f     	cmp	w8, #0x400
    4108: 54000820     	b.eq	0x420c <.text+0x320c>
    410c: 52828009     	mov	w9, #0x1400             // =5120
    4110: 6b09011f     	cmp	w8, w9
    4114: 54000820     	b.eq	0x4218 <.text+0x3218>
    4118: 7140411f     	cmp	w8, #0x10, lsl #12      // =0x10000
    411c: 54000f21     	b.ne	0x4300 <.text+0x3300>
    4120: d0000057     	adrp	x23, 0xe000 <.text+0xd000>
    4124: 9123bef7     	add	x23, x23, #0x8ef
    4128: 1400003e     	b	0x4220 <.text+0x3220>
    412c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4130: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4134: 913db821     	add	x1, x1, #0xf6e
    4138: 2a1f03e2     	mov	w2, wzr
    413c: 2a1f03e3     	mov	w3, wzr
    4140: 2a1f03e4     	mov	w4, wzr
    4144: 97fff66d     	bl	0x1af8 <.text+0xaf8>
    4148: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    414c: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4150: 910aa800     	add	x0, x0, #0x2aa
    4154: 5280b181     	mov	w1, #0x58c              // =1420
    4158: 913d8042     	add	x2, x2, #0xf60
    415c: 97fff6a7     	bl	0x1bf8 <.text+0xbf8>
    4160: 14000000     	b	0x4160 <.text+0x3160>
    4164: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4168: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    416c: 913db821     	add	x1, x1, #0xf6e
    4170: 2a1f03e2     	mov	w2, wzr
    4174: 2a1f03e3     	mov	w3, wzr
    4178: 2a1f03e4     	mov	w4, wzr
    417c: 97fff65f     	bl	0x1af8 <.text+0xaf8>
    4180: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4184: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4188: 910aa800     	add	x0, x0, #0x2aa
    418c: 5280b1a1     	mov	w1, #0x58d              // =1421
    4190: 913d8042     	add	x2, x2, #0xf60
    4194: 97fff699     	bl	0x1bf8 <.text+0xbf8>
    4198: 14000000     	b	0x4198 <.text+0x3198>
    419c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    41a0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    41a4: 913db821     	add	x1, x1, #0xf6e
    41a8: 2a1f03e2     	mov	w2, wzr
    41ac: 2a1f03e3     	mov	w3, wzr
    41b0: 2a1f03e4     	mov	w4, wzr
    41b4: 97fff651     	bl	0x1af8 <.text+0xaf8>
    41b8: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    41bc: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    41c0: 910aa800     	add	x0, x0, #0x2aa
    41c4: 5280b1c1     	mov	w1, #0x58e              // =1422
    41c8: 913d8042     	add	x2, x2, #0xf60
    41cc: 97fff68b     	bl	0x1bf8 <.text+0xbf8>
    41d0: 14000000     	b	0x41d0 <.text+0x31d0>
    41d4: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    41d8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    41dc: 913db821     	add	x1, x1, #0xf6e
    41e0: 2a1f03e2     	mov	w2, wzr
    41e4: 2a1f03e3     	mov	w3, wzr
    41e8: 2a1f03e4     	mov	w4, wzr
    41ec: 97fff643     	bl	0x1af8 <.text+0xaf8>
    41f0: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    41f4: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    41f8: 910aa800     	add	x0, x0, #0x2aa
    41fc: 5280b1e1     	mov	w1, #0x58f              // =1423
    4200: 913d8042     	add	x2, x2, #0xf60
    4204: 97fff67d     	bl	0x1bf8 <.text+0xbf8>
    4208: 14000000     	b	0x4208 <.text+0x3208>
    420c: d0000057     	adrp	x23, 0xe000 <.text+0xd000>
    4210: 910f56f7     	add	x23, x23, #0x3d5
    4214: 14000003     	b	0x4220 <.text+0x3220>
    4218: d0000057     	adrp	x23, 0xe000 <.text+0xd000>
    421c: 910f7af7     	add	x23, x23, #0x3de
    4220: b0000068     	adrp	x8, 0x11000
    4224: b94a4908     	ldr	w8, [x8, #0xa48]
    4228: 34000368     	cbz	w8, 0x4294 <.text+0x3294>
    422c: f9403ea0     	ldr	x0, [x21, #0x78]
    4230: 6b14011f     	cmp	w8, w20
    4234: 1a943118     	csel	w24, w8, w20, lo
    4238: 94002553     	bl	0xd784 <.text+0xc784>
    423c: f9403ea0     	ldr	x0, [x21, #0x78]
    4240: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    4244: a9411ea6     	ldp	x6, x7, [x21, #0x10]
    4248: 9127d063     	add	x3, x3, #0x9f4
    424c: 528000c1     	mov	w1, #0x6                // =6
    4250: b94082a8     	ldr	w8, [x21, #0x80]
    4254: 528001e2     	mov	w2, #0xf                // =15
    4258: aa1703e4     	mov	x4, x23
    425c: aa1503e5     	mov	x5, x21
    4260: b9000bf4     	str	w20, [sp, #0x8]
    4264: b90003e8     	str	w8, [sp]
    4268: 9400255e     	bl	0xd7e0 <.text+0xc7e0>
    426c: f9403ea0     	ldr	x0, [x21, #0x78]
    4270: d0000041     	adrp	x1, 0xe000 <.text+0xd000>
    4274: 91194421     	add	x1, x1, #0x651
    4278: 52800082     	mov	w2, #0x4                // =4
    427c: 2a1803e3     	mov	w3, w24
    4280: aa1303e4     	mov	x4, x19
    4284: 9400252b     	bl	0xd730 <.text+0xc730>
    4288: f9403ea0     	ldr	x0, [x21, #0x78]
    428c: 9400254f     	bl	0xd7c8 <.text+0xc7c8>
    4290: 1400000e     	b	0x42c8 <.text+0x32c8>
    4294: f9403ea0     	ldr	x0, [x21, #0x78]
    4298: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    429c: a9411ea6     	ldp	x6, x7, [x21, #0x10]
    42a0: 9129ec63     	add	x3, x3, #0xa7b
    42a4: 528009e2     	mov	w2, #0x4f               // =79
    42a8: b94082a8     	ldr	w8, [x21, #0x80]
    42ac: 528000e1     	mov	w1, #0x7                // =7
    42b0: aa1703e4     	mov	x4, x23
    42b4: aa1503e5     	mov	x5, x21
    42b8: f9000bf3     	str	x19, [sp, #0x10]
    42bc: b9000bf4     	str	w20, [sp, #0x8]
    42c0: b90003e8     	str	w8, [sp]
    42c4: 94002547     	bl	0xd7e0 <.text+0xc7e0>
    42c8: b9406aa8     	ldr	w8, [x21, #0x68]
    42cc: 52800309     	mov	w9, #0x18               // =24
    42d0: aa1603e0     	mov	x0, x22
    42d4: aa1503e1     	mov	x1, x21
    42d8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    42dc: d2400108     	eor	x8, x8, #0x1
    42e0: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    42e4: 9b095508     	madd	x8, x8, x9, x21
    42e8: a94457f6     	ldp	x22, x21, [sp, #0x40]
    42ec: f9002113     	str	x19, [x8, #0x40]
    42f0: b9003914     	str	w20, [x8, #0x38]
    42f4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    42f8: 910183ff     	add	sp, sp, #0x60
    42fc: 17ffff27     	b	0x3f98 <.text+0x2f98>
    4300: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4304: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4308: 913db821     	add	x1, x1, #0xf6e
    430c: 2a1f03e2     	mov	w2, wzr
    4310: 2a1f03e3     	mov	w3, wzr
    4314: 2a1f03e4     	mov	w4, wzr
    4318: 97fff5f8     	bl	0x1af8 <.text+0xaf8>
    431c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4320: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4324: 910aa800     	add	x0, x0, #0x2aa
    4328: 5280b401     	mov	w1, #0x5a0              // =1440
    432c: 913d8042     	add	x2, x2, #0xf60
    4330: 97fff632     	bl	0x1bf8 <.text+0xbf8>
    4334: 14000000     	b	0x4334 <.text+0x3334>
    4338: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    433c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    4340: 910003fd     	mov	x29, sp
    4344: b4000220     	cbz	x0, 0x4388 <.text+0x3388>
    4348: f9400008     	ldr	x8, [x0]
    434c: aa0003f3     	mov	x19, x0
    4350: b4000388     	cbz	x8, 0x43c0 <.text+0x33c0>
    4354: f9403d14     	ldr	x20, [x8, #0x78]
    4358: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    435c: 912c2863     	add	x3, x3, #0xb0a
    4360: 52800021     	mov	w1, #0x1                // =1
    4364: 52800022     	mov	w2, #0x1                // =1
    4368: aa1303e4     	mov	x4, x19
    436c: aa1403e0     	mov	x0, x20
    4370: 9400251c     	bl	0xd7e0 <.text+0xc7e0>
    4374: f9400668     	ldr	x8, [x19, #0x8]
    4378: b4000408     	cbz	x8, 0x43f8 <.text+0x33f8>
    437c: aa1303e0     	mov	x0, x19
    4380: 9400150c     	bl	0x97b0 <.text+0x87b0>
    4384: 1400002e     	b	0x443c <.text+0x343c>
    4388: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    438c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4390: 913db821     	add	x1, x1, #0xf6e
    4394: 2a1f03e2     	mov	w2, wzr
    4398: 2a1f03e3     	mov	w3, wzr
    439c: 2a1f03e4     	mov	w4, wzr
    43a0: 97fff5d6     	bl	0x1af8 <.text+0xaf8>
    43a4: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    43a8: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    43ac: 910aa800     	add	x0, x0, #0x2aa
    43b0: 5280bae1     	mov	w1, #0x5d7              // =1495
    43b4: 913d8042     	add	x2, x2, #0xf60
    43b8: 97fff610     	bl	0x1bf8 <.text+0xbf8>
    43bc: 14000000     	b	0x43bc <.text+0x33bc>
    43c0: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    43c4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    43c8: 913db821     	add	x1, x1, #0xf6e
    43cc: 2a1f03e2     	mov	w2, wzr
    43d0: 2a1f03e3     	mov	w3, wzr
    43d4: 2a1f03e4     	mov	w4, wzr
    43d8: 97fff5c8     	bl	0x1af8 <.text+0xaf8>
    43dc: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    43e0: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    43e4: 910aa800     	add	x0, x0, #0x2aa
    43e8: 5280bb01     	mov	w1, #0x5d8              // =1496
    43ec: 913d8042     	add	x2, x2, #0xf60
    43f0: 97fff602     	bl	0x1bf8 <.text+0xbf8>
    43f4: 14000000     	b	0x43f4 <.text+0x33f4>
    43f8: f9400260     	ldr	x0, [x19]
    43fc: 52800309     	mov	w9, #0x18               // =24
    4400: b9406808     	ldr	w8, [x0, #0x68]
    4404: 9100e00b     	add	x11, x0, #0x38
    4408: d240010a     	eor	x10, x8, #0x1
    440c: 9b097d08     	mul	x8, x8, x9
    4410: 9b097d4a     	mul	x10, x10, x9
    4414: b8686968     	ldr	w8, [x11, x8]
    4418: b86a6969     	ldr	w9, [x11, x10]
    441c: f940440a     	ldr	x10, [x0, #0x88]
    4420: 6b08013f     	cmp	w9, w8
    4424: 1a9f07e1     	cset	w1, ne
    4428: d63f0140     	blr	x10
    442c: b0000060     	adrp	x0, 0x11000
    4430: aa1303e1     	mov	x1, x19
    4434: 91266000     	add	x0, x0, #0x998
    4438: 940021ea     	bl	0xcbe0 <.text+0xbbe0>
    443c: aa1403e0     	mov	x0, x20
    4440: aa1303e4     	mov	x4, x19
    4444: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    4448: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    444c: 52800021     	mov	w1, #0x1                // =1
    4450: 912cc863     	add	x3, x3, #0xb32
    4454: 52800022     	mov	w2, #0x1                // =1
    4458: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    445c: 140024e1     	b	0xd7e0 <.text+0xc7e0>
    4460: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    4464: 910003fd     	mov	x29, sp
    4468: b40000a0     	cbz	x0, 0x447c <.text+0x347c>
    446c: a9402004     	ldp	x4, x8, [x0]
    4470: aa0803e0     	mov	x0, x8
    4474: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    4478: d61f0080     	br	x4
    447c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4480: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4484: 913db821     	add	x1, x1, #0xf6e
    4488: 2a1f03e2     	mov	w2, wzr
    448c: 2a1f03e3     	mov	w3, wzr
    4490: 2a1f03e4     	mov	w4, wzr
    4494: 97fff599     	bl	0x1af8 <.text+0xaf8>
    4498: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    449c: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    44a0: 91328c00     	add	x0, x0, #0xca3
    44a4: 913d8042     	add	x2, x2, #0xf60
    44a8: 52800781     	mov	w1, #0x3c               // =60
    44ac: 97fff5d3     	bl	0x1bf8 <.text+0xbf8>
    44b0: 14000000     	b	0x44b0 <.text+0x34b0>
    44b4: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    44b8: f9000bfb     	str	x27, [sp, #0x10]
    44bc: a90267fa     	stp	x26, x25, [sp, #0x20]
    44c0: a9035ff8     	stp	x24, x23, [sp, #0x30]
    44c4: a90457f6     	stp	x22, x21, [sp, #0x40]
    44c8: a9054ff4     	stp	x20, x19, [sp, #0x50]
    44cc: 910003fd     	mov	x29, sp
    44d0: aa0403f6     	mov	x22, x4
    44d4: aa0303f7     	mov	x23, x3
    44d8: 2a0203f5     	mov	w21, w2
    44dc: aa0103f3     	mov	x19, x1
    44e0: aa0003f8     	mov	x24, x0
    44e4: 9400067b     	bl	0x5ed0 <.text+0x4ed0>
    44e8: b000007b     	adrp	x27, 0x11000
    44ec: aa0003f4     	mov	x20, x0
    44f0: 710016bf     	cmp	w21, #0x5
    44f4: f9450f68     	ldr	x8, [x27, #0xa18]
    44f8: 540000a8     	b.hi	0x450c <.text+0x350c>
    44fc: d0000049     	adrp	x9, 0xe000 <.text+0xd000>
    4500: 913b4129     	add	x9, x9, #0xed0
    4504: f875d926     	ldr	x6, [x9, w21, sxtw #3]
    4508: 14000003     	b	0x4514 <.text+0x3514>
    450c: d0000046     	adrp	x6, 0xe000 <.text+0xd000>
    4510: 913ad0c6     	add	x6, x6, #0xeb4
    4514: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    4518: aa0803e0     	mov	x0, x8
    451c: 9132bc63     	add	x3, x3, #0xcaf
    4520: 52800061     	mov	w1, #0x3                // =3
    4524: 528000e2     	mov	w2, #0x7                // =7
    4528: aa1803e4     	mov	x4, x24
    452c: aa1303e5     	mov	x5, x19
    4530: 940024ac     	bl	0xd7e0 <.text+0xc7e0>
    4534: b4000174     	cbz	x20, 0x4560 <.text+0x3560>
    4538: f9400e9a     	ldr	x26, [x20, #0x18]
    453c: b40000da     	cbz	x26, 0x4554 <.text+0x3554>
    4540: f9400348     	ldr	x8, [x26]
    4544: f100011f     	cmp	x8, #0x0
    4548: 1a9f07e8     	cset	w8, ne
    454c: 35000095     	cbnz	w21, 0x455c <.text+0x355c>
    4550: 14000015     	b	0x45a4 <.text+0x35a4>
    4554: 2a1f03e8     	mov	w8, wzr
    4558: 34000275     	cbz	w21, 0x45a4 <.text+0x35a4>
    455c: 35000248     	cbnz	w8, 0x45a4 <.text+0x35a4>
    4560: f9450f60     	ldr	x0, [x27, #0xa18]
    4564: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    4568: 9133b063     	add	x3, x3, #0xcec
    456c: 52800041     	mov	w1, #0x2                // =2
    4570: 52800062     	mov	w2, #0x3                // =3
    4574: aa1303e4     	mov	x4, x19
    4578: aa1803e5     	mov	x5, x24
    457c: 94002499     	bl	0xd7e0 <.text+0xc7e0>
    4580: aa1f03f4     	mov	x20, xzr
    4584: aa1403e0     	mov	x0, x20
    4588: f9400bfb     	ldr	x27, [sp, #0x10]
    458c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    4590: a94457f6     	ldp	x22, x21, [sp, #0x40]
    4594: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    4598: a94267fa     	ldp	x26, x25, [sp, #0x20]
    459c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    45a0: d65f03c0     	ret
    45a4: b0000079     	adrp	x25, 0x11000
    45a8: f9451b28     	ldr	x8, [x25, #0xa30]
    45ac: b5000128     	cbnz	x8, 0x45d0 <.text+0x35d0>
    45b0: f9450f60     	ldr	x0, [x27, #0xa18]
    45b4: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    45b8: 91349463     	add	x3, x3, #0xd25
    45bc: 52800021     	mov	w1, #0x1                // =1
    45c0: 52800022     	mov	w2, #0x1                // =1
    45c4: aa1303e4     	mov	x4, x19
    45c8: 94002486     	bl	0xd7e0 <.text+0xc7e0>
    45cc: f9400e9a     	ldr	x26, [x20, #0x18]
    45d0: f9400a98     	ldr	x24, [x20, #0x10]
    45d4: b0000068     	adrp	x8, 0x11000
    45d8: 910f8108     	add	x8, x8, #0x3e0
    45dc: eb08035f     	cmp	x26, x8
    45e0: 54000300     	b.eq	0x4640 <.text+0x3640>
    45e4: b0000068     	adrp	x8, 0x11000
    45e8: 91146108     	add	x8, x8, #0x518
    45ec: eb08035f     	cmp	x26, x8
    45f0: 54000280     	b.eq	0x4640 <.text+0x3640>
    45f4: b40002fa     	cbz	x26, 0x4650 <.text+0x3650>
    45f8: aa1303e0     	mov	x0, x19
    45fc: 94001874     	bl	0xa7cc <.text+0x97cc>
    4600: f101001f     	cmp	x0, #0x40
    4604: 54000423     	b.lo	0x4688 <.text+0x3688>
    4608: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    460c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4610: 913db821     	add	x1, x1, #0xf6e
    4614: 2a1f03e2     	mov	w2, wzr
    4618: 2a1f03e3     	mov	w3, wzr
    461c: 2a1f03e4     	mov	w4, wzr
    4620: 97fff536     	bl	0x1af8 <.text+0xaf8>
    4624: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4628: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    462c: 91328c00     	add	x0, x0, #0xca3
    4630: 528041e1     	mov	w1, #0x20f              // =527
    4634: 913d8042     	add	x2, x2, #0xf60
    4638: 97fff570     	bl	0x1bf8 <.text+0xbf8>
    463c: 14000000     	b	0x463c <.text+0x363c>
    4640: f9450f60     	ldr	x0, [x27, #0xa18]
    4644: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    4648: 9135e063     	add	x3, x3, #0xd78
    464c: 17ffffc8     	b	0x456c <.text+0x356c>
    4650: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4654: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4658: 913db821     	add	x1, x1, #0xf6e
    465c: 2a1f03e2     	mov	w2, wzr
    4660: 2a1f03e3     	mov	w3, wzr
    4664: 2a1f03e4     	mov	w4, wzr
    4668: 97fff524     	bl	0x1af8 <.text+0xaf8>
    466c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4670: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4674: 91328c00     	add	x0, x0, #0xca3
    4678: 528041c1     	mov	w1, #0x20e              // =526
    467c: 913d8042     	add	x2, x2, #0xf60
    4680: 97fff55e     	bl	0x1bf8 <.text+0xbf8>
    4684: 14000000     	b	0x4684 <.text+0x3684>
    4688: b4000377     	cbz	x23, 0x46f4 <.text+0x36f4>
    468c: 34000515     	cbz	w21, 0x472c <.text+0x372c>
    4690: b0000074     	adrp	x20, 0x11000
    4694: b94a9a88     	ldr	w8, [x20, #0xa98]
    4698: 350000a8     	cbnz	w8, 0x46ac <.text+0x36ac>
    469c: f9403f48     	ldr	x8, [x26, #0x78]
    46a0: a9402500     	ldp	x0, x9, [x8]
    46a4: f9400128     	ldr	x8, [x9]
    46a8: d63f0100     	blr	x8
    46ac: f9401348     	ldr	x8, [x26, #0x20]
    46b0: b5000128     	cbnz	x8, 0x46d4 <.text+0x36d4>
    46b4: b0000060     	adrp	x0, 0x11000
    46b8: 91242000     	add	x0, x0, #0x908
    46bc: 94002112     	bl	0xcb04 <.text+0xbb04>
    46c0: f9001340     	str	x0, [x26, #0x20]
    46c4: b40008a0     	cbz	x0, 0x47d8 <.text+0x37d8>
    46c8: 52800902     	mov	w2, #0x48               // =72
    46cc: 2a1f03e1     	mov	w1, wzr
    46d0: 94001839     	bl	0xa7b4 <.text+0x97b4>
    46d4: b94a9a88     	ldr	w8, [x20, #0xa98]
    46d8: 350000a8     	cbnz	w8, 0x46ec <.text+0x36ec>
    46dc: f9403f48     	ldr	x8, [x26, #0x78]
    46e0: a9402500     	ldp	x0, x9, [x8]
    46e4: f9400528     	ldr	x8, [x9, #0x8]
    46e8: d63f0100     	blr	x8
    46ec: f940135b     	ldr	x27, [x26, #0x20]
    46f0: 14000010     	b	0x4730 <.text+0x3730>
    46f4: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    46f8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    46fc: 913db821     	add	x1, x1, #0xf6e
    4700: 2a1f03e2     	mov	w2, wzr
    4704: 2a1f03e3     	mov	w3, wzr
    4708: 2a1f03e4     	mov	w4, wzr
    470c: 97fff4fb     	bl	0x1af8 <.text+0xaf8>
    4710: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4714: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4718: 91328c00     	add	x0, x0, #0xca3
    471c: 52804201     	mov	w1, #0x210              // =528
    4720: 913d8042     	add	x2, x2, #0xf60
    4724: 97fff535     	bl	0x1bf8 <.text+0xbf8>
    4728: 14000000     	b	0x4728 <.text+0x3728>
    472c: aa1f03fb     	mov	x27, xzr
    4730: b0000060     	adrp	x0, 0x11000
    4734: 91242000     	add	x0, x0, #0x908
    4738: 940020f3     	bl	0xcb04 <.text+0xbb04>
    473c: b4000320     	cbz	x0, 0x47a0 <.text+0x37a0>
    4740: 52800902     	mov	w2, #0x48               // =72
    4744: 2a1f03e1     	mov	w1, wzr
    4748: aa0003f4     	mov	x20, x0
    474c: 9400181a     	bl	0xa7b4 <.text+0x97b4>
    4750: 710016bf     	cmp	w21, #0x5
    4754: a9016293     	stp	x19, x24, [x20, #0x10]
    4758: f900129a     	str	x26, [x20, #0x20]
    475c: b9002a95     	str	w21, [x20, #0x28]
    4760: a903da97     	stp	x23, x22, [x20, #0x38]
    4764: 54000568     	b.hi	0x4810 <.text+0x3810>
    4768: d0000049     	adrp	x9, 0xe000 <.text+0xd000>
    476c: 2a1503e8     	mov	w8, w21
    4770: 91326529     	add	x9, x9, #0xc99
    4774: 1000008a     	adr	x10, 0x4784 <.text+0x3784>
    4778: 3868692b     	ldrb	w11, [x9, x8]
    477c: 8b0b094a     	add	x10, x10, x11, lsl #2
    4780: d61f0140     	br	x10
    4784: 91004360     	add	x0, x27, #0x10
    4788: 94002277     	bl	0xd164 <.text+0xc164>
    478c: b9402a88     	ldr	w8, [x20, #0x28]
    4790: 52800033     	mov	w19, #0x1               // =1
    4794: 32020108     	orr	w8, w8, #0x40000000
    4798: b9002a88     	str	w8, [x20, #0x28]
    479c: 14000072     	b	0x4964 <.text+0x3964>
    47a0: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    47a4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    47a8: 913db821     	add	x1, x1, #0xf6e
    47ac: 2a1f03e2     	mov	w2, wzr
    47b0: 2a1f03e3     	mov	w3, wzr
    47b4: 2a1f03e4     	mov	w4, wzr
    47b8: 97fff4d0     	bl	0x1af8 <.text+0xaf8>
    47bc: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    47c0: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    47c4: 91328c00     	add	x0, x0, #0xca3
    47c8: 52804441     	mov	w1, #0x222              // =546
    47cc: 913d8042     	add	x2, x2, #0xf60
    47d0: 97fff50a     	bl	0x1bf8 <.text+0xbf8>
    47d4: 14000000     	b	0x47d4 <.text+0x37d4>
    47d8: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    47dc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    47e0: 913db821     	add	x1, x1, #0xf6e
    47e4: 2a1f03e2     	mov	w2, wzr
    47e8: 2a1f03e3     	mov	w3, wzr
    47ec: 2a1f03e4     	mov	w4, wzr
    47f0: 97fff4c2     	bl	0x1af8 <.text+0xaf8>
    47f4: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    47f8: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    47fc: 91328c00     	add	x0, x0, #0xca3
    4800: 52804321     	mov	w1, #0x219              // =537
    4804: 913d8042     	add	x2, x2, #0xf60
    4808: 97fff4fc     	bl	0x1bf8 <.text+0xbf8>
    480c: 14000000     	b	0x480c <.text+0x380c>
    4810: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4814: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4818: 913db821     	add	x1, x1, #0xf6e
    481c: 2a1f03e2     	mov	w2, wzr
    4820: 2a1f03e3     	mov	w3, wzr
    4824: 2a1f03e4     	mov	w4, wzr
    4828: 97fff4b4     	bl	0x1af8 <.text+0xaf8>
    482c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4830: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4834: 91328c00     	add	x0, x0, #0xca3
    4838: 52804cc1     	mov	w1, #0x266              // =614
    483c: 913d8042     	add	x2, x2, #0xf60
    4840: 97fff4ee     	bl	0x1bf8 <.text+0xbf8>
    4844: 14000000     	b	0x4844 <.text+0x3844>
    4848: b0000073     	adrp	x19, 0x11000
    484c: b94a9a68     	ldr	w8, [x19, #0xa98]
    4850: 350000a8     	cbnz	w8, 0x4864 <.text+0x3864>
    4854: f9404348     	ldr	x8, [x26, #0x80]
    4858: a9402500     	ldp	x0, x9, [x8]
    485c: f9400128     	ldr	x8, [x9]
    4860: d63f0100     	blr	x8
    4864: f9401348     	ldr	x8, [x26, #0x20]
    4868: f9000688     	str	x8, [x20, #0x8]
    486c: f9401348     	ldr	x8, [x26, #0x20]
    4870: b4000048     	cbz	x8, 0x4878 <.text+0x3878>
    4874: f9000114     	str	x20, [x8]
    4878: b94a9a68     	ldr	w8, [x19, #0xa98]
    487c: f9001354     	str	x20, [x26, #0x20]
    4880: 35ffe828     	cbnz	w8, 0x4584 <.text+0x3584>
    4884: f9404348     	ldr	x8, [x26, #0x80]
    4888: a9402500     	ldp	x0, x9, [x8]
    488c: f9400528     	ldr	x8, [x9, #0x8]
    4890: d63f0100     	blr	x8
    4894: 17ffff3c     	b	0x4584 <.text+0x3584>
    4898: b40003db     	cbz	x27, 0x4910 <.text+0x3910>
    489c: b9401768     	ldr	w8, [x27, #0x14]
    48a0: 340005a8     	cbz	w8, 0x4954 <.text+0x3954>
    48a4: b0000060     	adrp	x0, 0x11000
    48a8: aa1403e1     	mov	x1, x20
    48ac: 91242000     	add	x0, x0, #0x908
    48b0: 940020cc     	bl	0xcbe0 <.text+0xbbe0>
    48b4: 17ffff33     	b	0x4580 <.text+0x3580>
    48b8: b9401b68     	ldr	w8, [x27, #0x18]
    48bc: 34000468     	cbz	w8, 0x4948 <.text+0x3948>
    48c0: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    48c4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    48c8: 913db821     	add	x1, x1, #0xf6e
    48cc: 2a1f03e2     	mov	w2, wzr
    48d0: 2a1f03e3     	mov	w3, wzr
    48d4: 2a1f03e4     	mov	w4, wzr
    48d8: 97fff488     	bl	0x1af8 <.text+0xaf8>
    48dc: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    48e0: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    48e4: 91328c00     	add	x0, x0, #0xca3
    48e8: 528049c1     	mov	w1, #0x24e              // =590
    48ec: 913d8042     	add	x2, x2, #0xf60
    48f0: 97fff4c2     	bl	0x1bf8 <.text+0xbf8>
    48f4: 14000000     	b	0x48f4 <.text+0x38f4>
    48f8: 91004360     	add	x0, x27, #0x10
    48fc: 9400221a     	bl	0xd164 <.text+0xc164>
    4900: b9401768     	ldr	w8, [x27, #0x14]
    4904: 7100011f     	cmp	w8, #0x0
    4908: 1a9f17f3     	cset	w19, eq
    490c: 14000016     	b	0x4964 <.text+0x3964>
    4910: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4914: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4918: 913db821     	add	x1, x1, #0xf6e
    491c: 2a1f03e2     	mov	w2, wzr
    4920: 2a1f03e3     	mov	w3, wzr
    4924: 2a1f03e4     	mov	w4, wzr
    4928: 97fff474     	bl	0x1af8 <.text+0xaf8>
    492c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4930: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4934: 91328c00     	add	x0, x0, #0xca3
    4938: 528047e1     	mov	w1, #0x23f              // =575
    493c: 913d8042     	add	x2, x2, #0xf60
    4940: 97fff4ae     	bl	0x1bf8 <.text+0xbf8>
    4944: 14000000     	b	0x4944 <.text+0x3944>
    4948: 52800033     	mov	w19, #0x1               // =1
    494c: b9001b73     	str	w19, [x27, #0x18]
    4950: 14000005     	b	0x4964 <.text+0x3964>
    4954: b9401768     	ldr	w8, [x27, #0x14]
    4958: 2a1f03f3     	mov	w19, wzr
    495c: 11000508     	add	w8, w8, #0x1
    4960: b9001768     	str	w8, [x27, #0x14]
    4964: f9451b20     	ldr	x0, [x25, #0xa30]
    4968: 910063a1     	add	x1, x29, #0x18
    496c: 9400217b     	bl	0xcf58 <.text+0xbf58>
    4970: 340001e0     	cbz	w0, 0x49ac <.text+0x39ac>
    4974: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4978: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    497c: 913db821     	add	x1, x1, #0xf6e
    4980: 2a1f03e2     	mov	w2, wzr
    4984: 2a1f03e3     	mov	w3, wzr
    4988: 2a1f03e4     	mov	w4, wzr
    498c: 97fff45b     	bl	0x1af8 <.text+0xaf8>
    4990: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4994: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4998: 91328c00     	add	x0, x0, #0xca3
    499c: 52804d21     	mov	w1, #0x269              // =617
    49a0: 913d8042     	add	x2, x2, #0xf60
    49a4: 97fff495     	bl	0x1bf8 <.text+0xbf8>
    49a8: 14000000     	b	0x49a8 <.text+0x39a8>
    49ac: f9400fa8     	ldr	x8, [x29, #0x18]
    49b0: b4ffdea8     	cbz	x8, 0x4584 <.text+0x3584>
    49b4: 90000009     	adrp	x9, 0x4000 <.text+0x3000>
    49b8: 912ae129     	add	x9, x9, #0xab8
    49bc: f9000109     	str	x9, [x8]
    49c0: f9400fa1     	ldr	x1, [x29, #0x18]
    49c4: f9000434     	str	x20, [x1, #0x8]
    49c8: f9451b20     	ldr	x0, [x25, #0xa30]
    49cc: 9400215f     	bl	0xcf48 <.text+0xbf48>
    49d0: 340001e0     	cbz	w0, 0x4a0c <.text+0x3a0c>
    49d4: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    49d8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    49dc: 913db821     	add	x1, x1, #0xf6e
    49e0: 2a1f03e2     	mov	w2, wzr
    49e4: 2a1f03e3     	mov	w3, wzr
    49e8: 2a1f03e4     	mov	w4, wzr
    49ec: 97fff443     	bl	0x1af8 <.text+0xaf8>
    49f0: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    49f4: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    49f8: 91328c00     	add	x0, x0, #0xca3
    49fc: 52804dc1     	mov	w1, #0x26e              // =622
    4a00: 913d8042     	add	x2, x2, #0xf60
    4a04: 97fff47d     	bl	0x1bf8 <.text+0xbf8>
    4a08: 14000000     	b	0x4a08 <.text+0x3a08>
    4a0c: 3707dbd3     	tbnz	w19, #0x0, 0x4584 <.text+0x3584>
    4a10: f9451b20     	ldr	x0, [x25, #0xa30]
    4a14: 910063a1     	add	x1, x29, #0x18
    4a18: 94002150     	bl	0xcf58 <.text+0xbf58>
    4a1c: 340001e0     	cbz	w0, 0x4a58 <.text+0x3a58>
    4a20: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4a24: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4a28: 913db821     	add	x1, x1, #0xf6e
    4a2c: 2a1f03e2     	mov	w2, wzr
    4a30: 2a1f03e3     	mov	w3, wzr
    4a34: 2a1f03e4     	mov	w4, wzr
    4a38: 97fff430     	bl	0x1af8 <.text+0xaf8>
    4a3c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4a40: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4a44: 91328c00     	add	x0, x0, #0xca3
    4a48: 52804e41     	mov	w1, #0x272              // =626
    4a4c: 913d8042     	add	x2, x2, #0xf60
    4a50: 97fff46a     	bl	0x1bf8 <.text+0xbf8>
    4a54: 14000000     	b	0x4a54 <.text+0x3a54>
    4a58: f9400fa8     	ldr	x8, [x29, #0x18]
    4a5c: b4ffd948     	cbz	x8, 0x4584 <.text+0x3584>
    4a60: 90000009     	adrp	x9, 0x4000 <.text+0x3000>
    4a64: 91300129     	add	x9, x9, #0xc00
    4a68: f9000109     	str	x9, [x8]
    4a6c: f9400fa1     	ldr	x1, [x29, #0x18]
    4a70: f9000434     	str	x20, [x1, #0x8]
    4a74: f9451b20     	ldr	x0, [x25, #0xa30]
    4a78: 94002134     	bl	0xcf48 <.text+0xbf48>
    4a7c: 34ffd840     	cbz	w0, 0x4584 <.text+0x3584>
    4a80: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4a84: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4a88: 913db821     	add	x1, x1, #0xf6e
    4a8c: 2a1f03e2     	mov	w2, wzr
    4a90: 2a1f03e3     	mov	w3, wzr
    4a94: 2a1f03e4     	mov	w4, wzr
    4a98: 97fff418     	bl	0x1af8 <.text+0xaf8>
    4a9c: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4aa0: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4aa4: 91328c00     	add	x0, x0, #0xca3
    4aa8: 52804ee1     	mov	w1, #0x277              // =631
    4aac: 913d8042     	add	x2, x2, #0xf60
    4ab0: 97fff452     	bl	0x1bf8 <.text+0xbf8>
    4ab4: 14000000     	b	0x4ab4 <.text+0x3ab4>
    4ab8: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    4abc: f9000bf7     	str	x23, [sp, #0x10]
    4ac0: a90257f6     	stp	x22, x21, [sp, #0x20]
    4ac4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    4ac8: 910003fd     	mov	x29, sp
    4acc: f9400413     	ldr	x19, [x0, #0x8]
    4ad0: b4000453     	cbz	x19, 0x4b58 <.text+0x3b58>
    4ad4: f9401274     	ldr	x20, [x19, #0x20]
    4ad8: b40005d4     	cbz	x20, 0x4b90 <.text+0x3b90>
    4adc: f9401295     	ldr	x21, [x20, #0x20]
    4ae0: b4000755     	cbz	x21, 0x4bc8 <.text+0x3bc8>
    4ae4: b9402a68     	ldr	w8, [x19, #0x28]
    4ae8: b0000076     	adrp	x22, 0x11000
    4aec: b94a9ac9     	ldr	w9, [x22, #0xa98]
    4af0: 7100051f     	cmp	w8, #0x1
    4af4: 1a9f17e8     	cset	w8, eq
    4af8: d37df117     	lsl	x23, x8, #3
    4afc: 350000a9     	cbnz	w9, 0x4b10 <.text+0x3b10>
    4b00: f9404288     	ldr	x8, [x20, #0x80]
    4b04: a9402500     	ldp	x0, x9, [x8]
    4b08: f9400128     	ldr	x8, [x9]
    4b0c: d63f0100     	blr	x8
    4b10: f8776aa8     	ldr	x8, [x21, x23]
    4b14: f9000668     	str	x8, [x19, #0x8]
    4b18: f8776aa8     	ldr	x8, [x21, x23]
    4b1c: b4000048     	cbz	x8, 0x4b24 <.text+0x3b24>
    4b20: f9000113     	str	x19, [x8]
    4b24: f8376ab3     	str	x19, [x21, x23]
    4b28: b94a9ac8     	ldr	w8, [x22, #0xa98]
    4b2c: 350000a8     	cbnz	w8, 0x4b40 <.text+0x3b40>
    4b30: f9404288     	ldr	x8, [x20, #0x80]
    4b34: a9402500     	ldp	x0, x9, [x8]
    4b38: f9400528     	ldr	x8, [x9, #0x8]
    4b3c: d63f0100     	blr	x8
    4b40: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    4b44: 2a1f03e0     	mov	w0, wzr
    4b48: a94257f6     	ldp	x22, x21, [sp, #0x20]
    4b4c: f9400bf7     	ldr	x23, [sp, #0x10]
    4b50: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    4b54: d65f03c0     	ret
    4b58: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4b5c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4b60: 913db821     	add	x1, x1, #0xf6e
    4b64: 2a1f03e2     	mov	w2, wzr
    4b68: 2a1f03e3     	mov	w3, wzr
    4b6c: 2a1f03e4     	mov	w4, wzr
    4b70: 97fff3e2     	bl	0x1af8 <.text+0xaf8>
    4b74: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4b78: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4b7c: 91328c00     	add	x0, x0, #0xca3
    4b80: 52801a01     	mov	w1, #0xd0               // =208
    4b84: 913d8042     	add	x2, x2, #0xf60
    4b88: 97fff41c     	bl	0x1bf8 <.text+0xbf8>
    4b8c: 14000000     	b	0x4b8c <.text+0x3b8c>
    4b90: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4b94: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4b98: 913db821     	add	x1, x1, #0xf6e
    4b9c: 2a1f03e2     	mov	w2, wzr
    4ba0: 2a1f03e3     	mov	w3, wzr
    4ba4: 2a1f03e4     	mov	w4, wzr
    4ba8: 97fff3d4     	bl	0x1af8 <.text+0xaf8>
    4bac: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4bb0: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4bb4: 91328c00     	add	x0, x0, #0xca3
    4bb8: 52801a21     	mov	w1, #0xd1               // =209
    4bbc: 913d8042     	add	x2, x2, #0xf60
    4bc0: 97fff40e     	bl	0x1bf8 <.text+0xbf8>
    4bc4: 14000000     	b	0x4bc4 <.text+0x3bc4>
    4bc8: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4bcc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4bd0: 913db821     	add	x1, x1, #0xf6e
    4bd4: 2a1f03e2     	mov	w2, wzr
    4bd8: 2a1f03e3     	mov	w3, wzr
    4bdc: 2a1f03e4     	mov	w4, wzr
    4be0: 97fff3c6     	bl	0x1af8 <.text+0xaf8>
    4be4: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4be8: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4bec: 91328c00     	add	x0, x0, #0xca3
    4bf0: 52801a41     	mov	w1, #0xd2               // =210
    4bf4: 913d8042     	add	x2, x2, #0xf60
    4bf8: 97fff400     	bl	0x1bf8 <.text+0xbf8>
    4bfc: 14000000     	b	0x4bfc <.text+0x3bfc>
    4c00: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    4c04: f9000bf7     	str	x23, [sp, #0x10]
    4c08: a90257f6     	stp	x22, x21, [sp, #0x20]
    4c0c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    4c10: 910003fd     	mov	x29, sp
    4c14: f9400413     	ldr	x19, [x0, #0x8]
    4c18: b4000433     	cbz	x19, 0x4c9c <.text+0x3c9c>
    4c1c: f9401276     	ldr	x22, [x19, #0x20]
    4c20: b40005b6     	cbz	x22, 0x4cd4 <.text+0x3cd4>
    4c24: f94012c8     	ldr	x8, [x22, #0x20]
    4c28: b4000728     	cbz	x8, 0x4d0c <.text+0x3d0c>
    4c2c: f9400515     	ldr	x21, [x8, #0x8]
    4c30: b40008b5     	cbz	x21, 0x4d44 <.text+0x3d44>
    4c34: b0000077     	adrp	x23, 0x11000
    4c38: b94a9ae8     	ldr	w8, [x23, #0xa98]
    4c3c: 350000a8     	cbnz	w8, 0x4c50 <.text+0x3c50>
    4c40: f94042c8     	ldr	x8, [x22, #0x80]
    4c44: a9402500     	ldp	x0, x9, [x8]
    4c48: f9400128     	ldr	x8, [x9]
    4c4c: d63f0100     	blr	x8
    4c50: b9402a68     	ldr	w8, [x19, #0x28]
    4c54: 7100051f     	cmp	w8, #0x1
    4c58: 54000921     	b.ne	0x4d7c <.text+0x3d7c>
    4c5c: f94012c8     	ldr	x8, [x22, #0x20]
    4c60: f9400114     	ldr	x20, [x8]
    4c64: b4000c74     	cbz	x20, 0x4df0 <.text+0x3df0>
    4c68: 52800915     	mov	w21, #0x48              // =72
    4c6c: b9402a88     	ldr	w8, [x20, #0x28]
    4c70: 51000d08     	sub	w8, w8, #0x3
    4c74: 7100091f     	cmp	w8, #0x2
    4c78: 540000c8     	b.hi	0x4c90 <.text+0x3c90>
    4c7c: a9438268     	ldp	x8, x0, [x19, #0x38]
    4c80: 52800021     	mov	w1, #0x1                // =1
    4c84: aa1403e2     	mov	x2, x20
    4c88: 2a1503e3     	mov	w3, w21
    4c8c: d63f0100     	blr	x8
    4c90: f9400694     	ldr	x20, [x20, #0x8]
    4c94: b5fffed4     	cbnz	x20, 0x4c6c <.text+0x3c6c>
    4c98: 14000056     	b	0x4df0 <.text+0x3df0>
    4c9c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4ca0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4ca4: 913db821     	add	x1, x1, #0xf6e
    4ca8: 2a1f03e2     	mov	w2, wzr
    4cac: 2a1f03e3     	mov	w3, wzr
    4cb0: 2a1f03e4     	mov	w4, wzr
    4cb4: 97fff391     	bl	0x1af8 <.text+0xaf8>
    4cb8: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4cbc: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4cc0: 91328c00     	add	x0, x0, #0xca3
    4cc4: 52800ac1     	mov	w1, #0x56               // =86
    4cc8: 913d8042     	add	x2, x2, #0xf60
    4ccc: 97fff3cb     	bl	0x1bf8 <.text+0xbf8>
    4cd0: 14000000     	b	0x4cd0 <.text+0x3cd0>
    4cd4: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4cd8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4cdc: 913db821     	add	x1, x1, #0xf6e
    4ce0: 2a1f03e2     	mov	w2, wzr
    4ce4: 2a1f03e3     	mov	w3, wzr
    4ce8: 2a1f03e4     	mov	w4, wzr
    4cec: 97fff383     	bl	0x1af8 <.text+0xaf8>
    4cf0: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4cf4: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4cf8: 91328c00     	add	x0, x0, #0xca3
    4cfc: 52800ae1     	mov	w1, #0x57               // =87
    4d00: 913d8042     	add	x2, x2, #0xf60
    4d04: 97fff3bd     	bl	0x1bf8 <.text+0xbf8>
    4d08: 14000000     	b	0x4d08 <.text+0x3d08>
    4d0c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4d10: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4d14: 913db821     	add	x1, x1, #0xf6e
    4d18: 2a1f03e2     	mov	w2, wzr
    4d1c: 2a1f03e3     	mov	w3, wzr
    4d20: 2a1f03e4     	mov	w4, wzr
    4d24: 97fff375     	bl	0x1af8 <.text+0xaf8>
    4d28: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4d2c: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4d30: 91328c00     	add	x0, x0, #0xca3
    4d34: 52800b01     	mov	w1, #0x58               // =88
    4d38: 913d8042     	add	x2, x2, #0xf60
    4d3c: 97fff3af     	bl	0x1bf8 <.text+0xbf8>
    4d40: 14000000     	b	0x4d40 <.text+0x3d40>
    4d44: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4d48: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4d4c: 913db821     	add	x1, x1, #0xf6e
    4d50: 2a1f03e2     	mov	w2, wzr
    4d54: 2a1f03e3     	mov	w3, wzr
    4d58: 2a1f03e4     	mov	w4, wzr
    4d5c: 97fff367     	bl	0x1af8 <.text+0xaf8>
    4d60: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4d64: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4d68: 91328c00     	add	x0, x0, #0xca3
    4d6c: 52800b21     	mov	w1, #0x59               // =89
    4d70: 913d8042     	add	x2, x2, #0xf60
    4d74: 97fff3a1     	bl	0x1bf8 <.text+0xbf8>
    4d78: 14000000     	b	0x4d78 <.text+0x3d78>
    4d7c: 12003d08     	and	w8, w8, #0xffff
    4d80: 51001908     	sub	w8, w8, #0x6
    4d84: 31000d1f     	cmn	w8, #0x3
    4d88: 540001e2     	b.hs	0x4dc4 <.text+0x3dc4>
    4d8c: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4d90: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4d94: 913db821     	add	x1, x1, #0xf6e
    4d98: 2a1f03e2     	mov	w2, wzr
    4d9c: 2a1f03e3     	mov	w3, wzr
    4da0: 2a1f03e4     	mov	w4, wzr
    4da4: 97fff355     	bl	0x1af8 <.text+0xaf8>
    4da8: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4dac: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4db0: 91328c00     	add	x0, x0, #0xca3
    4db4: 52800fa1     	mov	w1, #0x7d               // =125
    4db8: 913d8042     	add	x2, x2, #0xf60
    4dbc: 97fff38f     	bl	0x1bf8 <.text+0xbf8>
    4dc0: 14000000     	b	0x4dc0 <.text+0x3dc0>
    4dc4: 52800914     	mov	w20, #0x48              // =72
    4dc8: b9402aa8     	ldr	w8, [x21, #0x28]
    4dcc: 7100051f     	cmp	w8, #0x1
    4dd0: 540000c1     	b.ne	0x4de8 <.text+0x3de8>
    4dd4: a94382a8     	ldp	x8, x0, [x21, #0x38]
    4dd8: 52800021     	mov	w1, #0x1                // =1
    4ddc: aa1303e2     	mov	x2, x19
    4de0: 2a1403e3     	mov	w3, w20
    4de4: d63f0100     	blr	x8
    4de8: f94006b5     	ldr	x21, [x21, #0x8]
    4dec: b5fffef5     	cbnz	x21, 0x4dc8 <.text+0x3dc8>
    4df0: b94a9ae8     	ldr	w8, [x23, #0xa98]
    4df4: 350000a8     	cbnz	w8, 0x4e08 <.text+0x3e08>
    4df8: f94042c8     	ldr	x8, [x22, #0x80]
    4dfc: a9402500     	ldp	x0, x9, [x8]
    4e00: f9400528     	ldr	x8, [x9, #0x8]
    4e04: d63f0100     	blr	x8
    4e08: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    4e0c: 2a1f03e0     	mov	w0, wzr
    4e10: a94257f6     	ldp	x22, x21, [sp, #0x20]
    4e14: f9400bf7     	ldr	x23, [sp, #0x10]
    4e18: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    4e1c: d65f03c0     	ret
    4e20: 17fffda5     	b	0x44b4 <.text+0x34b4>
    4e24: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    4e28: f9000bf5     	str	x21, [sp, #0x10]
    4e2c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    4e30: 910003fd     	mov	x29, sp
    4e34: b40013c0     	cbz	x0, 0x50ac <.text+0x40ac>
    4e38: f9401014     	ldr	x20, [x0, #0x20]
    4e3c: aa0003f3     	mov	x19, x0
    4e40: b4000254     	cbz	x20, 0x4e88 <.text+0x3e88>
    4e44: f9400289     	ldr	x9, [x20]
    4e48: b0000068     	adrp	x8, 0x11000
    4e4c: f9400a64     	ldr	x4, [x19, #0x10]
    4e50: d0000043     	adrp	x3, 0xe000 <.text+0xd000>
    4e54: 9136b863     	add	x3, x3, #0xdae
    4e58: 52800041     	mov	w1, #0x2                // =2
    4e5c: f9450d00     	ldr	x0, [x8, #0xa18]
    4e60: 52800062     	mov	w2, #0x3                // =3
    4e64: f9400125     	ldr	x5, [x9]
    4e68: 9400225e     	bl	0xd7e0 <.text+0xc7e0>
    4e6c: b0000075     	adrp	x21, 0x11000
    4e70: b94a9aa8     	ldr	w8, [x21, #0xa98]
    4e74: 34000268     	cbz	w8, 0x4ec0 <.text+0x3ec0>
    4e78: b9402a68     	ldr	w8, [x19, #0x28]
    4e7c: 32010108     	orr	w8, w8, #0x80000000
    4e80: b9002a68     	str	w8, [x19, #0x28]
    4e84: 1400001c     	b	0x4ef4 <.text+0x3ef4>
    4e88: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4e8c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4e90: 913db821     	add	x1, x1, #0xf6e
    4e94: 2a1f03e2     	mov	w2, wzr
    4e98: 2a1f03e3     	mov	w3, wzr
    4e9c: 2a1f03e4     	mov	w4, wzr
    4ea0: 97fff316     	bl	0x1af8 <.text+0xaf8>
    4ea4: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4ea8: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4eac: 91328c00     	add	x0, x0, #0xca3
    4eb0: 528058c1     	mov	w1, #0x2c6              // =710
    4eb4: 913d8042     	add	x2, x2, #0xf60
    4eb8: 97fff350     	bl	0x1bf8 <.text+0xbf8>
    4ebc: 14000000     	b	0x4ebc <.text+0x3ebc>
    4ec0: f9404288     	ldr	x8, [x20, #0x80]
    4ec4: a9402500     	ldp	x0, x9, [x8]
    4ec8: f9400128     	ldr	x8, [x9]
    4ecc: d63f0100     	blr	x8
    4ed0: b9402a68     	ldr	w8, [x19, #0x28]
    4ed4: b94a9aa9     	ldr	w9, [x21, #0xa98]
    4ed8: 32010108     	orr	w8, w8, #0x80000000
    4edc: b9002a68     	str	w8, [x19, #0x28]
    4ee0: 350000a9     	cbnz	w9, 0x4ef4 <.text+0x3ef4>
    4ee4: f9404288     	ldr	x8, [x20, #0x80]
    4ee8: a9402500     	ldp	x0, x9, [x8]
    4eec: f9400528     	ldr	x8, [x9, #0x8]
    4ef0: d63f0100     	blr	x8
    4ef4: b0000075     	adrp	x21, 0x11000
    4ef8: 910063a1     	add	x1, x29, #0x18
    4efc: f9451aa0     	ldr	x0, [x21, #0xa30]
    4f00: 94002016     	bl	0xcf58 <.text+0xbf58>
    4f04: 340001e0     	cbz	w0, 0x4f40 <.text+0x3f40>
    4f08: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4f0c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4f10: 913db821     	add	x1, x1, #0xf6e
    4f14: 2a1f03e2     	mov	w2, wzr
    4f18: 2a1f03e3     	mov	w3, wzr
    4f1c: 2a1f03e4     	mov	w4, wzr
    4f20: 97fff2f6     	bl	0x1af8 <.text+0xaf8>
    4f24: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4f28: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4f2c: 91328c00     	add	x0, x0, #0xca3
    4f30: 52805a41     	mov	w1, #0x2d2              // =722
    4f34: 913d8042     	add	x2, x2, #0xf60
    4f38: 97fff330     	bl	0x1bf8 <.text+0xbf8>
    4f3c: 14000000     	b	0x4f3c <.text+0x3f3c>
    4f40: f9400fa8     	ldr	x8, [x29, #0x18]
    4f44: b4000b48     	cbz	x8, 0x50ac <.text+0x40ac>
    4f48: b0000009     	adrp	x9, 0x5000 <.text+0x4000>
    4f4c: 9102f129     	add	x9, x9, #0xbc
    4f50: f9000109     	str	x9, [x8]
    4f54: f9400fa1     	ldr	x1, [x29, #0x18]
    4f58: f9000433     	str	x19, [x1, #0x8]
    4f5c: f9451aa0     	ldr	x0, [x21, #0xa30]
    4f60: 94001ffa     	bl	0xcf48 <.text+0xbf48>
    4f64: 340001e0     	cbz	w0, 0x4fa0 <.text+0x3fa0>
    4f68: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4f6c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4f70: 913db821     	add	x1, x1, #0xf6e
    4f74: 2a1f03e2     	mov	w2, wzr
    4f78: 2a1f03e3     	mov	w3, wzr
    4f7c: 2a1f03e4     	mov	w4, wzr
    4f80: 97fff2de     	bl	0x1af8 <.text+0xaf8>
    4f84: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4f88: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    4f8c: 91328c00     	add	x0, x0, #0xca3
    4f90: 52805ae1     	mov	w1, #0x2d7              // =727
    4f94: 913d8042     	add	x2, x2, #0xf60
    4f98: 97fff318     	bl	0x1bf8 <.text+0xbf8>
    4f9c: 14000000     	b	0x4f9c <.text+0x3f9c>
    4fa0: 79405268     	ldrh	w8, [x19, #0x28]
    4fa4: 51000d08     	sub	w8, w8, #0x3
    4fa8: 7100091f     	cmp	w8, #0x2
    4fac: 54000808     	b.hi	0x50ac <.text+0x40ac>
    4fb0: f9401288     	ldr	x8, [x20, #0x20]
    4fb4: b4000308     	cbz	x8, 0x5014 <.text+0x4014>
    4fb8: 91004100     	add	x0, x8, #0x10
    4fbc: 94002085     	bl	0xd1d0 <.text+0xc1d0>
    4fc0: f9401288     	ldr	x8, [x20, #0x20]
    4fc4: b9401508     	ldr	w8, [x8, #0x14]
    4fc8: 34000728     	cbz	w8, 0x50ac <.text+0x40ac>
    4fcc: f9451aa0     	ldr	x0, [x21, #0xa30]
    4fd0: 910063a1     	add	x1, x29, #0x18
    4fd4: 94001fe1     	bl	0xcf58 <.text+0xbf58>
    4fd8: 340003a0     	cbz	w0, 0x504c <.text+0x404c>
    4fdc: b0000041     	adrp	x1, 0xd000 <.text+0xc000>
    4fe0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    4fe4: 913db821     	add	x1, x1, #0xf6e
    4fe8: 2a1f03e2     	mov	w2, wzr
    4fec: 2a1f03e3     	mov	w3, wzr
    4ff0: 2a1f03e4     	mov	w4, wzr
    4ff4: 97fff2c1     	bl	0x1af8 <.text+0xaf8>
    4ff8: d0000040     	adrp	x0, 0xe000 <.text+0xd000>
    4ffc: b0000042     	adrp	x2, 0xd000 <.text+0xc000>
    5000: 91328c00     	add	x0, x0, #0xca3
    5004: 52805ca1     	mov	w1, #0x2e5              // =741
    5008: 913d8042     	add	x2, x2, #0xf60
    500c: 97fff2fb     	bl	0x1bf8 <.text+0xbf8>
    5010: 14000000     	b	0x5010 <.text+0x4010>
    5014: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5018: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    501c: 913db821     	add	x1, x1, #0xf6e
    5020: 2a1f03e2     	mov	w2, wzr
    5024: 2a1f03e3     	mov	w3, wzr
    5028: 2a1f03e4     	mov	w4, wzr
    502c: 97fff2b3     	bl	0x1af8 <.text+0xaf8>
    5030: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5034: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5038: 91328c00     	add	x0, x0, #0xca3
    503c: 52805be1     	mov	w1, #0x2df              // =735
    5040: 913d8042     	add	x2, x2, #0xf60
    5044: 97fff2ed     	bl	0x1bf8 <.text+0xbf8>
    5048: 14000000     	b	0x5048 <.text+0x4048>
    504c: f9400fa8     	ldr	x8, [x29, #0x18]
    5050: b40002e8     	cbz	x8, 0x50ac <.text+0x40ac>
    5054: f0ffffe9     	adrp	x9, 0x4000 <.text+0x3000>
    5058: 91300129     	add	x9, x9, #0xc00
    505c: f9000109     	str	x9, [x8]
    5060: f9400fa1     	ldr	x1, [x29, #0x18]
    5064: f9000433     	str	x19, [x1, #0x8]
    5068: f9451aa0     	ldr	x0, [x21, #0xa30]
    506c: 94001fb7     	bl	0xcf48 <.text+0xbf48>
    5070: 340001e0     	cbz	w0, 0x50ac <.text+0x40ac>
    5074: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5078: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    507c: 913db821     	add	x1, x1, #0xf6e
    5080: 2a1f03e2     	mov	w2, wzr
    5084: 2a1f03e3     	mov	w3, wzr
    5088: 2a1f03e4     	mov	w4, wzr
    508c: 97fff29b     	bl	0x1af8 <.text+0xaf8>
    5090: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5094: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5098: 91328c00     	add	x0, x0, #0xca3
    509c: 52805d41     	mov	w1, #0x2ea              // =746
    50a0: 913d8042     	add	x2, x2, #0xf60
    50a4: 97fff2d5     	bl	0x1bf8 <.text+0xbf8>
    50a8: 14000000     	b	0x50a8 <.text+0x40a8>
    50ac: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    50b0: f9400bf5     	ldr	x21, [sp, #0x10]
    50b4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    50b8: d65f03c0     	ret
    50bc: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    50c0: f9000bf7     	str	x23, [sp, #0x10]
    50c4: a90257f6     	stp	x22, x21, [sp, #0x20]
    50c8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    50cc: 910003fd     	mov	x29, sp
    50d0: f9400413     	ldr	x19, [x0, #0x8]
    50d4: b40001d3     	cbz	x19, 0x510c <.text+0x410c>
    50d8: f9401274     	ldr	x20, [x19, #0x20]
    50dc: b4000614     	cbz	x20, 0x519c <.text+0x419c>
    50e0: f9401295     	ldr	x21, [x20, #0x20]
    50e4: b4000515     	cbz	x21, 0x5184 <.text+0x4184>
    50e8: b9402a68     	ldr	w8, [x19, #0x28]
    50ec: 7100051f     	cmp	w8, #0x1
    50f0: 1a9f17f6     	cset	w22, eq
    50f4: f8765aa9     	ldr	x9, [x21, w22, uxtw #3]
    50f8: f100013f     	cmp	x9, #0x0
    50fc: fa531124     	ccmp	x9, x19, #0x4, ne
    5100: 54000220     	b.eq	0x5144 <.text+0x4144>
    5104: f9400529     	ldr	x9, [x9, #0x8]
    5108: 17fffffc     	b	0x50f8 <.text+0x40f8>
    510c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5110: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5114: 913db821     	add	x1, x1, #0xf6e
    5118: 2a1f03e2     	mov	w2, wzr
    511c: 2a1f03e3     	mov	w3, wzr
    5120: 2a1f03e4     	mov	w4, wzr
    5124: 97fff275     	bl	0x1af8 <.text+0xaf8>
    5128: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    512c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5130: 91328c00     	add	x0, x0, #0xca3
    5134: 52803321     	mov	w1, #0x199              // =409
    5138: 913d8042     	add	x2, x2, #0xf60
    513c: 97fff2af     	bl	0x1bf8 <.text+0xbf8>
    5140: 14000000     	b	0x5140 <.text+0x4140>
    5144: b4000209     	cbz	x9, 0x5184 <.text+0x4184>
    5148: 37f80468     	tbnz	w8, #0x1f, 0x51d4 <.text+0x41d4>
    514c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5150: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5154: 913db821     	add	x1, x1, #0xf6e
    5158: 2a1f03e2     	mov	w2, wzr
    515c: 2a1f03e3     	mov	w3, wzr
    5160: 2a1f03e4     	mov	w4, wzr
    5164: 97fff265     	bl	0x1af8 <.text+0xaf8>
    5168: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    516c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5170: 91328c00     	add	x0, x0, #0xca3
    5174: 52803521     	mov	w1, #0x1a9              // =425
    5178: 913d8042     	add	x2, x2, #0xf60
    517c: 97fff29f     	bl	0x1bf8 <.text+0xbf8>
    5180: 14000000     	b	0x5180 <.text+0x4180>
    5184: 12800000     	mov	w0, #-0x1               // =-1
    5188: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    518c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    5190: f9400bf7     	ldr	x23, [sp, #0x10]
    5194: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    5198: d65f03c0     	ret
    519c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    51a0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    51a4: 913db821     	add	x1, x1, #0xf6e
    51a8: 2a1f03e2     	mov	w2, wzr
    51ac: 2a1f03e3     	mov	w3, wzr
    51b0: 2a1f03e4     	mov	w4, wzr
    51b4: 97fff251     	bl	0x1af8 <.text+0xaf8>
    51b8: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    51bc: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    51c0: 91328c00     	add	x0, x0, #0xca3
    51c4: 52803341     	mov	w1, #0x19a              // =410
    51c8: 913d8042     	add	x2, x2, #0xf60
    51cc: 97fff28b     	bl	0x1bf8 <.text+0xbf8>
    51d0: 14000000     	b	0x51d0 <.text+0x41d0>
    51d4: 90000077     	adrp	x23, 0x11000
    51d8: b94a9ae8     	ldr	w8, [x23, #0xa98]
    51dc: 350000a8     	cbnz	w8, 0x51f0 <.text+0x41f0>
    51e0: f9404288     	ldr	x8, [x20, #0x80]
    51e4: a9402500     	ldp	x0, x9, [x8]
    51e8: f9400128     	ldr	x8, [x9]
    51ec: d63f0100     	blr	x8
    51f0: f9400269     	ldr	x9, [x19]
    51f4: d37df2c8     	lsl	x8, x22, #3
    51f8: b4000069     	cbz	x9, 0x5204 <.text+0x4204>
    51fc: f940066a     	ldr	x10, [x19, #0x8]
    5200: f900052a     	str	x10, [x9, #0x8]
    5204: f9400669     	ldr	x9, [x19, #0x8]
    5208: b4000069     	cbz	x9, 0x5214 <.text+0x4214>
    520c: f940026a     	ldr	x10, [x19]
    5210: f900012a     	str	x10, [x9]
    5214: f8686aa9     	ldr	x9, [x21, x8]
    5218: eb09027f     	cmp	x19, x9
    521c: 54000061     	b.ne	0x5228 <.text+0x4228>
    5220: f9400669     	ldr	x9, [x19, #0x8]
    5224: f8286aa9     	str	x9, [x21, x8]
    5228: b94a9ae8     	ldr	w8, [x23, #0xa98]
    522c: 350000a8     	cbnz	w8, 0x5240 <.text+0x4240>
    5230: f9404288     	ldr	x8, [x20, #0x80]
    5234: a9402500     	ldp	x0, x9, [x8]
    5238: f9400528     	ldr	x8, [x9, #0x8]
    523c: d63f0100     	blr	x8
    5240: 90000060     	adrp	x0, 0x11000
    5244: aa1303e1     	mov	x1, x19
    5248: 91242000     	add	x0, x0, #0x908
    524c: 94001e65     	bl	0xcbe0 <.text+0xbbe0>
    5250: 2a1f03e0     	mov	w0, wzr
    5254: 17ffffcd     	b	0x5188 <.text+0x4188>
    5258: d10143ff     	sub	sp, sp, #0x50
    525c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5260: a9025ff8     	stp	x24, x23, [sp, #0x20]
    5264: a90357f6     	stp	x22, x21, [sp, #0x30]
    5268: a9044ff4     	stp	x20, x19, [sp, #0x40]
    526c: 910043fd     	add	x29, sp, #0x10
    5270: b4000320     	cbz	x0, 0x52d4 <.text+0x42d4>
    5274: f9401017     	ldr	x23, [x0, #0x20]
    5278: aa0003f3     	mov	x19, x0
    527c: b4000497     	cbz	x23, 0x530c <.text+0x430c>
    5280: 90000076     	adrp	x22, 0x11000
    5284: 2a0103f5     	mov	w21, w1
    5288: 910023e1     	add	x1, sp, #0x8
    528c: 2a0203f4     	mov	w20, w2
    5290: f9451ac0     	ldr	x0, [x22, #0xa30]
    5294: 94001f31     	bl	0xcf58 <.text+0xbf58>
    5298: 34000560     	cbz	w0, 0x5344 <.text+0x4344>
    529c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    52a0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    52a4: 913db821     	add	x1, x1, #0xf6e
    52a8: 2a1f03e2     	mov	w2, wzr
    52ac: 2a1f03e3     	mov	w3, wzr
    52b0: 2a1f03e4     	mov	w4, wzr
    52b4: 97fff211     	bl	0x1af8 <.text+0xaf8>
    52b8: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    52bc: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    52c0: 91328c00     	add	x0, x0, #0xca3
    52c4: 52807e21     	mov	w1, #0x3f1              // =1009
    52c8: 913d8042     	add	x2, x2, #0xf60
    52cc: 97fff24b     	bl	0x1bf8 <.text+0xbf8>
    52d0: 14000000     	b	0x52d0 <.text+0x42d0>
    52d4: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    52d8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    52dc: 913db821     	add	x1, x1, #0xf6e
    52e0: 2a1f03e2     	mov	w2, wzr
    52e4: 2a1f03e3     	mov	w3, wzr
    52e8: 2a1f03e4     	mov	w4, wzr
    52ec: 97fff203     	bl	0x1af8 <.text+0xaf8>
    52f0: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    52f4: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    52f8: 91328c00     	add	x0, x0, #0xca3
    52fc: 52807dc1     	mov	w1, #0x3ee              // =1006
    5300: 913d8042     	add	x2, x2, #0xf60
    5304: 97fff23d     	bl	0x1bf8 <.text+0xbf8>
    5308: 14000000     	b	0x5308 <.text+0x4308>
    530c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5310: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5314: 913db821     	add	x1, x1, #0xf6e
    5318: 2a1f03e2     	mov	w2, wzr
    531c: 2a1f03e3     	mov	w3, wzr
    5320: 2a1f03e4     	mov	w4, wzr
    5324: 97fff1f5     	bl	0x1af8 <.text+0xaf8>
    5328: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    532c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5330: 91328c00     	add	x0, x0, #0xca3
    5334: 52807de1     	mov	w1, #0x3ef              // =1007
    5338: 913d8042     	add	x2, x2, #0xf60
    533c: 97fff22f     	bl	0x1bf8 <.text+0xbf8>
    5340: 14000000     	b	0x5340 <.text+0x4340>
    5344: f94007e8     	ldr	x8, [sp, #0x8]
    5348: b4000bc8     	cbz	x8, 0x54c0 <.text+0x44c0>
    534c: 90000009     	adrp	x9, 0x5000 <.text+0x4000>
    5350: 90000078     	adrp	x24, 0x11000
    5354: 91136129     	add	x9, x9, #0x4d8
    5358: f9000109     	str	x9, [x8]
    535c: f94007e1     	ldr	x1, [sp, #0x8]
    5360: b94a9b08     	ldr	w8, [x24, #0xa98]
    5364: f9000433     	str	x19, [x1, #0x8]
    5368: 29025035     	stp	w21, w20, [x1, #0x10]
    536c: 340000c8     	cbz	w8, 0x5384 <.text+0x4384>
    5370: b94036e8     	ldr	w8, [x23, #0x34]
    5374: b9001828     	str	w8, [x1, #0x18]
    5378: b9406ee8     	ldr	w8, [x23, #0x6c]
    537c: b9001c28     	str	w8, [x1, #0x1c]
    5380: 14000011     	b	0x53c4 <.text+0x43c4>
    5384: f9403ee8     	ldr	x8, [x23, #0x78]
    5388: a9402500     	ldp	x0, x9, [x8]
    538c: f9400128     	ldr	x8, [x9]
    5390: d63f0100     	blr	x8
    5394: f94007e1     	ldr	x1, [sp, #0x8]
    5398: b94036e8     	ldr	w8, [x23, #0x34]
    539c: b94a9b09     	ldr	w9, [x24, #0xa98]
    53a0: b9001828     	str	w8, [x1, #0x18]
    53a4: b9406ee8     	ldr	w8, [x23, #0x6c]
    53a8: b9001c28     	str	w8, [x1, #0x1c]
    53ac: 350000c9     	cbnz	w9, 0x53c4 <.text+0x43c4>
    53b0: f9403ee8     	ldr	x8, [x23, #0x78]
    53b4: a9402500     	ldp	x0, x9, [x8]
    53b8: f9400528     	ldr	x8, [x9, #0x8]
    53bc: d63f0100     	blr	x8
    53c0: f94007e1     	ldr	x1, [sp, #0x8]
    53c4: f9451ac0     	ldr	x0, [x22, #0xa30]
    53c8: 94001ee0     	bl	0xcf48 <.text+0xbf48>
    53cc: 340001e0     	cbz	w0, 0x5408 <.text+0x4408>
    53d0: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    53d4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    53d8: 913db821     	add	x1, x1, #0xf6e
    53dc: 2a1f03e2     	mov	w2, wzr
    53e0: 2a1f03e3     	mov	w3, wzr
    53e4: 2a1f03e4     	mov	w4, wzr
    53e8: 97fff1c4     	bl	0x1af8 <.text+0xaf8>
    53ec: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    53f0: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    53f4: 91328c00     	add	x0, x0, #0xca3
    53f8: 913d8042     	add	x2, x2, #0xf60
    53fc: 52807fc1     	mov	w1, #0x3fe              // =1022
    5400: 97fff1fe     	bl	0x1bf8 <.text+0xbf8>
    5404: 14000000     	b	0x5404 <.text+0x4404>
    5408: f9401268     	ldr	x8, [x19, #0x20]
    540c: f9401108     	ldr	x8, [x8, #0x20]
    5410: b9401508     	ldr	w8, [x8, #0x14]
    5414: 34000568     	cbz	w8, 0x54c0 <.text+0x44c0>
    5418: f9451ac0     	ldr	x0, [x22, #0xa30]
    541c: 910023e1     	add	x1, sp, #0x8
    5420: 94001ece     	bl	0xcf58 <.text+0xbf58>
    5424: 340001e0     	cbz	w0, 0x5460 <.text+0x4460>
    5428: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    542c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5430: 913db821     	add	x1, x1, #0xf6e
    5434: 2a1f03e2     	mov	w2, wzr
    5438: 2a1f03e3     	mov	w3, wzr
    543c: 2a1f03e4     	mov	w4, wzr
    5440: 97fff1ae     	bl	0x1af8 <.text+0xaf8>
    5444: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5448: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    544c: 91328c00     	add	x0, x0, #0xca3
    5450: 52808061     	mov	w1, #0x403              // =1027
    5454: 913d8042     	add	x2, x2, #0xf60
    5458: 97fff1e8     	bl	0x1bf8 <.text+0xbf8>
    545c: 14000000     	b	0x545c <.text+0x445c>
    5460: f94007e8     	ldr	x8, [sp, #0x8]
    5464: b40002e8     	cbz	x8, 0x54c0 <.text+0x44c0>
    5468: f0ffffe9     	adrp	x9, 0x4000 <.text+0x3000>
    546c: 91300129     	add	x9, x9, #0xc00
    5470: f9000109     	str	x9, [x8]
    5474: f94007e1     	ldr	x1, [sp, #0x8]
    5478: f9000433     	str	x19, [x1, #0x8]
    547c: f9451ac0     	ldr	x0, [x22, #0xa30]
    5480: 94001eb2     	bl	0xcf48 <.text+0xbf48>
    5484: 340001e0     	cbz	w0, 0x54c0 <.text+0x44c0>
    5488: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    548c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5490: 913db821     	add	x1, x1, #0xf6e
    5494: 2a1f03e2     	mov	w2, wzr
    5498: 2a1f03e3     	mov	w3, wzr
    549c: 2a1f03e4     	mov	w4, wzr
    54a0: 97fff196     	bl	0x1af8 <.text+0xaf8>
    54a4: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    54a8: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    54ac: 91328c00     	add	x0, x0, #0xca3
    54b0: 52808101     	mov	w1, #0x408              // =1032
    54b4: 913d8042     	add	x2, x2, #0xf60
    54b8: 97fff1d0     	bl	0x1bf8 <.text+0xbf8>
    54bc: 14000000     	b	0x54bc <.text+0x44bc>
    54c0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    54c4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    54c8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    54cc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    54d0: 910143ff     	add	sp, sp, #0x50
    54d4: d65f03c0     	ret
    54d8: d10143ff     	sub	sp, sp, #0x50
    54dc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    54e0: f90013f7     	str	x23, [sp, #0x20]
    54e4: a90357f6     	stp	x22, x21, [sp, #0x30]
    54e8: a9044ff4     	stp	x20, x19, [sp, #0x40]
    54ec: 910043fd     	add	x29, sp, #0x10
    54f0: f9400415     	ldr	x21, [x0, #0x8]
    54f4: b4000435     	cbz	x21, 0x5578 <.text+0x4578>
    54f8: f94012b4     	ldr	x20, [x21, #0x20]
    54fc: b40005b4     	cbz	x20, 0x55b0 <.text+0x45b0>
    5500: 29422408     	ldp	w8, w9, [x0, #0x10]
    5504: aa0003f3     	mov	x19, x0
    5508: 6b08013f     	cmp	w9, w8
    550c: 540006ed     	b.le	0x55e8 <.text+0x45e8>
    5510: 90000076     	adrp	x22, 0x11000
    5514: b94a9ac9     	ldr	w9, [x22, #0xa98]
    5518: 350000e9     	cbnz	w9, 0x5534 <.text+0x4534>
    551c: f9404288     	ldr	x8, [x20, #0x80]
    5520: a9402500     	ldp	x0, x9, [x8]
    5524: f9400128     	ldr	x8, [x9]
    5528: d63f0100     	blr	x8
    552c: b9401268     	ldr	w8, [x19, #0x10]
    5530: b94a9ac9     	ldr	w9, [x22, #0xa98]
    5534: b9402aaa     	ldr	w10, [x21, #0x28]
    5538: b90032a8     	str	w8, [x21, #0x30]
    553c: b9401668     	ldr	w8, [x19, #0x14]
    5540: 3202014a     	orr	w10, w10, #0x40000000
    5544: 290522aa     	stp	w10, w8, [x21, #0x28]
    5548: 350000a9     	cbnz	w9, 0x555c <.text+0x455c>
    554c: f9404288     	ldr	x8, [x20, #0x80]
    5550: a9402500     	ldp	x0, x9, [x8]
    5554: f9400528     	ldr	x8, [x9, #0x8]
    5558: d63f0100     	blr	x8
    555c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    5560: 2a1f03e0     	mov	w0, wzr
    5564: a94357f6     	ldp	x22, x21, [sp, #0x30]
    5568: f94013f7     	ldr	x23, [sp, #0x20]
    556c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5570: 910143ff     	add	sp, sp, #0x50
    5574: d65f03c0     	ret
    5578: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    557c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5580: 913db821     	add	x1, x1, #0xf6e
    5584: 2a1f03e2     	mov	w2, wzr
    5588: 2a1f03e3     	mov	w3, wzr
    558c: 2a1f03e4     	mov	w4, wzr
    5590: 97fff15a     	bl	0x1af8 <.text+0xaf8>
    5594: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5598: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    559c: 91328c00     	add	x0, x0, #0xca3
    55a0: 913d8042     	add	x2, x2, #0xf60
    55a4: 52801f81     	mov	w1, #0xfc               // =252
    55a8: 97fff194     	bl	0x1bf8 <.text+0xbf8>
    55ac: 14000000     	b	0x55ac <.text+0x45ac>
    55b0: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    55b4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    55b8: 913db821     	add	x1, x1, #0xf6e
    55bc: 2a1f03e2     	mov	w2, wzr
    55c0: 2a1f03e3     	mov	w3, wzr
    55c4: 2a1f03e4     	mov	w4, wzr
    55c8: 97fff14c     	bl	0x1af8 <.text+0xaf8>
    55cc: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    55d0: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    55d4: 91328c00     	add	x0, x0, #0xca3
    55d8: 52801fa1     	mov	w1, #0xfd               // =253
    55dc: 913d8042     	add	x2, x2, #0xf60
    55e0: 97fff186     	bl	0x1bf8 <.text+0xbf8>
    55e4: 14000000     	b	0x55e4 <.text+0x45e4>
    55e8: f9400288     	ldr	x8, [x20]
    55ec: 90000076     	adrp	x22, 0x11000
    55f0: 29435e69     	ldp	w9, w23, [x19, #0x18]
    55f4: b94a9aca     	ldr	w10, [x22, #0xa98]
    55f8: f9400108     	ldr	x8, [x8]
    55fc: 29015fe9     	stp	w9, w23, [sp, #0x8]
    5600: f90003e8     	str	x8, [sp]
    5604: 350000aa     	cbnz	w10, 0x5618 <.text+0x4618>
    5608: f9404288     	ldr	x8, [x20, #0x80]
    560c: a9402500     	ldp	x0, x9, [x8]
    5610: f9400128     	ldr	x8, [x9]
    5614: d63f0100     	blr	x8
    5618: b9402aa8     	ldr	w8, [x21, #0x28]
    561c: 37f80248     	tbnz	w8, #0x1f, 0x5664 <.text+0x4664>
    5620: 12017908     	and	w8, w8, #0xbfffffff
    5624: 7100111f     	cmp	w8, #0x4
    5628: 54000241     	b.ne	0x5670 <.text+0x4670>
    562c: b9401268     	ldr	w8, [x19, #0x10]
    5630: 52800081     	mov	w1, #0x4                // =4
    5634: b90032a8     	str	w8, [x21, #0x30]
    5638: b9401669     	ldr	w9, [x19, #0x14]
    563c: 6b0902ff     	cmp	w23, w9
    5640: 290526a1     	stp	w1, w9, [x21, #0x28]
    5644: 5400008b     	b.lt	0x5654 <.text+0x4654>
    5648: 6b0802ff     	cmp	w23, w8
    564c: 540000cd     	b.le	0x5664 <.text+0x4664>
    5650: 52800061     	mov	w1, #0x3                // =3
    5654: a94382a8     	ldp	x8, x0, [x21, #0x38]
    5658: 910003e2     	mov	x2, sp
    565c: 52800203     	mov	w3, #0x10               // =16
    5660: d63f0100     	blr	x8
    5664: b94a9ac8     	ldr	w8, [x22, #0xa98]
    5668: 35fff7a8     	cbnz	w8, 0x555c <.text+0x455c>
    566c: 17ffffb8     	b	0x554c <.text+0x454c>
    5670: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5674: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5678: 913db821     	add	x1, x1, #0xf6e
    567c: 2a1f03e2     	mov	w2, wzr
    5680: 2a1f03e3     	mov	w3, wzr
    5684: 2a1f03e4     	mov	w4, wzr
    5688: 97fff11c     	bl	0x1af8 <.text+0xaf8>
    568c: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5690: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5694: 91328c00     	add	x0, x0, #0xca3
    5698: 52802241     	mov	w1, #0x112              // =274
    569c: 913d8042     	add	x2, x2, #0xf60
    56a0: 97fff156     	bl	0x1bf8 <.text+0xbf8>
    56a4: 14000000     	b	0x56a4 <.text+0x46a4>
    56a8: d10143ff     	sub	sp, sp, #0x50
    56ac: a9017bfd     	stp	x29, x30, [sp, #0x10]
    56b0: a9025ff8     	stp	x24, x23, [sp, #0x20]
    56b4: a90357f6     	stp	x22, x21, [sp, #0x30]
    56b8: a9044ff4     	stp	x20, x19, [sp, #0x40]
    56bc: 910043fd     	add	x29, sp, #0x10
    56c0: b4000320     	cbz	x0, 0x5724 <.text+0x4724>
    56c4: f9401017     	ldr	x23, [x0, #0x20]
    56c8: aa0003f3     	mov	x19, x0
    56cc: b4000497     	cbz	x23, 0x575c <.text+0x475c>
    56d0: 90000076     	adrp	x22, 0x11000
    56d4: 2a0103f5     	mov	w21, w1
    56d8: 910023e1     	add	x1, sp, #0x8
    56dc: 2a0203f4     	mov	w20, w2
    56e0: f9451ac0     	ldr	x0, [x22, #0xa30]
    56e4: 94001e1d     	bl	0xcf58 <.text+0xbf58>
    56e8: 34000560     	cbz	w0, 0x5794 <.text+0x4794>
    56ec: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    56f0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    56f4: 913db821     	add	x1, x1, #0xf6e
    56f8: 2a1f03e2     	mov	w2, wzr
    56fc: 2a1f03e3     	mov	w3, wzr
    5700: 2a1f03e4     	mov	w4, wzr
    5704: 97fff0fd     	bl	0x1af8 <.text+0xaf8>
    5708: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    570c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5710: 91328c00     	add	x0, x0, #0xca3
    5714: 52808621     	mov	w1, #0x431              // =1073
    5718: 913d8042     	add	x2, x2, #0xf60
    571c: 97fff137     	bl	0x1bf8 <.text+0xbf8>
    5720: 14000000     	b	0x5720 <.text+0x4720>
    5724: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5728: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    572c: 913db821     	add	x1, x1, #0xf6e
    5730: 2a1f03e2     	mov	w2, wzr
    5734: 2a1f03e3     	mov	w3, wzr
    5738: 2a1f03e4     	mov	w4, wzr
    573c: 97fff0ef     	bl	0x1af8 <.text+0xaf8>
    5740: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5744: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5748: 91328c00     	add	x0, x0, #0xca3
    574c: 528085c1     	mov	w1, #0x42e              // =1070
    5750: 913d8042     	add	x2, x2, #0xf60
    5754: 97fff129     	bl	0x1bf8 <.text+0xbf8>
    5758: 14000000     	b	0x5758 <.text+0x4758>
    575c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5760: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5764: 913db821     	add	x1, x1, #0xf6e
    5768: 2a1f03e2     	mov	w2, wzr
    576c: 2a1f03e3     	mov	w3, wzr
    5770: 2a1f03e4     	mov	w4, wzr
    5774: 97fff0e1     	bl	0x1af8 <.text+0xaf8>
    5778: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    577c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5780: 91328c00     	add	x0, x0, #0xca3
    5784: 528085e1     	mov	w1, #0x42f              // =1071
    5788: 913d8042     	add	x2, x2, #0xf60
    578c: 97fff11b     	bl	0x1bf8 <.text+0xbf8>
    5790: 14000000     	b	0x5790 <.text+0x4790>
    5794: f94007e8     	ldr	x8, [sp, #0x8]
    5798: b4000bc8     	cbz	x8, 0x5910 <.text+0x4910>
    579c: 90000009     	adrp	x9, 0x5000 <.text+0x4000>
    57a0: 90000078     	adrp	x24, 0x11000
    57a4: 9124a129     	add	x9, x9, #0x928
    57a8: f9000109     	str	x9, [x8]
    57ac: f94007e1     	ldr	x1, [sp, #0x8]
    57b0: b94a9b08     	ldr	w8, [x24, #0xa98]
    57b4: f9000433     	str	x19, [x1, #0x8]
    57b8: 29025434     	stp	w20, w21, [x1, #0x10]
    57bc: 340000c8     	cbz	w8, 0x57d4 <.text+0x47d4>
    57c0: b94036e8     	ldr	w8, [x23, #0x34]
    57c4: b9001828     	str	w8, [x1, #0x18]
    57c8: b9406ee8     	ldr	w8, [x23, #0x6c]
    57cc: b9001c28     	str	w8, [x1, #0x1c]
    57d0: 14000011     	b	0x5814 <.text+0x4814>
    57d4: f9403ee8     	ldr	x8, [x23, #0x78]
    57d8: a9402500     	ldp	x0, x9, [x8]
    57dc: f9400128     	ldr	x8, [x9]
    57e0: d63f0100     	blr	x8
    57e4: f94007e1     	ldr	x1, [sp, #0x8]
    57e8: b94036e8     	ldr	w8, [x23, #0x34]
    57ec: b94a9b09     	ldr	w9, [x24, #0xa98]
    57f0: b9001828     	str	w8, [x1, #0x18]
    57f4: b9406ee8     	ldr	w8, [x23, #0x6c]
    57f8: b9001c28     	str	w8, [x1, #0x1c]
    57fc: 350000c9     	cbnz	w9, 0x5814 <.text+0x4814>
    5800: f9403ee8     	ldr	x8, [x23, #0x78]
    5804: a9402500     	ldp	x0, x9, [x8]
    5808: f9400528     	ldr	x8, [x9, #0x8]
    580c: d63f0100     	blr	x8
    5810: f94007e1     	ldr	x1, [sp, #0x8]
    5814: f9451ac0     	ldr	x0, [x22, #0xa30]
    5818: 94001dcc     	bl	0xcf48 <.text+0xbf48>
    581c: 340001e0     	cbz	w0, 0x5858 <.text+0x4858>
    5820: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5824: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5828: 913db821     	add	x1, x1, #0xf6e
    582c: 2a1f03e2     	mov	w2, wzr
    5830: 2a1f03e3     	mov	w3, wzr
    5834: 2a1f03e4     	mov	w4, wzr
    5838: 97fff0b0     	bl	0x1af8 <.text+0xaf8>
    583c: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5840: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5844: 91328c00     	add	x0, x0, #0xca3
    5848: 528087c1     	mov	w1, #0x43e              // =1086
    584c: 913d8042     	add	x2, x2, #0xf60
    5850: 97fff0ea     	bl	0x1bf8 <.text+0xbf8>
    5854: 14000000     	b	0x5854 <.text+0x4854>
    5858: f9401268     	ldr	x8, [x19, #0x20]
    585c: f9401108     	ldr	x8, [x8, #0x20]
    5860: b9401508     	ldr	w8, [x8, #0x14]
    5864: 34000568     	cbz	w8, 0x5910 <.text+0x4910>
    5868: f9451ac0     	ldr	x0, [x22, #0xa30]
    586c: 910023e1     	add	x1, sp, #0x8
    5870: 94001dba     	bl	0xcf58 <.text+0xbf58>
    5874: 340001e0     	cbz	w0, 0x58b0 <.text+0x48b0>
    5878: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    587c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5880: 913db821     	add	x1, x1, #0xf6e
    5884: 2a1f03e2     	mov	w2, wzr
    5888: 2a1f03e3     	mov	w3, wzr
    588c: 2a1f03e4     	mov	w4, wzr
    5890: 97fff09a     	bl	0x1af8 <.text+0xaf8>
    5894: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5898: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    589c: 91328c00     	add	x0, x0, #0xca3
    58a0: 52808861     	mov	w1, #0x443              // =1091
    58a4: 913d8042     	add	x2, x2, #0xf60
    58a8: 97fff0d4     	bl	0x1bf8 <.text+0xbf8>
    58ac: 14000000     	b	0x58ac <.text+0x48ac>
    58b0: f94007e8     	ldr	x8, [sp, #0x8]
    58b4: b40002e8     	cbz	x8, 0x5910 <.text+0x4910>
    58b8: f0ffffe9     	adrp	x9, 0x4000 <.text+0x3000>
    58bc: 91300129     	add	x9, x9, #0xc00
    58c0: f9000109     	str	x9, [x8]
    58c4: f94007e1     	ldr	x1, [sp, #0x8]
    58c8: f9000433     	str	x19, [x1, #0x8]
    58cc: f9451ac0     	ldr	x0, [x22, #0xa30]
    58d0: 94001d9e     	bl	0xcf48 <.text+0xbf48>
    58d4: 340001e0     	cbz	w0, 0x5910 <.text+0x4910>
    58d8: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    58dc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    58e0: 913db821     	add	x1, x1, #0xf6e
    58e4: 2a1f03e2     	mov	w2, wzr
    58e8: 2a1f03e3     	mov	w3, wzr
    58ec: 2a1f03e4     	mov	w4, wzr
    58f0: 97fff082     	bl	0x1af8 <.text+0xaf8>
    58f4: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    58f8: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    58fc: 91328c00     	add	x0, x0, #0xca3
    5900: 52808901     	mov	w1, #0x448              // =1096
    5904: 913d8042     	add	x2, x2, #0xf60
    5908: 97fff0bc     	bl	0x1bf8 <.text+0xbf8>
    590c: 14000000     	b	0x590c <.text+0x490c>
    5910: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    5914: a94357f6     	ldp	x22, x21, [sp, #0x30]
    5918: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    591c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5920: 910143ff     	add	sp, sp, #0x50
    5924: d65f03c0     	ret
    5928: d10143ff     	sub	sp, sp, #0x50
    592c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    5930: a90357f6     	stp	x22, x21, [sp, #0x30]
    5934: a9044ff4     	stp	x20, x19, [sp, #0x40]
    5938: 910083fd     	add	x29, sp, #0x20
    593c: f9400415     	ldr	x21, [x0, #0x8]
    5940: b4000415     	cbz	x21, 0x59c0 <.text+0x49c0>
    5944: f94012b4     	ldr	x20, [x21, #0x20]
    5948: b4000594     	cbz	x20, 0x59f8 <.text+0x49f8>
    594c: 29422408     	ldp	w8, w9, [x0, #0x10]
    5950: aa0003f3     	mov	x19, x0
    5954: 6b08013f     	cmp	w9, w8
    5958: 540006c9     	b.ls	0x5a30 <.text+0x4a30>
    595c: 90000076     	adrp	x22, 0x11000
    5960: b94a9ac9     	ldr	w9, [x22, #0xa98]
    5964: 350000e9     	cbnz	w9, 0x5980 <.text+0x4980>
    5968: f9404288     	ldr	x8, [x20, #0x80]
    596c: a9402500     	ldp	x0, x9, [x8]
    5970: f9400128     	ldr	x8, [x9]
    5974: d63f0100     	blr	x8
    5978: b9401268     	ldr	w8, [x19, #0x10]
    597c: b94a9ac9     	ldr	w9, [x22, #0xa98]
    5980: b9402aaa     	ldr	w10, [x21, #0x28]
    5984: b90032a8     	str	w8, [x21, #0x30]
    5988: b9401668     	ldr	w8, [x19, #0x14]
    598c: 3202014a     	orr	w10, w10, #0x40000000
    5990: 290522aa     	stp	w10, w8, [x21, #0x28]
    5994: 350000a9     	cbnz	w9, 0x59a8 <.text+0x49a8>
    5998: f9404288     	ldr	x8, [x20, #0x80]
    599c: a9402500     	ldp	x0, x9, [x8]
    59a0: f9400528     	ldr	x8, [x9, #0x8]
    59a4: d63f0100     	blr	x8
    59a8: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    59ac: 2a1f03e0     	mov	w0, wzr
    59b0: a94357f6     	ldp	x22, x21, [sp, #0x30]
    59b4: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    59b8: 910143ff     	add	sp, sp, #0x50
    59bc: d65f03c0     	ret
    59c0: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    59c4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    59c8: 913db821     	add	x1, x1, #0xf6e
    59cc: 2a1f03e2     	mov	w2, wzr
    59d0: 2a1f03e3     	mov	w3, wzr
    59d4: 2a1f03e4     	mov	w4, wzr
    59d8: 97fff048     	bl	0x1af8 <.text+0xaf8>
    59dc: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    59e0: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    59e4: 91328c00     	add	x0, x0, #0xca3
    59e8: 52802941     	mov	w1, #0x14a              // =330
    59ec: 913d8042     	add	x2, x2, #0xf60
    59f0: 97fff082     	bl	0x1bf8 <.text+0xbf8>
    59f4: 14000000     	b	0x59f4 <.text+0x49f4>
    59f8: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    59fc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5a00: 913db821     	add	x1, x1, #0xf6e
    5a04: 2a1f03e2     	mov	w2, wzr
    5a08: 2a1f03e3     	mov	w3, wzr
    5a0c: 2a1f03e4     	mov	w4, wzr
    5a10: 97fff03a     	bl	0x1af8 <.text+0xaf8>
    5a14: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5a18: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5a1c: 91328c00     	add	x0, x0, #0xca3
    5a20: 52802961     	mov	w1, #0x14b              // =331
    5a24: 913d8042     	add	x2, x2, #0xf60
    5a28: 97fff074     	bl	0x1bf8 <.text+0xbf8>
    5a2c: 14000000     	b	0x5a2c <.text+0x4a2c>
    5a30: f9400288     	ldr	x8, [x20]
    5a34: 90000076     	adrp	x22, 0x11000
    5a38: fd400e60     	ldr	d0, [x19, #0x18]
    5a3c: b94a9ac9     	ldr	w9, [x22, #0xa98]
    5a40: f9400108     	ldr	x8, [x8]
    5a44: fd000fe0     	str	d0, [sp, #0x18]
    5a48: f9000be8     	str	x8, [sp, #0x10]
    5a4c: 350000e9     	cbnz	w9, 0x5a68 <.text+0x4a68>
    5a50: f9404288     	ldr	x8, [x20, #0x80]
    5a54: 3d8003e0     	str	q0, [sp]
    5a58: a9402500     	ldp	x0, x9, [x8]
    5a5c: f9400128     	ldr	x8, [x9]
    5a60: d63f0100     	blr	x8
    5a64: 3dc003e0     	ldr	q0, [sp]
    5a68: b9402aa8     	ldr	w8, [x21, #0x28]
    5a6c: 37f80288     	tbnz	w8, #0x1f, 0x5abc <.text+0x4abc>
    5a70: 12017908     	and	w8, w8, #0xbfffffff
    5a74: 7100151f     	cmp	w8, #0x5
    5a78: 54000281     	b.ne	0x5ac8 <.text+0x4ac8>
    5a7c: b9401268     	ldr	w8, [x19, #0x10]
    5a80: 1e26000a     	fmov	w10, s0
    5a84: 528000eb     	mov	w11, #0x7               // =7
    5a88: 528000cc     	mov	w12, #0x6               // =6
    5a8c: 910043e2     	add	x2, sp, #0x10
    5a90: 52800203     	mov	w3, #0x10               // =16
    5a94: b90032a8     	str	w8, [x21, #0x30]
    5a98: b9401669     	ldr	w9, [x19, #0x14]
    5a9c: 6b0a011f     	cmp	w8, w10
    5aa0: 528000a8     	mov	w8, #0x5                // =5
    5aa4: 1a8b256b     	cinc	w11, w11, lo
    5aa8: 6b09015f     	cmp	w10, w9
    5aac: 290526a8     	stp	w8, w9, [x21, #0x28]
    5ab0: a94382aa     	ldp	x10, x0, [x21, #0x38]
    5ab4: 1a8b3181     	csel	w1, w12, w11, lo
    5ab8: d63f0140     	blr	x10
    5abc: b94a9ac8     	ldr	w8, [x22, #0xa98]
    5ac0: 35fff748     	cbnz	w8, 0x59a8 <.text+0x49a8>
    5ac4: 17ffffb5     	b	0x5998 <.text+0x4998>
    5ac8: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5acc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5ad0: 913db821     	add	x1, x1, #0xf6e
    5ad4: 2a1f03e2     	mov	w2, wzr
    5ad8: 2a1f03e3     	mov	w3, wzr
    5adc: 2a1f03e4     	mov	w4, wzr
    5ae0: 97fff006     	bl	0x1af8 <.text+0xaf8>
    5ae4: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5ae8: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5aec: 91328c00     	add	x0, x0, #0xca3
    5af0: 52802c21     	mov	w1, #0x161              // =353
    5af4: 913d8042     	add	x2, x2, #0xf60
    5af8: 97fff040     	bl	0x1bf8 <.text+0xbf8>
    5afc: 14000000     	b	0x5afc <.text+0x4afc>
    5b00: d10183ff     	sub	sp, sp, #0x60
    5b04: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5b08: a90267fa     	stp	x26, x25, [sp, #0x20]
    5b0c: a9035ff8     	stp	x24, x23, [sp, #0x30]
    5b10: a90457f6     	stp	x22, x21, [sp, #0x40]
    5b14: a9054ff4     	stp	x20, x19, [sp, #0x50]
    5b18: 910043fd     	add	x29, sp, #0x10
    5b1c: f9400409     	ldr	x9, [x0, #0x8]
    5b20: b4000d09     	cbz	x9, 0x5cc0 <.text+0x4cc0>
    5b24: f9401128     	ldr	x8, [x9, #0x20]
    5b28: b4001068     	cbz	x8, 0x5d34 <.text+0x4d34>
    5b2c: 90000074     	adrp	x20, 0x11000
    5b30: aa0003f3     	mov	x19, x0
    5b34: b94a9a8a     	ldr	w10, [x20, #0xa98]
    5b38: 350000ea     	cbnz	w10, 0x5b54 <.text+0x4b54>
    5b3c: f9404128     	ldr	x8, [x9, #0x80]
    5b40: a9402500     	ldp	x0, x9, [x8]
    5b44: f9400128     	ldr	x8, [x9]
    5b48: d63f0100     	blr	x8
    5b4c: f9400669     	ldr	x9, [x19, #0x8]
    5b50: f9401128     	ldr	x8, [x9, #0x20]
    5b54: 29432a6b     	ldp	w11, w10, [x19, #0x18]
    5b58: f9400129     	ldr	x9, [x9]
    5b5c: f9400116     	ldr	x22, [x8]
    5b60: 52800068     	mov	w8, #0x3                // =3
    5b64: 6b0a017f     	cmp	w11, w10
    5b68: b9401675     	ldr	w21, [x19, #0x14]
    5b6c: 1a88d508     	cinc	w8, w8, gt
    5b70: 6b0b015f     	cmp	w10, w11
    5b74: f9400129     	ldr	x9, [x9]
    5b78: 1a8803f7     	csel	w23, wzr, w8, eq
    5b7c: 29012bf5     	stp	w21, w10, [sp, #0x8]
    5b80: f90003e9     	str	x9, [sp]
    5b84: b4000bb6     	cbz	x22, 0x5cf8 <.text+0x4cf8>
    5b88: b9401278     	ldr	w24, [x19, #0x10]
    5b8c: b000005a     	adrp	x26, 0xe000 <.text+0xd000>
    5b90: 528000b9     	mov	w25, #0x5               // =5
    5b94: 91327f5a     	add	x26, x26, #0xc9f
    5b98: b9402ac8     	ldr	w8, [x22, #0x28]
    5b9c: 531e7d09     	lsr	w9, w8, #30
    5ba0: 350007e9     	cbnz	w9, 0x5c9c <.text+0x4c9c>
    5ba4: 12003d08     	and	w8, w8, #0xffff
    5ba8: 51000908     	sub	w8, w8, #0x2
    5bac: 71000d1f     	cmp	w8, #0x3
    5bb0: 54000de8     	b.hi	0x5d6c <.text+0x4d6c>
    5bb4: 10000089     	adr	x9, 0x5bc4 <.text+0x4bc4>
    5bb8: 38686b4a     	ldrb	w10, [x26, x8]
    5bbc: 8b0a0929     	add	x9, x9, x10, lsl #2
    5bc0: d61f0120     	br	x9
    5bc4: 2a1903e1     	mov	w1, w25
    5bc8: 6b1802bf     	cmp	w21, w24
    5bcc: 54000601     	b.ne	0x5c8c <.text+0x4c8c>
    5bd0: 14000033     	b	0x5c9c <.text+0x4c9c>
    5bd4: 710012ff     	cmp	w23, #0x4
    5bd8: 54000360     	b.eq	0x5c44 <.text+0x4c44>
    5bdc: 71000eff     	cmp	w23, #0x3
    5be0: 540005e1     	b.ne	0x5c9c <.text+0x4c9c>
    5be4: b9401a69     	ldr	w9, [x19, #0x18]
    5be8: b94032c8     	ldr	w8, [x22, #0x30]
    5bec: 6b08013f     	cmp	w9, w8
    5bf0: 5400056a     	b.ge	0x5c9c <.text+0x4c9c>
    5bf4: b9401e69     	ldr	w9, [x19, #0x1c]
    5bf8: 6b09011f     	cmp	w8, w9
    5bfc: 5400050c     	b.gt	0x5c9c <.text+0x4c9c>
    5c00: 52800061     	mov	w1, #0x3                // =3
    5c04: 14000022     	b	0x5c8c <.text+0x4c8c>
    5c08: 6b1802bf     	cmp	w21, w24
    5c0c: 54000480     	b.eq	0x5c9c <.text+0x4c9c>
    5c10: b9400be9     	ldr	w9, [sp, #0x8]
    5c14: b9402ec8     	ldr	w8, [x22, #0x2c]
    5c18: 6b08013f     	cmp	w9, w8
    5c1c: 54000262     	b.hs	0x5c68 <.text+0x4c68>
    5c20: b940126a     	ldr	w10, [x19, #0x10]
    5c24: 6b08015f     	cmp	w10, w8
    5c28: 54000302     	b.hs	0x5c88 <.text+0x4c88>
    5c2c: b94032c8     	ldr	w8, [x22, #0x30]
    5c30: 6b08013f     	cmp	w9, w8
    5c34: 54000349     	b.ls	0x5c9c <.text+0x4c9c>
    5c38: 6b08015f     	cmp	w10, w8
    5c3c: 54000229     	b.ls	0x5c80 <.text+0x4c80>
    5c40: 14000017     	b	0x5c9c <.text+0x4c9c>
    5c44: b9401a69     	ldr	w9, [x19, #0x18]
    5c48: b9402ec8     	ldr	w8, [x22, #0x2c]
    5c4c: 6b08013f     	cmp	w9, w8
    5c50: 5400026d     	b.le	0x5c9c <.text+0x4c9c>
    5c54: b9401e69     	ldr	w9, [x19, #0x1c]
    5c58: 6b09011f     	cmp	w8, w9
    5c5c: 5400020b     	b.lt	0x5c9c <.text+0x4c9c>
    5c60: 52800081     	mov	w1, #0x4                // =4
    5c64: 1400000a     	b	0x5c8c <.text+0x4c8c>
    5c68: b94032ca     	ldr	w10, [x22, #0x30]
    5c6c: b940126b     	ldr	w11, [x19, #0x10]
    5c70: 6b0a013f     	cmp	w9, w10
    5c74: 540001a9     	b.ls	0x5ca8 <.text+0x4ca8>
    5c78: 6b0a017f     	cmp	w11, w10
    5c7c: 54000108     	b.hi	0x5c9c <.text+0x4c9c>
    5c80: 52800101     	mov	w1, #0x8                // =8
    5c84: 14000002     	b	0x5c8c <.text+0x4c8c>
    5c88: 528000c1     	mov	w1, #0x6                // =6
    5c8c: a94382c8     	ldp	x8, x0, [x22, #0x38]
    5c90: 910003e2     	mov	x2, sp
    5c94: 52800203     	mov	w3, #0x10               // =16
    5c98: d63f0100     	blr	x8
    5c9c: f94006d6     	ldr	x22, [x22, #0x8]
    5ca0: b5fff7d6     	cbnz	x22, 0x5b98 <.text+0x4b98>
    5ca4: 14000015     	b	0x5cf8 <.text+0x4cf8>
    5ca8: 528000e1     	mov	w1, #0x7                // =7
    5cac: 6b08017f     	cmp	w11, w8
    5cb0: 54fffee3     	b.lo	0x5c8c <.text+0x4c8c>
    5cb4: 6b0a017f     	cmp	w11, w10
    5cb8: 54ffff29     	b.ls	0x5c9c <.text+0x4c9c>
    5cbc: 17fffff4     	b	0x5c8c <.text+0x4c8c>
    5cc0: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5cc4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5cc8: 913db821     	add	x1, x1, #0xf6e
    5ccc: 2a1f03e2     	mov	w2, wzr
    5cd0: 2a1f03e3     	mov	w3, wzr
    5cd4: 2a1f03e4     	mov	w4, wzr
    5cd8: 97ffef88     	bl	0x1af8 <.text+0xaf8>
    5cdc: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5ce0: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5ce4: 91328c00     	add	x0, x0, #0xca3
    5ce8: 52809041     	mov	w1, #0x482              // =1154
    5cec: 913d8042     	add	x2, x2, #0xf60
    5cf0: 97ffefc2     	bl	0x1bf8 <.text+0xbf8>
    5cf4: 14000000     	b	0x5cf4 <.text+0x4cf4>
    5cf8: b94a9a88     	ldr	w8, [x20, #0xa98]
    5cfc: 350000c8     	cbnz	w8, 0x5d14 <.text+0x4d14>
    5d00: f9400668     	ldr	x8, [x19, #0x8]
    5d04: f9404108     	ldr	x8, [x8, #0x80]
    5d08: a9402500     	ldp	x0, x9, [x8]
    5d0c: f9400528     	ldr	x8, [x9, #0x8]
    5d10: d63f0100     	blr	x8
    5d14: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    5d18: 2a1f03e0     	mov	w0, wzr
    5d1c: a94457f6     	ldp	x22, x21, [sp, #0x40]
    5d20: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    5d24: a94267fa     	ldp	x26, x25, [sp, #0x20]
    5d28: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5d2c: 910183ff     	add	sp, sp, #0x60
    5d30: d65f03c0     	ret
    5d34: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5d38: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5d3c: 913db821     	add	x1, x1, #0xf6e
    5d40: 2a1f03e2     	mov	w2, wzr
    5d44: 2a1f03e3     	mov	w3, wzr
    5d48: 2a1f03e4     	mov	w4, wzr
    5d4c: 97ffef6b     	bl	0x1af8 <.text+0xaf8>
    5d50: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5d54: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5d58: 91328c00     	add	x0, x0, #0xca3
    5d5c: 52809061     	mov	w1, #0x483              // =1155
    5d60: 913d8042     	add	x2, x2, #0xf60
    5d64: 97ffefa5     	bl	0x1bf8 <.text+0xbf8>
    5d68: 14000000     	b	0x5d68 <.text+0x4d68>
    5d6c: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5d70: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5d74: 913db821     	add	x1, x1, #0xf6e
    5d78: 2a1f03e2     	mov	w2, wzr
    5d7c: 2a1f03e3     	mov	w3, wzr
    5d80: 2a1f03e4     	mov	w4, wzr
    5d84: 97ffef5d     	bl	0x1af8 <.text+0xaf8>
    5d88: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5d8c: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5d90: 91328c00     	add	x0, x0, #0xca3
    5d94: 52809da1     	mov	w1, #0x4ed              // =1261
    5d98: 913d8042     	add	x2, x2, #0xf60
    5d9c: 97ffef97     	bl	0x1bf8 <.text+0xbf8>
    5da0: 14000000     	b	0x5da0 <.text+0x4da0>
    5da4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    5da8: 910003fd     	mov	x29, sp
    5dac: aa0203e4     	mov	x4, x2
    5db0: aa0103e3     	mov	x3, x1
    5db4: aa0003e1     	mov	x1, x0
    5db8: 52800022     	mov	w2, #0x1                // =1
    5dbc: 97fff9be     	bl	0x44b4 <.text+0x34b4>
    5dc0: f100001f     	cmp	x0, #0x0
    5dc4: 5a9f13e0     	csetm	w0, eq
    5dc8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    5dcc: d65f03c0     	ret
    5dd0: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    5dd4: f9000bf7     	str	x23, [sp, #0x10]
    5dd8: a90257f6     	stp	x22, x21, [sp, #0x20]
    5ddc: a9034ff4     	stp	x20, x19, [sp, #0x30]
    5de0: 910003fd     	mov	x29, sp
    5de4: b4000440     	cbz	x0, 0x5e6c <.text+0x4e6c>
    5de8: aa0203f4     	mov	x20, x2
    5dec: aa0103f5     	mov	x21, x1
    5df0: 9400004e     	bl	0x5f28 <.text+0x4f28>
    5df4: b40003c0     	cbz	x0, 0x5e6c <.text+0x4e6c>
    5df8: 90000077     	adrp	x23, 0x11000
    5dfc: aa0003f3     	mov	x19, x0
    5e00: b94a9ae8     	ldr	w8, [x23, #0xa98]
    5e04: 350000a8     	cbnz	w8, 0x5e18 <.text+0x4e18>
    5e08: f9404268     	ldr	x8, [x19, #0x80]
    5e0c: a9402500     	ldp	x0, x9, [x8]
    5e10: f9400128     	ldr	x8, [x9]
    5e14: d63f0100     	blr	x8
    5e18: f9401268     	ldr	x8, [x19, #0x20]
    5e1c: f9400516     	ldr	x22, [x8, #0x8]
    5e20: b4000136     	cbz	x22, 0x5e44 <.text+0x4e44>
    5e24: f9401ec8     	ldr	x8, [x22, #0x38]
    5e28: eb15011f     	cmp	x8, x21
    5e2c: 54000081     	b.ne	0x5e3c <.text+0x4e3c>
    5e30: f94022c8     	ldr	x8, [x22, #0x40]
    5e34: eb14011f     	cmp	x8, x20
    5e38: 54000260     	b.eq	0x5e84 <.text+0x4e84>
    5e3c: f94006d6     	ldr	x22, [x22, #0x8]
    5e40: b5ffff36     	cbnz	x22, 0x5e24 <.text+0x4e24>
    5e44: b94a9ae8     	ldr	w8, [x23, #0xa98]
    5e48: 350000a8     	cbnz	w8, 0x5e5c <.text+0x4e5c>
    5e4c: f9404268     	ldr	x8, [x19, #0x80]
    5e50: a9402500     	ldp	x0, x9, [x8]
    5e54: f9400528     	ldr	x8, [x9, #0x8]
    5e58: d63f0100     	blr	x8
    5e5c: aa1603e0     	mov	x0, x22
    5e60: 97fffbf1     	bl	0x4e24 <.text+0x3e24>
    5e64: 2a1f03e0     	mov	w0, wzr
    5e68: 14000002     	b	0x5e70 <.text+0x4e70>
    5e6c: 12800000     	mov	w0, #-0x1               // =-1
    5e70: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    5e74: a94257f6     	ldp	x22, x21, [sp, #0x20]
    5e78: f9400bf7     	ldr	x23, [sp, #0x10]
    5e7c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    5e80: d65f03c0     	ret
    5e84: 794052c8     	ldrh	w8, [x22, #0x28]
    5e88: 7100051f     	cmp	w8, #0x1
    5e8c: 54fffdc0     	b.eq	0x5e44 <.text+0x4e44>
    5e90: 90000041     	adrp	x1, 0xd000 <.text+0xc000>
    5e94: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    5e98: 913db821     	add	x1, x1, #0xf6e
    5e9c: 2a1f03e2     	mov	w2, wzr
    5ea0: 2a1f03e3     	mov	w3, wzr
    5ea4: 2a1f03e4     	mov	w4, wzr
    5ea8: 97ffef14     	bl	0x1af8 <.text+0xaf8>
    5eac: b0000040     	adrp	x0, 0xe000 <.text+0xd000>
    5eb0: 90000042     	adrp	x2, 0xd000 <.text+0xc000>
    5eb4: 91328c00     	add	x0, x0, #0xca3
    5eb8: 5280a7e1     	mov	w1, #0x53f              // =1343
    5ebc: 913d8042     	add	x2, x2, #0xf60
    5ec0: 97ffef4e     	bl	0x1bf8 <.text+0xbf8>
    5ec4: 14000000     	b	0x5ec4 <.text+0x4ec4>
    5ec8: 2a1f03e0     	mov	w0, wzr
    5ecc: d65f03c0     	ret
    5ed0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5ed4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    5ed8: 910003fd     	mov	x29, sp
    5edc: aa0003f3     	mov	x19, x0
    5ee0: aa1f03e0     	mov	x0, xzr
    5ee4: b40001d3     	cbz	x19, 0x5f1c <.text+0x4f1c>
    5ee8: 90000068     	adrp	x8, 0x11000
    5eec: f944fd14     	ldr	x20, [x8, #0x9f8]
    5ef0: b4000174     	cbz	x20, 0x5f1c <.text+0x4f1c>
    5ef4: f9400a81     	ldr	x1, [x20, #0x10]
    5ef8: aa1303e0     	mov	x0, x19
    5efc: 52800802     	mov	w2, #0x40               // =64
    5f00: 9400124d     	bl	0xa834 <.text+0x9834>
    5f04: 340000a0     	cbz	w0, 0x5f18 <.text+0x4f18>
    5f08: f9400294     	ldr	x20, [x20]
    5f0c: b5ffff54     	cbnz	x20, 0x5ef4 <.text+0x4ef4>
    5f10: aa1f03e0     	mov	x0, xzr
    5f14: 14000002     	b	0x5f1c <.text+0x4f1c>
    5f18: aa1403e0     	mov	x0, x20
    5f1c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    5f20: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5f24: d65f03c0     	ret
    5f28: 52800081     	mov	w1, #0x4                // =4
    5f2c: 14000001     	b	0x5f30 <.text+0x4f30>
    5f30: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5f34: f9000bf3     	str	x19, [sp, #0x10]
    5f38: 910003fd     	mov	x29, sp
    5f3c: 2a0103f3     	mov	w19, w1
    5f40: 97ffffe4     	bl	0x5ed0 <.text+0x4ed0>
    5f44: b40000e0     	cbz	x0, 0x5f60 <.text+0x4f60>
    5f48: f9400c08     	ldr	x8, [x0, #0x18]
    5f4c: b40000c8     	cbz	x8, 0x5f64 <.text+0x4f64>
    5f50: f9400109     	ldr	x9, [x8]
    5f54: b4000149     	cbz	x9, 0x5f7c <.text+0x4f7c>
    5f58: 52800089     	mov	w9, #0x4                // =4
    5f5c: 14000003     	b	0x5f68 <.text+0x4f68>
    5f60: aa1f03e8     	mov	x8, xzr
    5f64: 2a1f03e9     	mov	w9, wzr
    5f68: 6b13013f     	cmp	w9, w19
    5f6c: f9400bf3     	ldr	x19, [sp, #0x10]
    5f70: 9a9f0100     	csel	x0, x8, xzr, eq
    5f74: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5f78: d65f03c0     	ret
    5f7c: f9400909     	ldr	x9, [x8, #0x10]
    5f80: 9000006a     	adrp	x10, 0x11000
    5f84: 9119414a     	add	x10, x10, #0x650
    5f88: eb0a013f     	cmp	x9, x10
    5f8c: 540000a0     	b.eq	0x5fa0 <.text+0x4fa0>
    5f90: f100013f     	cmp	x9, #0x0
    5f94: 52800029     	mov	w9, #0x1                // =1
    5f98: 1a890529     	cinc	w9, w9, ne
    5f9c: 17fffff3     	b	0x5f68 <.text+0x4f68>
    5fa0: 52800069     	mov	w9, #0x3                // =3
    5fa4: 17fffff1     	b	0x5f68 <.text+0x4f68>
    5fa8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    5fac: f9000bf5     	str	x21, [sp, #0x10]
    5fb0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    5fb4: 910003fd     	mov	x29, sp
    5fb8: b40002a0     	cbz	x0, 0x600c <.text+0x500c>
    5fbc: f9400814     	ldr	x20, [x0, #0x10]
    5fc0: aa0003f3     	mov	x19, x0
    5fc4: b9401808     	ldr	w8, [x0, #0x18]
    5fc8: b9402289     	ldr	w9, [x20, #0x20]
    5fcc: 6b09011f     	cmp	w8, w9
    5fd0: 540003c2     	b.hs	0x6048 <.text+0x5048>
    5fd4: 52800315     	mov	w21, #0x18              // =24
    5fd8: f9401689     	ldr	x9, [x20, #0x28]
    5fdc: 9bb57d08     	umull	x8, w8, w21
    5fe0: 52800081     	mov	w1, #0x4                // =4
    5fe4: f8686920     	ldr	x0, [x9, x8]
    5fe8: 97ffffd2     	bl	0x5f30 <.text+0x4f30>
    5fec: b9401a68     	ldr	w8, [x19, #0x18]
    5ff0: b40002a0     	cbz	x0, 0x6044 <.text+0x5044>
    5ff4: 11000508     	add	w8, w8, #0x1
    5ff8: b9001a68     	str	w8, [x19, #0x18]
    5ffc: b9402289     	ldr	w9, [x20, #0x20]
    6000: 6b09011f     	cmp	w8, w9
    6004: 54fffea3     	b.lo	0x5fd8 <.text+0x4fd8>
    6008: 14000010     	b	0x6048 <.text+0x5048>
    600c: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6010: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6014: 913db821     	add	x1, x1, #0xf6e
    6018: 2a1f03e2     	mov	w2, wzr
    601c: 2a1f03e3     	mov	w3, wzr
    6020: 2a1f03e4     	mov	w4, wzr
    6024: 97ffeeb5     	bl	0x1af8 <.text+0xaf8>
    6028: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    602c: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6030: 913c7c00     	add	x0, x0, #0xf1f
    6034: 52808dc1     	mov	w1, #0x46e              // =1134
    6038: 913d8042     	add	x2, x2, #0xf60
    603c: 97ffeeef     	bl	0x1bf8 <.text+0xbf8>
    6040: 14000000     	b	0x6040 <.text+0x5040>
    6044: b9402289     	ldr	w9, [x20, #0x20]
    6048: 6b09011f     	cmp	w8, w9
    604c: 540003e1     	b.ne	0x60c8 <.text+0x50c8>
    6050: f0000055     	adrp	x21, 0x11000
    6054: b94a9aa8     	ldr	w8, [x21, #0xa98]
    6058: 350000c8     	cbnz	w8, 0x6070 <.text+0x5070>
    605c: f0000048     	adrp	x8, 0x11000
    6060: f9450508     	ldr	x8, [x8, #0xa08]
    6064: a9402500     	ldp	x0, x9, [x8]
    6068: f9400128     	ldr	x8, [x9]
    606c: d63f0100     	blr	x8
    6070: f9401e88     	ldr	x8, [x20, #0x38]
    6074: 52800041     	mov	w1, #0x2                // =2
    6078: f9400100     	ldr	x0, [x8]
    607c: 97ffffad     	bl	0x5f30 <.text+0x4f30>
    6080: b4000580     	cbz	x0, 0x6130 <.text+0x5130>
    6084: 39426008     	ldrb	w8, [x0, #0x98]
    6088: 37080708     	tbnz	w8, #0x1, 0x6168 <.text+0x5168>
    608c: aa1403e0     	mov	x0, x20
    6090: aa1303e1     	mov	x1, x19
    6094: 94000049     	bl	0x61b8 <.text+0x51b8>
    6098: b94a9aa8     	ldr	w8, [x21, #0xa98]
    609c: 350000c8     	cbnz	w8, 0x60b4 <.text+0x50b4>
    60a0: f0000048     	adrp	x8, 0x11000
    60a4: f9450508     	ldr	x8, [x8, #0xa08]
    60a8: a9402500     	ldp	x0, x9, [x8]
    60ac: f9400528     	ldr	x8, [x9, #0x8]
    60b0: d63f0100     	blr	x8
    60b4: aa1303e0     	mov	x0, x19
    60b8: f9400bf5     	ldr	x21, [sp, #0x10]
    60bc: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    60c0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    60c4: 17fff1ea     	b	0x286c <.text+0x186c>
    60c8: 52800315     	mov	w21, #0x18              // =24
    60cc: f940168a     	ldr	x10, [x20, #0x28]
    60d0: f0000049     	adrp	x9, 0x11000
    60d4: f9400285     	ldr	x5, [x20]
    60d8: 9bb57d08     	umull	x8, w8, w21
    60dc: 90000043     	adrp	x3, 0xe000 <.text+0xd000>
    60e0: 913cac63     	add	x3, x3, #0xf2b
    60e4: 52800061     	mov	w1, #0x3                // =3
    60e8: f9450d20     	ldr	x0, [x9, #0xa18]
    60ec: 528000e2     	mov	w2, #0x7                // =7
    60f0: aa1403e4     	mov	x4, x20
    60f4: f8686946     	ldr	x6, [x10, x8]
    60f8: 94001dba     	bl	0xd7e0 <.text+0xc7e0>
    60fc: b9401a68     	ldr	w8, [x19, #0x18]
    6100: aa1303e2     	mov	x2, x19
    6104: f9401689     	ldr	x9, [x20, #0x28]
    6108: f0ffffe1     	adrp	x1, 0x5000 <.text+0x4000>
    610c: 913ea021     	add	x1, x1, #0xfa8
    6110: 1100050a     	add	w10, w8, #0x1
    6114: 9b157d08     	mul	x8, x8, x21
    6118: f9400bf5     	ldr	x21, [sp, #0x10]
    611c: b9001a6a     	str	w10, [x19, #0x18]
    6120: f8686920     	ldr	x0, [x9, x8]
    6124: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6128: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    612c: 140001e1     	b	0x68b0 <.text+0x58b0>
    6130: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6134: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6138: 913db821     	add	x1, x1, #0xf6e
    613c: 2a1f03e2     	mov	w2, wzr
    6140: 2a1f03e3     	mov	w3, wzr
    6144: 2a1f03e4     	mov	w4, wzr
    6148: 97ffee6c     	bl	0x1af8 <.text+0xaf8>
    614c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6150: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6154: 913c7c00     	add	x0, x0, #0xf1f
    6158: 52809041     	mov	w1, #0x482              // =1154
    615c: 913d8042     	add	x2, x2, #0xf60
    6160: 97ffeea6     	bl	0x1bf8 <.text+0xbf8>
    6164: 14000000     	b	0x6164 <.text+0x5164>
    6168: f9401e88     	ldr	x8, [x20, #0x38]
    616c: f0ffffe1     	adrp	x1, 0x5000 <.text+0x4000>
    6170: 913ea021     	add	x1, x1, #0xfa8
    6174: aa1303e2     	mov	x2, x19
    6178: f9400100     	ldr	x0, [x8]
    617c: 940001cd     	bl	0x68b0 <.text+0x58b0>
    6180: b94a9aa8     	ldr	w8, [x21, #0xa98]
    6184: 340000a8     	cbz	w8, 0x6198 <.text+0x5198>
    6188: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    618c: f9400bf5     	ldr	x21, [sp, #0x10]
    6190: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    6194: d65f03c0     	ret
    6198: f0000048     	adrp	x8, 0x11000
    619c: f9400bf5     	ldr	x21, [sp, #0x10]
    61a0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    61a4: f9450508     	ldr	x8, [x8, #0xa08]
    61a8: a9402500     	ldp	x0, x9, [x8]
    61ac: f9400521     	ldr	x1, [x9, #0x8]
    61b0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    61b4: d61f0020     	br	x1
    61b8: d10403ff     	sub	sp, sp, #0x100
    61bc: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
    61c0: a90b6ffc     	stp	x28, x27, [sp, #0xb0]
    61c4: a90c67fa     	stp	x26, x25, [sp, #0xc0]
    61c8: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
    61cc: a90e57f6     	stp	x22, x21, [sp, #0xe0]
    61d0: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
    61d4: 910283fd     	add	x29, sp, #0xa0
    61d8: b40004c1     	cbz	x1, 0x6270 <.text+0x5270>
    61dc: aa0003f3     	mov	x19, x0
    61e0: b4000640     	cbz	x0, 0x62a8 <.text+0x52a8>
    61e4: f9401e68     	ldr	x8, [x19, #0x38]
    61e8: b40007c8     	cbz	x8, 0x62e0 <.text+0x52e0>
    61ec: b9403268     	ldr	w8, [x19, #0x30]
    61f0: 34000948     	cbz	w8, 0x6318 <.text+0x5318>
    61f4: f0000048     	adrp	x8, 0x11000
    61f8: f9400265     	ldr	x5, [x19]
    61fc: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    6200: aa0103f4     	mov	x20, x1
    6204: 91128c63     	add	x3, x3, #0x4a3
    6208: 52800041     	mov	w1, #0x2                // =2
    620c: f9450d00     	ldr	x0, [x8, #0xa18]
    6210: 52800062     	mov	w2, #0x3                // =3
    6214: aa1303e4     	mov	x4, x19
    6218: 94001d72     	bl	0xd7e0 <.text+0xc7e0>
    621c: 39404268     	ldrb	w8, [x19, #0x10]
    6220: 37000988     	tbnz	w8, #0x0, 0x6350 <.text+0x5350>
    6224: 2a1f03e0     	mov	w0, wzr
    6228: 52800041     	mov	w1, #0x2                // =2
    622c: 94001ace     	bl	0xcd64 <.text+0xbd64>
    6230: aa0003f5     	mov	x21, x0
    6234: b5000980     	cbnz	x0, 0x6364 <.text+0x5364>
    6238: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    623c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6240: 913db821     	add	x1, x1, #0xf6e
    6244: 2a1f03e2     	mov	w2, wzr
    6248: 2a1f03e3     	mov	w3, wzr
    624c: 2a1f03e4     	mov	w4, wzr
    6250: 97ffee2a     	bl	0x1af8 <.text+0xaf8>
    6254: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6258: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    625c: 913c7c00     	add	x0, x0, #0xf1f
    6260: 52807bc1     	mov	w1, #0x3de              // =990
    6264: 913d8042     	add	x2, x2, #0xf60
    6268: 97ffee64     	bl	0x1bf8 <.text+0xbf8>
    626c: 14000000     	b	0x626c <.text+0x526c>
    6270: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6274: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6278: 913db821     	add	x1, x1, #0xf6e
    627c: 2a1f03e2     	mov	w2, wzr
    6280: 2a1f03e3     	mov	w3, wzr
    6284: 2a1f03e4     	mov	w4, wzr
    6288: 97ffee1c     	bl	0x1af8 <.text+0xaf8>
    628c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6290: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6294: 913c7c00     	add	x0, x0, #0xf1f
    6298: 52807921     	mov	w1, #0x3c9              // =969
    629c: 913d8042     	add	x2, x2, #0xf60
    62a0: 97ffee56     	bl	0x1bf8 <.text+0xbf8>
    62a4: 14000000     	b	0x62a4 <.text+0x52a4>
    62a8: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    62ac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    62b0: 913db821     	add	x1, x1, #0xf6e
    62b4: 2a1f03e2     	mov	w2, wzr
    62b8: 2a1f03e3     	mov	w3, wzr
    62bc: 2a1f03e4     	mov	w4, wzr
    62c0: 97ffee0e     	bl	0x1af8 <.text+0xaf8>
    62c4: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    62c8: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    62cc: 913c7c00     	add	x0, x0, #0xf1f
    62d0: 52807941     	mov	w1, #0x3ca              // =970
    62d4: 913d8042     	add	x2, x2, #0xf60
    62d8: 97ffee48     	bl	0x1bf8 <.text+0xbf8>
    62dc: 14000000     	b	0x62dc <.text+0x52dc>
    62e0: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    62e4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    62e8: 913db821     	add	x1, x1, #0xf6e
    62ec: 2a1f03e2     	mov	w2, wzr
    62f0: 2a1f03e3     	mov	w3, wzr
    62f4: 2a1f03e4     	mov	w4, wzr
    62f8: 97ffee00     	bl	0x1af8 <.text+0xaf8>
    62fc: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6300: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6304: 913c7c00     	add	x0, x0, #0xf1f
    6308: 52807961     	mov	w1, #0x3cb              // =971
    630c: 913d8042     	add	x2, x2, #0xf60
    6310: 97ffee3a     	bl	0x1bf8 <.text+0xbf8>
    6314: 14000000     	b	0x6314 <.text+0x5314>
    6318: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    631c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6320: 913db821     	add	x1, x1, #0xf6e
    6324: 2a1f03e2     	mov	w2, wzr
    6328: 2a1f03e3     	mov	w3, wzr
    632c: 2a1f03e4     	mov	w4, wzr
    6330: 97ffedf2     	bl	0x1af8 <.text+0xaf8>
    6334: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6338: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    633c: 913c7c00     	add	x0, x0, #0xf1f
    6340: 528079a1     	mov	w1, #0x3cd              // =973
    6344: 913d8042     	add	x2, x2, #0xf60
    6348: 97ffee2c     	bl	0x1bf8 <.text+0xbf8>
    634c: 14000000     	b	0x634c <.text+0x534c>
    6350: 52800020     	mov	w0, #0x1                // =1
    6354: 2a1f03e1     	mov	w1, wzr
    6358: 94001a83     	bl	0xcd64 <.text+0xbd64>
    635c: aa0003f5     	mov	x21, x0
    6360: b4001d40     	cbz	x0, 0x6708 <.text+0x5708>
    6364: b9402268     	ldr	w8, [x19, #0x20]
    6368: 340002e8     	cbz	w8, 0x63c4 <.text+0x53c4>
    636c: f9401679     	ldr	x25, [x19, #0x28]
    6370: aa1f03f6     	mov	x22, xzr
    6374: 52800317     	mov	w23, #0x18              // =24
    6378: 12b00018     	mov	w24, #0x7fffffff        // =2147483647
    637c: b9400b22     	ldr	w2, [x25, #0x8]
    6380: f9000b3f     	str	xzr, [x25, #0x10]
    6384: 6b18005f     	cmp	w2, w24
    6388: 54000100     	b.eq	0x63a8 <.text+0x53a8>
    638c: f9400320     	ldr	x0, [x25]
    6390: 2a1f03e3     	mov	w3, wzr
    6394: f9400261     	ldr	x1, [x19]
    6398: aa1f03e4     	mov	x4, xzr
    639c: 97fff1ea     	bl	0x2b44 <.text+0x1b44>
    63a0: f9000b20     	str	x0, [x25, #0x10]
    63a4: b4001ce0     	cbz	x0, 0x6740 <.text+0x5740>
    63a8: f9401668     	ldr	x8, [x19, #0x28]
    63ac: 910006d6     	add	x22, x22, #0x1
    63b0: b9402269     	ldr	w9, [x19, #0x20]
    63b4: 8b170119     	add	x25, x8, x23
    63b8: 910062f7     	add	x23, x23, #0x18
    63bc: eb0902df     	cmp	x22, x9
    63c0: 54fffde3     	b.lo	0x637c <.text+0x537c>
    63c4: b9403268     	ldr	w8, [x19, #0x30]
    63c8: 34000ee8     	cbz	w8, 0x65a4 <.text+0x55a4>
    63cc: f9401e79     	ldr	x25, [x19, #0x38]
    63d0: f0000056     	adrp	x22, 0x11000
    63d4: b0000058     	adrp	x24, 0xf000 <.text+0xe000>
    63d8: aa1f03f7     	mov	x23, xzr
    63dc: 9121e2d6     	add	x22, x22, #0x878
    63e0: 911c0318     	add	x24, x24, #0x700
    63e4: f90003f5     	str	x21, [sp]
    63e8: f9400320     	ldr	x0, [x25]
    63ec: 52800041     	mov	w1, #0x2                // =2
    63f0: 97fffed0     	bl	0x5f30 <.text+0x4f30>
    63f4: b4001c20     	cbz	x0, 0x6778 <.text+0x5778>
    63f8: aa0003fa     	mov	x26, x0
    63fc: aa1603e0     	mov	x0, x22
    6400: 940019c1     	bl	0xcb04 <.text+0xbb04>
    6404: b4001d60     	cbz	x0, 0x67b0 <.text+0x57b0>
    6408: 2a1f03e1     	mov	w1, wzr
    640c: 52801602     	mov	w2, #0xb0               // =176
    6410: aa0003fb     	mov	x27, x0
    6414: 940010e8     	bl	0xa7b4 <.text+0x97b4>
    6418: f9000379     	str	x25, [x27]
    641c: f0000040     	adrp	x0, 0x11000
    6420: f9400f28     	ldr	x8, [x25, #0x18]
    6424: 9122a000     	add	x0, x0, #0x8a8
    6428: f9001768     	str	x8, [x27, #0x28]
    642c: b9401328     	ldr	w8, [x25, #0x10]
    6430: f9000b73     	str	x19, [x27, #0x10]
    6434: f9003f75     	str	x21, [x27, #0x78]
    6438: b9006b68     	str	w8, [x27, #0x68]
    643c: 940019b2     	bl	0xcb04 <.text+0xbb04>
    6440: b4001d40     	cbz	x0, 0x67e8 <.text+0x57e8>
    6444: f0000042     	adrp	x2, 0x11000
    6448: 52800401     	mov	w1, #0x20               // =32
    644c: 91294042     	add	x2, x2, #0xa50
    6450: 52800403     	mov	w3, #0x20               // =32
    6454: aa0003fc     	mov	x28, x0
    6458: 94001d8d     	bl	0xda8c <.text+0xca8c>
    645c: f0000049     	adrp	x9, 0x11000
    6460: f9004b7c     	str	x28, [x27, #0x90]
    6464: 91284129     	add	x9, x9, #0xa10
    6468: f9400128     	ldr	x8, [x9]
    646c: f9004368     	str	x8, [x27, #0x80]
    6470: f9400528     	ldr	x8, [x9, #0x8]
    6474: f9401769     	ldr	x9, [x27, #0x28]
    6478: f9005368     	str	x8, [x27, #0xa0]
    647c: f9400128     	ldr	x8, [x9]
    6480: aa1f03e9     	mov	x9, xzr
    6484: f8696b0a     	ldr	x10, [x24, x9]
    6488: eb08015f     	cmp	x10, x8
    648c: 540000c0     	b.eq	0x64a4 <.text+0x54a4>
    6490: 91002129     	add	x9, x9, #0x8
    6494: f101013f     	cmp	x9, #0x40
    6498: 54ffff61     	b.ne	0x6484 <.text+0x5484>
    649c: b9402328     	ldr	w8, [x25, #0x20]
    64a0: 14000005     	b	0x64b4 <.text+0x54b4>
    64a4: b9402328     	ldr	w8, [x25, #0x20]
    64a8: 32190108     	orr	w8, w8, #0x80
    64ac: b9002328     	str	w8, [x25, #0x20]
    64b0: f9404b7c     	ldr	x28, [x27, #0x90]
    64b4: b9000388     	str	w8, [x28]
    64b8: f9400368     	ldr	x8, [x27]
    64bc: 39408108     	ldrb	w8, [x8, #0x20]
    64c0: 36100448     	tbz	w8, #0x2, 0x6548 <.text+0x5548>
    64c4: b9402328     	ldr	w8, [x25, #0x20]
    64c8: b9401336     	ldr	w22, [x25, #0x10]
    64cc: 32000108     	orr	w8, w8, #0x1
    64d0: b9002328     	str	w8, [x25, #0x20]
    64d4: f9400368     	ldr	x8, [x27]
    64d8: b9402108     	ldr	w8, [x8, #0x20]
    64dc: 7219051f     	tst	w8, #0x180
    64e0: 540000a0     	b.eq	0x64f4 <.text+0x54f4>
    64e4: 0b1606c8     	add	w8, w22, w22, lsl #1
    64e8: 531f7ad5     	lsl	w21, w22, #1
    64ec: 531e751c     	lsl	w28, w8, #2
    64f0: 14000008     	b	0x6510 <.text+0x5510>
    64f4: 7219011f     	tst	w8, #0x80
    64f8: 52800049     	mov	w9, #0x2                // =2
    64fc: 1a890529     	cinc	w9, w9, ne
    6500: 53081d08     	lsl	w8, w8, #24
    6504: aa1f03f5     	mov	x21, xzr
    6508: 1ac922dc     	lsl	w28, w22, w9
    650c: 0a887ed6     	and	w22, w22, w8, asr #31
    6510: 2a1c03e0     	mov	w0, w28
    6514: 940019fb     	bl	0xcd00 <.text+0xbd00>
    6518: f9002b60     	str	x0, [x27, #0x50]
    651c: b4001ae0     	cbz	x0, 0x6878 <.text+0x5878>
    6520: 2a1c03e2     	mov	w2, w28
    6524: 2a1f03e1     	mov	w1, wzr
    6528: 940010a3     	bl	0xa7b4 <.text+0x97b4>
    652c: f9402b68     	ldr	x8, [x27, #0x50]
    6530: 8b364909     	add	x9, x8, w22, uxtw #2
    6534: 8b150908     	add	x8, x8, x21, lsl #2
    6538: f94003f5     	ldr	x21, [sp]
    653c: f0000056     	adrp	x22, 0x11000
    6540: 9121e2d6     	add	x22, x22, #0x878
    6544: a905a369     	stp	x9, x8, [x27, #0x58]
    6548: b9402328     	ldr	w8, [x25, #0x20]
    654c: 36000068     	tbz	w8, #0x0, 0x6558 <.text+0x5558>
    6550: 12167908     	and	w8, w8, #0xfffffdff
    6554: b9002328     	str	w8, [x25, #0x20]
    6558: f9404b69     	ldr	x9, [x27, #0x90]
    655c: b9000128     	str	w8, [x9]
    6560: f9400f28     	ldr	x8, [x25, #0x18]
    6564: f9400909     	ldr	x9, [x8, #0x10]
    6568: b4000069     	cbz	x9, 0x6574 <.text+0x5574>
    656c: f9401108     	ldr	x8, [x8, #0x20]
    6570: b5001588     	cbnz	x8, 0x6820 <.text+0x5820>
    6574: f900233b     	str	x27, [x25, #0x40]
    6578: 5280090a     	mov	w10, #0x48              // =72
    657c: b9403348     	ldr	w8, [x26, #0x30]
    6580: b9003368     	str	w8, [x27, #0x30]
    6584: f9402328     	ldr	x8, [x25, #0x40]
    6588: b9000917     	str	w23, [x8, #0x8]
    658c: 910006f7     	add	x23, x23, #0x1
    6590: f9401e68     	ldr	x8, [x19, #0x38]
    6594: b9403269     	ldr	w9, [x19, #0x30]
    6598: 9b0a22f9     	madd	x25, x23, x10, x8
    659c: eb0902ff     	cmp	x23, x9
    65a0: 54fff243     	b.lo	0x63e8 <.text+0x53e8>
    65a4: 52801302     	mov	w2, #0x98               // =152
    65a8: 910023e0     	add	x0, sp, #0x8
    65ac: 2a1f03e1     	mov	w1, wzr
    65b0: 910023f7     	add	x23, sp, #0x8
    65b4: 94001080     	bl	0xa7b4 <.text+0x97b4>
    65b8: b9403268     	ldr	w8, [x19, #0x30]
    65bc: 52800029     	mov	w9, #0x1                // =1
    65c0: f000005b     	adrp	x27, 0x11000
    65c4: b9003be9     	str	w9, [sp, #0x38]
    65c8: 340006c8     	cbz	w8, 0x66a0 <.text+0x56a0>
    65cc: f9401e7a     	ldr	x26, [x19, #0x38]
    65d0: b0000055     	adrp	x21, 0xf000 <.text+0xe000>
    65d4: aa1f03f8     	mov	x24, xzr
    65d8: 52800919     	mov	w25, #0x48              // =72
    65dc: 91133eb5     	add	x21, x21, #0x4cf
    65e0: f9402356     	ldr	x22, [x26, #0x40]
    65e4: 910023e1     	add	x1, sp, #0x8
    65e8: f9400ac8     	ldr	x8, [x22, #0x10]
    65ec: aa1603e0     	mov	x0, x22
    65f0: f9003ad7     	str	x23, [x22, #0x70]
    65f4: b94032c2     	ldr	w2, [x22, #0x30]
    65f8: f9400508     	ldr	x8, [x8, #0x8]
    65fc: d63f0100     	blr	x8
    6600: 2a0003e1     	mov	w1, w0
    6604: aa1603e0     	mov	x0, x22
    6608: 94000bc6     	bl	0x9520 <.text+0x8520>
    660c: f9003adf     	str	xzr, [x22, #0x70]
    6610: 52800081     	mov	w1, #0x4                // =4
    6614: f9450f60     	ldr	x0, [x27, #0xa18]
    6618: 52800062     	mov	w2, #0x3                // =3
    661c: f9400344     	ldr	x4, [x26]
    6620: aa1503e3     	mov	x3, x21
    6624: 29461ec6     	ldp	w6, w7, [x22, #0x30]
    6628: aa1603e5     	mov	x5, x22
    662c: 94001c6d     	bl	0xd7e0 <.text+0xc7e0>
    6630: f94002c8     	ldr	x8, [x22]
    6634: b90032df     	str	wzr, [x22, #0x30]
    6638: 39408508     	ldrb	w8, [x8, #0x21]
    663c: 360800a8     	tbz	w8, #0x1, 0x6650 <.text+0x5650>
    6640: f9404ac8     	ldr	x8, [x22, #0x90]
    6644: b9400109     	ldr	w9, [x8]
    6648: 32000129     	orr	w9, w9, #0x1
    664c: b9000109     	str	w9, [x8]
    6650: f9401e68     	ldr	x8, [x19, #0x38]
    6654: 91000718     	add	x24, x24, #0x1
    6658: b9403269     	ldr	w9, [x19, #0x30]
    665c: 8b19011a     	add	x26, x8, x25
    6660: 91012339     	add	x25, x25, #0x48
    6664: eb09031f     	cmp	x24, x9
    6668: 54fffbc3     	b.lo	0x65e0 <.text+0x55e0>
    666c: 340001a9     	cbz	w9, 0x66a0 <.text+0x56a0>
    6670: aa1f03f5     	mov	x21, xzr
    6674: 52800916     	mov	w22, #0x48              // =72
    6678: f9400100     	ldr	x0, [x8]
    667c: f9402101     	ldr	x1, [x8, #0x40]
    6680: 9400013d     	bl	0x6b74 <.text+0x5b74>
    6684: f9401e68     	ldr	x8, [x19, #0x38]
    6688: 910006b5     	add	x21, x21, #0x1
    668c: b9403269     	ldr	w9, [x19, #0x30]
    6690: 8b160108     	add	x8, x8, x22
    6694: 910122d6     	add	x22, x22, #0x48
    6698: eb0902bf     	cmp	x21, x9
    669c: 54fffee3     	b.lo	0x6678 <.text+0x5678>
    66a0: f9400288     	ldr	x8, [x20]
    66a4: b4000128     	cbz	x8, 0x66c8 <.text+0x56c8>
    66a8: f9400275     	ldr	x21, [x19]
    66ac: aa1503e0     	mov	x0, x21
    66b0: 94001047     	bl	0xa7cc <.text+0x97cc>
    66b4: aa0003e3     	mov	x3, x0
    66b8: aa1403e0     	mov	x0, x20
    66bc: 2a1f03e1     	mov	w1, wzr
    66c0: aa1503e2     	mov	x2, x21
    66c4: 97fff767     	bl	0x4460 <.text+0x3460>
    66c8: f9450f60     	ldr	x0, [x27, #0xa18]
    66cc: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    66d0: f9400265     	ldr	x5, [x19]
    66d4: 9114a063     	add	x3, x3, #0x528
    66d8: 52800041     	mov	w1, #0x2                // =2
    66dc: 52800062     	mov	w2, #0x3                // =3
    66e0: aa1303e4     	mov	x4, x19
    66e4: 94001c3f     	bl	0xd7e0 <.text+0xc7e0>
    66e8: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
    66ec: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
    66f0: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
    66f4: a94c67fa     	ldp	x26, x25, [sp, #0xc0]
    66f8: a94b6ffc     	ldp	x28, x27, [sp, #0xb0]
    66fc: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
    6700: 910403ff     	add	sp, sp, #0x100
    6704: d65f03c0     	ret
    6708: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    670c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6710: 913db821     	add	x1, x1, #0xf6e
    6714: 2a1f03e2     	mov	w2, wzr
    6718: 2a1f03e3     	mov	w3, wzr
    671c: 2a1f03e4     	mov	w4, wzr
    6720: 97ffecf6     	bl	0x1af8 <.text+0xaf8>
    6724: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6728: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    672c: 913c7c00     	add	x0, x0, #0xf1f
    6730: 52807b41     	mov	w1, #0x3da              // =986
    6734: 913d8042     	add	x2, x2, #0xf60
    6738: 97ffed30     	bl	0x1bf8 <.text+0xbf8>
    673c: 14000000     	b	0x673c <.text+0x573c>
    6740: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6744: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6748: 913db821     	add	x1, x1, #0xf6e
    674c: 2a1f03e2     	mov	w2, wzr
    6750: 2a1f03e3     	mov	w3, wzr
    6754: 2a1f03e4     	mov	w4, wzr
    6758: 97ffece8     	bl	0x1af8 <.text+0xaf8>
    675c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6760: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6764: 913c7c00     	add	x0, x0, #0xf1f
    6768: 52807de1     	mov	w1, #0x3ef              // =1007
    676c: 913d8042     	add	x2, x2, #0xf60
    6770: 97ffed22     	bl	0x1bf8 <.text+0xbf8>
    6774: 14000000     	b	0x6774 <.text+0x5774>
    6778: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    677c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6780: 913db821     	add	x1, x1, #0xf6e
    6784: 2a1f03e2     	mov	w2, wzr
    6788: 2a1f03e3     	mov	w3, wzr
    678c: 2a1f03e4     	mov	w4, wzr
    6790: 97ffecda     	bl	0x1af8 <.text+0xaf8>
    6794: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6798: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    679c: 913c7c00     	add	x0, x0, #0xf1f
    67a0: 52807f41     	mov	w1, #0x3fa              // =1018
    67a4: 913d8042     	add	x2, x2, #0xf60
    67a8: 97ffed14     	bl	0x1bf8 <.text+0xbf8>
    67ac: 14000000     	b	0x67ac <.text+0x57ac>
    67b0: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    67b4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    67b8: 913db821     	add	x1, x1, #0xf6e
    67bc: 2a1f03e2     	mov	w2, wzr
    67c0: 2a1f03e3     	mov	w3, wzr
    67c4: 2a1f03e4     	mov	w4, wzr
    67c8: 97ffeccc     	bl	0x1af8 <.text+0xaf8>
    67cc: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    67d0: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    67d4: 913c7c00     	add	x0, x0, #0xf1f
    67d8: 52806a81     	mov	w1, #0x354              // =852
    67dc: 913d8042     	add	x2, x2, #0xf60
    67e0: 97ffed06     	bl	0x1bf8 <.text+0xbf8>
    67e4: 14000000     	b	0x67e4 <.text+0x57e4>
    67e8: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    67ec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    67f0: 913db821     	add	x1, x1, #0xf6e
    67f4: 2a1f03e2     	mov	w2, wzr
    67f8: 2a1f03e3     	mov	w3, wzr
    67fc: 2a1f03e4     	mov	w4, wzr
    6800: 97ffecbe     	bl	0x1af8 <.text+0xaf8>
    6804: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6808: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    680c: 913c7c00     	add	x0, x0, #0xf1f
    6810: 52806c41     	mov	w1, #0x362              // =866
    6814: 913d8042     	add	x2, x2, #0xf60
    6818: 97ffecf8     	bl	0x1bf8 <.text+0xbf8>
    681c: 14000000     	b	0x681c <.text+0x581c>
    6820: f0000048     	adrp	x8, 0x11000
    6824: f9400324     	ldr	x4, [x25]
    6828: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    682c: 52800021     	mov	w1, #0x1                // =1
    6830: 91156463     	add	x3, x3, #0x559
    6834: 52800022     	mov	w2, #0x1                // =1
    6838: f9450d00     	ldr	x0, [x8, #0xa18]
    683c: 94001be9     	bl	0xd7e0 <.text+0xc7e0>
    6840: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6844: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6848: 913db821     	add	x1, x1, #0xf6e
    684c: 2a1f03e2     	mov	w2, wzr
    6850: 2a1f03e3     	mov	w3, wzr
    6854: 2a1f03e4     	mov	w4, wzr
    6858: 97ffeca8     	bl	0x1af8 <.text+0xaf8>
    685c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6860: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6864: 913c7c00     	add	x0, x0, #0xf1f
    6868: 52807601     	mov	w1, #0x3b0              // =944
    686c: 913d8042     	add	x2, x2, #0xf60
    6870: 97ffece2     	bl	0x1bf8 <.text+0xbf8>
    6874: 14000000     	b	0x6874 <.text+0x5874>
    6878: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    687c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6880: 913db821     	add	x1, x1, #0xf6e
    6884: 2a1f03e2     	mov	w2, wzr
    6888: 2a1f03e3     	mov	w3, wzr
    688c: 2a1f03e4     	mov	w4, wzr
    6890: 97ffec9a     	bl	0x1af8 <.text+0xaf8>
    6894: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6898: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    689c: 913c7c00     	add	x0, x0, #0xf1f
    68a0: 52807301     	mov	w1, #0x398              // =920
    68a4: 913d8042     	add	x2, x2, #0xf60
    68a8: 97ffecd4     	bl	0x1bf8 <.text+0xbf8>
    68ac: 14000000     	b	0x68ac <.text+0x58ac>
    68b0: d10103ff     	sub	sp, sp, #0x40
    68b4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    68b8: a90257f6     	stp	x22, x21, [sp, #0x20]
    68bc: a9034ff4     	stp	x20, x19, [sp, #0x30]
    68c0: 910043fd     	add	x29, sp, #0x10
    68c4: b4000480     	cbz	x0, 0x6954 <.text+0x5954>
    68c8: aa0103f5     	mov	x21, x1
    68cc: b4000861     	cbz	x1, 0x69d8 <.text+0x59d8>
    68d0: f0000056     	adrp	x22, 0x11000
    68d4: aa0203f4     	mov	x20, x2
    68d8: aa0003f3     	mov	x19, x0
    68dc: b94a9ac8     	ldr	w8, [x22, #0xa98]
    68e0: 350000c8     	cbnz	w8, 0x68f8 <.text+0x58f8>
    68e4: f0000048     	adrp	x8, 0x11000
    68e8: f9450508     	ldr	x8, [x8, #0xa08]
    68ec: a9402500     	ldp	x0, x9, [x8]
    68f0: f9400128     	ldr	x8, [x9]
    68f4: d63f0100     	blr	x8
    68f8: aa1303e0     	mov	x0, x19
    68fc: 97fffd75     	bl	0x5ed0 <.text+0x4ed0>
    6900: b4000460     	cbz	x0, 0x698c <.text+0x598c>
    6904: f9400c08     	ldr	x8, [x0, #0x18]
    6908: b4000428     	cbz	x8, 0x698c <.text+0x598c>
    690c: f9400108     	ldr	x8, [x8]
    6910: b4000468     	cbz	x8, 0x699c <.text+0x599c>
    6914: b94a9ac8     	ldr	w8, [x22, #0xa98]
    6918: 350000c8     	cbnz	w8, 0x6930 <.text+0x5930>
    691c: f0000048     	adrp	x8, 0x11000
    6920: f9450508     	ldr	x8, [x8, #0xa08]
    6924: a9402500     	ldp	x0, x9, [x8]
    6928: f9400528     	ldr	x8, [x9, #0x8]
    692c: d63f0100     	blr	x8
    6930: aa1303e0     	mov	x0, x19
    6934: a90053f5     	stp	x21, x20, [sp]
    6938: 94000fa5     	bl	0xa7cc <.text+0x97cc>
    693c: aa0003e3     	mov	x3, x0
    6940: 910003e0     	mov	x0, sp
    6944: 2a1f03e1     	mov	w1, wzr
    6948: aa1303e2     	mov	x2, x19
    694c: 97fff6c5     	bl	0x4460 <.text+0x3460>
    6950: 1400001d     	b	0x69c4 <.text+0x59c4>
    6954: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6958: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    695c: 913db821     	add	x1, x1, #0xf6e
    6960: 2a1f03e2     	mov	w2, wzr
    6964: 2a1f03e3     	mov	w3, wzr
    6968: 2a1f03e4     	mov	w4, wzr
    696c: 97ffec63     	bl	0x1af8 <.text+0xaf8>
    6970: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6974: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6978: 913c7c00     	add	x0, x0, #0xf1f
    697c: 528102c1     	mov	w1, #0x816              // =2070
    6980: 913d8042     	add	x2, x2, #0xf60
    6984: 97ffec9d     	bl	0x1bf8 <.text+0xbf8>
    6988: 14000000     	b	0x6988 <.text+0x5988>
    698c: 94000278     	bl	0x736c <.text+0x636c>
    6990: aa0003e1     	mov	x1, x0
    6994: aa1303e0     	mov	x0, x19
    6998: 94000077     	bl	0x6b74 <.text+0x5b74>
    699c: b0000041     	adrp	x1, 0xf000 <.text+0xe000>
    69a0: aa1303e0     	mov	x0, x19
    69a4: 91115c21     	add	x1, x1, #0x457
    69a8: 2a1f03e2     	mov	w2, wzr
    69ac: aa1503e3     	mov	x3, x21
    69b0: aa1403e4     	mov	x4, x20
    69b4: 97fff6c0     	bl	0x44b4 <.text+0x34b4>
    69b8: b40002c0     	cbz	x0, 0x6a10 <.text+0x5a10>
    69bc: b94a9ac8     	ldr	w8, [x22, #0xa98]
    69c0: 34000448     	cbz	w8, 0x6a48 <.text+0x5a48>
    69c4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    69c8: a94257f6     	ldp	x22, x21, [sp, #0x20]
    69cc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    69d0: 910103ff     	add	sp, sp, #0x40
    69d4: d65f03c0     	ret
    69d8: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    69dc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    69e0: 913db821     	add	x1, x1, #0xf6e
    69e4: 2a1f03e2     	mov	w2, wzr
    69e8: 2a1f03e3     	mov	w3, wzr
    69ec: 2a1f03e4     	mov	w4, wzr
    69f0: 97ffec42     	bl	0x1af8 <.text+0xaf8>
    69f4: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    69f8: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    69fc: 913c7c00     	add	x0, x0, #0xf1f
    6a00: 528102e1     	mov	w1, #0x817              // =2071
    6a04: 913d8042     	add	x2, x2, #0xf60
    6a08: 97ffec7c     	bl	0x1bf8 <.text+0xbf8>
    6a0c: 14000000     	b	0x6a0c <.text+0x5a0c>
    6a10: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6a14: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6a18: 913db821     	add	x1, x1, #0xf6e
    6a1c: 2a1f03e2     	mov	w2, wzr
    6a20: 2a1f03e3     	mov	w3, wzr
    6a24: 2a1f03e4     	mov	w4, wzr
    6a28: 97ffec34     	bl	0x1af8 <.text+0xaf8>
    6a2c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6a30: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6a34: 913c7c00     	add	x0, x0, #0xf1f
    6a38: 52810781     	mov	w1, #0x83c              // =2108
    6a3c: 913d8042     	add	x2, x2, #0xf60
    6a40: 97ffec6e     	bl	0x1bf8 <.text+0xbf8>
    6a44: 14000000     	b	0x6a44 <.text+0x5a44>
    6a48: f0000048     	adrp	x8, 0x11000
    6a4c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6a50: f9450508     	ldr	x8, [x8, #0xa08]
    6a54: a94257f6     	ldp	x22, x21, [sp, #0x20]
    6a58: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    6a5c: a9402500     	ldp	x0, x9, [x8]
    6a60: f9400521     	ldr	x1, [x9, #0x8]
    6a64: 910103ff     	add	sp, sp, #0x40
    6a68: d61f0020     	br	x1
    6a6c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6a70: a9014ff4     	stp	x20, x19, [sp, #0x10]
    6a74: 910003fd     	mov	x29, sp
    6a78: b40002a0     	cbz	x0, 0x6acc <.text+0x5acc>
    6a7c: aa0003f3     	mov	x19, x0
    6a80: f9400800     	ldr	x0, [x0, #0x10]
    6a84: aa0203e1     	mov	x1, x2
    6a88: 52800802     	mov	w2, #0x40               // =64
    6a8c: 94000f6a     	bl	0xa834 <.text+0x9834>
    6a90: 340003a0     	cbz	w0, 0x6b04 <.text+0x5b04>
    6a94: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6a98: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6a9c: 913db821     	add	x1, x1, #0xf6e
    6aa0: 2a1f03e2     	mov	w2, wzr
    6aa4: 2a1f03e3     	mov	w3, wzr
    6aa8: 2a1f03e4     	mov	w4, wzr
    6aac: 97ffec13     	bl	0x1af8 <.text+0xaf8>
    6ab0: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6ab4: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6ab8: 913c7c00     	add	x0, x0, #0xf1f
    6abc: 52809981     	mov	w1, #0x4cc              // =1228
    6ac0: 913d8042     	add	x2, x2, #0xf60
    6ac4: 97ffec4d     	bl	0x1bf8 <.text+0xbf8>
    6ac8: 14000000     	b	0x6ac8 <.text+0x5ac8>
    6acc: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6ad0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6ad4: 913db821     	add	x1, x1, #0xf6e
    6ad8: 2a1f03e2     	mov	w2, wzr
    6adc: 2a1f03e3     	mov	w3, wzr
    6ae0: 2a1f03e4     	mov	w4, wzr
    6ae4: 97ffec05     	bl	0x1af8 <.text+0xaf8>
    6ae8: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6aec: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6af0: 913c7c00     	add	x0, x0, #0xf1f
    6af4: 52809901     	mov	w1, #0x4c8              // =1224
    6af8: 913d8042     	add	x2, x2, #0xf60
    6afc: 97ffec3f     	bl	0x1bf8 <.text+0xbf8>
    6b00: 14000000     	b	0x6b00 <.text+0x5b00>
    6b04: a9415260     	ldp	x0, x20, [x19, #0x10]
    6b08: 52800081     	mov	w1, #0x4                // =4
    6b0c: 97fffd09     	bl	0x5f30 <.text+0x4f30>
    6b10: aa0003e1     	mov	x1, x0
    6b14: aa1403e0     	mov	x0, x20
    6b18: 94000017     	bl	0x6b74 <.text+0x5b74>
    6b1c: f9400268     	ldr	x8, [x19]
    6b20: b4000128     	cbz	x8, 0x6b44 <.text+0x5b44>
    6b24: f9400e74     	ldr	x20, [x19, #0x18]
    6b28: aa1403e0     	mov	x0, x20
    6b2c: 94000f28     	bl	0xa7cc <.text+0x97cc>
    6b30: aa0003e3     	mov	x3, x0
    6b34: aa1303e0     	mov	x0, x19
    6b38: 2a1f03e1     	mov	w1, wzr
    6b3c: aa1403e2     	mov	x2, x20
    6b40: 97fff648     	bl	0x4460 <.text+0x3460>
    6b44: f0000048     	adrp	x8, 0x11000
    6b48: 90000043     	adrp	x3, 0xe000 <.text+0xd000>
    6b4c: a9411664     	ldp	x4, x5, [x19, #0x10]
    6b50: 913dc863     	add	x3, x3, #0xf72
    6b54: 52800041     	mov	w1, #0x2                // =2
    6b58: f9450d00     	ldr	x0, [x8, #0xa18]
    6b5c: 52800062     	mov	w2, #0x3                // =3
    6b60: 94001b20     	bl	0xd7e0 <.text+0xc7e0>
    6b64: aa1303e0     	mov	x0, x19
    6b68: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    6b6c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    6b70: 17ffef3f     	b	0x286c <.text+0x186c>
    6b74: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    6b78: f9000bf7     	str	x23, [sp, #0x10]
    6b7c: a90257f6     	stp	x22, x21, [sp, #0x20]
    6b80: a9034ff4     	stp	x20, x19, [sp, #0x30]
    6b84: 910003fd     	mov	x29, sp
    6b88: b4000641     	cbz	x1, 0x6c50 <.text+0x5c50>
    6b8c: aa0003f6     	mov	x22, x0
    6b90: b40007c0     	cbz	x0, 0x6c88 <.text+0x5c88>
    6b94: f0000040     	adrp	x0, 0x11000
    6b98: aa0103f3     	mov	x19, x1
    6b9c: 9124e000     	add	x0, x0, #0x938
    6ba0: 940017d9     	bl	0xcb04 <.text+0xbb04>
    6ba4: b40008e0     	cbz	x0, 0x6cc0 <.text+0x5cc0>
    6ba8: f0000057     	adrp	x23, 0x11000
    6bac: aa0003f4     	mov	x20, x0
    6bb0: f9000816     	str	x22, [x0, #0x10]
    6bb4: b94a9ae8     	ldr	w8, [x23, #0xa98]
    6bb8: 350000c8     	cbnz	w8, 0x6bd0 <.text+0x5bd0>
    6bbc: f0000048     	adrp	x8, 0x11000
    6bc0: f9450508     	ldr	x8, [x8, #0xa08]
    6bc4: a9402500     	ldp	x0, x9, [x8]
    6bc8: f9400128     	ldr	x8, [x9]
    6bcc: d63f0100     	blr	x8
    6bd0: aa1603e0     	mov	x0, x22
    6bd4: 97fffcbf     	bl	0x5ed0 <.text+0x4ed0>
    6bd8: b4000900     	cbz	x0, 0x6cf8 <.text+0x5cf8>
    6bdc: f9400c08     	ldr	x8, [x0, #0x18]
    6be0: aa0003f5     	mov	x21, x0
    6be4: b4000948     	cbz	x8, 0x6d0c <.text+0x5d0c>
    6be8: f9400109     	ldr	x9, [x8]
    6bec: b4000909     	cbz	x9, 0x6d0c <.text+0x5d0c>
    6bf0: f9400908     	ldr	x8, [x8, #0x10]
    6bf4: f0000049     	adrp	x9, 0x11000
    6bf8: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    6bfc: 52800041     	mov	w1, #0x2                // =2
    6c00: 9116b063     	add	x3, x3, #0x5ac
    6c04: 52800062     	mov	w2, #0x3                // =3
    6c08: f9450d20     	ldr	x0, [x9, #0xa18]
    6c0c: aa1603e4     	mov	x4, x22
    6c10: f9400105     	ldr	x5, [x8]
    6c14: 94001af3     	bl	0xd7e0 <.text+0xc7e0>
    6c18: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6c1c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6c20: 913db821     	add	x1, x1, #0xf6e
    6c24: 2a1f03e2     	mov	w2, wzr
    6c28: 2a1f03e3     	mov	w3, wzr
    6c2c: 2a1f03e4     	mov	w4, wzr
    6c30: 97ffebb2     	bl	0x1af8 <.text+0xaf8>
    6c34: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6c38: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6c3c: 913c7c00     	add	x0, x0, #0xf1f
    6c40: 52805501     	mov	w1, #0x2a8              // =680
    6c44: 913d8042     	add	x2, x2, #0xf60
    6c48: 97ffebec     	bl	0x1bf8 <.text+0xbf8>
    6c4c: 14000000     	b	0x6c4c <.text+0x5c4c>
    6c50: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6c54: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6c58: 913db821     	add	x1, x1, #0xf6e
    6c5c: 2a1f03e2     	mov	w2, wzr
    6c60: 2a1f03e3     	mov	w3, wzr
    6c64: 2a1f03e4     	mov	w4, wzr
    6c68: 97ffeba4     	bl	0x1af8 <.text+0xaf8>
    6c6c: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6c70: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6c74: 913c7c00     	add	x0, x0, #0xf1f
    6c78: 528052a1     	mov	w1, #0x295              // =661
    6c7c: 913d8042     	add	x2, x2, #0xf60
    6c80: 97ffebde     	bl	0x1bf8 <.text+0xbf8>
    6c84: 14000000     	b	0x6c84 <.text+0x5c84>
    6c88: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6c8c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6c90: 913db821     	add	x1, x1, #0xf6e
    6c94: 2a1f03e2     	mov	w2, wzr
    6c98: 2a1f03e3     	mov	w3, wzr
    6c9c: 2a1f03e4     	mov	w4, wzr
    6ca0: 97ffeb96     	bl	0x1af8 <.text+0xaf8>
    6ca4: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6ca8: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6cac: 913c7c00     	add	x0, x0, #0xf1f
    6cb0: 528052c1     	mov	w1, #0x296              // =662
    6cb4: 913d8042     	add	x2, x2, #0xf60
    6cb8: 97ffebd0     	bl	0x1bf8 <.text+0xbf8>
    6cbc: 14000000     	b	0x6cbc <.text+0x5cbc>
    6cc0: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6cc4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6cc8: 913db821     	add	x1, x1, #0xf6e
    6ccc: 2a1f03e2     	mov	w2, wzr
    6cd0: 2a1f03e3     	mov	w3, wzr
    6cd4: 2a1f03e4     	mov	w4, wzr
    6cd8: 97ffeb88     	bl	0x1af8 <.text+0xaf8>
    6cdc: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6ce0: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6ce4: 913c7c00     	add	x0, x0, #0xf1f
    6ce8: 52805341     	mov	w1, #0x29a              // =666
    6cec: 913d8042     	add	x2, x2, #0xf60
    6cf0: 97ffebc2     	bl	0x1bf8 <.text+0xbf8>
    6cf4: 14000000     	b	0x6cf4 <.text+0x5cf4>
    6cf8: f0000048     	adrp	x8, 0x11000
    6cfc: f9000e93     	str	x19, [x20, #0x18]
    6d00: 9127e108     	add	x8, x8, #0x9f8
    6d04: aa1403f5     	mov	x21, x20
    6d08: 14000005     	b	0x6d1c <.text+0x5d1c>
    6d0c: f9000e88     	str	x8, [x20, #0x18]
    6d10: f0000048     	adrp	x8, 0x11000
    6d14: 91280108     	add	x8, x8, #0xa00
    6d18: f9000eb3     	str	x19, [x21, #0x18]
    6d1c: f9400109     	ldr	x9, [x8]
    6d20: a9007e89     	stp	x9, xzr, [x20]
    6d24: f9400109     	ldr	x9, [x8]
    6d28: b4000049     	cbz	x9, 0x6d30 <.text+0x5d30>
    6d2c: f9000534     	str	x20, [x9, #0x8]
    6d30: b94a9ae9     	ldr	w9, [x23, #0xa98]
    6d34: f9000114     	str	x20, [x8]
    6d38: 350000c9     	cbnz	w9, 0x6d50 <.text+0x5d50>
    6d3c: f0000048     	adrp	x8, 0x11000
    6d40: f9450508     	ldr	x8, [x8, #0xa08]
    6d44: a9402500     	ldp	x0, x9, [x8]
    6d48: f9400528     	ldr	x8, [x9, #0x8]
    6d4c: d63f0100     	blr	x8
    6d50: f9400268     	ldr	x8, [x19]
    6d54: b4000128     	cbz	x8, 0x6d78 <.text+0x5d78>
    6d58: f0000048     	adrp	x8, 0x11000
    6d5c: f9451d13     	ldr	x19, [x8, #0xa38]
    6d60: b40000d3     	cbz	x19, 0x6d78 <.text+0x5d78>
    6d64: aa1503e0     	mov	x0, x21
    6d68: aa1303e1     	mov	x1, x19
    6d6c: 940005c4     	bl	0x847c <.text+0x747c>
    6d70: f9400273     	ldr	x19, [x19]
    6d74: b5ffff93     	cbnz	x19, 0x6d64 <.text+0x5d64>
    6d78: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    6d7c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    6d80: f9400bf7     	ldr	x23, [sp, #0x10]
    6d84: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    6d88: d65f03c0     	ret
    6d8c: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    6d90: a9016ffc     	stp	x28, x27, [sp, #0x10]
    6d94: a90267fa     	stp	x26, x25, [sp, #0x20]
    6d98: a9035ff8     	stp	x24, x23, [sp, #0x30]
    6d9c: a90457f6     	stp	x22, x21, [sp, #0x40]
    6da0: a9054ff4     	stp	x20, x19, [sp, #0x50]
    6da4: 910003fd     	mov	x29, sp
    6da8: b4000180     	cbz	x0, 0x6dd8 <.text+0x5dd8>
    6dac: aa0003f3     	mov	x19, x0
    6db0: f9400000     	ldr	x0, [x0]
    6db4: b40003c0     	cbz	x0, 0x6e2c <.text+0x5e2c>
    6db8: aa0303f4     	mov	x20, x3
    6dbc: aa0203f5     	mov	x21, x2
    6dc0: aa0103f6     	mov	x22, x1
    6dc4: 94000e82     	bl	0xa7cc <.text+0x97cc>
    6dc8: f101001f     	cmp	x0, #0x40
    6dcc: 54000643     	b.lo	0x6e94 <.text+0x5e94>
    6dd0: f9400268     	ldr	x8, [x19]
    6dd4: 14000017     	b	0x6e30 <.text+0x5e30>
    6dd8: f0000048     	adrp	x8, 0x11000
    6ddc: 90000043     	adrp	x3, 0xe000 <.text+0xd000>
    6de0: 913ea463     	add	x3, x3, #0xfa9
    6de4: 2a1f03e1     	mov	w1, wzr
    6de8: 2a1f03e2     	mov	w2, wzr
    6dec: f9450d00     	ldr	x0, [x8, #0xa18]
    6df0: 94001a7c     	bl	0xd7e0 <.text+0xc7e0>
    6df4: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6df8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6dfc: 913db821     	add	x1, x1, #0xf6e
    6e00: 2a1f03e2     	mov	w2, wzr
    6e04: 2a1f03e3     	mov	w3, wzr
    6e08: 2a1f03e4     	mov	w4, wzr
    6e0c: 97ffeb3b     	bl	0x1af8 <.text+0xaf8>
    6e10: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6e14: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6e18: 913c7c00     	add	x0, x0, #0xf1f
    6e1c: 5280a221     	mov	w1, #0x511              // =1297
    6e20: 913d8042     	add	x2, x2, #0xf60
    6e24: 97ffeb75     	bl	0x1bf8 <.text+0xbf8>
    6e28: 14000000     	b	0x6e28 <.text+0x5e28>
    6e2c: aa1f03e8     	mov	x8, xzr
    6e30: f0000049     	adrp	x9, 0x11000
    6e34: b000004a     	adrp	x10, 0xf000 <.text+0xe000>
    6e38: 9100214a     	add	x10, x10, #0x8
    6e3c: f100011f     	cmp	x8, #0x0
    6e40: 90000043     	adrp	x3, 0xe000 <.text+0xd000>
    6e44: 9a880144     	csel	x4, x10, x8, eq
    6e48: f9450d20     	ldr	x0, [x9, #0xa18]
    6e4c: 913f5063     	add	x3, x3, #0xfd4
    6e50: 52800021     	mov	w1, #0x1                // =1
    6e54: 52800022     	mov	w2, #0x1                // =1
    6e58: 94001a62     	bl	0xd7e0 <.text+0xc7e0>
    6e5c: f0000021     	adrp	x1, 0xd000 <.text+0xc000>
    6e60: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    6e64: 913db821     	add	x1, x1, #0xf6e
    6e68: 2a1f03e2     	mov	w2, wzr
    6e6c: 2a1f03e3     	mov	w3, wzr
    6e70: 2a1f03e4     	mov	w4, wzr
    6e74: 97ffeb21     	bl	0x1af8 <.text+0xaf8>
    6e78: 90000040     	adrp	x0, 0xe000 <.text+0xd000>
    6e7c: f0000022     	adrp	x2, 0xd000 <.text+0xc000>
    6e80: 913c7c00     	add	x0, x0, #0xf1f
    6e84: 5280a301     	mov	w1, #0x518              // =1304
    6e88: 913d8042     	add	x2, x2, #0xf60
    6e8c: 97ffeb5b     	bl	0x1bf8 <.text+0xbf8>
    6e90: 14000000     	b	0x6e90 <.text+0x5e90>
    6e94: f9401e68     	ldr	x8, [x19, #0x38]
    6e98: b4000ce8     	cbz	x8, 0x7034 <.text+0x6034>
    6e9c: b9403266     	ldr	w6, [x19, #0x30]
    6ea0: 34000ca6     	cbz	w6, 0x7034 <.text+0x6034>
    6ea4: f0000059     	adrp	x25, 0x11000
    6ea8: f9400265     	ldr	x5, [x19]
    6eac: b9402267     	ldr	w7, [x19, #0x20]
    6eb0: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    6eb4: 9100f063     	add	x3, x3, #0x3c
    6eb8: 52800081     	mov	w1, #0x4                // =4
    6ebc: f9450f20     	ldr	x0, [x25, #0xa18]
    6ec0: 52800062     	mov	w2, #0x3                // =3
    6ec4: aa1303e4     	mov	x4, x19
    6ec8: 94001a46     	bl	0xd7e0 <.text+0xc7e0>
    6ecc: f0000048     	adrp	x8, 0x11000
    6ed0: b94a9908     	ldr	w8, [x8, #0xa98]
    6ed4: 350000c8     	cbnz	w8, 0x6eec <.text+0x5eec>
    6ed8: f0000048     	adrp	x8, 0x11000
    6edc: f9450508     	ldr	x8, [x8, #0xa08]
    6ee0: a9402500     	ldp	x0, x9, [x8]
    6ee4: f9400128     	ldr	x8, [x9]
    6ee8: d63f0100     	blr	x8
    6eec: b9403268     	ldr	w8, [x19, #0x30]
    6ef0: 34000508     	cbz	w8, 0x6f90 <.text+0x5f90>
    6ef4: aa1f03fb     	mov	x27, xzr
    6ef8: aa1f03fc     	mov	x28, xzr
    6efc: b4000076     	cbz	x22, 0x6f08 <.text+0x5f08>
    6f00: b87c7ad8     	ldr	w24, [x22, x28, lsl #2]
    6f04: 14000002     	b	0x6f0c <.text+0x5f0c>
    6f08: 2a1f03f8     	mov	w24, wzr
    6f0c: f9401e7a     	ldr	x26, [x19, #0x38]
    6f10: b0000043     	adrp	x3, 0xf000 <.text+0xe000>
    6f14: f9450f20     	ldr	x0, [x25, #0xa18]
    6f18: 52800061     	mov	w1, #0x3                // =3
    6f1c: 52800062     	mov	w2, #0x3                // =3
    6f20: 91179063     	add	x3, x3, #0x5e4
    6f24: 2a1803e6     	mov	w6, w24
    6f28: 8b1b0357     	add	x23, x26, x27
    6f2c: a94016e4     	ldp	x4, x5, [x23]
    6f30: 94001a2c     	bl	0xd7e0 <.text+0xc7e0>
    6f34: f94002e0     	ldr	x0, [x23]
    6f38: 97fffbe6     	bl	0x5ed0 <.text+0x4ed0>
    6f3c: b4000140     	cbz	x0, 0x6f64 <.text+0x5f64>
    6f40: f9400c08     	ldr	x8, [x0, #0x18]
    6f44: b4000108     	cbz	x8, 0x6f64 <.text+0x5f64>
    6f48: f9400109     	ldr	x9, [x8]
    6f4c: b5000a09     	cbnz	x9, 0x708c <.text+0x608c>
    6f50: f9400909     	ldr	x9, [x8, #0x10]
    6f54: b50009c9     	cbnz	x9, 0x708c <.text+0x608c>
    6f58: f9000913     	str	x19, [x8, #0x10]
    6f5c: b9003118     	str	w24, [x8, #0x30]
    6f60: 14000007     	b	0x6f7c <.text+0x5f7c>
    6f64: 94000102     	bl	0x736c <.text+0x636c>
    6f68: f9000813     	str	x19, [x0, #0x10]
    6f6c: aa0003e1     	mov	x1, x0
    6f70: b9003018     	str	w24, [x0, #0x30]
    6f74: f87b6b40     	ldr	x0, [x26, x27]
    6f78: 97fffeff     	bl	0x6b74 <.text+0x5b74>
    6f7c: b9403268     	ldr	w8, [x19, #0x30]
    6f80: 9100079c     	add	x28, x28, #0x1
    6f84: 9101237b     	add	x27, x27, #0x48
    6f88: eb08039f     	cmp	x28, x8
    6f8c: 54fffb83     	b.lo	0x6efc <.text+0x5efc>
    6f90: f0000048     	adrp	x8, 0x11000
    6f94: b94a9908     	ldr	w8, [x8, #0xa98]
    6f98: 350000c8     	cbnz	w8, 0x6fb0 <.text+0x5fb0>
    6f9c: f0000048     	adrp	x8, 0x11000
    6fa0: f9450508     	ldr	x8, [x8, #0xa08]
    6fa4: a9402500     	ldp	x0, x9, [x8]
    6fa8: f9400528     	ldr	x8, [x9, #0x8]
    6fac: d63f0100     	blr	x8
    6fb0: b9402268     	ldr	w8, [x19, #0x20]
    6fb4: 34000268     	cbz	w8, 0x7000 <.text+0x6000>
    6fb8: b0000056     	adrp	x22, 0xf000 <.text+0xe000>
    6fbc: aa1f03f7     	mov	x23, xzr
    6fc0: aa1f03f8     	mov	x24, xzr
    6fc4: 910252d6     	add	x22, x22, #0x94
    6fc8: f9401668     	ldr	x8, [x19, #0x28]
    6fcc: 52800061     	mov	w1, #0x3                // =3
    6fd0: f9450f20     	ldr	x0, [x25, #0xa18]
    6fd4: 528000e2     	mov	w2, #0x7                // =7
    6fd8: f9400265     	ldr	x5, [x19]
    6fdc: aa1603e3     	mov	x3, x22
    6fe0: aa1303e4     	mov	x4, x19
    6fe4: f8776906     	ldr	x6, [x8, x23]
    6fe8: 940019fe     	bl	0xd7e0 <.text+0xc7e0>
    6fec: b9402268     	ldr	w8, [x19, #0x20]
    6ff0: 91000718     	add	x24, x24, #0x1
    6ff4: 910062f7     	add	x23, x23, #0x18
    6ff8: eb08031f     	cmp	x24, x8
    6ffc: 54fffe63     	b.lo	0x6fc8 <.text+0x5fc8>
    7000: aa1503e0     	mov	x0, x21
    7004: aa1403e1     	mov	x1, x20
    7008: 97ffedf7     	bl	0x27e4 <.text+0x17e4>
    700c: f9000813     	str	x19, [x0, #0x10]
    7010: b900181f     	str	wzr, [x0, #0x18]
    7014: 97fffbe5     	bl	0x5fa8 <.text+0x4fa8>
    7018: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    701c: a94457f6     	ldp	x22, x21, [sp, #0x40]
    7020: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    7024: a94267fa     	ldp	x26, x25, [sp, #0x20]
    7028: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    702c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    7030: 1400002c     	b	0x70e0 <.text+0x60e0>
    7034: d0000048     	adrp	x8, 0x11000
    7038: f9400264     	ldr	x4, [x19]
    703c: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7040: 52800021     	mov	w1, #0x1                // =1
    7044: 91003463     	add	x3, x3, #0xd
    7048: 52800022     	mov	w2, #0x1                // =1
    704c: f9450d00     	ldr	x0, [x8, #0xa18]
    7050: 940019e4     	bl	0xd7e0 <.text+0xc7e0>
    7054: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7058: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    705c: 913db821     	add	x1, x1, #0xf6e
    7060: 2a1f03e2     	mov	w2, wzr
    7064: 2a1f03e3     	mov	w3, wzr
    7068: 2a1f03e4     	mov	w4, wzr
    706c: 97ffeaa3     	bl	0x1af8 <.text+0xaf8>
    7070: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7074: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7078: 913c7c00     	add	x0, x0, #0xf1f
    707c: 5280a3e1     	mov	w1, #0x51f              // =1311
    7080: 913d8042     	add	x2, x2, #0xf60
    7084: 97ffeadd     	bl	0x1bf8 <.text+0xbf8>
    7088: 14000000     	b	0x7088 <.text+0x6088>
    708c: f9450f20     	ldr	x0, [x25, #0xa18]
    7090: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7094: f87b6b44     	ldr	x4, [x26, x27]
    7098: 9105bc63     	add	x3, x3, #0x16f
    709c: 52800021     	mov	w1, #0x1                // =1
    70a0: 52800022     	mov	w2, #0x1                // =1
    70a4: 940019cf     	bl	0xd7e0 <.text+0xc7e0>
    70a8: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    70ac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    70b0: 913db821     	add	x1, x1, #0xf6e
    70b4: 2a1f03e2     	mov	w2, wzr
    70b8: 2a1f03e3     	mov	w3, wzr
    70bc: 2a1f03e4     	mov	w4, wzr
    70c0: 97ffea8e     	bl	0x1af8 <.text+0xaf8>
    70c4: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    70c8: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    70cc: 913c7c00     	add	x0, x0, #0xf1f
    70d0: 528064e1     	mov	w1, #0x327              // =807
    70d4: 913d8042     	add	x2, x2, #0xf60
    70d8: 97ffeac8     	bl	0x1bf8 <.text+0xbf8>
    70dc: 14000000     	b	0x70dc <.text+0x60dc>
    70e0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    70e4: a90157f6     	stp	x22, x21, [sp, #0x10]
    70e8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    70ec: 910003fd     	mov	x29, sp
    70f0: d0000055     	adrp	x21, 0x11000
    70f4: d0000054     	adrp	x20, 0x11000
    70f8: d0000056     	adrp	x22, 0x11000
    70fc: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7100: 350000a8     	cbnz	w8, 0x7114 <.text+0x6114>
    7104: f9450688     	ldr	x8, [x20, #0xa08]
    7108: a9402500     	ldp	x0, x9, [x8]
    710c: f9400128     	ldr	x8, [x9]
    7110: d63f0100     	blr	x8
    7114: f94502d3     	ldr	x19, [x22, #0xa00]
    7118: b40001d3     	cbz	x19, 0x7150 <.text+0x6150>
    711c: f9400268     	ldr	x8, [x19]
    7120: f90502c8     	str	x8, [x22, #0xa00]
    7124: b4000048     	cbz	x8, 0x712c <.text+0x612c>
    7128: f900051f     	str	xzr, [x8, #0x8]
    712c: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7130: 350000a8     	cbnz	w8, 0x7144 <.text+0x6144>
    7134: f9450688     	ldr	x8, [x20, #0xa08]
    7138: a9402500     	ldp	x0, x9, [x8]
    713c: f9400528     	ldr	x8, [x9, #0x8]
    7140: d63f0100     	blr	x8
    7144: aa1303e0     	mov	x0, x19
    7148: 940004e4     	bl	0x84d8 <.text+0x74d8>
    714c: 17ffffec     	b	0x70fc <.text+0x60fc>
    7150: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7154: 350000a8     	cbnz	w8, 0x7168 <.text+0x6168>
    7158: f9450688     	ldr	x8, [x20, #0xa08]
    715c: a9402500     	ldp	x0, x9, [x8]
    7160: f9400528     	ldr	x8, [x9, #0x8]
    7164: d63f0100     	blr	x8
    7168: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    716c: aa1f03e0     	mov	x0, xzr
    7170: a94157f6     	ldp	x22, x21, [sp, #0x10]
    7174: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    7178: 140004d8     	b	0x84d8 <.text+0x74d8>
    717c: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    7180: f9000bf7     	str	x23, [sp, #0x10]
    7184: a90257f6     	stp	x22, x21, [sp, #0x20]
    7188: a9034ff4     	stp	x20, x19, [sp, #0x30]
    718c: 910003fd     	mov	x29, sp
    7190: b4000620     	cbz	x0, 0x7254 <.text+0x6254>
    7194: aa0103f3     	mov	x19, x1
    7198: b4000881     	cbz	x1, 0x72a8 <.text+0x62a8>
    719c: aa0003f4     	mov	x20, x0
    71a0: aa1303e0     	mov	x0, x19
    71a4: aa0303f5     	mov	x21, x3
    71a8: aa0203f6     	mov	x22, x2
    71ac: 94000d88     	bl	0xa7cc <.text+0x97cc>
    71b0: f101001f     	cmp	x0, #0x40
    71b4: 540007e2     	b.hs	0x72b0 <.text+0x62b0>
    71b8: d0000057     	adrp	x23, 0x11000
    71bc: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    71c0: 9104f463     	add	x3, x3, #0x13d
    71c4: 52800041     	mov	w1, #0x2                // =2
    71c8: 52800062     	mov	w2, #0x3                // =3
    71cc: aa1403e4     	mov	x4, x20
    71d0: f9450ee0     	ldr	x0, [x23, #0xa18]
    71d4: aa1303e5     	mov	x5, x19
    71d8: 94001982     	bl	0xd7e0 <.text+0xc7e0>
    71dc: aa1303e0     	mov	x0, x19
    71e0: 97fffb3c     	bl	0x5ed0 <.text+0x4ed0>
    71e4: b4000920     	cbz	x0, 0x7308 <.text+0x6308>
    71e8: f9400c08     	ldr	x8, [x0, #0x18]
    71ec: b40008e8     	cbz	x8, 0x7308 <.text+0x6308>
    71f0: f9400109     	ldr	x9, [x8]
    71f4: b5000069     	cbnz	x9, 0x7200 <.text+0x6200>
    71f8: f9400909     	ldr	x9, [x8, #0x10]
    71fc: b4000b09     	cbz	x9, 0x735c <.text+0x635c>
    7200: f9450ee0     	ldr	x0, [x23, #0xa18]
    7204: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7208: 9105bc63     	add	x3, x3, #0x16f
    720c: 52800021     	mov	w1, #0x1                // =1
    7210: 52800022     	mov	w2, #0x1                // =1
    7214: aa1303e4     	mov	x4, x19
    7218: 94001972     	bl	0xd7e0 <.text+0xc7e0>
    721c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7220: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7224: 913db821     	add	x1, x1, #0xf6e
    7228: 2a1f03e2     	mov	w2, wzr
    722c: 2a1f03e3     	mov	w3, wzr
    7230: 2a1f03e4     	mov	w4, wzr
    7234: 97ffea31     	bl	0x1af8 <.text+0xaf8>
    7238: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    723c: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7240: 913c7c00     	add	x0, x0, #0xf1f
    7244: 5280b1c1     	mov	w1, #0x58e              // =1422
    7248: 913d8042     	add	x2, x2, #0xf60
    724c: 97ffea6b     	bl	0x1bf8 <.text+0xbf8>
    7250: 14000000     	b	0x7250 <.text+0x6250>
    7254: d0000048     	adrp	x8, 0x11000
    7258: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    725c: 91035063     	add	x3, x3, #0xd4
    7260: 2a1f03e1     	mov	w1, wzr
    7264: 2a1f03e2     	mov	w2, wzr
    7268: f9450d00     	ldr	x0, [x8, #0xa18]
    726c: 9400195d     	bl	0xd7e0 <.text+0xc7e0>
    7270: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7274: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7278: 913db821     	add	x1, x1, #0xf6e
    727c: 2a1f03e2     	mov	w2, wzr
    7280: 2a1f03e3     	mov	w3, wzr
    7284: 2a1f03e4     	mov	w4, wzr
    7288: 97ffea1c     	bl	0x1af8 <.text+0xaf8>
    728c: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7290: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7294: 913c7c00     	add	x0, x0, #0xf1f
    7298: 5280ae21     	mov	w1, #0x571              // =1393
    729c: 913d8042     	add	x2, x2, #0xf60
    72a0: 97ffea56     	bl	0x1bf8 <.text+0xbf8>
    72a4: 14000000     	b	0x72a4 <.text+0x62a4>
    72a8: 90000053     	adrp	x19, 0xf000 <.text+0xe000>
    72ac: 91002273     	add	x19, x19, #0x8
    72b0: d0000048     	adrp	x8, 0x11000
    72b4: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    72b8: 91041463     	add	x3, x3, #0x105
    72bc: 52800021     	mov	w1, #0x1                // =1
    72c0: 52800022     	mov	w2, #0x1                // =1
    72c4: aa1303e4     	mov	x4, x19
    72c8: f9450d00     	ldr	x0, [x8, #0xa18]
    72cc: 94001945     	bl	0xd7e0 <.text+0xc7e0>
    72d0: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    72d4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    72d8: 913db821     	add	x1, x1, #0xf6e
    72dc: 2a1f03e2     	mov	w2, wzr
    72e0: 2a1f03e3     	mov	w3, wzr
    72e4: 2a1f03e4     	mov	w4, wzr
    72e8: 97ffea04     	bl	0x1af8 <.text+0xaf8>
    72ec: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    72f0: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    72f4: 913c7c00     	add	x0, x0, #0xf1f
    72f8: 5280af01     	mov	w1, #0x578              // =1400
    72fc: 913d8042     	add	x2, x2, #0xf60
    7300: 97ffea3e     	bl	0x1bf8 <.text+0xbf8>
    7304: 14000000     	b	0x7304 <.text+0x6304>
    7308: 94000019     	bl	0x736c <.text+0x636c>
    730c: d0000048     	adrp	x8, 0x11000
    7310: aa0003e1     	mov	x1, x0
    7314: 91194108     	add	x8, x8, #0x650
    7318: f9000808     	str	x8, [x0, #0x10]
    731c: aa1303e0     	mov	x0, x19
    7320: 97fffe15     	bl	0x6b74 <.text+0x5b74>
    7324: aa1603e0     	mov	x0, x22
    7328: aa1503e1     	mov	x1, x21
    732c: 97ffed2e     	bl	0x27e4 <.text+0x17e4>
    7330: f0ffffe1     	adrp	x1, 0x6000 <.text+0x5000>
    7334: aa0003e2     	mov	x2, x0
    7338: a9014c14     	stp	x20, x19, [x0, #0x10]
    733c: 9129b021     	add	x1, x1, #0xa6c
    7340: aa1403e0     	mov	x0, x20
    7344: 97fffd5b     	bl	0x68b0 <.text+0x58b0>
    7348: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    734c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    7350: f9400bf7     	ldr	x23, [sp, #0x10]
    7354: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    7358: 17ffff62     	b	0x70e0 <.text+0x60e0>
    735c: d0000049     	adrp	x9, 0x11000
    7360: 91194129     	add	x9, x9, #0x650
    7364: f9000909     	str	x9, [x8, #0x10]
    7368: 17ffffef     	b	0x7324 <.text+0x6324>
    736c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    7370: f9000bf3     	str	x19, [sp, #0x10]
    7374: 910003fd     	mov	x29, sp
    7378: d0000040     	adrp	x0, 0x11000
    737c: 9121e000     	add	x0, x0, #0x878
    7380: 940015e1     	bl	0xcb04 <.text+0xbb04>
    7384: b4000220     	cbz	x0, 0x73c8 <.text+0x63c8>
    7388: 52801602     	mov	w2, #0xb0               // =176
    738c: 2a1f03e1     	mov	w1, wzr
    7390: aa0003f3     	mov	x19, x0
    7394: 94000d08     	bl	0xa7b4 <.text+0x97b4>
    7398: 2a1f03e0     	mov	w0, wzr
    739c: 2a1f03e1     	mov	w1, wzr
    73a0: 94001671     	bl	0xcd64 <.text+0xbd64>
    73a4: f9003e60     	str	x0, [x19, #0x78]
    73a8: b40002c0     	cbz	x0, 0x7400 <.text+0x6400>
    73ac: d0000048     	adrp	x8, 0x11000
    73b0: aa1303e0     	mov	x0, x19
    73b4: f9450908     	ldr	x8, [x8, #0xa10]
    73b8: f9004268     	str	x8, [x19, #0x80]
    73bc: f9400bf3     	ldr	x19, [sp, #0x10]
    73c0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    73c4: d65f03c0     	ret
    73c8: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    73cc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    73d0: 913db821     	add	x1, x1, #0xf6e
    73d4: 2a1f03e2     	mov	w2, wzr
    73d8: 2a1f03e3     	mov	w3, wzr
    73dc: 2a1f03e4     	mov	w4, wzr
    73e0: 97ffe9c6     	bl	0x1af8 <.text+0xaf8>
    73e4: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    73e8: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    73ec: 913c7c00     	add	x0, x0, #0xf1f
    73f0: 52805e21     	mov	w1, #0x2f1              // =753
    73f4: 913d8042     	add	x2, x2, #0xf60
    73f8: 97ffea00     	bl	0x1bf8 <.text+0xbf8>
    73fc: 14000000     	b	0x73fc <.text+0x63fc>
    7400: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7404: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7408: 913db821     	add	x1, x1, #0xf6e
    740c: 2a1f03e2     	mov	w2, wzr
    7410: 2a1f03e3     	mov	w3, wzr
    7414: 2a1f03e4     	mov	w4, wzr
    7418: 97ffe9b8     	bl	0x1af8 <.text+0xaf8>
    741c: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7420: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7424: 913c7c00     	add	x0, x0, #0xf1f
    7428: 52805ee1     	mov	w1, #0x2f7              // =759
    742c: 913d8042     	add	x2, x2, #0xf60
    7430: 97ffe9f2     	bl	0x1bf8 <.text+0xbf8>
    7434: 14000000     	b	0x7434 <.text+0x6434>
    7438: d10403ff     	sub	sp, sp, #0x100
    743c: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
    7440: a90b6ffc     	stp	x28, x27, [sp, #0xb0]
    7444: a90c67fa     	stp	x26, x25, [sp, #0xc0]
    7448: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
    744c: a90e57f6     	stp	x22, x21, [sp, #0xe0]
    7450: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
    7454: 910283fd     	add	x29, sp, #0xa0
    7458: b40011c0     	cbz	x0, 0x7690 <.text+0x6690>
    745c: d0000057     	adrp	x23, 0x11000
    7460: aa0003f3     	mov	x19, x0
    7464: aa0103f4     	mov	x20, x1
    7468: b94a9ae8     	ldr	w8, [x23, #0xa98]
    746c: 350000c8     	cbnz	w8, 0x7484 <.text+0x6484>
    7470: d0000048     	adrp	x8, 0x11000
    7474: f9450508     	ldr	x8, [x8, #0xa08]
    7478: a9402500     	ldp	x0, x9, [x8]
    747c: f9400128     	ldr	x8, [x9]
    7480: d63f0100     	blr	x8
    7484: f9401e68     	ldr	x8, [x19, #0x38]
    7488: f9400100     	ldr	x0, [x8]
    748c: 97fffa91     	bl	0x5ed0 <.text+0x4ed0>
    7490: b4000500     	cbz	x0, 0x7530 <.text+0x6530>
    7494: f9400c19     	ldr	x25, [x0, #0x18]
    7498: b40004d9     	cbz	x25, 0x7530 <.text+0x6530>
    749c: f9400328     	ldr	x8, [x25]
    74a0: b40013e8     	cbz	x8, 0x771c <.text+0x671c>
    74a4: b94a9ae8     	ldr	w8, [x23, #0xa98]
    74a8: 350000c8     	cbnz	w8, 0x74c0 <.text+0x64c0>
    74ac: d0000048     	adrp	x8, 0x11000
    74b0: f9450508     	ldr	x8, [x8, #0xa08]
    74b4: a9402500     	ldp	x0, x9, [x8]
    74b8: f9400528     	ldr	x8, [x9, #0x8]
    74bc: d63f0100     	blr	x8
    74c0: d000005a     	adrp	x26, 0x11000
    74c4: f9400264     	ldr	x4, [x19]
    74c8: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    74cc: 52800021     	mov	w1, #0x1                // =1
    74d0: 911a0c63     	add	x3, x3, #0x683
    74d4: 52800022     	mov	w2, #0x1                // =1
    74d8: f9450f40     	ldr	x0, [x26, #0xa18]
    74dc: 52800035     	mov	w21, #0x1               // =1
    74e0: 940018c0     	bl	0xd7e0 <.text+0xc7e0>
    74e4: 52801302     	mov	w2, #0x98               // =152
    74e8: 910023e0     	add	x0, sp, #0x8
    74ec: 2a1f03e1     	mov	w1, wzr
    74f0: 94000cb1     	bl	0xa7b4 <.text+0x97b4>
    74f4: b9003bf5     	str	w21, [sp, #0x38]
    74f8: aa1303e0     	mov	x0, x19
    74fc: f9400b35     	ldr	x21, [x25, #0x10]
    7500: aa1503e1     	mov	x1, x21
    7504: 94000293     	bl	0x7f50 <.text+0x6f50>
    7508: 340014e0     	cbz	w0, 0x77a4 <.text+0x67a4>
    750c: 39426328     	ldrb	w8, [x25, #0x98]
    7510: 37081668     	tbnz	w8, #0x1, 0x77dc <.text+0x67dc>
    7514: f9450f40     	ldr	x0, [x26, #0xa18]
    7518: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    751c: 911b3863     	add	x3, x3, #0x6ce
    7520: 2a1f03e1     	mov	w1, wzr
    7524: 2a1f03e2     	mov	w2, wzr
    7528: 940018ae     	bl	0xd7e0 <.text+0xc7e0>
    752c: 1400016f     	b	0x7ae8 <.text+0x6ae8>
    7530: b94a9ae8     	ldr	w8, [x23, #0xa98]
    7534: 350000c8     	cbnz	w8, 0x754c <.text+0x654c>
    7538: d0000048     	adrp	x8, 0x11000
    753c: f9450508     	ldr	x8, [x8, #0xa08]
    7540: a9402500     	ldp	x0, x9, [x8]
    7544: f9400528     	ldr	x8, [x9, #0x8]
    7548: d63f0100     	blr	x8
    754c: d0000055     	adrp	x21, 0x11000
    7550: f9400264     	ldr	x4, [x19]
    7554: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7558: 52800021     	mov	w1, #0x1                // =1
    755c: 91189c63     	add	x3, x3, #0x627
    7560: 52800022     	mov	w2, #0x1                // =1
    7564: f9450ea0     	ldr	x0, [x21, #0xa18]
    7568: 9400189e     	bl	0xd7e0 <.text+0xc7e0>
    756c: 39404268     	ldrb	w8, [x19, #0x10]
    7570: 37000ac8     	tbnz	w8, #0x0, 0x76c8 <.text+0x66c8>
    7574: aa1303e0     	mov	x0, x19
    7578: 52800801     	mov	w1, #0x40               // =64
    757c: 94000426     	bl	0x8614 <.text+0x7614>
    7580: b4000f60     	cbz	x0, 0x776c <.text+0x676c>
    7584: b9402008     	ldr	w8, [x0, #0x20]
    7588: aa0003f5     	mov	x21, x0
    758c: f9401660     	ldr	x0, [x19, #0x28]
    7590: 8b080508     	add	x8, x8, x8, lsl #1
    7594: d37df101     	lsl	x1, x8, #3
    7598: 9400041f     	bl	0x8614 <.text+0x7614>
    759c: f90016a0     	str	x0, [x21, #0x28]
    75a0: b4001e20     	cbz	x0, 0x7964 <.text+0x6964>
    75a4: b94032a8     	ldr	w8, [x21, #0x30]
    75a8: f9401e60     	ldr	x0, [x19, #0x38]
    75ac: 8b080d08     	add	x8, x8, x8, lsl #3
    75b0: d37df101     	lsl	x1, x8, #3
    75b4: 94000418     	bl	0x8614 <.text+0x7614>
    75b8: f9001ea0     	str	x0, [x21, #0x38]
    75bc: b4001f00     	cbz	x0, 0x799c <.text+0x699c>
    75c0: f94002b6     	ldr	x22, [x21]
    75c4: aa1603e0     	mov	x0, x22
    75c8: 94000c81     	bl	0xa7cc <.text+0x97cc>
    75cc: 91000401     	add	x1, x0, #0x1
    75d0: aa1603e0     	mov	x0, x22
    75d4: 94000410     	bl	0x8614 <.text+0x7614>
    75d8: b94022a8     	ldr	w8, [x21, #0x20]
    75dc: f90002a0     	str	x0, [x21]
    75e0: 34000228     	cbz	w8, 0x7624 <.text+0x6624>
    75e4: aa1f03f7     	mov	x23, xzr
    75e8: aa1f03f8     	mov	x24, xzr
    75ec: f9401668     	ldr	x8, [x19, #0x28]
    75f0: f8776916     	ldr	x22, [x8, x23]
    75f4: aa1603e0     	mov	x0, x22
    75f8: 94000c75     	bl	0xa7cc <.text+0x97cc>
    75fc: 91000401     	add	x1, x0, #0x1
    7600: aa1603e0     	mov	x0, x22
    7604: 94000404     	bl	0x8614 <.text+0x7614>
    7608: f94016a8     	ldr	x8, [x21, #0x28]
    760c: 91000718     	add	x24, x24, #0x1
    7610: f8376900     	str	x0, [x8, x23]
    7614: 910062f7     	add	x23, x23, #0x18
    7618: b94022a8     	ldr	w8, [x21, #0x20]
    761c: eb08031f     	cmp	x24, x8
    7620: 54fffe63     	b.lo	0x75ec <.text+0x65ec>
    7624: b94032a8     	ldr	w8, [x21, #0x30]
    7628: 34000228     	cbz	w8, 0x766c <.text+0x666c>
    762c: aa1f03f7     	mov	x23, xzr
    7630: aa1f03f8     	mov	x24, xzr
    7634: f9401e68     	ldr	x8, [x19, #0x38]
    7638: f8776916     	ldr	x22, [x8, x23]
    763c: aa1603e0     	mov	x0, x22
    7640: 94000c63     	bl	0xa7cc <.text+0x97cc>
    7644: 91000401     	add	x1, x0, #0x1
    7648: aa1603e0     	mov	x0, x22
    764c: 940003f2     	bl	0x8614 <.text+0x7614>
    7650: f9401ea8     	ldr	x8, [x21, #0x38]
    7654: 91000718     	add	x24, x24, #0x1
    7658: f8376900     	str	x0, [x8, x23]
    765c: 910122f7     	add	x23, x23, #0x48
    7660: b94032a8     	ldr	w8, [x21, #0x30]
    7664: eb08031f     	cmp	x24, x8
    7668: 54fffe63     	b.lo	0x7634 <.text+0x6634>
    766c: b94012a8     	ldr	w8, [x21, #0x10]
    7670: aa1503e0     	mov	x0, x21
    7674: aa1403e1     	mov	x1, x20
    7678: aa1f03e2     	mov	x2, xzr
    767c: aa1f03e3     	mov	x3, xzr
    7680: 321f0108     	orr	w8, w8, #0x2
    7684: b90012a8     	str	w8, [x21, #0x10]
    7688: 97fffdc1     	bl	0x6d8c <.text+0x5d8c>
    768c: 14000117     	b	0x7ae8 <.text+0x6ae8>
    7690: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7694: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7698: 913db821     	add	x1, x1, #0xf6e
    769c: 2a1f03e2     	mov	w2, wzr
    76a0: 2a1f03e3     	mov	w3, wzr
    76a4: 2a1f03e4     	mov	w4, wzr
    76a8: 97ffe914     	bl	0x1af8 <.text+0xaf8>
    76ac: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    76b0: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    76b4: 913c7c00     	add	x0, x0, #0xf1f
    76b8: 5280d081     	mov	w1, #0x684              // =1668
    76bc: 913d8042     	add	x2, x2, #0xf60
    76c0: 97ffe94e     	bl	0x1bf8 <.text+0xbf8>
    76c4: 14000000     	b	0x76c4 <.text+0x66c4>
    76c8: f9450ea0     	ldr	x0, [x21, #0xa18]
    76cc: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    76d0: f9400264     	ldr	x4, [x19]
    76d4: 91196c63     	add	x3, x3, #0x65b
    76d8: 52800021     	mov	w1, #0x1                // =1
    76dc: 52800022     	mov	w2, #0x1                // =1
    76e0: 94001840     	bl	0xd7e0 <.text+0xc7e0>
    76e4: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    76e8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    76ec: 913db821     	add	x1, x1, #0xf6e
    76f0: 2a1f03e2     	mov	w2, wzr
    76f4: 2a1f03e3     	mov	w3, wzr
    76f8: 2a1f03e4     	mov	w4, wzr
    76fc: 97ffe8ff     	bl	0x1af8 <.text+0xaf8>
    7700: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7704: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7708: 913c7c00     	add	x0, x0, #0xf1f
    770c: 5280b5e1     	mov	w1, #0x5af              // =1455
    7710: 913d8042     	add	x2, x2, #0xf60
    7714: 97ffe939     	bl	0x1bf8 <.text+0xbf8>
    7718: 14000000     	b	0x7718 <.text+0x6718>
    771c: f9400b28     	ldr	x8, [x25, #0x10]
    7720: d0000049     	adrp	x9, 0x11000
    7724: 91194129     	add	x9, x9, #0x650
    7728: eb09011f     	cmp	x8, x9
    772c: fa401904     	ccmp	x8, #0x0, #0x4, ne
    7730: 54000e01     	b.ne	0x78f0 <.text+0x68f0>
    7734: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7738: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    773c: 913db821     	add	x1, x1, #0xf6e
    7740: 2a1f03e2     	mov	w2, wzr
    7744: 2a1f03e3     	mov	w3, wzr
    7748: 2a1f03e4     	mov	w4, wzr
    774c: 97ffe8eb     	bl	0x1af8 <.text+0xaf8>
    7750: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7754: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7758: 913c7c00     	add	x0, x0, #0xf1f
    775c: 5280c1e1     	mov	w1, #0x60f              // =1551
    7760: 913d8042     	add	x2, x2, #0xf60
    7764: 97ffe925     	bl	0x1bf8 <.text+0xbf8>
    7768: 14000000     	b	0x7768 <.text+0x6768>
    776c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7770: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7774: 913db821     	add	x1, x1, #0xf6e
    7778: 2a1f03e2     	mov	w2, wzr
    777c: 2a1f03e3     	mov	w3, wzr
    7780: 2a1f03e4     	mov	w4, wzr
    7784: 97ffe8dd     	bl	0x1af8 <.text+0xaf8>
    7788: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    778c: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7790: 913c7c00     	add	x0, x0, #0xf1f
    7794: 52802de1     	mov	w1, #0x16f              // =367
    7798: 913d8042     	add	x2, x2, #0xf60
    779c: 97ffe917     	bl	0x1bf8 <.text+0xbf8>
    77a0: 14000000     	b	0x77a0 <.text+0x67a0>
    77a4: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    77a8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    77ac: 913db821     	add	x1, x1, #0xf6e
    77b0: 2a1f03e2     	mov	w2, wzr
    77b4: 2a1f03e3     	mov	w3, wzr
    77b8: 2a1f03e4     	mov	w4, wzr
    77bc: 97ffe8cf     	bl	0x1af8 <.text+0xaf8>
    77c0: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    77c4: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    77c8: 913c7c00     	add	x0, x0, #0xf1f
    77cc: 5280b9e1     	mov	w1, #0x5cf              // =1487
    77d0: 913d8042     	add	x2, x2, #0xf60
    77d4: 97ffe909     	bl	0x1bf8 <.text+0xbf8>
    77d8: 14000000     	b	0x77d8 <.text+0x67d8>
    77dc: f9400668     	ldr	x8, [x19, #0x8]
    77e0: b94032a9     	ldr	w9, [x21, #0x30]
    77e4: f90006a8     	str	x8, [x21, #0x8]
    77e8: f9400e68     	ldr	x8, [x19, #0x18]
    77ec: f9000ea8     	str	x8, [x21, #0x18]
    77f0: 34000769     	cbz	w9, 0x78dc <.text+0x68dc>
    77f4: 90000056     	adrp	x22, 0xf000 <.text+0xe000>
    77f8: aa1f03fb     	mov	x27, xzr
    77fc: aa1f03fc     	mov	x28, xzr
    7800: 910023f8     	add	x24, sp, #0x8
    7804: 911ab2d6     	add	x22, x22, #0x6ac
    7808: f9401ea8     	ldr	x8, [x21, #0x38]
    780c: 8b1b0108     	add	x8, x8, x27
    7810: f9402117     	ldr	x23, [x8, #0x40]
    7814: b9409ae8     	ldr	w8, [x23, #0x98]
    7818: b94032ea     	ldr	w10, [x23, #0x30]
    781c: 121e7908     	and	w8, w8, #0xfffffffd
    7820: b9009ae8     	str	w8, [x23, #0x98]
    7824: f9401e68     	ldr	x8, [x19, #0x38]
    7828: f9401ea9     	ldr	x9, [x21, #0x38]
    782c: 8b1b0108     	add	x8, x8, x27
    7830: 8b1b0129     	add	x9, x9, x27
    7834: f9401508     	ldr	x8, [x8, #0x28]
    7838: f9001528     	str	x8, [x9, #0x28]
    783c: f9401e68     	ldr	x8, [x19, #0x38]
    7840: f9401ea9     	ldr	x9, [x21, #0x38]
    7844: 8b1b0108     	add	x8, x8, x27
    7848: 8b1b0129     	add	x9, x9, x27
    784c: f9401908     	ldr	x8, [x8, #0x30]
    7850: f9001928     	str	x8, [x9, #0x30]
    7854: f9401e68     	ldr	x8, [x19, #0x38]
    7858: f9401ea9     	ldr	x9, [x21, #0x38]
    785c: 8b1b0108     	add	x8, x8, x27
    7860: 8b1b0129     	add	x9, x9, x27
    7864: f9400d08     	ldr	x8, [x8, #0x18]
    7868: f9000d28     	str	x8, [x9, #0x18]
    786c: f9400ee8     	ldr	x8, [x23, #0x18]
    7870: f100011f     	cmp	x8, #0x0
    7874: 1a9f1142     	csel	w2, w10, wzr, ne
    7878: b4000074     	cbz	x20, 0x7884 <.text+0x6884>
    787c: b5000048     	cbnz	x8, 0x7884 <.text+0x6884>
    7880: b87c7a82     	ldr	w2, [x20, x28, lsl #2]
    7884: f9400ae8     	ldr	x8, [x23, #0x10]
    7888: 910023e1     	add	x1, sp, #0x8
    788c: f9003af8     	str	x24, [x23, #0x70]
    7890: aa1703e0     	mov	x0, x23
    7894: f9400508     	ldr	x8, [x8, #0x8]
    7898: d63f0100     	blr	x8
    789c: 2a0003e1     	mov	w1, w0
    78a0: aa1703e0     	mov	x0, x23
    78a4: 9400071f     	bl	0x9520 <.text+0x8520>
    78a8: f9003aff     	str	xzr, [x23, #0x70]
    78ac: 52800021     	mov	w1, #0x1                // =1
    78b0: f9401ea8     	ldr	x8, [x21, #0x38]
    78b4: 52800022     	mov	w2, #0x1                // =1
    78b8: f9450f40     	ldr	x0, [x26, #0xa18]
    78bc: aa1603e3     	mov	x3, x22
    78c0: f87b6904     	ldr	x4, [x8, x27]
    78c4: 940017c7     	bl	0xd7e0 <.text+0xc7e0>
    78c8: b94032a8     	ldr	w8, [x21, #0x30]
    78cc: 9100079c     	add	x28, x28, #0x1
    78d0: 9101237b     	add	x27, x27, #0x48
    78d4: eb08039f     	cmp	x28, x8
    78d8: 54fff983     	b.lo	0x7808 <.text+0x6808>
    78dc: d0000048     	adrp	x8, 0x11000
    78e0: b94a9908     	ldr	w8, [x8, #0xa98]
    78e4: 35001028     	cbnz	w8, 0x7ae8 <.text+0x6ae8>
    78e8: f9403f28     	ldr	x8, [x25, #0x78]
    78ec: 1400007c     	b	0x7adc <.text+0x6adc>
    78f0: b94a9ae8     	ldr	w8, [x23, #0xa98]
    78f4: 350000a8     	cbnz	w8, 0x7908 <.text+0x6908>
    78f8: f9404328     	ldr	x8, [x25, #0x80]
    78fc: a9402500     	ldp	x0, x9, [x8]
    7900: f9400128     	ldr	x8, [x9]
    7904: d63f0100     	blr	x8
    7908: f9401334     	ldr	x20, [x25, #0x20]
    790c: b40001f4     	cbz	x20, 0x7948 <.text+0x6948>
    7910: d0ffffe8     	adrp	x8, 0x5000 <.text+0x4000>
    7914: 913ea108     	add	x8, x8, #0xfa8
    7918: b9402a89     	ldr	w9, [x20, #0x28]
    791c: 350005c9     	cbnz	w9, 0x79d4 <.text+0x69d4>
    7920: f9401e89     	ldr	x9, [x20, #0x38]
    7924: eb08013f     	cmp	x9, x8
    7928: 54000721     	b.ne	0x7a0c <.text+0x6a0c>
    792c: f9402295     	ldr	x21, [x20, #0x40]
    7930: f9400b29     	ldr	x9, [x25, #0x10]
    7934: f9400ab6     	ldr	x22, [x21, #0x10]
    7938: eb0902df     	cmp	x22, x9
    793c: 54000840     	b.eq	0x7a44 <.text+0x6a44>
    7940: f9400694     	ldr	x20, [x20, #0x8]
    7944: b5fffeb4     	cbnz	x20, 0x7918 <.text+0x6918>
    7948: b94a9ae8     	ldr	w8, [x23, #0xa98]
    794c: 35000ce8     	cbnz	w8, 0x7ae8 <.text+0x6ae8>
    7950: f9404328     	ldr	x8, [x25, #0x80]
    7954: a9402500     	ldp	x0, x9, [x8]
    7958: f9400528     	ldr	x8, [x9, #0x8]
    795c: d63f0100     	blr	x8
    7960: 1400005b     	b	0x7acc <.text+0x6acc>
    7964: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7968: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    796c: 913db821     	add	x1, x1, #0xf6e
    7970: 2a1f03e2     	mov	w2, wzr
    7974: 2a1f03e3     	mov	w3, wzr
    7978: 2a1f03e4     	mov	w4, wzr
    797c: 97ffe85f     	bl	0x1af8 <.text+0xaf8>
    7980: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7984: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7988: 913c7c00     	add	x0, x0, #0xf1f
    798c: 52802e81     	mov	w1, #0x174              // =372
    7990: 913d8042     	add	x2, x2, #0xf60
    7994: 97ffe899     	bl	0x1bf8 <.text+0xbf8>
    7998: 14000000     	b	0x7998 <.text+0x6998>
    799c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    79a0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    79a4: 913db821     	add	x1, x1, #0xf6e
    79a8: 2a1f03e2     	mov	w2, wzr
    79ac: 2a1f03e3     	mov	w3, wzr
    79b0: 2a1f03e4     	mov	w4, wzr
    79b4: 97ffe851     	bl	0x1af8 <.text+0xaf8>
    79b8: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    79bc: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    79c0: 913c7c00     	add	x0, x0, #0xf1f
    79c4: 52802f21     	mov	w1, #0x179              // =377
    79c8: 913d8042     	add	x2, x2, #0xf60
    79cc: 97ffe88b     	bl	0x1bf8 <.text+0xbf8>
    79d0: 14000000     	b	0x79d0 <.text+0x69d0>
    79d4: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    79d8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    79dc: 913db821     	add	x1, x1, #0xf6e
    79e0: 2a1f03e2     	mov	w2, wzr
    79e4: 2a1f03e3     	mov	w3, wzr
    79e8: 2a1f03e4     	mov	w4, wzr
    79ec: 97ffe843     	bl	0x1af8 <.text+0xaf8>
    79f0: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    79f4: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    79f8: 913c7c00     	add	x0, x0, #0xf1f
    79fc: 5280c361     	mov	w1, #0x61b              // =1563
    7a00: 913d8042     	add	x2, x2, #0xf60
    7a04: 97ffe87d     	bl	0x1bf8 <.text+0xbf8>
    7a08: 14000000     	b	0x7a08 <.text+0x6a08>
    7a0c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7a10: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7a14: 913db821     	add	x1, x1, #0xf6e
    7a18: 2a1f03e2     	mov	w2, wzr
    7a1c: 2a1f03e3     	mov	w3, wzr
    7a20: 2a1f03e4     	mov	w4, wzr
    7a24: 97ffe835     	bl	0x1af8 <.text+0xaf8>
    7a28: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7a2c: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7a30: 913c7c00     	add	x0, x0, #0xf1f
    7a34: 5280c381     	mov	w1, #0x61c              // =1564
    7a38: 913d8042     	add	x2, x2, #0xf60
    7a3c: 97ffe86f     	bl	0x1bf8 <.text+0xbf8>
    7a40: 14000000     	b	0x7a40 <.text+0x6a40>
    7a44: b4000736     	cbz	x22, 0x7b28 <.text+0x6b28>
    7a48: aa1603e0     	mov	x0, x22
    7a4c: aa1303e1     	mov	x1, x19
    7a50: 94000140     	bl	0x7f50 <.text+0x6f50>
    7a54: 34000860     	cbz	w0, 0x7b60 <.text+0x6b60>
    7a58: f9400288     	ldr	x8, [x20]
    7a5c: b4000068     	cbz	x8, 0x7a68 <.text+0x6a68>
    7a60: f9400689     	ldr	x9, [x20, #0x8]
    7a64: f9000509     	str	x9, [x8, #0x8]
    7a68: f9400688     	ldr	x8, [x20, #0x8]
    7a6c: b4000068     	cbz	x8, 0x7a78 <.text+0x6a78>
    7a70: f9400289     	ldr	x9, [x20]
    7a74: f9000109     	str	x9, [x8]
    7a78: f9401328     	ldr	x8, [x25, #0x20]
    7a7c: eb14011f     	cmp	x8, x20
    7a80: 54000061     	b.ne	0x7a8c <.text+0x6a8c>
    7a84: f9400688     	ldr	x8, [x20, #0x8]
    7a88: f9001328     	str	x8, [x25, #0x20]
    7a8c: b94a9ae8     	ldr	w8, [x23, #0xa98]
    7a90: 350000a8     	cbnz	w8, 0x7aa4 <.text+0x6aa4>
    7a94: f9404328     	ldr	x8, [x25, #0x80]
    7a98: a9402500     	ldp	x0, x9, [x8]
    7a9c: f9400528     	ldr	x8, [x9, #0x8]
    7aa0: d63f0100     	blr	x8
    7aa4: d0000040     	adrp	x0, 0x11000
    7aa8: aa1403e1     	mov	x1, x20
    7aac: 91242000     	add	x0, x0, #0x908
    7ab0: 9400144c     	bl	0xcbe0 <.text+0xbbe0>
    7ab4: aa1603e0     	mov	x0, x22
    7ab8: aa1503e1     	mov	x1, x21
    7abc: 97fff9bf     	bl	0x61b8 <.text+0x51b8>
    7ac0: aa1503e0     	mov	x0, x21
    7ac4: 97ffeb6a     	bl	0x286c <.text+0x186c>
    7ac8: 97fffd86     	bl	0x70e0 <.text+0x60e0>
    7acc: b94a9ae8     	ldr	w8, [x23, #0xa98]
    7ad0: 350000c8     	cbnz	w8, 0x7ae8 <.text+0x6ae8>
    7ad4: d0000048     	adrp	x8, 0x11000
    7ad8: f9450508     	ldr	x8, [x8, #0xa08]
    7adc: a9402500     	ldp	x0, x9, [x8]
    7ae0: f9400528     	ldr	x8, [x9, #0x8]
    7ae4: d63f0100     	blr	x8
    7ae8: d0000048     	adrp	x8, 0x11000
    7aec: f9400264     	ldr	x4, [x19]
    7af0: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7af4: 52800021     	mov	w1, #0x1                // =1
    7af8: 91064c63     	add	x3, x3, #0x193
    7afc: 52800022     	mov	w2, #0x1                // =1
    7b00: f9450d00     	ldr	x0, [x8, #0xa18]
    7b04: 94001737     	bl	0xd7e0 <.text+0xc7e0>
    7b08: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
    7b0c: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
    7b10: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
    7b14: a94c67fa     	ldp	x26, x25, [sp, #0xc0]
    7b18: a94b6ffc     	ldp	x28, x27, [sp, #0xb0]
    7b1c: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
    7b20: 910403ff     	add	sp, sp, #0x100
    7b24: d65f03c0     	ret
    7b28: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7b2c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7b30: 913db821     	add	x1, x1, #0xf6e
    7b34: 2a1f03e2     	mov	w2, wzr
    7b38: 2a1f03e3     	mov	w3, wzr
    7b3c: 2a1f03e4     	mov	w4, wzr
    7b40: 97ffe7ee     	bl	0x1af8 <.text+0xaf8>
    7b44: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7b48: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7b4c: 913c7c00     	add	x0, x0, #0xf1f
    7b50: 5280c541     	mov	w1, #0x62a              // =1578
    7b54: 913d8042     	add	x2, x2, #0xf60
    7b58: 97ffe828     	bl	0x1bf8 <.text+0xbf8>
    7b5c: 14000000     	b	0x7b5c <.text+0x6b5c>
    7b60: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7b64: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7b68: 913db821     	add	x1, x1, #0xf6e
    7b6c: 2a1f03e2     	mov	w2, wzr
    7b70: 2a1f03e3     	mov	w3, wzr
    7b74: 2a1f03e4     	mov	w4, wzr
    7b78: 97ffe7e0     	bl	0x1af8 <.text+0xaf8>
    7b7c: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7b80: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7b84: 913c7c00     	add	x0, x0, #0xf1f
    7b88: 5280c5c1     	mov	w1, #0x62e              // =1582
    7b8c: 913d8042     	add	x2, x2, #0xf60
    7b90: 97ffe81a     	bl	0x1bf8 <.text+0xbf8>
    7b94: 14000000     	b	0x7b94 <.text+0x6b94>
    7b98: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    7b9c: a90167fa     	stp	x26, x25, [sp, #0x10]
    7ba0: a9025ff8     	stp	x24, x23, [sp, #0x20]
    7ba4: a90357f6     	stp	x22, x21, [sp, #0x30]
    7ba8: a9044ff4     	stp	x20, x19, [sp, #0x40]
    7bac: 910003fd     	mov	x29, sp
    7bb0: b40009e0     	cbz	x0, 0x7cec <.text+0x6cec>
    7bb4: d0000055     	adrp	x21, 0x11000
    7bb8: aa0003f4     	mov	x20, x0
    7bbc: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7bc0: 350000c8     	cbnz	w8, 0x7bd8 <.text+0x6bd8>
    7bc4: d0000048     	adrp	x8, 0x11000
    7bc8: f9450508     	ldr	x8, [x8, #0xa08]
    7bcc: a9402500     	ldp	x0, x9, [x8]
    7bd0: f9400128     	ldr	x8, [x9]
    7bd4: d63f0100     	blr	x8
    7bd8: f9401e88     	ldr	x8, [x20, #0x38]
    7bdc: f9400100     	ldr	x0, [x8]
    7be0: 97fff8bc     	bl	0x5ed0 <.text+0x4ed0>
    7be4: b4000680     	cbz	x0, 0x7cb4 <.text+0x6cb4>
    7be8: f9400c13     	ldr	x19, [x0, #0x18]
    7bec: b4000653     	cbz	x19, 0x7cb4 <.text+0x6cb4>
    7bf0: f9400276     	ldr	x22, [x19]
    7bf4: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7bf8: f10002df     	cmp	x22, #0x0
    7bfc: 7a401900     	ccmp	w8, #0x0, #0x0, ne
    7c00: 54000181     	b.ne	0x7c30 <.text+0x6c30>
    7c04: d0000048     	adrp	x8, 0x11000
    7c08: f9450508     	ldr	x8, [x8, #0xa08]
    7c0c: a9402500     	ldp	x0, x9, [x8]
    7c10: f9400528     	ldr	x8, [x9, #0x8]
    7c14: d63f0100     	blr	x8
    7c18: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7c1c: 350000a8     	cbnz	w8, 0x7c30 <.text+0x6c30>
    7c20: f9403e68     	ldr	x8, [x19, #0x78]
    7c24: a9402500     	ldp	x0, x9, [x8]
    7c28: f9400128     	ldr	x8, [x9]
    7c2c: d63f0100     	blr	x8
    7c30: f9400a73     	ldr	x19, [x19, #0x10]
    7c34: b4000793     	cbz	x19, 0x7d24 <.text+0x6d24>
    7c38: d0000057     	adrp	x23, 0x11000
    7c3c: f9400264     	ldr	x4, [x19]
    7c40: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7c44: 52800021     	mov	w1, #0x1                // =1
    7c48: 9106d463     	add	x3, x3, #0x1b5
    7c4c: 52800022     	mov	w2, #0x1                // =1
    7c50: f9450ee0     	ldr	x0, [x23, #0xa18]
    7c54: 940016e3     	bl	0xd7e0 <.text+0xc7e0>
    7c58: 39404268     	ldrb	w8, [x19, #0x10]
    7c5c: 37080808     	tbnz	w8, #0x1, 0x7d5c <.text+0x6d5c>
    7c60: f9450ee0     	ldr	x0, [x23, #0xa18]
    7c64: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7c68: f9400264     	ldr	x4, [x19]
    7c6c: 91074c63     	add	x3, x3, #0x1d3
    7c70: 52800021     	mov	w1, #0x1                // =1
    7c74: 52800022     	mov	w2, #0x1                // =1
    7c78: 940016da     	bl	0xd7e0 <.text+0xc7e0>
    7c7c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7c80: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7c84: 913db821     	add	x1, x1, #0xf6e
    7c88: 2a1f03e2     	mov	w2, wzr
    7c8c: 2a1f03e3     	mov	w3, wzr
    7c90: 2a1f03e4     	mov	w4, wzr
    7c94: 97ffe799     	bl	0x1af8 <.text+0xaf8>
    7c98: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7c9c: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7ca0: 913c7c00     	add	x0, x0, #0xf1f
    7ca4: 5280e021     	mov	w1, #0x701              // =1793
    7ca8: 913d8042     	add	x2, x2, #0xf60
    7cac: 97ffe7d3     	bl	0x1bf8 <.text+0xbf8>
    7cb0: 14000000     	b	0x7cb0 <.text+0x6cb0>
    7cb4: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7cb8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7cbc: 913db821     	add	x1, x1, #0xf6e
    7cc0: 2a1f03e2     	mov	w2, wzr
    7cc4: 2a1f03e3     	mov	w3, wzr
    7cc8: 2a1f03e4     	mov	w4, wzr
    7ccc: 97ffe78b     	bl	0x1af8 <.text+0xaf8>
    7cd0: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7cd4: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7cd8: 913c7c00     	add	x0, x0, #0xf1f
    7cdc: 5280dbe1     	mov	w1, #0x6df              // =1759
    7ce0: 913d8042     	add	x2, x2, #0xf60
    7ce4: 97ffe7c5     	bl	0x1bf8 <.text+0xbf8>
    7ce8: 14000000     	b	0x7ce8 <.text+0x6ce8>
    7cec: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7cf0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7cf4: 913db821     	add	x1, x1, #0xf6e
    7cf8: 2a1f03e2     	mov	w2, wzr
    7cfc: 2a1f03e3     	mov	w3, wzr
    7d00: 2a1f03e4     	mov	w4, wzr
    7d04: 97ffe77d     	bl	0x1af8 <.text+0xaf8>
    7d08: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7d0c: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7d10: 913c7c00     	add	x0, x0, #0xf1f
    7d14: 5280dae1     	mov	w1, #0x6d7              // =1751
    7d18: 913d8042     	add	x2, x2, #0xf60
    7d1c: 97ffe7b7     	bl	0x1bf8 <.text+0xbf8>
    7d20: 14000000     	b	0x7d20 <.text+0x6d20>
    7d24: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7d28: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7d2c: 913db821     	add	x1, x1, #0xf6e
    7d30: 2a1f03e2     	mov	w2, wzr
    7d34: 2a1f03e3     	mov	w3, wzr
    7d38: 2a1f03e4     	mov	w4, wzr
    7d3c: 97ffe76f     	bl	0x1af8 <.text+0xaf8>
    7d40: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7d44: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7d48: 913c7c00     	add	x0, x0, #0xf1f
    7d4c: 5280de81     	mov	w1, #0x6f4              // =1780
    7d50: 913d8042     	add	x2, x2, #0xf60
    7d54: 97ffe7a9     	bl	0x1bf8 <.text+0xbf8>
    7d58: 14000000     	b	0x7d58 <.text+0x6d58>
    7d5c: aa1403e0     	mov	x0, x20
    7d60: aa1303e1     	mov	x1, x19
    7d64: 9400007b     	bl	0x7f50 <.text+0x6f50>
    7d68: 34000760     	cbz	w0, 0x7e54 <.text+0x6e54>
    7d6c: 39404268     	ldrb	w8, [x19, #0x10]
    7d70: 370008e8     	tbnz	w8, #0x0, 0x7e8c <.text+0x6e8c>
    7d74: b9403268     	ldr	w8, [x19, #0x30]
    7d78: 34000468     	cbz	w8, 0x7e04 <.text+0x6e04>
    7d7c: 90000054     	adrp	x20, 0xf000 <.text+0xe000>
    7d80: b000001a     	adrp	x26, 0x8000 <.text+0x7000>
    7d84: aa1f03f8     	mov	x24, xzr
    7d88: aa1f03f9     	mov	x25, xzr
    7d8c: 9109a694     	add	x20, x20, #0x269
    7d90: 9103235a     	add	x26, x26, #0xc8
    7d94: f9401e68     	ldr	x8, [x19, #0x38]
    7d98: b4000116     	cbz	x22, 0x7db8 <.text+0x6db8>
    7d9c: 8b180108     	add	x8, x8, x24
    7da0: f9402100     	ldr	x0, [x8, #0x40]
    7da4: f9400008     	ldr	x8, [x0]
    7da8: f9401909     	ldr	x9, [x8, #0x30]
    7dac: b50008c9     	cbnz	x9, 0x7ec4 <.text+0x6ec4>
    7db0: f900191a     	str	x26, [x8, #0x30]
    7db4: 14000005     	b	0x7dc8 <.text+0x6dc8>
    7db8: f8786900     	ldr	x0, [x8, x24]
    7dbc: 52800041     	mov	w1, #0x2                // =2
    7dc0: 97fff85c     	bl	0x5f30 <.text+0x4f30>
    7dc4: b4000aa0     	cbz	x0, 0x7f18 <.text+0x6f18>
    7dc8: b9409808     	ldr	w8, [x0, #0x98]
    7dcc: 52800021     	mov	w1, #0x1                // =1
    7dd0: 52800022     	mov	w2, #0x1                // =1
    7dd4: aa1403e3     	mov	x3, x20
    7dd8: 321f0108     	orr	w8, w8, #0x2
    7ddc: b9009808     	str	w8, [x0, #0x98]
    7de0: f9401e68     	ldr	x8, [x19, #0x38]
    7de4: f9450ee0     	ldr	x0, [x23, #0xa18]
    7de8: f8786904     	ldr	x4, [x8, x24]
    7dec: 9400167d     	bl	0xd7e0 <.text+0xc7e0>
    7df0: b9403268     	ldr	w8, [x19, #0x30]
    7df4: 91000739     	add	x25, x25, #0x1
    7df8: 91012318     	add	x24, x24, #0x48
    7dfc: eb08033f     	cmp	x25, x8
    7e00: 54fffca3     	b.lo	0x7d94 <.text+0x6d94>
    7e04: b5000116     	cbnz	x22, 0x7e24 <.text+0x6e24>
    7e08: b94a9aa8     	ldr	w8, [x21, #0xa98]
    7e0c: 350000c8     	cbnz	w8, 0x7e24 <.text+0x6e24>
    7e10: d0000048     	adrp	x8, 0x11000
    7e14: f9450508     	ldr	x8, [x8, #0xa08]
    7e18: a9402500     	ldp	x0, x9, [x8]
    7e1c: f9400528     	ldr	x8, [x9, #0x8]
    7e20: d63f0100     	blr	x8
    7e24: f9450ee0     	ldr	x0, [x23, #0xa18]
    7e28: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7e2c: f9400264     	ldr	x4, [x19]
    7e30: 910a3063     	add	x3, x3, #0x28c
    7e34: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    7e38: 52800021     	mov	w1, #0x1                // =1
    7e3c: 52800022     	mov	w2, #0x1                // =1
    7e40: a94357f6     	ldp	x22, x21, [sp, #0x30]
    7e44: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    7e48: a94167fa     	ldp	x26, x25, [sp, #0x10]
    7e4c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    7e50: 14001664     	b	0xd7e0 <.text+0xc7e0>
    7e54: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7e58: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7e5c: 913db821     	add	x1, x1, #0xf6e
    7e60: 2a1f03e2     	mov	w2, wzr
    7e64: 2a1f03e3     	mov	w3, wzr
    7e68: 2a1f03e4     	mov	w4, wzr
    7e6c: 97ffe723     	bl	0x1af8 <.text+0xaf8>
    7e70: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7e74: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7e78: 913c7c00     	add	x0, x0, #0xf1f
    7e7c: 5280e081     	mov	w1, #0x704              // =1796
    7e80: 913d8042     	add	x2, x2, #0xf60
    7e84: 97ffe75d     	bl	0x1bf8 <.text+0xbf8>
    7e88: 14000000     	b	0x7e88 <.text+0x6e88>
    7e8c: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7e90: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7e94: 913db821     	add	x1, x1, #0xf6e
    7e98: 2a1f03e2     	mov	w2, wzr
    7e9c: 2a1f03e3     	mov	w3, wzr
    7ea0: 2a1f03e4     	mov	w4, wzr
    7ea4: 97ffe715     	bl	0x1af8 <.text+0xaf8>
    7ea8: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7eac: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7eb0: 913c7c00     	add	x0, x0, #0xf1f
    7eb4: 5280e0a1     	mov	w1, #0x705              // =1797
    7eb8: 913d8042     	add	x2, x2, #0xf60
    7ebc: 97ffe74f     	bl	0x1bf8 <.text+0xbf8>
    7ec0: 14000000     	b	0x7ec0 <.text+0x6ec0>
    7ec4: f9450ee0     	ldr	x0, [x23, #0xa18]
    7ec8: 90000043     	adrp	x3, 0xf000 <.text+0xe000>
    7ecc: f9400104     	ldr	x4, [x8]
    7ed0: 91089463     	add	x3, x3, #0x225
    7ed4: 52800021     	mov	w1, #0x1                // =1
    7ed8: 52800022     	mov	w2, #0x1                // =1
    7edc: 94001641     	bl	0xd7e0 <.text+0xc7e0>
    7ee0: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7ee4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7ee8: 913db821     	add	x1, x1, #0xf6e
    7eec: 2a1f03e2     	mov	w2, wzr
    7ef0: 2a1f03e3     	mov	w3, wzr
    7ef4: 2a1f03e4     	mov	w4, wzr
    7ef8: 97ffe700     	bl	0x1af8 <.text+0xaf8>
    7efc: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7f00: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7f04: 913c7c00     	add	x0, x0, #0xf1f
    7f08: 5280e221     	mov	w1, #0x711              // =1809
    7f0c: 913d8042     	add	x2, x2, #0xf60
    7f10: 97ffe73a     	bl	0x1bf8 <.text+0xbf8>
    7f14: 14000000     	b	0x7f14 <.text+0x6f14>
    7f18: d0000021     	adrp	x1, 0xd000 <.text+0xc000>
    7f1c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    7f20: 913db821     	add	x1, x1, #0xf6e
    7f24: 2a1f03e2     	mov	w2, wzr
    7f28: 2a1f03e3     	mov	w3, wzr
    7f2c: 2a1f03e4     	mov	w4, wzr
    7f30: 97ffe6f2     	bl	0x1af8 <.text+0xaf8>
    7f34: f0000020     	adrp	x0, 0xe000 <.text+0xd000>
    7f38: d0000022     	adrp	x2, 0xd000 <.text+0xc000>
    7f3c: 913c7c00     	add	x0, x0, #0xf1f
    7f40: 5280e301     	mov	w1, #0x718              // =1816
    7f44: 913d8042     	add	x2, x2, #0xf60
    7f48: 97ffe72c     	bl	0x1bf8 <.text+0xbf8>
    7f4c: 14000000     	b	0x7f4c <.text+0x6f4c>
    7f50: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    7f54: a90157f6     	stp	x22, x21, [sp, #0x10]
    7f58: a9024ff4     	stp	x20, x19, [sp, #0x20]
    7f5c: 910003fd     	mov	x29, sp
    7f60: b4000780     	cbz	x0, 0x8050 <.text+0x7050>
    7f64: aa0103f4     	mov	x20, x1
    7f68: b4000901     	cbz	x1, 0x8088 <.text+0x7088>
    7f6c: aa0003f3     	mov	x19, x0
    7f70: f9400000     	ldr	x0, [x0]
    7f74: f9400281     	ldr	x1, [x20]
    7f78: 52800802     	mov	w2, #0x40               // =64
    7f7c: 94000a2e     	bl	0xa834 <.text+0x9834>
    7f80: 350005e0     	cbnz	w0, 0x803c <.text+0x703c>
    7f84: b9401268     	ldr	w8, [x19, #0x10]
    7f88: b9401289     	ldr	w9, [x20, #0x10]
    7f8c: 4a080128     	eor	w8, w9, w8
    7f90: 721e791f     	tst	w8, #0xfffffffd
    7f94: 54000541     	b.ne	0x803c <.text+0x703c>
    7f98: b9402269     	ldr	w9, [x19, #0x20]
    7f9c: b9402288     	ldr	w8, [x20, #0x20]
    7fa0: 6b08013f     	cmp	w9, w8
    7fa4: 540004c1     	b.ne	0x803c <.text+0x703c>
    7fa8: b9403268     	ldr	w8, [x19, #0x30]
    7fac: b940328a     	ldr	w10, [x20, #0x30]
    7fb0: 6b0a011f     	cmp	w8, w10
    7fb4: 54000441     	b.ne	0x803c <.text+0x703c>
    7fb8: 34000209     	cbz	w9, 0x7ff8 <.text+0x6ff8>
    7fbc: aa1f03f5     	mov	x21, xzr
    7fc0: aa1f03f6     	mov	x22, xzr
    7fc4: f9401668     	ldr	x8, [x19, #0x28]
    7fc8: 52800802     	mov	w2, #0x40               // =64
    7fcc: f9401689     	ldr	x9, [x20, #0x28]
    7fd0: f8756900     	ldr	x0, [x8, x21]
    7fd4: f8756921     	ldr	x1, [x9, x21]
    7fd8: 94000a17     	bl	0xa834 <.text+0x9834>
    7fdc: 35000300     	cbnz	w0, 0x803c <.text+0x703c>
    7fe0: b9402268     	ldr	w8, [x19, #0x20]
    7fe4: 910006d6     	add	x22, x22, #0x1
    7fe8: 910062b5     	add	x21, x21, #0x18
    7fec: eb0802df     	cmp	x22, x8
    7ff0: 54fffea3     	b.lo	0x7fc4 <.text+0x6fc4>
    7ff4: b9403268     	ldr	w8, [x19, #0x30]
    7ff8: 34000648     	cbz	w8, 0x80c0 <.text+0x70c0>
    7ffc: aa1f03f5     	mov	x21, xzr
    8000: aa1f03f6     	mov	x22, xzr
    8004: f9401e68     	ldr	x8, [x19, #0x38]
    8008: 52800802     	mov	w2, #0x40               // =64
    800c: f9401e89     	ldr	x9, [x20, #0x38]
    8010: f8756900     	ldr	x0, [x8, x21]
    8014: f8756921     	ldr	x1, [x9, x21]
    8018: 94000a07     	bl	0xa834 <.text+0x9834>
    801c: 35000100     	cbnz	w0, 0x803c <.text+0x703c>
    8020: b9403268     	ldr	w8, [x19, #0x30]
    8024: 910006d6     	add	x22, x22, #0x1
    8028: 910122b5     	add	x21, x21, #0x48
    802c: 52800020     	mov	w0, #0x1                // =1
    8030: eb0802df     	cmp	x22, x8
    8034: 54fffe83     	b.lo	0x8004 <.text+0x7004>
    8038: 14000002     	b	0x8040 <.text+0x7040>
    803c: 2a1f03e0     	mov	w0, wzr
    8040: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    8044: a94157f6     	ldp	x22, x21, [sp, #0x10]
    8048: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    804c: d65f03c0     	ret
    8050: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8054: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8058: 913db821     	add	x1, x1, #0xf6e
    805c: 2a1f03e2     	mov	w2, wzr
    8060: 2a1f03e3     	mov	w3, wzr
    8064: 2a1f03e4     	mov	w4, wzr
    8068: 97ffe6a4     	bl	0x1af8 <.text+0xaf8>
    806c: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8070: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8074: 913c7c00     	add	x0, x0, #0xf1f
    8078: 528022c1     	mov	w1, #0x116              // =278
    807c: 913d8042     	add	x2, x2, #0xf60
    8080: 97ffe6de     	bl	0x1bf8 <.text+0xbf8>
    8084: 14000000     	b	0x8084 <.text+0x7084>
    8088: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    808c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8090: 913db821     	add	x1, x1, #0xf6e
    8094: 2a1f03e2     	mov	w2, wzr
    8098: 2a1f03e3     	mov	w3, wzr
    809c: 2a1f03e4     	mov	w4, wzr
    80a0: 97ffe696     	bl	0x1af8 <.text+0xaf8>
    80a4: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    80a8: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    80ac: 913c7c00     	add	x0, x0, #0xf1f
    80b0: 528022e1     	mov	w1, #0x117              // =279
    80b4: 913d8042     	add	x2, x2, #0xf60
    80b8: 97ffe6d0     	bl	0x1bf8 <.text+0xbf8>
    80bc: 14000000     	b	0x80bc <.text+0x70bc>
    80c0: 52800020     	mov	w0, #0x1                // =1
    80c4: 17ffffdf     	b	0x8040 <.text+0x7040>
    80c8: 52800020     	mov	w0, #0x1                // =1
    80cc: d65f03c0     	ret
    80d0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    80d4: f9000bf3     	str	x19, [sp, #0x10]
    80d8: 910003fd     	mov	x29, sp
    80dc: b4000280     	cbz	x0, 0x812c <.text+0x712c>
    80e0: aa0003f3     	mov	x19, x0
    80e4: 940009ba     	bl	0xa7cc <.text+0x97cc>
    80e8: f101001f     	cmp	x0, #0x40
    80ec: 54000242     	b.hs	0x8134 <.text+0x7134>
    80f0: b0000048     	adrp	x8, 0x11000
    80f4: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    80f8: 910b8063     	add	x3, x3, #0x2e0
    80fc: 52800021     	mov	w1, #0x1                // =1
    8100: 52800022     	mov	w2, #0x1                // =1
    8104: aa1303e4     	mov	x4, x19
    8108: f9450d00     	ldr	x0, [x8, #0xa18]
    810c: 940015b5     	bl	0xd7e0 <.text+0xc7e0>
    8110: b0000041     	adrp	x1, 0x11000
    8114: aa1303e0     	mov	x0, x19
    8118: 910f8021     	add	x1, x1, #0x3e0
    811c: 97fffa96     	bl	0x6b74 <.text+0x5b74>
    8120: f9400bf3     	ldr	x19, [sp, #0x10]
    8124: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8128: 17fffbee     	b	0x70e0 <.text+0x60e0>
    812c: f0000033     	adrp	x19, 0xf000 <.text+0xe000>
    8130: 91002273     	add	x19, x19, #0x8
    8134: b0000048     	adrp	x8, 0x11000
    8138: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    813c: 910abc63     	add	x3, x3, #0x2af
    8140: 52800021     	mov	w1, #0x1                // =1
    8144: 52800022     	mov	w2, #0x1                // =1
    8148: aa1303e4     	mov	x4, x19
    814c: f9450d00     	ldr	x0, [x8, #0xa18]
    8150: 940015a4     	bl	0xd7e0 <.text+0xc7e0>
    8154: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8158: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    815c: 913db821     	add	x1, x1, #0xf6e
    8160: 2a1f03e2     	mov	w2, wzr
    8164: 2a1f03e3     	mov	w3, wzr
    8168: 2a1f03e4     	mov	w4, wzr
    816c: 97ffe663     	bl	0x1af8 <.text+0xaf8>
    8170: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8174: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8178: 913c7c00     	add	x0, x0, #0xf1f
    817c: 5280eac1     	mov	w1, #0x756              // =1878
    8180: 913d8042     	add	x2, x2, #0xf60
    8184: 97ffe69d     	bl	0x1bf8 <.text+0xbf8>
    8188: 14000000     	b	0x8188 <.text+0x7188>
    818c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8190: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8194: 910003fd     	mov	x29, sp
    8198: b40002e0     	cbz	x0, 0x81f4 <.text+0x71f4>
    819c: aa0003f3     	mov	x19, x0
    81a0: 2a0103f4     	mov	w20, w1
    81a4: 9400098a     	bl	0xa7cc <.text+0x97cc>
    81a8: f101001f     	cmp	x0, #0x40
    81ac: 54000282     	b.hs	0x81fc <.text+0x71fc>
    81b0: b0000048     	adrp	x8, 0x11000
    81b4: 7100229f     	cmp	w20, #0x8
    81b8: f9450d00     	ldr	x0, [x8, #0xa18]
    81bc: 540004c1     	b.ne	0x8254 <.text+0x7254>
    81c0: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    81c4: 52800021     	mov	w1, #0x1                // =1
    81c8: 910dfc63     	add	x3, x3, #0x37f
    81cc: 52800022     	mov	w2, #0x1                // =1
    81d0: aa1303e4     	mov	x4, x19
    81d4: 94001583     	bl	0xd7e0 <.text+0xc7e0>
    81d8: b0000041     	adrp	x1, 0x11000
    81dc: aa1303e0     	mov	x0, x19
    81e0: 91146021     	add	x1, x1, #0x518
    81e4: 97fffa64     	bl	0x6b74 <.text+0x5b74>
    81e8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    81ec: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    81f0: 17fffbbc     	b	0x70e0 <.text+0x60e0>
    81f4: f0000033     	adrp	x19, 0xf000 <.text+0xe000>
    81f8: 91002273     	add	x19, x19, #0x8
    81fc: b0000048     	adrp	x8, 0x11000
    8200: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    8204: 910c0863     	add	x3, x3, #0x302
    8208: 52800021     	mov	w1, #0x1                // =1
    820c: 52800022     	mov	w2, #0x1                // =1
    8210: aa1303e4     	mov	x4, x19
    8214: f9450d00     	ldr	x0, [x8, #0xa18]
    8218: 94001572     	bl	0xd7e0 <.text+0xc7e0>
    821c: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8220: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8224: 913db821     	add	x1, x1, #0xf6e
    8228: 2a1f03e2     	mov	w2, wzr
    822c: 2a1f03e3     	mov	w3, wzr
    8230: 2a1f03e4     	mov	w4, wzr
    8234: 97ffe631     	bl	0x1af8 <.text+0xaf8>
    8238: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    823c: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8240: 913c7c00     	add	x0, x0, #0xf1f
    8244: 5280f0e1     	mov	w1, #0x787              // =1927
    8248: 913d8042     	add	x2, x2, #0xf60
    824c: 97ffe66b     	bl	0x1bf8 <.text+0xbf8>
    8250: 14000000     	b	0x8250 <.text+0x7250>
    8254: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    8258: 2a1f03e1     	mov	w1, wzr
    825c: 910d0c63     	add	x3, x3, #0x343
    8260: 2a1f03e2     	mov	w2, wzr
    8264: 9400155f     	bl	0xd7e0 <.text+0xc7e0>
    8268: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    826c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8270: 913db821     	add	x1, x1, #0xf6e
    8274: 2a1f03e2     	mov	w2, wzr
    8278: 2a1f03e3     	mov	w3, wzr
    827c: 2a1f03e4     	mov	w4, wzr
    8280: 97ffe61e     	bl	0x1af8 <.text+0xaf8>
    8284: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8288: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    828c: 913c7c00     	add	x0, x0, #0xf1f
    8290: 5280f1a1     	mov	w1, #0x78d              // =1933
    8294: 913d8042     	add	x2, x2, #0xf60
    8298: 97ffe658     	bl	0x1bf8 <.text+0xbf8>
    829c: 14000000     	b	0x829c <.text+0x729c>
    82a0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    82a4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    82a8: 910003fd     	mov	x29, sp
    82ac: b4000240     	cbz	x0, 0x82f4 <.text+0x72f4>
    82b0: 29432009     	ldp	w9, w8, [x0, #0x18]
    82b4: aa0003f3     	mov	x19, x0
    82b8: 2a0103f4     	mov	w20, w1
    82bc: 6b09011f     	cmp	w8, w9
    82c0: 54000382     	b.hs	0x8330 <.text+0x7330>
    82c4: f9400a69     	ldr	x9, [x19, #0x10]
    82c8: 52800081     	mov	w1, #0x4                // =4
    82cc: f8685920     	ldr	x0, [x9, w8, uxtw #3]
    82d0: 97fff718     	bl	0x5f30 <.text+0x4f30>
    82d4: b9401e68     	ldr	w8, [x19, #0x1c]
    82d8: b40002a0     	cbz	x0, 0x832c <.text+0x732c>
    82dc: b9401a69     	ldr	w9, [x19, #0x18]
    82e0: 11000508     	add	w8, w8, #0x1
    82e4: b9001e68     	str	w8, [x19, #0x1c]
    82e8: 6b09011f     	cmp	w8, w9
    82ec: 54fffec3     	b.lo	0x82c4 <.text+0x72c4>
    82f0: 14000010     	b	0x8330 <.text+0x7330>
    82f4: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    82f8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    82fc: 913db821     	add	x1, x1, #0xf6e
    8300: 2a1f03e2     	mov	w2, wzr
    8304: 2a1f03e3     	mov	w3, wzr
    8308: 2a1f03e4     	mov	w4, wzr
    830c: 97ffe5fb     	bl	0x1af8 <.text+0xaf8>
    8310: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8314: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8318: 913c7c00     	add	x0, x0, #0xf1f
    831c: 5280f541     	mov	w1, #0x7aa              // =1962
    8320: 913d8042     	add	x2, x2, #0xf60
    8324: 97ffe635     	bl	0x1bf8 <.text+0xbf8>
    8328: 14000000     	b	0x8328 <.text+0x7328>
    832c: b9401a69     	ldr	w9, [x19, #0x18]
    8330: 6b09011f     	cmp	w8, w9
    8334: 54000241     	b.ne	0x837c <.text+0x737c>
    8338: b0000048     	adrp	x8, 0x11000
    833c: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    8340: a9401664     	ldp	x4, x5, [x19]
    8344: 910ec463     	add	x3, x3, #0x3b1
    8348: 52800041     	mov	w1, #0x2                // =2
    834c: f9450d00     	ldr	x0, [x8, #0xa18]
    8350: 52800062     	mov	w2, #0x3                // =3
    8354: 94001523     	bl	0xd7e0 <.text+0xc7e0>
    8358: f9400a62     	ldr	x2, [x19, #0x10]
    835c: aa1303e0     	mov	x0, x19
    8360: b9401a63     	ldr	w3, [x19, #0x18]
    8364: 2a1403e1     	mov	w1, w20
    8368: 97fff03e     	bl	0x4460 <.text+0x3460>
    836c: aa1303e0     	mov	x0, x19
    8370: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8374: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8378: 17ffe93d     	b	0x286c <.text+0x186c>
    837c: a940a666     	ldp	x6, x9, [x19, #0x8]
    8380: 1100050a     	add	w10, w8, #0x1
    8384: b000004b     	adrp	x11, 0x11000
    8388: f9400265     	ldr	x5, [x19]
    838c: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    8390: 910fd863     	add	x3, x3, #0x3f6
    8394: 52800061     	mov	w1, #0x3                // =3
    8398: b9001e6a     	str	w10, [x19, #0x1c]
    839c: 528000e2     	mov	w2, #0x7                // =7
    83a0: f8685934     	ldr	x20, [x9, w8, uxtw #3]
    83a4: f9450d60     	ldr	x0, [x11, #0xa18]
    83a8: aa1403e4     	mov	x4, x20
    83ac: 9400150d     	bl	0xd7e0 <.text+0xc7e0>
    83b0: aa1403e0     	mov	x0, x20
    83b4: aa1303e2     	mov	x2, x19
    83b8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    83bc: 90000001     	adrp	x1, 0x8000 <.text+0x7000>
    83c0: 910a8021     	add	x1, x1, #0x2a0
    83c4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    83c8: 17fff93a     	b	0x68b0 <.text+0x58b0>
    83cc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    83d0: a9014ff4     	stp	x20, x19, [sp, #0x10]
    83d4: 910003fd     	mov	x29, sp
    83d8: 2a0003f3     	mov	w19, w0
    83dc: aa0103f4     	mov	x20, x1
    83e0: 34000200     	cbz	w0, 0x8420 <.text+0x7420>
    83e4: b50001f4     	cbnz	x20, 0x8420 <.text+0x7420>
    83e8: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    83ec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    83f0: 913db821     	add	x1, x1, #0xf6e
    83f4: 2a1f03e2     	mov	w2, wzr
    83f8: 2a1f03e3     	mov	w3, wzr
    83fc: 2a1f03e4     	mov	w4, wzr
    8400: 97ffe5be     	bl	0x1af8 <.text+0xaf8>
    8404: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8408: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    840c: 913c7c00     	add	x0, x0, #0xf1f
    8410: 5280fde1     	mov	w1, #0x7ef              // =2031
    8414: 913d8042     	add	x2, x2, #0xf60
    8418: 97ffe5f8     	bl	0x1bf8 <.text+0xbf8>
    841c: 14000000     	b	0x841c <.text+0x741c>
    8420: b4000142     	cbz	x2, 0x8448 <.text+0x7448>
    8424: aa0203e0     	mov	x0, x2
    8428: aa0303e1     	mov	x1, x3
    842c: 97ffe8ee     	bl	0x27e4 <.text+0x17e4>
    8430: f9000814     	str	x20, [x0, #0x10]
    8434: 2a1f03e1     	mov	w1, wzr
    8438: 29037c13     	stp	w19, wzr, [x0, #0x18]
    843c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8440: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8444: 17ffff97     	b	0x82a0 <.text+0x72a0>
    8448: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    844c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8450: 913db821     	add	x1, x1, #0xf6e
    8454: 2a1f03e3     	mov	w3, wzr
    8458: 2a1f03e4     	mov	w4, wzr
    845c: 97ffe5a7     	bl	0x1af8 <.text+0xaf8>
    8460: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8464: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8468: 913c7c00     	add	x0, x0, #0xf1f
    846c: 913d8042     	add	x2, x2, #0xf60
    8470: 5280fe01     	mov	w1, #0x7f0              // =2032
    8474: 97ffe5e1     	bl	0x1bf8 <.text+0xbf8>
    8478: 14000000     	b	0x8478 <.text+0x7478>
    847c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8480: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8484: 910003fd     	mov	x29, sp
    8488: f9400c08     	ldr	x8, [x0, #0x18]
    848c: b40001c8     	cbz	x8, 0x84c4 <.text+0x74c4>
    8490: f9400108     	ldr	x8, [x8]
    8494: b4000188     	cbz	x8, 0x84c4 <.text+0x74c4>
    8498: f9400813     	ldr	x19, [x0, #0x10]
    849c: 91004034     	add	x20, x1, #0x10
    84a0: aa1303e0     	mov	x0, x19
    84a4: 940008ca     	bl	0xa7cc <.text+0x97cc>
    84a8: aa0003e3     	mov	x3, x0
    84ac: aa1403e0     	mov	x0, x20
    84b0: aa1303e2     	mov	x2, x19
    84b4: 2a1f03e1     	mov	w1, wzr
    84b8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    84bc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    84c0: 17ffefe8     	b	0x4460 <.text+0x3460>
    84c4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    84c8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    84cc: d65f03c0     	ret
    84d0: 2a1f03e0     	mov	w0, wzr
    84d4: d65f03c0     	ret
    84d8: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    84dc: a9015ff8     	stp	x24, x23, [sp, #0x10]
    84e0: a90257f6     	stp	x22, x21, [sp, #0x20]
    84e4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    84e8: 910003fd     	mov	x29, sp
    84ec: b4000280     	cbz	x0, 0x853c <.text+0x753c>
    84f0: f9400c14     	ldr	x20, [x0, #0x18]
    84f4: aa0003f3     	mov	x19, x0
    84f8: b4000074     	cbz	x20, 0x8504 <.text+0x7504>
    84fc: f9400288     	ldr	x8, [x20]
    8500: b4000288     	cbz	x8, 0x8550 <.text+0x7550>
    8504: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8508: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    850c: 913db821     	add	x1, x1, #0xf6e
    8510: 2a1f03e2     	mov	w2, wzr
    8514: 2a1f03e3     	mov	w3, wzr
    8518: 2a1f03e4     	mov	w4, wzr
    851c: 97ffe577     	bl	0x1af8 <.text+0xaf8>
    8520: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    8524: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8528: 913c7c00     	add	x0, x0, #0xf1f
    852c: 52804701     	mov	w1, #0x238              // =568
    8530: 913d8042     	add	x2, x2, #0xf60
    8534: 97ffe5b1     	bl	0x1bf8 <.text+0xbf8>
    8538: 14000000     	b	0x8538 <.text+0x7538>
    853c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    8540: a94257f6     	ldp	x22, x21, [sp, #0x20]
    8544: a9415ff8     	ldp	x24, x23, [sp, #0x10]
    8548: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    854c: d65f03c0     	ret
    8550: f9401295     	ldr	x21, [x20, #0x20]
    8554: b4000295     	cbz	x21, 0x85a4 <.text+0x75a4>
    8558: b0000056     	adrp	x22, 0x11000
    855c: 912422d6     	add	x22, x22, #0x908
    8560: b9402aa8     	ldr	w8, [x21, #0x28]
    8564: 350003c8     	cbnz	w8, 0x85dc <.text+0x75dc>
    8568: f9400a77     	ldr	x23, [x19, #0x10]
    856c: 9100e2b8     	add	x24, x21, #0x38
    8570: aa1703e0     	mov	x0, x23
    8574: 94000896     	bl	0xa7cc <.text+0x97cc>
    8578: aa0003e3     	mov	x3, x0
    857c: aa1803e0     	mov	x0, x24
    8580: 2a1f03e1     	mov	w1, wzr
    8584: aa1703e2     	mov	x2, x23
    8588: 97ffefb6     	bl	0x4460 <.text+0x3460>
    858c: f94006b7     	ldr	x23, [x21, #0x8]
    8590: aa1603e0     	mov	x0, x22
    8594: aa1503e1     	mov	x1, x21
    8598: 94001192     	bl	0xcbe0 <.text+0xbbe0>
    859c: aa1703f5     	mov	x21, x23
    85a0: b5fffe17     	cbnz	x23, 0x8560 <.text+0x7560>
    85a4: f9403e80     	ldr	x0, [x20, #0x78]
    85a8: 94001221     	bl	0xce2c <.text+0xbe2c>
    85ac: b0000055     	adrp	x21, 0x11000
    85b0: aa1403e1     	mov	x1, x20
    85b4: 9121e2b5     	add	x21, x21, #0x878
    85b8: aa1503e0     	mov	x0, x21
    85bc: 94001189     	bl	0xcbe0 <.text+0xbbe0>
    85c0: 910302a0     	add	x0, x21, #0xc0
    85c4: aa1303e1     	mov	x1, x19
    85c8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    85cc: a94257f6     	ldp	x22, x21, [sp, #0x20]
    85d0: a9415ff8     	ldp	x24, x23, [sp, #0x10]
    85d4: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    85d8: 14001182     	b	0xcbe0 <.text+0xbbe0>
    85dc: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    85e0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    85e4: 913db821     	add	x1, x1, #0xf6e
    85e8: 2a1f03e2     	mov	w2, wzr
    85ec: 2a1f03e3     	mov	w3, wzr
    85f0: 2a1f03e4     	mov	w4, wzr
    85f4: 97ffe541     	bl	0x1af8 <.text+0xaf8>
    85f8: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    85fc: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8600: 913c7c00     	add	x0, x0, #0xf1f
    8604: 52804801     	mov	w1, #0x240              // =576
    8608: 913d8042     	add	x2, x2, #0xf60
    860c: 97ffe57b     	bl	0x1bf8 <.text+0xbf8>
    8610: 14000000     	b	0x8610 <.text+0x7610>
    8614: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8618: f9000bf5     	str	x21, [sp, #0x10]
    861c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8620: 910003fd     	mov	x29, sp
    8624: b4000181     	cbz	x1, 0x8654 <.text+0x7654>
    8628: aa0103f3     	mov	x19, x1
    862c: aa0003f5     	mov	x21, x0
    8630: 2a1303e0     	mov	w0, w19
    8634: 940011b3     	bl	0xcd00 <.text+0xbd00>
    8638: b40001a0     	cbz	x0, 0x866c <.text+0x766c>
    863c: aa1303e1     	mov	x1, x19
    8640: aa1503e2     	mov	x2, x21
    8644: aa1303e3     	mov	x3, x19
    8648: aa0003f4     	mov	x20, x0
    864c: 94001510     	bl	0xda8c <.text+0xca8c>
    8650: 14000002     	b	0x8658 <.text+0x7658>
    8654: aa1f03f4     	mov	x20, xzr
    8658: aa1403e0     	mov	x0, x20
    865c: f9400bf5     	ldr	x21, [sp, #0x10]
    8660: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    8664: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    8668: d65f03c0     	ret
    866c: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8670: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8674: 913db821     	add	x1, x1, #0xf6e
    8678: 2a1f03e2     	mov	w2, wzr
    867c: 2a1f03e3     	mov	w3, wzr
    8680: 2a1f03e4     	mov	w4, wzr
    8684: 97ffe51d     	bl	0x1af8 <.text+0xaf8>
    8688: d0000020     	adrp	x0, 0xe000 <.text+0xd000>
    868c: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8690: 913c7c00     	add	x0, x0, #0xf1f
    8694: 52802981     	mov	w1, #0x14c              // =332
    8698: 913d8042     	add	x2, x2, #0xf60
    869c: 97ffe557     	bl	0x1bf8 <.text+0xbf8>
    86a0: 14000000     	b	0x86a0 <.text+0x76a0>
    86a4: d65f03c0     	ret
    86a8: 2a1f03e0     	mov	w0, wzr
    86ac: d65f03c0     	ret
    86b0: aa1f03e0     	mov	x0, xzr
    86b4: d65f03c0     	ret
    86b8: b0000048     	adrp	x8, 0x11000
    86bc: aa0003e4     	mov	x4, x0
    86c0: f0000023     	adrp	x3, 0xf000 <.text+0xe000>
    86c4: 52800021     	mov	w1, #0x1                // =1
    86c8: 911d0063     	add	x3, x3, #0x740
    86cc: 52800022     	mov	w2, #0x1                // =1
    86d0: f9450d00     	ldr	x0, [x8, #0xa18]
    86d4: 14001443     	b	0xd7e0 <.text+0xc7e0>
    86d8: d10083ff     	sub	sp, sp, #0x20
    86dc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    86e0: 910043fd     	add	x29, sp, #0x10
    86e4: b40001e0     	cbz	x0, 0x8720 <.text+0x7720>
    86e8: b0000048     	adrp	x8, 0x11000
    86ec: f944c908     	ldr	x8, [x8, #0x990]
    86f0: b5000128     	cbnz	x8, 0x8714 <.text+0x7714>
    86f4: 29402009     	ldp	w9, w8, [x0]
    86f8: b0000040     	adrp	x0, 0x11000
    86fc: 5280020a     	mov	w10, #0x10              // =16
    8700: 9125a000     	add	x0, x0, #0x968
    8704: 910003e1     	mov	x1, sp
    8708: 2900a3e9     	stp	w9, w8, [sp, #0x4]
    870c: b90003ea     	str	w10, [sp]
    8710: 940010cc     	bl	0xca40 <.text+0xba40>
    8714: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    8718: 910083ff     	add	sp, sp, #0x20
    871c: d65f03c0     	ret
    8720: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8724: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8728: 913db821     	add	x1, x1, #0xf6e
    872c: 2a1f03e2     	mov	w2, wzr
    8730: 2a1f03e3     	mov	w3, wzr
    8734: 2a1f03e4     	mov	w4, wzr
    8738: 97ffe4f0     	bl	0x1af8 <.text+0xaf8>
    873c: f0000020     	adrp	x0, 0xf000 <.text+0xe000>
    8740: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8744: 911ff800     	add	x0, x0, #0x7fe
    8748: 528002a1     	mov	w1, #0x15               // =21
    874c: 913d8042     	add	x2, x2, #0xf60
    8750: 97ffe52a     	bl	0x1bf8 <.text+0xbf8>
    8754: 14000000     	b	0x8754 <.text+0x7754>
    8758: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    875c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8760: 910003fd     	mov	x29, sp
    8764: aa0003f3     	mov	x19, x0
    8768: b0000040     	adrp	x0, 0x11000
    876c: 9125a000     	add	x0, x0, #0x968
    8770: aa0103f4     	mov	x20, x1
    8774: 940010e4     	bl	0xcb04 <.text+0xbb04>
    8778: b4000160     	cbz	x0, 0x87a4 <.text+0x77a4>
    877c: f9000414     	str	x20, [x0, #0x8]
    8780: f9400268     	ldr	x8, [x19]
    8784: f9000008     	str	x8, [x0]
    8788: f9400268     	ldr	x8, [x19]
    878c: b5000048     	cbnz	x8, 0x8794 <.text+0x7794>
    8790: f9000660     	str	x0, [x19, #0x8]
    8794: f9000260     	str	x0, [x19]
    8798: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    879c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    87a0: d65f03c0     	ret
    87a4: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    87a8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    87ac: 913db821     	add	x1, x1, #0xf6e
    87b0: 2a1f03e2     	mov	w2, wzr
    87b4: 2a1f03e3     	mov	w3, wzr
    87b8: 2a1f03e4     	mov	w4, wzr
    87bc: 97ffe4cf     	bl	0x1af8 <.text+0xaf8>
    87c0: f0000020     	adrp	x0, 0xf000 <.text+0xe000>
    87c4: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    87c8: 911ff800     	add	x0, x0, #0x7fe
    87cc: 528004a1     	mov	w1, #0x25               // =37
    87d0: 913d8042     	add	x2, x2, #0xf60
    87d4: 97ffe509     	bl	0x1bf8 <.text+0xbf8>
    87d8: 14000000     	b	0x87d8 <.text+0x77d8>
    87dc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    87e0: f9000bf3     	str	x19, [sp, #0x10]
    87e4: 910003fd     	mov	x29, sp
    87e8: f9400001     	ldr	x1, [x0]
    87ec: b4000121     	cbz	x1, 0x8810 <.text+0x7810>
    87f0: a9404c28     	ldp	x8, x19, [x1]
    87f4: f9000008     	str	x8, [x0]
    87f8: b5000048     	cbnz	x8, 0x8800 <.text+0x7800>
    87fc: f900041f     	str	xzr, [x0, #0x8]
    8800: b0000040     	adrp	x0, 0x11000
    8804: 9125a000     	add	x0, x0, #0x968
    8808: 940010f6     	bl	0xcbe0 <.text+0xbbe0>
    880c: 14000002     	b	0x8814 <.text+0x7814>
    8810: aa1f03f3     	mov	x19, xzr
    8814: aa1303e0     	mov	x0, x19
    8818: f9400bf3     	ldr	x19, [sp, #0x10]
    881c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8820: d65f03c0     	ret
    8824: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8828: a9014ff4     	stp	x20, x19, [sp, #0x10]
    882c: 910003fd     	mov	x29, sp
    8830: aa0003f3     	mov	x19, x0
    8834: b0000040     	adrp	x0, 0x11000
    8838: 9125a000     	add	x0, x0, #0x968
    883c: aa0103f4     	mov	x20, x1
    8840: 940010b1     	bl	0xcb04 <.text+0xbb04>
    8844: b4000140     	cbz	x0, 0x886c <.text+0x786c>
    8848: a900501f     	stp	xzr, x20, [x0]
    884c: f9400668     	ldr	x8, [x19, #0x8]
    8850: f100011f     	cmp	x8, #0x0
    8854: 9a880268     	csel	x8, x19, x8, eq
    8858: f9000100     	str	x0, [x8]
    885c: f9000660     	str	x0, [x19, #0x8]
    8860: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8864: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8868: d65f03c0     	ret
    886c: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8870: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8874: 913db821     	add	x1, x1, #0xf6e
    8878: 2a1f03e2     	mov	w2, wzr
    887c: 2a1f03e3     	mov	w3, wzr
    8880: 2a1f03e4     	mov	w4, wzr
    8884: 97ffe49d     	bl	0x1af8 <.text+0xaf8>
    8888: f0000020     	adrp	x0, 0xf000 <.text+0xe000>
    888c: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8890: 911ff800     	add	x0, x0, #0x7fe
    8894: 528008a1     	mov	w1, #0x45               // =69
    8898: 913d8042     	add	x2, x2, #0xf60
    889c: 97ffe4d7     	bl	0x1bf8 <.text+0xbf8>
    88a0: 14000000     	b	0x88a0 <.text+0x78a0>
    88a4: f9400008     	ldr	x8, [x0]
    88a8: b4000068     	cbz	x8, 0x88b4 <.text+0x78b4>
    88ac: f9400500     	ldr	x0, [x8, #0x8]
    88b0: d65f03c0     	ret
    88b4: aa1f03e0     	mov	x0, xzr
    88b8: d65f03c0     	ret
    88bc: d10103ff     	sub	sp, sp, #0x40
    88c0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    88c4: a90257f6     	stp	x22, x21, [sp, #0x20]
    88c8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    88cc: 910043fd     	add	x29, sp, #0x10
    88d0: aa0103f3     	mov	x19, x1
    88d4: aa0003e1     	mov	x1, x0
    88d8: 12800000     	mov	w0, #-0x1               // =-1
    88dc: b4000521     	cbz	x1, 0x8980 <.text+0x7980>
    88e0: b4000513     	cbz	x19, 0x8980 <.text+0x7980>
    88e4: f9400268     	ldr	x8, [x19]
    88e8: b4000088     	cbz	x8, 0x88f8 <.text+0x78f8>
    88ec: 910023e0     	add	x0, sp, #0x8
    88f0: 9400132e     	bl	0xd5a8 <.text+0xc5a8>
    88f4: 34000060     	cbz	w0, 0x8900 <.text+0x7900>
    88f8: 12800000     	mov	w0, #-0x1               // =-1
    88fc: 14000021     	b	0x8980 <.text+0x7980>
    8900: f9405260     	ldr	x0, [x19, #0xa0]
    8904: f94007e1     	ldr	x1, [sp, #0x8]
    8908: 9400134b     	bl	0xd634 <.text+0xc634>
    890c: b0000055     	adrp	x21, 0x11000
    8910: aa0003f4     	mov	x20, x0
    8914: b94a9aa8     	ldr	w8, [x21, #0xa98]
    8918: 350000a8     	cbnz	w8, 0x892c <.text+0x792c>
    891c: f9403e68     	ldr	x8, [x19, #0x78]
    8920: a9402500     	ldp	x0, x9, [x8]
    8924: f9400128     	ldr	x8, [x9]
    8928: d63f0100     	blr	x8
    892c: f9400e76     	ldr	x22, [x19, #0x18]
    8930: b4000196     	cbz	x22, 0x8960 <.text+0x7960>
    8934: f9403ec0     	ldr	x0, [x22, #0x78]
    8938: aa1403e8     	mov	x8, x20
    893c: f9405269     	ldr	x9, [x19, #0xa0]
    8940: eb09001f     	cmp	x0, x9
    8944: 54000080     	b.eq	0x8954 <.text+0x7954>
    8948: f94007e1     	ldr	x1, [sp, #0x8]
    894c: 9400133a     	bl	0xd634 <.text+0xc634>
    8950: aa0003e8     	mov	x8, x0
    8954: f9003ec8     	str	x8, [x22, #0x78]
    8958: f94006d6     	ldr	x22, [x22, #0x8]
    895c: b5fffed6     	cbnz	x22, 0x8934 <.text+0x7934>
    8960: b94a9aa8     	ldr	w8, [x21, #0xa98]
    8964: f9005274     	str	x20, [x19, #0xa0]
    8968: 350000a8     	cbnz	w8, 0x897c <.text+0x797c>
    896c: f9403e68     	ldr	x8, [x19, #0x78]
    8970: a9402500     	ldp	x0, x9, [x8]
    8974: f9400528     	ldr	x8, [x9, #0x8]
    8978: d63f0100     	blr	x8
    897c: 2a1f03e0     	mov	w0, wzr
    8980: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    8984: a94257f6     	ldp	x22, x21, [sp, #0x20]
    8988: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    898c: 910103ff     	add	sp, sp, #0x40
    8990: d65f03c0     	ret
    8994: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8998: a9014ff4     	stp	x20, x19, [sp, #0x10]
    899c: 910003fd     	mov	x29, sp
    89a0: b9403028     	ldr	w8, [x1, #0x30]
    89a4: aa0103f4     	mov	x20, x1
    89a8: aa0003f3     	mov	x19, x0
    89ac: 7120011f     	cmp	w8, #0x800
    89b0: 54000060     	b.eq	0x89bc <.text+0x79bc>
    89b4: 7101011f     	cmp	w8, #0x40
    89b8: 54000ae1     	b.ne	0x8b14 <.text+0x7b14>
    89bc: aa1403e0     	mov	x0, x20
    89c0: 9400005f     	bl	0x8b3c <.text+0x7b3c>
    89c4: b9406a88     	ldr	w8, [x20, #0x68]
    89c8: 52800309     	mov	w9, #0x18               // =24
    89cc: d2400108     	eor	x8, x8, #0x1
    89d0: 9b09510a     	madd	x10, x8, x9, x20
    89d4: 8b204a68     	add	x8, x19, w0, uxtw #2
    89d8: b8438d4b     	ldr	w11, [x10, #0x38]!
    89dc: 3100057f     	cmn	w11, #0x1
    89e0: 54000081     	b.ne	0x89f0 <.text+0x79f0>
    89e4: f9401289     	ldr	x9, [x20, #0x20]
    89e8: f9400129     	ldr	x9, [x9]
    89ec: b940112b     	ldr	w11, [x9, #0x10]
    89f0: b8440d09     	ldr	w9, [x8, #0x40]!
    89f4: b900014b     	str	w11, [x10]
    89f8: 5280030c     	mov	w12, #0x18              // =24
    89fc: b9406a8a     	ldr	w10, [x20, #0x68]
    8a00: d240014b     	eor	x11, x10, #0x1
    8a04: 9b0c516b     	madd	x11, x11, x12, x20
    8a08: b940396c     	ldr	w12, [x11, #0x38]
    8a0c: 3400008c     	cbz	w12, 0x8a1c <.text+0x7a1c>
    8a10: 340003c9     	cbz	w9, 0x8a88 <.text+0x7a88>
    8a14: 6b09019f     	cmp	w12, w9
    8a18: 54000383     	b.lo	0x8a88 <.text+0x7a88>
    8a1c: 5280030b     	mov	w11, #0x18              // =24
    8a20: 9b0b514a     	madd	x10, x10, x11, x20
    8a24: b940394a     	ldr	w10, [x10, #0x38]
    8a28: 6b0a013f     	cmp	w9, w10
    8a2c: 54000301     	b.ne	0x8a8c <.text+0x7a8c>
    8a30: 3942028a     	ldrb	w10, [x20, #0x80]
    8a34: 371002ca     	tbnz	w10, #0x2, 0x8a8c <.text+0x7a8c>
    8a38: f9400e6a     	ldr	x10, [x19, #0x18]
    8a3c: b400026a     	cbz	x10, 0x8a88 <.text+0x7a88>
    8a40: 5280030b     	mov	w11, #0x18              // =24
    8a44: 2a0c03e9     	mov	w9, w12
    8a48: eb14015f     	cmp	x10, x20
    8a4c: 54000180     	b.eq	0x8a7c <.text+0x7a7c>
    8a50: b940328c     	ldr	w12, [x20, #0x30]
    8a54: b940314d     	ldr	w13, [x10, #0x30]
    8a58: 6b0d019f     	cmp	w12, w13
    8a5c: 54000101     	b.ne	0x8a7c <.text+0x7a7c>
    8a60: b940694c     	ldr	w12, [x10, #0x68]
    8a64: 9b0b298c     	madd	x12, x12, x11, x10
    8a68: b940398c     	ldr	w12, [x12, #0x38]
    8a6c: 3400008c     	cbz	w12, 0x8a7c <.text+0x7a7c>
    8a70: 6b09019f     	cmp	w12, w9
    8a74: 7a402924     	ccmp	w9, #0x0, #0x4, hs
    8a78: 1a890189     	csel	w9, w12, w9, eq
    8a7c: f940054a     	ldr	x10, [x10, #0x8]
    8a80: b5fffe4a     	cbnz	x10, 0x8a48 <.text+0x7a48>
    8a84: 14000002     	b	0x8a8c <.text+0x7a8c>
    8a88: 2a0c03e9     	mov	w9, w12
    8a8c: b9000109     	str	w9, [x8]
    8a90: 39420288     	ldrb	w8, [x20, #0x80]
    8a94: 36100408     	tbz	w8, #0x2, 0x8b14 <.text+0x7b14>
    8a98: b9406a89     	ldr	w9, [x20, #0x68]
    8a9c: 5280030a     	mov	w10, #0x18              // =24
    8aa0: 52000008     	eor	w8, w0, #0x1
    8aa4: 8b284a68     	add	x8, x19, w8, uxtw #2
    8aa8: 9b0a5129     	madd	x9, x9, x10, x20
    8aac: b8440d0a     	ldr	w10, [x8, #0x40]!
    8ab0: b9403929     	ldr	w9, [x9, #0x38]
    8ab4: 6b09015f     	cmp	w10, w9
    8ab8: 540002e1     	b.ne	0x8b14 <.text+0x7b14>
    8abc: b9403289     	ldr	w9, [x20, #0x30]
    8ac0: 5281000b     	mov	w11, #0x800             // =2048
    8ac4: f9400e6a     	ldr	x10, [x19, #0x18]
    8ac8: 7101013f     	cmp	w9, #0x40
    8acc: 52800809     	mov	w9, #0x40               // =64
    8ad0: 1a89016b     	csel	w11, w11, w9, eq
    8ad4: 2a1f03e9     	mov	w9, wzr
    8ad8: b40001ca     	cbz	x10, 0x8b10 <.text+0x7b10>
    8adc: 5280030c     	mov	w12, #0x18              // =24
    8ae0: b940314d     	ldr	w13, [x10, #0x30]
    8ae4: 6b0d017f     	cmp	w11, w13
    8ae8: 54000101     	b.ne	0x8b08 <.text+0x7b08>
    8aec: b940694d     	ldr	w13, [x10, #0x68]
    8af0: 9b0c29ad     	madd	x13, x13, x12, x10
    8af4: b94039ad     	ldr	w13, [x13, #0x38]
    8af8: 3400008d     	cbz	w13, 0x8b08 <.text+0x7b08>
    8afc: 6b0901bf     	cmp	w13, w9
    8b00: 7a402924     	ccmp	w9, #0x0, #0x4, hs
    8b04: 1a8901a9     	csel	w9, w13, w9, eq
    8b08: f940054a     	ldr	x10, [x10, #0x8]
    8b0c: b5fffeaa     	cbnz	x10, 0x8ae0 <.text+0x7ae0>
    8b10: b9000109     	str	w9, [x8]
    8b14: 29482269     	ldp	w9, w8, [x19, #0x40]
    8b18: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8b1c: 6b08013f     	cmp	w9, w8
    8b20: 1a88312a     	csel	w10, w9, w8, lo
    8b24: 7100013f     	cmp	w9, #0x0
    8b28: 1a8a010a     	csel	w10, w8, w10, eq
    8b2c: 7100011f     	cmp	w8, #0x0
    8b30: 1a8a0120     	csel	w0, w9, w10, eq
    8b34: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8b38: d65f03c0     	ret
    8b3c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    8b40: 910003fd     	mov	x29, sp
    8b44: b9403008     	ldr	w8, [x0, #0x30]
    8b48: 7101011f     	cmp	w8, #0x40
    8b4c: 540000a0     	b.eq	0x8b60 <.text+0x7b60>
    8b50: 7120011f     	cmp	w8, #0x800
    8b54: 540000c1     	b.ne	0x8b6c <.text+0x7b6c>
    8b58: 52800020     	mov	w0, #0x1                // =1
    8b5c: 14000002     	b	0x8b64 <.text+0x7b64>
    8b60: 2a1f03e0     	mov	w0, wzr
    8b64: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    8b68: d65f03c0     	ret
    8b6c: b0000021     	adrp	x1, 0xd000 <.text+0xc000>
    8b70: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    8b74: 913db821     	add	x1, x1, #0xf6e
    8b78: 2a1f03e2     	mov	w2, wzr
    8b7c: 2a1f03e3     	mov	w3, wzr
    8b80: 2a1f03e4     	mov	w4, wzr
    8b84: 97ffe3dd     	bl	0x1af8 <.text+0xaf8>
    8b88: f0000020     	adrp	x0, 0xf000 <.text+0xe000>
    8b8c: b0000022     	adrp	x2, 0xd000 <.text+0xc000>
    8b90: 91202400     	add	x0, x0, #0x809
    8b94: 528004a1     	mov	w1, #0x25               // =37
    8b98: 913d8042     	add	x2, x2, #0xf60
    8b9c: 97ffe417     	bl	0x1bf8 <.text+0xbf8>
    8ba0: 14000000     	b	0x8ba0 <.text+0x7ba0>
    8ba4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8ba8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8bac: 910003fd     	mov	x29, sp
    8bb0: b9403028     	ldr	w8, [x1, #0x30]
    8bb4: aa0103f4     	mov	x20, x1
    8bb8: aa0003f3     	mov	x19, x0
    8bbc: 7120011f     	cmp	w8, #0x800
    8bc0: 54000060     	b.eq	0x8bcc <.text+0x7bcc>
    8bc4: 7101011f     	cmp	w8, #0x40
    8bc8: 54000a21     	b.ne	0x8d0c <.text+0x7d0c>
    8bcc: aa1403e0     	mov	x0, x20
    8bd0: 97ffffdb     	bl	0x8b3c <.text+0x7b3c>
    8bd4: b9406a88     	ldr	w8, [x20, #0x68]
    8bd8: 52800309     	mov	w9, #0x18               // =24
    8bdc: d2400108     	eor	x8, x8, #0x1
    8be0: 9b09510a     	madd	x10, x8, x9, x20
    8be4: 8b204a68     	add	x8, x19, w0, uxtw #2
    8be8: b8438d4b     	ldr	w11, [x10, #0x38]!
    8bec: 3100057f     	cmn	w11, #0x1
    8bf0: 54000081     	b.ne	0x8c00 <.text+0x7c00>
    8bf4: f9401289     	ldr	x9, [x20, #0x20]
    8bf8: f9400129     	ldr	x9, [x9]
    8bfc: b940112b     	ldr	w11, [x9, #0x10]
    8c00: b8440d09     	ldr	w9, [x8, #0x40]!
    8c04: b900014b     	str	w11, [x10]
    8c08: 5280030c     	mov	w12, #0x18              // =24
    8c0c: b9406a8a     	ldr	w10, [x20, #0x68]
    8c10: d240014b     	eor	x11, x10, #0x1
    8c14: 9b0c516b     	madd	x11, x11, x12, x20
    8c18: b940396c     	ldr	w12, [x11, #0x38]
    8c1c: 6b09019f     	cmp	w12, w9
    8c20: 54000069     	b.ls	0x8c2c <.text+0x7c2c>
    8c24: 2a0c03e9     	mov	w9, w12
    8c28: 14000019     	b	0x8c8c <.text+0x7c8c>
    8c2c: 5280030b     	mov	w11, #0x18              // =24
    8c30: 9b0b514a     	madd	x10, x10, x11, x20
    8c34: b940394a     	ldr	w10, [x10, #0x38]
    8c38: 6b0a013f     	cmp	w9, w10
    8c3c: 54000281     	b.ne	0x8c8c <.text+0x7c8c>
    8c40: 3942028a     	ldrb	w10, [x20, #0x80]
    8c44: 3710024a     	tbnz	w10, #0x2, 0x8c8c <.text+0x7c8c>
    8c48: f9400e6a     	ldr	x10, [x19, #0x18]
    8c4c: b4fffeca     	cbz	x10, 0x8c24 <.text+0x7c24>
    8c50: 5280030b     	mov	w11, #0x18              // =24
    8c54: 2a0c03e9     	mov	w9, w12
    8c58: eb14015f     	cmp	x10, x20
    8c5c: 54000140     	b.eq	0x8c84 <.text+0x7c84>
    8c60: b940328c     	ldr	w12, [x20, #0x30]
    8c64: b940314d     	ldr	w13, [x10, #0x30]
    8c68: 6b0d019f     	cmp	w12, w13
    8c6c: 540000c1     	b.ne	0x8c84 <.text+0x7c84>
    8c70: b940694c     	ldr	w12, [x10, #0x68]
    8c74: 9b0b298c     	madd	x12, x12, x11, x10
    8c78: b940398c     	ldr	w12, [x12, #0x38]
    8c7c: 6b09019f     	cmp	w12, w9
    8c80: 1a898189     	csel	w9, w12, w9, hi
    8c84: f940054a     	ldr	x10, [x10, #0x8]
    8c88: b5fffe8a     	cbnz	x10, 0x8c58 <.text+0x7c58>
    8c8c: b9000109     	str	w9, [x8]
    8c90: 39420288     	ldrb	w8, [x20, #0x80]
    8c94: 361003c8     	tbz	w8, #0x2, 0x8d0c <.text+0x7d0c>
    8c98: b9406a89     	ldr	w9, [x20, #0x68]
    8c9c: 5280030a     	mov	w10, #0x18              // =24
    8ca0: 52000008     	eor	w8, w0, #0x1
    8ca4: 8b284a68     	add	x8, x19, w8, uxtw #2
    8ca8: 9b0a5129     	madd	x9, x9, x10, x20
    8cac: b8440d0a     	ldr	w10, [x8, #0x40]!
    8cb0: b9403929     	ldr	w9, [x9, #0x38]
    8cb4: 6b09015f     	cmp	w10, w9
    8cb8: 540002a1     	b.ne	0x8d0c <.text+0x7d0c>
    8cbc: b9403289     	ldr	w9, [x20, #0x30]
    8cc0: 5281000b     	mov	w11, #0x800             // =2048
    8cc4: f9400e6a     	ldr	x10, [x19, #0x18]
    8cc8: 7101013f     	cmp	w9, #0x40
    8ccc: 52800809     	mov	w9, #0x40               // =64
    8cd0: 1a89016b     	csel	w11, w11, w9, eq
    8cd4: 2a1f03e9     	mov	w9, wzr
    8cd8: b400018a     	cbz	x10, 0x8d08 <.text+0x7d08>
    8cdc: 5280030c     	mov	w12, #0x18              // =24
    8ce0: b940314d     	ldr	w13, [x10, #0x30]
    8ce4: 6b0d017f     	cmp	w11, w13
    8ce8: 540000c1     	b.ne	0x8d00 <.text+0x7d00>
    8cec: b940694d     	ldr	w13, [x10, #0x68]
    8cf0: 9b0c29ad     	madd	x13, x13, x12, x10
    8cf4: b94039ad     	ldr	w13, [x13, #0x38]
    8cf8: 6b0901bf     	cmp	w13, w9
    8cfc: 1a8981a9     	csel	w9, w13, w9, hi
    8d00: f940054a     	ldr	x10, [x10, #0x8]
    8d04: b5fffeea     	cbnz	x10, 0x8ce0 <.text+0x7ce0>
    8d08: b9000109     	str	w9, [x8]
    8d0c: 29482668     	ldp	w8, w9, [x19, #0x40]
    8d10: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8d14: 6b09011f     	cmp	w8, w9
    8d18: 1a898100     	csel	w0, w8, w9, hi
    8d1c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8d20: d65f03c0     	ret
    8d24: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8d28: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8d2c: 910003fd     	mov	x29, sp
    8d30: aa0003f3     	mov	x19, x0
    8d34: b40005e1     	cbz	x1, 0x8df0 <.text+0x7df0>
    8d38: b9403028     	ldr	w8, [x1, #0x30]
    8d3c: aa0103f4     	mov	x20, x1
    8d40: 7120011f     	cmp	w8, #0x800
    8d44: 54000060     	b.eq	0x8d50 <.text+0x7d50>
    8d48: 7101011f     	cmp	w8, #0x40
    8d4c: 54000521     	b.ne	0x8df0 <.text+0x7df0>
    8d50: aa1403e0     	mov	x0, x20
    8d54: 97ffff7a     	bl	0x8b3c <.text+0x7b3c>
    8d58: b9406a88     	ldr	w8, [x20, #0x68]
    8d5c: 52800309     	mov	w9, #0x18               // =24
    8d60: d2400108     	eor	x8, x8, #0x1
    8d64: 9b095108     	madd	x8, x8, x9, x20
    8d68: b8438d09     	ldr	w9, [x8, #0x38]!
    8d6c: 3100053f     	cmn	w9, #0x1
    8d70: 54000081     	b.ne	0x8d80 <.text+0x7d80>
    8d74: f9401289     	ldr	x9, [x20, #0x20]
    8d78: f9400129     	ldr	x9, [x9]
    8d7c: b9401129     	ldr	w9, [x9, #0x10]
    8d80: b9000109     	str	w9, [x8]
    8d84: 52800309     	mov	w9, #0x18               // =24
    8d88: b9406a88     	ldr	w8, [x20, #0x68]
    8d8c: 9b095108     	madd	x8, x8, x9, x20
    8d90: 39420289     	ldrb	w9, [x20, #0x80]
    8d94: b9403908     	ldr	w8, [x8, #0x38]
    8d98: 371000e9     	tbnz	w9, #0x2, 0x8db4 <.text+0x7db4>
    8d9c: 8b204a6a     	add	x10, x19, w0, uxtw #2
    8da0: b9404149     	ldr	w9, [x10, #0x40]
    8da4: 4b080128     	sub	w8, w9, w8
    8da8: 2a0003e9     	mov	w9, w0
    8dac: b9004148     	str	w8, [x10, #0x40]
    8db0: 14000008     	b	0x8dd0 <.text+0x7dd0>
    8db4: 52000009     	eor	w9, w0, #0x1
    8db8: 9101026a     	add	x10, x19, #0x40
    8dbc: b869594b     	ldr	w11, [x10, w9, uxtw #2]
    8dc0: 4b080168     	sub	w8, w11, w8
    8dc4: b8295948     	str	w8, [x10, w9, uxtw #2]
    8dc8: 2a0003e9     	mov	w9, w0
    8dcc: b8605948     	ldr	w8, [x10, w0, uxtw #2]
    8dd0: b9406a8a     	ldr	w10, [x20, #0x68]
    8dd4: 5280030b     	mov	w11, #0x18              // =24
    8dd8: 8b090a69     	add	x9, x19, x9, lsl #2
    8ddc: d240014a     	eor	x10, x10, #0x1
    8de0: 9b0b514a     	madd	x10, x10, x11, x20
    8de4: b940394a     	ldr	w10, [x10, #0x38]
    8de8: 0b0a0108     	add	w8, w8, w10
    8dec: b9004128     	str	w8, [x9, #0x40]
    8df0: 29482668     	ldp	w8, w9, [x19, #0x40]
    8df4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8df8: 0b080120     	add	w0, w9, w8
    8dfc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8e00: d65f03c0     	ret
    8e04: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    8e08: a9014ff4     	stp	x20, x19, [sp, #0x10]
    8e0c: 910003fd     	mov	x29, sp
    8e10: aa0003f3     	mov	x19, x0
    8e14: b40005e1     	cbz	x1, 0x8ed0 <.text+0x7ed0>
    8e18: b9403028     	ldr	w8, [x1, #0x30]
    8e1c: aa0103f4     	mov	x20, x1
    8e20: 7120011f     	cmp	w8, #0x800
    8e24: 54000060     	b.eq	0x8e30 <.text+0x7e30>
    8e28: 7101011f     	cmp	w8, #0x40
    8e2c: 54000521     	b.ne	0x8ed0 <.text+0x7ed0>
    8e30: aa1403e0     	mov	x0, x20
    8e34: 97ffff42     	bl	0x8b3c <.text+0x7b3c>
    8e38: b9406a88     	ldr	w8, [x20, #0x68]
    8e3c: 52800309     	mov	w9, #0x18               // =24
    8e40: 3942028a     	ldrb	w10, [x20, #0x80]
    8e44: 9b095108     	madd	x8, x8, x9, x20
    8e48: b9403908     	ldr	w8, [x8, #0x38]
    8e4c: 7100011f     	cmp	w8, #0x0
    8e50: 5a9f03e9     	csetm	w9, ne
    8e54: 371000ca     	tbnz	w10, #0x2, 0x8e6c <.text+0x7e6c>
    8e58: 11000808     	add	w8, w0, #0x2
    8e5c: 8b284a68     	add	x8, x19, w8, uxtw #2
    8e60: b940410a     	ldr	w10, [x8, #0x40]
    8e64: 0b090149     	add	w9, w10, w9
    8e68: 1400000a     	b	0x8e90 <.text+0x7e90>
    8e6c: 52000008     	eor	w8, w0, #0x1
    8e70: 1100090a     	add	w10, w8, #0x2
    8e74: 8b2a4a6a     	add	x10, x19, w10, uxtw #2
    8e78: b940414b     	ldr	w11, [x10, #0x40]
    8e7c: 2b090169     	adds	w9, w11, w9
    8e80: b9004149     	str	w9, [x10, #0x40]
    8e84: 54000040     	b.eq	0x8e8c <.text+0x7e8c>
    8e88: b9406a69     	ldr	w9, [x19, #0x68]
    8e8c: 8b284a68     	add	x8, x19, w8, uxtw #2
    8e90: b9004109     	str	w9, [x8, #0x40]
    8e94: 52800309     	mov	w9, #0x18               // =24
    8e98: b9406a88     	ldr	w8, [x20, #0x68]
    8e9c: d2400108     	eor	x8, x8, #0x1
    8ea0: 9b095108     	madd	x8, x8, x9, x20
    8ea4: 11000809     	add	w9, w0, #0x2
    8ea8: 8b294a69     	add	x9, x19, w9, uxtw #2
    8eac: b9403908     	ldr	w8, [x8, #0x38]
    8eb0: b940412a     	ldr	w10, [x9, #0x40]
    8eb4: 7100011f     	cmp	w8, #0x0
    8eb8: 1a8a0548     	cinc	w8, w10, ne
    8ebc: b9004128     	str	w8, [x9, #0x40]
    8ec0: 34000048     	cbz	w8, 0x8ec8 <.text+0x7ec8>
    8ec4: b9406a68     	ldr	w8, [x19, #0x68]
    8ec8: 8b204a69     	add	x9, x19, w0, uxtw #2
    8ecc: b9004128     	str	w8, [x9, #0x40]
    8ed0: 29482668     	ldp	w8, w9, [x19, #0x40]
    8ed4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    8ed8: 6b09011f     	cmp	w8, w9
    8edc: 1a898100     	csel	w0, w8, w9, hi
    8ee0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    8ee4: d65f03c0     	ret
    8ee8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8eec: a90157f6     	stp	x22, x21, [sp, #0x10]
    8ef0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8ef4: 910003fd     	mov	x29, sp
    8ef8: aa0003f3     	mov	x19, x0
    8efc: b40006a1     	cbz	x1, 0x8fd0 <.text+0x7fd0>
    8f00: b9406828     	ldr	w8, [x1, #0x68]
    8f04: 52800309     	mov	w9, #0x18               // =24
    8f08: f9400e76     	ldr	x22, [x19, #0x18]
    8f0c: aa0103e0     	mov	x0, x1
    8f10: aa0103f4     	mov	x20, x1
    8f14: d2400108     	eor	x8, x8, #0x1
    8f18: 9b090508     	madd	x8, x8, x9, x1
    8f1c: b9403915     	ldr	w21, [x8, #0x38]
    8f20: 97ffff07     	bl	0x8b3c <.text+0x7b3c>
    8f24: b9403288     	ldr	w8, [x20, #0x30]
    8f28: 7120011f     	cmp	w8, #0x800
    8f2c: 54000060     	b.eq	0x8f38 <.text+0x7f38>
    8f30: 7101011f     	cmp	w8, #0x40
    8f34: 540004e1     	b.ne	0x8fd0 <.text+0x7fd0>
    8f38: b40001b6     	cbz	x22, 0x8f6c <.text+0x7f6c>
    8f3c: 52800309     	mov	w9, #0x18               // =24
    8f40: eb1402df     	cmp	x22, x20
    8f44: 54000100     	b.eq	0x8f64 <.text+0x7f64>
    8f48: b94032ca     	ldr	w10, [x22, #0x30]
    8f4c: 6b0a011f     	cmp	w8, w10
    8f50: 540000a1     	b.ne	0x8f64 <.text+0x7f64>
    8f54: b9406aca     	ldr	w10, [x22, #0x68]
    8f58: 9b09594a     	madd	x10, x10, x9, x22
    8f5c: b940394a     	ldr	w10, [x10, #0x38]
    8f60: 2a150155     	orr	w21, w10, w21
    8f64: f94006d6     	ldr	x22, [x22, #0x8]
    8f68: b5fffed6     	cbnz	x22, 0x8f40 <.text+0x7f40>
    8f6c: 8b204a68     	add	x8, x19, w0, uxtw #2
    8f70: b9004115     	str	w21, [x8, #0x40]
    8f74: 39420288     	ldrb	w8, [x20, #0x80]
    8f78: 361002c8     	tbz	w8, #0x2, 0x8fd0 <.text+0x7fd0>
    8f7c: b9403288     	ldr	w8, [x20, #0x30]
    8f80: 5281000a     	mov	w10, #0x800             // =2048
    8f84: f9400e69     	ldr	x9, [x19, #0x18]
    8f88: 7101011f     	cmp	w8, #0x40
    8f8c: 52800808     	mov	w8, #0x40               // =64
    8f90: 1a88014a     	csel	w10, w10, w8, eq
    8f94: 2a1f03e8     	mov	w8, wzr
    8f98: b4000169     	cbz	x9, 0x8fc4 <.text+0x7fc4>
    8f9c: 5280030b     	mov	w11, #0x18              // =24
    8fa0: b940312c     	ldr	w12, [x9, #0x30]
    8fa4: 6b0c015f     	cmp	w10, w12
    8fa8: 540000a1     	b.ne	0x8fbc <.text+0x7fbc>
    8fac: b940692c     	ldr	w12, [x9, #0x68]
    8fb0: 9b0b258c     	madd	x12, x12, x11, x9
    8fb4: b940398c     	ldr	w12, [x12, #0x38]
    8fb8: 2a080188     	orr	w8, w12, w8
    8fbc: f9400529     	ldr	x9, [x9, #0x8]
    8fc0: b5ffff09     	cbnz	x9, 0x8fa0 <.text+0x7fa0>
    8fc4: 52000009     	eor	w9, w0, #0x1
    8fc8: 8b294a69     	add	x9, x19, w9, uxtw #2
    8fcc: b9004128     	str	w8, [x9, #0x40]
    8fd0: 29482668     	ldp	w8, w9, [x19, #0x40]
    8fd4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    8fd8: a94157f6     	ldp	x22, x21, [sp, #0x10]
    8fdc: 2a080120     	orr	w0, w9, w8
    8fe0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    8fe4: d65f03c0     	ret
    8fe8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8fec: a90157f6     	stp	x22, x21, [sp, #0x10]
    8ff0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8ff4: 910003fd     	mov	x29, sp
    8ff8: b9403029     	ldr	w9, [x1, #0x30]
    8ffc: aa0103f3     	mov	x19, x1
    9000: aa0003f4     	mov	x20, x0
    9004: 36500089     	tbz	w9, #0xa, 0x9014 <.text+0x8014>
    9008: f9400288     	ldr	x8, [x20]
    900c: 3940810a     	ldrb	w10, [x8, #0x20]
    9010: 3710018a     	tbnz	w10, #0x2, 0x9040 <.text+0x8040>
    9014: 7101013f     	cmp	w9, #0x40
    9018: 54000400     	b.eq	0x9098 <.text+0x8098>
    901c: 7120013f     	cmp	w9, #0x800
    9020: 54000481     	b.ne	0x90b0 <.text+0x80b0>
    9024: b9406a68     	ldr	w8, [x19, #0x68]
    9028: 52800309     	mov	w9, #0x18               // =24
    902c: d2400108     	eor	x8, x8, #0x1
    9030: 9b094d08     	madd	x8, x8, x9, x19
    9034: b9403908     	ldr	w8, [x8, #0x38]
    9038: b9004688     	str	w8, [x20, #0x44]
    903c: 1400001d     	b	0x90b0 <.text+0x80b0>
    9040: b9406a69     	ldr	w9, [x19, #0x68]
    9044: 5280030a     	mov	w10, #0x18              // =24
    9048: b9401108     	ldr	w8, [x8, #0x10]
    904c: d2400129     	eor	x9, x9, #0x1
    9050: 9b0a4d29     	madd	x9, x9, x10, x19
    9054: b9403929     	ldr	w9, [x9, #0x38]
    9058: 6b08013f     	cmp	w9, w8
    905c: 540003e9     	b.ls	0x90d8 <.text+0x80d8>
    9060: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9064: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9068: 913db821     	add	x1, x1, #0xf6e
    906c: 2a1f03e2     	mov	w2, wzr
    9070: 2a1f03e3     	mov	w3, wzr
    9074: 2a1f03e4     	mov	w4, wzr
    9078: 97ffe2a0     	bl	0x1af8 <.text+0xaf8>
    907c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9080: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9084: 91202400     	add	x0, x0, #0x809
    9088: 52803181     	mov	w1, #0x18c              // =396
    908c: 913d8042     	add	x2, x2, #0xf60
    9090: 97ffe2da     	bl	0x1bf8 <.text+0xbf8>
    9094: 14000000     	b	0x9094 <.text+0x8094>
    9098: b9406a68     	ldr	w8, [x19, #0x68]
    909c: 52800309     	mov	w9, #0x18               // =24
    90a0: d2400108     	eor	x8, x8, #0x1
    90a4: 9b094d08     	madd	x8, x8, x9, x19
    90a8: b9403908     	ldr	w8, [x8, #0x38]
    90ac: b9004288     	str	w8, [x20, #0x40]
    90b0: b9406a68     	ldr	w8, [x19, #0x68]
    90b4: 52800309     	mov	w9, #0x18               // =24
    90b8: d2400108     	eor	x8, x8, #0x1
    90bc: 9b094d08     	madd	x8, x8, x9, x19
    90c0: 9100e116     	add	x22, x8, #0x38
    90c4: b94002c0     	ldr	w0, [x22]
    90c8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    90cc: a94157f6     	ldp	x22, x21, [sp, #0x10]
    90d0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    90d4: d65f03c0     	ret
    90d8: b9006a89     	str	w9, [x20, #0x68]
    90dc: 52800309     	mov	w9, #0x18               // =24
    90e0: b9406a68     	ldr	w8, [x19, #0x68]
    90e4: 9100e26a     	add	x10, x19, #0x38
    90e8: aa1403f6     	mov	x22, x20
    90ec: f9402a80     	ldr	x0, [x20, #0x50]
    90f0: 52800081     	mov	w1, #0x4                // =4
    90f4: d2400108     	eor	x8, x8, #0x1
    90f8: 9b097d08     	mul	x8, x8, x9
    90fc: b8686948     	ldr	w8, [x10, x8]
    9100: b8030ec8     	str	w8, [x22, #0x30]!
    9104: b9406a6b     	ldr	w11, [x19, #0x68]
    9108: 531e7515     	lsl	w21, w8, #2
    910c: aa1503e3     	mov	x3, x21
    9110: d240016b     	eor	x11, x11, #0x1
    9114: 9b092969     	madd	x9, x11, x9, x10
    9118: f9400522     	ldr	x2, [x9, #0x8]
    911c: 9400125c     	bl	0xda8c <.text+0xca8c>
    9120: f9400288     	ldr	x8, [x20]
    9124: 5282800a     	mov	w10, #0x1400            // =5120
    9128: b9403269     	ldr	w9, [x19, #0x30]
    912c: b9402108     	ldr	w8, [x8, #0x20]
    9130: 6b0a013f     	cmp	w9, w10
    9134: 540000e1     	b.ne	0x9150 <.text+0x8150>
    9138: 7219051f     	tst	w8, #0x180
    913c: 54fffc40     	b.eq	0x90c4 <.text+0x80c4>
    9140: b9406a68     	ldr	w8, [x19, #0x68]
    9144: 52800309     	mov	w9, #0x18               // =24
    9148: f9403280     	ldr	x0, [x20, #0x60]
    914c: 14000005     	b	0x9160 <.text+0x8160>
    9150: 363ffba8     	tbz	w8, #0x7, 0x90c4 <.text+0x80c4>
    9154: b9406a68     	ldr	w8, [x19, #0x68]
    9158: 52800309     	mov	w9, #0x18               // =24
    915c: f9402e80     	ldr	x0, [x20, #0x58]
    9160: d2400108     	eor	x8, x8, #0x1
    9164: 9b094d08     	madd	x8, x8, x9, x19
    9168: f9402102     	ldr	x2, [x8, #0x40]
    916c: 52800081     	mov	w1, #0x4                // =4
    9170: aa1503e3     	mov	x3, x21
    9174: 94001246     	bl	0xda8c <.text+0xca8c>
    9178: 17ffffd3     	b	0x90c4 <.text+0x80c4>
    917c: aa0003e8     	mov	x8, x0
    9180: b9406800     	ldr	w0, [x0, #0x68]
    9184: 0e040c00     	dup	v0.2s, w0
    9188: fd002100     	str	d0, [x8, #0x40]
    918c: d65f03c0     	ret
    9190: b9403000     	ldr	w0, [x0, #0x30]
    9194: d65f03c0     	ret
    9198: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    919c: 910003fd     	mov	x29, sp
    91a0: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    91a4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    91a8: 913db821     	add	x1, x1, #0xf6e
    91ac: 2a1f03e2     	mov	w2, wzr
    91b0: 2a1f03e3     	mov	w3, wzr
    91b4: 2a1f03e4     	mov	w4, wzr
    91b8: 97ffe250     	bl	0x1af8 <.text+0xaf8>
    91bc: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    91c0: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    91c4: 91202400     	add	x0, x0, #0x809
    91c8: 528039c1     	mov	w1, #0x1ce              // =462
    91cc: 913d8042     	add	x2, x2, #0xf60
    91d0: 97ffe28a     	bl	0x1bf8 <.text+0xbf8>
    91d4: 14000000     	b	0x91d4 <.text+0x81d4>
    91d8: a9027c1f     	stp	xzr, xzr, [x0, #0x20]
    91dc: d65f03c0     	ret
    91e0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    91e4: 910003fd     	mov	x29, sp
    91e8: 97fff33a     	bl	0x5ed0 <.text+0x4ed0>
    91ec: b4000080     	cbz	x0, 0x91fc <.text+0x81fc>
    91f0: f9400c08     	ldr	x8, [x0, #0x18]
    91f4: f9400108     	ldr	x8, [x8]
    91f8: b5000048     	cbnz	x8, 0x9200 <.text+0x8200>
    91fc: aa1f03e0     	mov	x0, xzr
    9200: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    9204: d65f03c0     	ret
    9208: d65f03c0     	ret
    920c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9210: f9000bf5     	str	x21, [sp, #0x10]
    9214: a9024ff4     	stp	x20, x19, [sp, #0x20]
    9218: 910003fd     	mov	x29, sp
    921c: b4000460     	cbz	x0, 0x92a8 <.text+0x82a8>
    9220: aa0003f4     	mov	x20, x0
    9224: 90000048     	adrp	x8, 0x11000
    9228: 52800020     	mov	w0, #0x1                // =1
    922c: 910f8108     	add	x8, x8, #0x3e0
    9230: eb08029f     	cmp	x20, x8
    9234: 54000740     	b.eq	0x931c <.text+0x831c>
    9238: 90000048     	adrp	x8, 0x11000
    923c: 91146108     	add	x8, x8, #0x518
    9240: eb08029f     	cmp	x20, x8
    9244: 540006c0     	b.eq	0x931c <.text+0x831c>
    9248: aa0203f3     	mov	x19, x2
    924c: b4000322     	cbz	x2, 0x92b0 <.text+0x82b0>
    9250: f9400288     	ldr	x8, [x20]
    9254: 2a0103f5     	mov	w21, w1
    9258: f9401908     	ldr	x8, [x8, #0x30]
    925c: b40000e8     	cbz	x8, 0x9278 <.text+0x8278>
    9260: aa1403e0     	mov	x0, x20
    9264: 2a1503e1     	mov	w1, w21
    9268: aa1303e2     	mov	x2, x19
    926c: d63f0100     	blr	x8
    9270: 7100041f     	cmp	w0, #0x1
    9274: 54000541     	b.ne	0x931c <.text+0x831c>
    9278: 71000ebf     	cmp	w21, #0x3
    927c: 540001e8     	b.hi	0x92b8 <.text+0x82b8>
    9280: d0000029     	adrp	x9, 0xf000 <.text+0xe000>
    9284: 2a1503e8     	mov	w8, w21
    9288: 91226129     	add	x9, x9, #0x898
    928c: 1000008a     	adr	x10, 0x929c <.text+0x829c>
    9290: 3868692b     	ldrb	w11, [x9, x8]
    9294: 8b0b094a     	add	x10, x10, x11, lsl #2
    9298: d61f0140     	br	x10
    929c: b900027f     	str	wzr, [x19]
    92a0: b9403688     	ldr	w8, [x20, #0x34]
    92a4: 1400001c     	b	0x9314 <.text+0x8314>
    92a8: 52800040     	mov	w0, #0x2                // =2
    92ac: 1400001c     	b	0x931c <.text+0x831c>
    92b0: 52800060     	mov	w0, #0x3                // =3
    92b4: 1400001a     	b	0x931c <.text+0x831c>
    92b8: 711002bf     	cmp	w21, #0x400
    92bc: 54000240     	b.eq	0x9304 <.text+0x8304>
    92c0: 711006bf     	cmp	w21, #0x401
    92c4: 54000341     	b.ne	0x932c <.text+0x832c>
    92c8: 52800028     	mov	w8, #0x1                // =1
    92cc: b9000268     	str	w8, [x19]
    92d0: f9400a88     	ldr	x8, [x20, #0x10]
    92d4: 14000006     	b	0x92ec <.text+0x82ec>
    92d8: b900027f     	str	wzr, [x19]
    92dc: b9406a88     	ldr	w8, [x20, #0x68]
    92e0: 1400000d     	b	0x9314 <.text+0x8314>
    92e4: b900027f     	str	wzr, [x19]
    92e8: f9400288     	ldr	x8, [x20]
    92ec: b9401108     	ldr	w8, [x8, #0x10]
    92f0: 14000009     	b	0x9314 <.text+0x8314>
    92f4: b900027f     	str	wzr, [x19]
    92f8: b9409a88     	ldr	w8, [x20, #0x98]
    92fc: 121f0108     	and	w8, w8, #0x2
    9300: 14000005     	b	0x9314 <.text+0x8314>
    9304: 52800028     	mov	w8, #0x1                // =1
    9308: b9000268     	str	w8, [x19]
    930c: f9400288     	ldr	x8, [x20]
    9310: b9402108     	ldr	w8, [x8, #0x20]
    9314: 2a1f03e0     	mov	w0, wzr
    9318: b9000a68     	str	w8, [x19, #0x8]
    931c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    9320: f9400bf5     	ldr	x21, [sp, #0x10]
    9324: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    9328: d65f03c0     	ret
    932c: 52800068     	mov	w8, #0x3                // =3
    9330: 52800020     	mov	w0, #0x1                // =1
    9334: f900067f     	str	xzr, [x19, #0x8]
    9338: b9000268     	str	w8, [x19]
    933c: 17fffff8     	b	0x931c <.text+0x831c>
    9340: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9344: f9000bf5     	str	x21, [sp, #0x10]
    9348: a9024ff4     	stp	x20, x19, [sp, #0x20]
    934c: 910003fd     	mov	x29, sp
    9350: f9400c15     	ldr	x21, [x0, #0x18]
    9354: b40003d5     	cbz	x21, 0x93cc <.text+0x83cc>
    9358: aa0003e8     	mov	x8, x0
    935c: 90000049     	adrp	x9, 0x11000
    9360: 52800020     	mov	w0, #0x1                // =1
    9364: 910f8129     	add	x9, x9, #0x3e0
    9368: eb0902bf     	cmp	x21, x9
    936c: 54000360     	b.eq	0x93d8 <.text+0x83d8>
    9370: 90000049     	adrp	x9, 0x11000
    9374: 91146129     	add	x9, x9, #0x518
    9378: eb0902bf     	cmp	x21, x9
    937c: 540002e0     	b.eq	0x93d8 <.text+0x83d8>
    9380: aa0203f3     	mov	x19, x2
    9384: b4000282     	cbz	x2, 0x93d4 <.text+0x83d4>
    9388: f94002a9     	ldr	x9, [x21]
    938c: 2a0103f4     	mov	w20, w1
    9390: f9401d29     	ldr	x9, [x9, #0x38]
    9394: b40000e9     	cbz	x9, 0x93b0 <.text+0x83b0>
    9398: aa0803e0     	mov	x0, x8
    939c: 2a1403e1     	mov	w1, w20
    93a0: aa1303e2     	mov	x2, x19
    93a4: d63f0120     	blr	x9
    93a8: 7100041f     	cmp	w0, #0x1
    93ac: 54000161     	b.ne	0x93d8 <.text+0x83d8>
    93b0: aa1503e0     	mov	x0, x21
    93b4: 2a1403e1     	mov	w1, w20
    93b8: aa1303e2     	mov	x2, x19
    93bc: f9400bf5     	ldr	x21, [sp, #0x10]
    93c0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    93c4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    93c8: 17ffff91     	b	0x920c <.text+0x820c>
    93cc: 52800040     	mov	w0, #0x2                // =2
    93d0: 14000002     	b	0x93d8 <.text+0x83d8>
    93d4: 52800060     	mov	w0, #0x3                // =3
    93d8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    93dc: f9400bf5     	ldr	x21, [sp, #0x10]
    93e0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    93e4: d65f03c0     	ret
    93e8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    93ec: a9014ff4     	stp	x20, x19, [sp, #0x10]
    93f0: 910003fd     	mov	x29, sp
    93f4: aa0203f3     	mov	x19, x2
    93f8: 2a0103f4     	mov	w20, w1
    93fc: 97fff2b5     	bl	0x5ed0 <.text+0x4ed0>
    9400: b40000c0     	cbz	x0, 0x9418 <.text+0x8418>
    9404: 2a1403e1     	mov	w1, w20
    9408: aa1303e2     	mov	x2, x19
    940c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    9410: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9414: 17ffffcb     	b	0x9340 <.text+0x8340>
    9418: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    941c: 52800040     	mov	w0, #0x2                // =2
    9420: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9424: d65f03c0     	ret
    9428: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    942c: a9014ff4     	stp	x20, x19, [sp, #0x10]
    9430: 910003fd     	mov	x29, sp
    9434: b4000160     	cbz	x0, 0x9460 <.text+0x8460>
    9438: f9400c00     	ldr	x0, [x0, #0x18]
    943c: aa0203f3     	mov	x19, x2
    9440: 2a0103f4     	mov	w20, w1
    9444: 97fff2a3     	bl	0x5ed0 <.text+0x4ed0>
    9448: b4000280     	cbz	x0, 0x9498 <.text+0x8498>
    944c: 2a1403e1     	mov	w1, w20
    9450: aa1303e2     	mov	x2, x19
    9454: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    9458: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    945c: 17ffffb9     	b	0x9340 <.text+0x8340>
    9460: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9464: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9468: 913db821     	add	x1, x1, #0xf6e
    946c: 2a1f03e2     	mov	w2, wzr
    9470: 2a1f03e3     	mov	w3, wzr
    9474: 2a1f03e4     	mov	w4, wzr
    9478: 97ffe1a0     	bl	0x1af8 <.text+0xaf8>
    947c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9480: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9484: 91227000     	add	x0, x0, #0x89c
    9488: 913d8042     	add	x2, x2, #0xf60
    948c: 52801fc1     	mov	w1, #0xfe               // =254
    9490: 97ffe1da     	bl	0x1bf8 <.text+0xbf8>
    9494: 14000000     	b	0x9494 <.text+0x8494>
    9498: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    949c: 52800040     	mov	w0, #0x2                // =2
    94a0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    94a4: d65f03c0     	ret
    94a8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    94ac: 910003fd     	mov	x29, sp
    94b0: b4000080     	cbz	x0, 0x94c0 <.text+0x84c0>
    94b4: f9401000     	ldr	x0, [x0, #0x20]
    94b8: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    94bc: 17ffff54     	b	0x920c <.text+0x820c>
    94c0: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    94c4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    94c8: 913db821     	add	x1, x1, #0xf6e
    94cc: 2a1f03e2     	mov	w2, wzr
    94d0: 2a1f03e3     	mov	w3, wzr
    94d4: 2a1f03e4     	mov	w4, wzr
    94d8: 97ffe188     	bl	0x1af8 <.text+0xaf8>
    94dc: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    94e0: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    94e4: 91227000     	add	x0, x0, #0x89c
    94e8: 52802401     	mov	w1, #0x120              // =288
    94ec: 913d8042     	add	x2, x2, #0xf60
    94f0: 97ffe1c2     	bl	0x1bf8 <.text+0xbf8>
    94f4: 14000000     	b	0x94f4 <.text+0x84f4>
    94f8: f9400c00     	ldr	x0, [x0, #0x18]
    94fc: d65f03c0     	ret
    9500: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    9504: 910003fd     	mov	x29, sp
    9508: 97fff288     	bl	0x5f28 <.text+0x4f28>
    950c: f100001f     	cmp	x0, #0x0
    9510: 1a9f17e8     	cset	w8, eq
    9514: 531f7900     	lsl	w0, w8, #1
    9518: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    951c: d65f03c0     	ret
    9520: 14000001     	b	0x9524 <.text+0x8524>
    9524: d10143ff     	sub	sp, sp, #0x50
    9528: a9027bfd     	stp	x29, x30, [sp, #0x20]
    952c: a90357f6     	stp	x22, x21, [sp, #0x30]
    9530: a9044ff4     	stp	x20, x19, [sp, #0x40]
    9534: 910083fd     	add	x29, sp, #0x20
    9538: 29465808     	ldp	w8, w22, [x0, #0x30]
    953c: 294d540a     	ldp	w10, w21, [x0, #0x68]
    9540: f9401009     	ldr	x9, [x0, #0x20]
    9544: b9003401     	str	w1, [x0, #0x34]
    9548: 4b0a0108     	sub	w8, w8, w10
    954c: b9006c08     	str	w8, [x0, #0x6c]
    9550: b4000109     	cbz	x9, 0x9570 <.text+0x8570>
    9554: b9401129     	ldr	w9, [x9, #0x10]
    9558: 340000c9     	cbz	w9, 0x9570 <.text+0x8570>
    955c: aa0003f3     	mov	x19, x0
    9560: 6b0102df     	cmp	w22, w1
    9564: 54000101     	b.ne	0x9584 <.text+0x8584>
    9568: 6b15011f     	cmp	w8, w21
    956c: 540000c1     	b.ne	0x9584 <.text+0x8584>
    9570: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    9574: a94357f6     	ldp	x22, x21, [sp, #0x30]
    9578: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    957c: 910143ff     	add	sp, sp, #0x50
    9580: d65f03c0     	ret
    9584: 90000054     	adrp	x20, 0x11000
    9588: 910023e1     	add	x1, sp, #0x8
    958c: f9451a80     	ldr	x0, [x20, #0xa30]
    9590: 94000e72     	bl	0xcf58 <.text+0xbf58>
    9594: 340001e0     	cbz	w0, 0x95d0 <.text+0x85d0>
    9598: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    959c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    95a0: 913db821     	add	x1, x1, #0xf6e
    95a4: 2a1f03e2     	mov	w2, wzr
    95a8: 2a1f03e3     	mov	w3, wzr
    95ac: 2a1f03e4     	mov	w4, wzr
    95b0: 97ffe152     	bl	0x1af8 <.text+0xaf8>
    95b4: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    95b8: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    95bc: 9122a000     	add	x0, x0, #0x8a8
    95c0: 52800a61     	mov	w1, #0x53               // =83
    95c4: 913d8042     	add	x2, x2, #0xf60
    95c8: 97ffe18c     	bl	0x1bf8 <.text+0xbf8>
    95cc: 14000000     	b	0x95cc <.text+0x85cc>
    95d0: f94007e8     	ldr	x8, [sp, #0x8]
    95d4: 90ffffe9     	adrp	x9, 0x5000 <.text+0x4000>
    95d8: 912c0129     	add	x9, x9, #0xb00
    95dc: f9000109     	str	x9, [x8]
    95e0: f94007e8     	ldr	x8, [sp, #0x8]
    95e4: f9000513     	str	x19, [x8, #0x8]
    95e8: b9001116     	str	w22, [x8, #0x10]
    95ec: b9403669     	ldr	w9, [x19, #0x34]
    95f0: 2902d509     	stp	w9, w21, [x8, #0x14]
    95f4: b9406e69     	ldr	w9, [x19, #0x6c]
    95f8: 90000053     	adrp	x19, 0x11000
    95fc: b9001d09     	str	w9, [x8, #0x1c]
    9600: f9452260     	ldr	x0, [x19, #0xa40]
    9604: 940003a0     	bl	0xa484 <.text+0x9484>
    9608: f9452260     	ldr	x0, [x19, #0xa40]
    960c: 910043e2     	add	x2, sp, #0x10
    9610: 2a1f03e1     	mov	w1, wzr
    9614: 97fffefe     	bl	0x920c <.text+0x820c>
    9618: 340001e0     	cbz	w0, 0x9654 <.text+0x8654>
    961c: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9620: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9624: 913db821     	add	x1, x1, #0xf6e
    9628: 2a1f03e2     	mov	w2, wzr
    962c: 2a1f03e3     	mov	w3, wzr
    9630: 2a1f03e4     	mov	w4, wzr
    9634: 97ffe131     	bl	0x1af8 <.text+0xaf8>
    9638: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    963c: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9640: 9122a000     	add	x0, x0, #0x8a8
    9644: 52800c41     	mov	w1, #0x62               // =98
    9648: 913d8042     	add	x2, x2, #0xf60
    964c: 97ffe16b     	bl	0x1bf8 <.text+0xbf8>
    9650: 14000000     	b	0x9650 <.text+0x8650>
    9654: b9401be8     	ldr	w8, [sp, #0x18]
    9658: 52800022     	mov	w2, #0x1                // =1
    965c: f9451a80     	ldr	x0, [x20, #0xa30]
    9660: 2a1f03e3     	mov	w3, wzr
    9664: f94007e1     	ldr	x1, [sp, #0x8]
    9668: 7100011f     	cmp	w8, #0x0
    966c: 1a9f07e4     	cset	w4, ne
    9670: 94000e53     	bl	0xcfbc <.text+0xbfbc>
    9674: 340001e0     	cbz	w0, 0x96b0 <.text+0x86b0>
    9678: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    967c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9680: 913db821     	add	x1, x1, #0xf6e
    9684: 2a1f03e2     	mov	w2, wzr
    9688: 2a1f03e3     	mov	w3, wzr
    968c: 2a1f03e4     	mov	w4, wzr
    9690: 97ffe11a     	bl	0x1af8 <.text+0xaf8>
    9694: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9698: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    969c: 9122a000     	add	x0, x0, #0x8a8
    96a0: 52800cc1     	mov	w1, #0x66               // =102
    96a4: 913d8042     	add	x2, x2, #0xf60
    96a8: 97ffe154     	bl	0x1bf8 <.text+0xbf8>
    96ac: 14000000     	b	0x96ac <.text+0x86ac>
    96b0: f9452260     	ldr	x0, [x19, #0xa40]
    96b4: 9400039a     	bl	0xa51c <.text+0x951c>
    96b8: 17ffffae     	b	0x9570 <.text+0x8570>
    96bc: 14000001     	b	0x96c0 <.text+0x86c0>
    96c0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    96c4: f9000bf5     	str	x21, [sp, #0x10]
    96c8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    96cc: 910003fd     	mov	x29, sp
    96d0: 90000048     	adrp	x8, 0x11000
    96d4: f9401015     	ldr	x21, [x0, #0x20]
    96d8: aa0003f3     	mov	x19, x0
    96dc: b900801f     	str	wzr, [x0, #0x80]
    96e0: b94a4908     	ldr	w8, [x8, #0xa48]
    96e4: 34000088     	cbz	w8, 0x96f4 <.text+0x86f4>
    96e8: f94002a9     	ldr	x9, [x21]
    96ec: 3940812a     	ldrb	w10, [x9, #0x20]
    96f0: 3710016a     	tbnz	w10, #0x2, 0x971c <.text+0x871c>
    96f4: f9403e60     	ldr	x0, [x19, #0x78]
    96f8: d0000023     	adrp	x3, 0xf000 <.text+0xe000>
    96fc: b9406e65     	ldr	w5, [x19, #0x6c]
    9700: 912f7863     	add	x3, x3, #0xbde
    9704: 29461ea6     	ldp	w6, w7, [x21, #0x30]
    9708: 52800081     	mov	w1, #0x4                // =4
    970c: 52800022     	mov	w2, #0x1                // =1
    9710: aa1303e4     	mov	x4, x19
    9714: 94001033     	bl	0xd7e0 <.text+0xc7e0>
    9718: 14000017     	b	0x9774 <.text+0x8774>
    971c: b9401129     	ldr	w9, [x9, #0x10]
    9720: f9403e60     	ldr	x0, [x19, #0x78]
    9724: 6b08013f     	cmp	w9, w8
    9728: 1a883134     	csel	w20, w9, w8, lo
    972c: 94001016     	bl	0xd784 <.text+0xc784>
    9730: f9403e60     	ldr	x0, [x19, #0x78]
    9734: d0000023     	adrp	x3, 0xf000 <.text+0xe000>
    9738: b9406e65     	ldr	w5, [x19, #0x6c]
    973c: 912e3863     	add	x3, x3, #0xb8e
    9740: 52800041     	mov	w1, #0x2                // =2
    9744: 52800022     	mov	w2, #0x1                // =1
    9748: aa1303e4     	mov	x4, x19
    974c: 94001025     	bl	0xd7e0 <.text+0xc7e0>
    9750: f9403e60     	ldr	x0, [x19, #0x78]
    9754: b0000021     	adrp	x1, 0xe000 <.text+0xd000>
    9758: f9402aa4     	ldr	x4, [x21, #0x50]
    975c: 91194421     	add	x1, x1, #0x651
    9760: 52800082     	mov	w2, #0x4                // =4
    9764: 2a1403e3     	mov	w3, w20
    9768: 94000ff2     	bl	0xd730 <.text+0xc730>
    976c: f9403e60     	ldr	x0, [x19, #0x78]
    9770: 94001016     	bl	0xd7c8 <.text+0xc7c8>
    9774: f9403a60     	ldr	x0, [x19, #0x70]
    9778: b4000140     	cbz	x0, 0x97a0 <.text+0x87a0>
    977c: f9400008     	ldr	x8, [x0]
    9780: b4000108     	cbz	x8, 0x97a0 <.text+0x87a0>
    9784: aa1303e2     	mov	x2, x19
    9788: f9400bf5     	ldr	x21, [sp, #0x10]
    978c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    9790: 2a1f03e1     	mov	w1, wzr
    9794: 52800103     	mov	w3, #0x8                // =8
    9798: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    979c: 17ffeb31     	b	0x4460 <.text+0x3460>
    97a0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    97a4: f9400bf5     	ldr	x21, [sp, #0x10]
    97a8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    97ac: d65f03c0     	ret
    97b0: d10403ff     	sub	sp, sp, #0x100
    97b4: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
    97b8: a90b6ffc     	stp	x28, x27, [sp, #0xb0]
    97bc: a90c67fa     	stp	x26, x25, [sp, #0xc0]
    97c0: a90d5ff8     	stp	x24, x23, [sp, #0xd0]
    97c4: a90e57f6     	stp	x22, x21, [sp, #0xe0]
    97c8: a90f4ff4     	stp	x20, x19, [sp, #0xf0]
    97cc: 910283fd     	add	x29, sp, #0xa0
    97d0: aa0003f4     	mov	x20, x0
    97d4: 52801302     	mov	w2, #0x98               // =152
    97d8: 910003e0     	mov	x0, sp
    97dc: 2a1f03e1     	mov	w1, wzr
    97e0: 940003f5     	bl	0xa7b4 <.text+0x97b4>
    97e4: b40022f4     	cbz	x20, 0x9c40 <.text+0x8c40>
    97e8: 90000056     	adrp	x22, 0x11000
    97ec: d0000037     	adrp	x23, 0xf000 <.text+0xe000>
    97f0: 90000058     	adrp	x24, 0x11000
    97f4: aa1f03fc     	mov	x28, xzr
    97f8: aa1f03f5     	mov	x21, xzr
    97fc: aa1f03f3     	mov	x19, xzr
    9800: 912662d6     	add	x22, x22, #0x998
    9804: 9130def7     	add	x23, x23, #0xc37
    9808: aa1403f9     	mov	x25, x20
    980c: 91272318     	add	x24, x24, #0x9c8
    9810: f940033a     	ldr	x26, [x25]
    9814: b400233a     	cbz	x26, 0x9c78 <.text+0x8c78>
    9818: f940135b     	ldr	x27, [x26, #0x20]
    981c: eb15037f     	cmp	x27, x21
    9820: 54000560     	b.eq	0x98cc <.text+0x88cc>
    9824: b400247b     	cbz	x27, 0x9cb0 <.text+0x8cb0>
    9828: 90000048     	adrp	x8, 0x11000
    982c: b94a9908     	ldr	w8, [x8, #0xa98]
    9830: 350000a8     	cbnz	w8, 0x9844 <.text+0x8844>
    9834: f9403f68     	ldr	x8, [x27, #0x78]
    9838: a9402500     	ldp	x0, x9, [x8]
    983c: f9400128     	ldr	x8, [x9]
    9840: d63f0100     	blr	x8
    9844: aa1803e0     	mov	x0, x24
    9848: 94000caf     	bl	0xcb04 <.text+0xbb04>
    984c: b9403768     	ldr	w8, [x27, #0x34]
    9850: b9000008     	str	w8, [x0]
    9854: b9404368     	ldr	w8, [x27, #0x40]
    9858: b9406b69     	ldr	w9, [x27, #0x68]
    985c: 6b09011f     	cmp	w8, w9
    9860: 1a893108     	csel	w8, w8, w9, lo
    9864: b9000408     	str	w8, [x0, #0x4]
    9868: b9404768     	ldr	w8, [x27, #0x44]
    986c: b9406b69     	ldr	w9, [x27, #0x68]
    9870: 6b09011f     	cmp	w8, w9
    9874: 1a893108     	csel	w8, w8, w9, lo
    9878: b9000808     	str	w8, [x0, #0x8]
    987c: b9404f68     	ldr	w8, [x27, #0x4c]
    9880: b9406b69     	ldr	w9, [x27, #0x68]
    9884: 6b09011f     	cmp	w8, w9
    9888: 1a893108     	csel	w8, w8, w9, lo
    988c: b9000c08     	str	w8, [x0, #0xc]
    9890: b9404b68     	ldr	w8, [x27, #0x48]
    9894: b9406b69     	ldr	w9, [x27, #0x68]
    9898: 6b09011f     	cmp	w8, w9
    989c: 1a893108     	csel	w8, w8, w9, lo
    98a0: f100039f     	cmp	x28, #0x0
    98a4: 9a9c001c     	csel	x28, x0, x28, eq
    98a8: b9001008     	str	w8, [x0, #0x10]
    98ac: b9406f68     	ldr	w8, [x27, #0x6c]
    98b0: a901fc1b     	stp	x27, xzr, [x0, #0x18]
    98b4: b9001408     	str	w8, [x0, #0x14]
    98b8: b40000f3     	cbz	x19, 0x98d4 <.text+0x88d4>
    98bc: f9001260     	str	x0, [x19, #0x20]
    98c0: aa1b03f5     	mov	x21, x27
    98c4: aa0003f3     	mov	x19, x0
    98c8: 14000005     	b	0x98dc <.text+0x88dc>
    98cc: b5000095     	cbnz	x21, 0x98dc <.text+0x88dc>
    98d0: 14000106     	b	0x9ce8 <.text+0x8ce8>
    98d4: aa1b03f5     	mov	x21, x27
    98d8: aa1c03f3     	mov	x19, x28
    98dc: f94016a8     	ldr	x8, [x21, #0x28]
    98e0: aa1503e0     	mov	x0, x21
    98e4: f9400321     	ldr	x1, [x25]
    98e8: f9400108     	ldr	x8, [x8]
    98ec: d63f0100     	blr	x8
    98f0: b9409aa8     	ldr	w8, [x21, #0x98]
    98f4: b90032a0     	str	w0, [x21, #0x30]
    98f8: 11040108     	add	w8, w8, #0x100
    98fc: b9009aa8     	str	w8, [x21, #0x98]
    9900: b9406b49     	ldr	w9, [x26, #0x68]
    9904: 3942034a     	ldrb	w10, [x26, #0x80]
    9908: 52000129     	eor	w9, w9, #0x1
    990c: 290d2349     	stp	w9, w8, [x26, #0x68]
    9910: 360002aa     	tbz	w10, #0x0, 0x9964 <.text+0x8964>
    9914: f9401348     	ldr	x8, [x26, #0x20]
    9918: f9400108     	ldr	x8, [x8]
    991c: b9402109     	ldr	w9, [x8, #0x20]
    9920: 32170129     	orr	w9, w9, #0x200
    9924: b9002109     	str	w9, [x8, #0x20]
    9928: b0000009     	adrp	x9, 0xa000 <.text+0x9000>
    992c: f9404748     	ldr	x8, [x26, #0x88]
    9930: 91049129     	add	x9, x9, #0x124
    9934: eb09011f     	cmp	x8, x9
    9938: 54000100     	b.eq	0x9958 <.text+0x8958>
    993c: 90000009     	adrp	x9, 0x9000 <.text+0x8000>
    9940: 913ca129     	add	x9, x9, #0xf28
    9944: eb09011f     	cmp	x8, x9
    9948: 540000e1     	b.ne	0x9964 <.text+0x8964>
    994c: b0ffffc8     	adrp	x8, 0x2000 <.text+0x1000>
    9950: 91248108     	add	x8, x8, #0x920
    9954: 14000003     	b	0x9960 <.text+0x8960>
    9958: b0ffffc8     	adrp	x8, 0x2000 <.text+0x1000>
    995c: 91261108     	add	x8, x8, #0x984
    9960: f9004748     	str	x8, [x26, #0x88]
    9964: b9408348     	ldr	w8, [x26, #0x80]
    9968: b94083e9     	ldr	w9, [sp, #0x80]
    996c: 2a080128     	orr	w8, w9, w8
    9970: b90083e8     	str	w8, [sp, #0x80]
    9974: f9401348     	ldr	x8, [x26, #0x20]
    9978: b900835f     	str	wzr, [x26, #0x80]
    997c: f9403f40     	ldr	x0, [x26, #0x78]
    9980: b9406f46     	ldr	w6, [x26, #0x6c]
    9984: f9400109     	ldr	x9, [x8]
    9988: 39408129     	ldrb	w9, [x9, #0x20]
    998c: 37100149     	tbnz	w9, #0x2, 0x99b4 <.text+0x89b4>
    9990: b9403107     	ldr	w7, [x8, #0x30]
    9994: d0000023     	adrp	x3, 0xf000 <.text+0xe000>
    9998: 52800081     	mov	w1, #0x4                // =4
    999c: 52800062     	mov	w2, #0x3                // =3
    99a0: 9131f063     	add	x3, x3, #0xc7c
    99a4: aa1403e4     	mov	x4, x20
    99a8: aa1a03e5     	mov	x5, x26
    99ac: 94000f8d     	bl	0xd7e0 <.text+0xc7e0>
    99b0: 14000007     	b	0x99cc <.text+0x89cc>
    99b4: 52800061     	mov	w1, #0x3                // =3
    99b8: 52800062     	mov	w2, #0x3                // =3
    99bc: aa1703e3     	mov	x3, x23
    99c0: aa1403e4     	mov	x4, x20
    99c4: aa1a03e5     	mov	x5, x26
    99c8: 94000f86     	bl	0xd7e0 <.text+0xc7e0>
    99cc: f940073a     	ldr	x26, [x25, #0x8]
    99d0: aa1603e0     	mov	x0, x22
    99d4: aa1903e1     	mov	x1, x25
    99d8: 94000c82     	bl	0xcbe0 <.text+0xbbe0>
    99dc: aa1a03f9     	mov	x25, x26
    99e0: b5fff19a     	cbnz	x26, 0x9810 <.text+0x8810>
    99e4: b40019fc     	cbz	x28, 0x9d20 <.text+0x8d20>
    99e8: 2a1f03f3     	mov	w19, wzr
    99ec: aa1f03f7     	mov	x23, xzr
    99f0: 52a00048     	mov	w8, #0x20000            // =131072
    99f4: 52804035     	mov	w21, #0x201             // =513
    99f8: aa1c03f6     	mov	x22, x28
    99fc: b90033e8     	str	w8, [sp, #0x30]
    9a00: f9400ed4     	ldr	x20, [x22, #0x18]
    9a04: f90013f4     	str	x20, [sp, #0x20]
    9a08: b4001a94     	cbz	x20, 0x9d58 <.text+0x8d58>
    9a0c: f94012c8     	ldr	x8, [x22, #0x20]
    9a10: b5000148     	cbnz	x8, 0x9a38 <.text+0x8a38>
    9a14: 910003e0     	mov	x0, sp
    9a18: 52801001     	mov	w1, #0x80               // =128
    9a1c: 97ffe8a7     	bl	0x3cb8 <.text+0x2cb8>
    9a20: 72001e7f     	tst	w19, #0xff
    9a24: 540000a0     	b.eq	0x9a38 <.text+0x8a38>
    9a28: f9400288     	ldr	x8, [x20]
    9a2c: b9402109     	ldr	w9, [x8, #0x20]
    9a30: 32170129     	orr	w9, w9, #0x200
    9a34: b9002109     	str	w9, [x8, #0x20]
    9a38: f9400289     	ldr	x9, [x20]
    9a3c: b940328a     	ldr	w10, [x20, #0x30]
    9a40: b9406a88     	ldr	w8, [x20, #0x68]
    9a44: 79404129     	ldrh	w9, [x9, #0x20]
    9a48: 6b08015f     	cmp	w10, w8
    9a4c: 1a883142     	csel	w2, w10, w8, lo
    9a50: 6a15013f     	tst	w9, w21
    9a54: 54000441     	b.ne	0x9adc <.text+0x8adc>
    9a58: b9403689     	ldr	w9, [x20, #0x34]
    9a5c: 6b09005f     	cmp	w2, w9
    9a60: 540003e1     	b.ne	0x9adc <.text+0x8adc>
    9a64: b9404289     	ldr	w9, [x20, #0x40]
    9a68: b94006ca     	ldr	w10, [x22, #0x4]
    9a6c: 6b08013f     	cmp	w9, w8
    9a70: 1a883129     	csel	w9, w9, w8, lo
    9a74: 6b09015f     	cmp	w10, w9
    9a78: 54000321     	b.ne	0x9adc <.text+0x8adc>
    9a7c: b9404e89     	ldr	w9, [x20, #0x4c]
    9a80: b9400eca     	ldr	w10, [x22, #0xc]
    9a84: 6b08013f     	cmp	w9, w8
    9a88: 1a883129     	csel	w9, w9, w8, lo
    9a8c: 6b09015f     	cmp	w10, w9
    9a90: 54000261     	b.ne	0x9adc <.text+0x8adc>
    9a94: b9404689     	ldr	w9, [x20, #0x44]
    9a98: b9400aca     	ldr	w10, [x22, #0x8]
    9a9c: 6b08013f     	cmp	w9, w8
    9aa0: 1a883129     	csel	w9, w9, w8, lo
    9aa4: 6b09015f     	cmp	w10, w9
    9aa8: 54000080     	b.eq	0x9ab8 <.text+0x8ab8>
    9aac: f9404a89     	ldr	x9, [x20, #0x90]
    9ab0: 39400129     	ldrb	w9, [x9]
    9ab4: 37000149     	tbnz	w9, #0x0, 0x9adc <.text+0x8adc>
    9ab8: b9404a89     	ldr	w9, [x20, #0x48]
    9abc: b94012ca     	ldr	w10, [x22, #0x10]
    9ac0: 6b08013f     	cmp	w9, w8
    9ac4: 1a883128     	csel	w8, w9, w8, lo
    9ac8: 6b08015f     	cmp	w10, w8
    9acc: 54000220     	b.eq	0x9b10 <.text+0x8b10>
    9ad0: f9404a88     	ldr	x8, [x20, #0x90]
    9ad4: 39400108     	ldrb	w8, [x8]
    9ad8: 360801c8     	tbz	w8, #0x1, 0x9b10 <.text+0x8b10>
    9adc: f90017f7     	str	x23, [sp, #0x28]
    9ae0: 910003e1     	mov	x1, sp
    9ae4: f9400a88     	ldr	x8, [x20, #0x10]
    9ae8: aa1403e0     	mov	x0, x20
    9aec: f9400508     	ldr	x8, [x8, #0x8]
    9af0: d63f0100     	blr	x8
    9af4: b9403288     	ldr	w8, [x20, #0x30]
    9af8: 11000673     	add	w19, w19, #0x1
    9afc: b9406a89     	ldr	w9, [x20, #0x68]
    9b00: f94017f7     	ldr	x23, [sp, #0x28]
    9b04: b9003680     	str	w0, [x20, #0x34]
    9b08: 4b090108     	sub	w8, w8, w9
    9b0c: b9006e88     	str	w8, [x20, #0x6c]
    9b10: f94012d6     	ldr	x22, [x22, #0x20]
    9b14: b5fff776     	cbnz	x22, 0x9a00 <.text+0x8a00>
    9b18: 90000054     	adrp	x20, 0x11000
    9b1c: 90fffff6     	adrp	x22, 0x5000 <.text+0x4000>
    9b20: 90000057     	adrp	x23, 0x11000
    9b24: 91272294     	add	x20, x20, #0x9c8
    9b28: 90000053     	adrp	x19, 0x11000
    9b2c: 90000055     	adrp	x21, 0x11000
    9b30: 912c02d6     	add	x22, x22, #0xb00
    9b34: 9128c2f7     	add	x23, x23, #0xa30
    9b38: f9400f98     	ldr	x24, [x28, #0x18]
    9b3c: b40012b8     	cbz	x24, 0x9d90 <.text+0x8d90>
    9b40: f9400308     	ldr	x8, [x24]
    9b44: b9402109     	ldr	w9, [x8, #0x20]
    9b48: 12167929     	and	w9, w9, #0xfffffdff
    9b4c: b9002109     	str	w9, [x8, #0x20]
    9b50: f9401308     	ldr	x8, [x24, #0x20]
    9b54: b40004c8     	cbz	x8, 0x9bec <.text+0x8bec>
    9b58: b940039a     	ldr	w26, [x28]
    9b5c: b9401799     	ldr	w25, [x28, #0x14]
    9b60: b9401108     	ldr	w8, [x8, #0x10]
    9b64: 34000448     	cbz	w8, 0x9bec <.text+0x8bec>
    9b68: b9403708     	ldr	w8, [x24, #0x34]
    9b6c: 6b1a011f     	cmp	w8, w26
    9b70: 54000081     	b.ne	0x9b80 <.text+0x8b80>
    9b74: b9406f08     	ldr	w8, [x24, #0x6c]
    9b78: 6b19011f     	cmp	w8, w25
    9b7c: 54000380     	b.eq	0x9bec <.text+0x8bec>
    9b80: f9451a60     	ldr	x0, [x19, #0xa30]
    9b84: d10023a1     	sub	x1, x29, #0x8
    9b88: 94000cf4     	bl	0xcf58 <.text+0xbf58>
    9b8c: 350011e0     	cbnz	w0, 0x9dc8 <.text+0x8dc8>
    9b90: f85f83a8     	ldur	x8, [x29, #-0x8]
    9b94: f9000116     	str	x22, [x8]
    9b98: f85f83a8     	ldur	x8, [x29, #-0x8]
    9b9c: f9000518     	str	x24, [x8, #0x8]
    9ba0: b900111a     	str	w26, [x8, #0x10]
    9ba4: b9403709     	ldr	w9, [x24, #0x34]
    9ba8: 2902e509     	stp	w9, w25, [x8, #0x14]
    9bac: b9406f09     	ldr	w9, [x24, #0x6c]
    9bb0: b9001d09     	str	w9, [x8, #0x1c]
    9bb4: f9400ae0     	ldr	x0, [x23, #0x10]
    9bb8: 94000233     	bl	0xa484 <.text+0x9484>
    9bbc: f9400ae8     	ldr	x8, [x23, #0x10]
    9bc0: 52800022     	mov	w2, #0x1                // =1
    9bc4: f94002e0     	ldr	x0, [x23]
    9bc8: 2a1f03e3     	mov	w3, wzr
    9bcc: f85f83a1     	ldur	x1, [x29, #-0x8]
    9bd0: b9403508     	ldr	w8, [x8, #0x34]
    9bd4: 7100011f     	cmp	w8, #0x0
    9bd8: 1a9f07e4     	cset	w4, ne
    9bdc: 94000cf8     	bl	0xcfbc <.text+0xbfbc>
    9be0: 35001100     	cbnz	w0, 0x9e00 <.text+0x8e00>
    9be4: f94522a0     	ldr	x0, [x21, #0xa40]
    9be8: 9400024d     	bl	0xa51c <.text+0x951c>
    9bec: 90000048     	adrp	x8, 0x11000
    9bf0: b94a9908     	ldr	w8, [x8, #0xa98]
    9bf4: 350000a8     	cbnz	w8, 0x9c08 <.text+0x8c08>
    9bf8: f9403f08     	ldr	x8, [x24, #0x78]
    9bfc: a9402500     	ldp	x0, x9, [x8]
    9c00: f9400528     	ldr	x8, [x9, #0x8]
    9c04: d63f0100     	blr	x8
    9c08: f9401398     	ldr	x24, [x28, #0x20]
    9c0c: aa1403e0     	mov	x0, x20
    9c10: aa1c03e1     	mov	x1, x28
    9c14: 94000bf3     	bl	0xcbe0 <.text+0xbbe0>
    9c18: aa1803fc     	mov	x28, x24
    9c1c: b5fff8f8     	cbnz	x24, 0x9b38 <.text+0x8b38>
    9c20: a94f4ff4     	ldp	x20, x19, [sp, #0xf0]
    9c24: a94e57f6     	ldp	x22, x21, [sp, #0xe0]
    9c28: a94d5ff8     	ldp	x24, x23, [sp, #0xd0]
    9c2c: a94c67fa     	ldp	x26, x25, [sp, #0xc0]
    9c30: a94b6ffc     	ldp	x28, x27, [sp, #0xb0]
    9c34: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
    9c38: 910403ff     	add	sp, sp, #0x100
    9c3c: d65f03c0     	ret
    9c40: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9c44: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9c48: 913db821     	add	x1, x1, #0xf6e
    9c4c: 2a1f03e2     	mov	w2, wzr
    9c50: 2a1f03e3     	mov	w3, wzr
    9c54: 2a1f03e4     	mov	w4, wzr
    9c58: 97ffdfa8     	bl	0x1af8 <.text+0xaf8>
    9c5c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9c60: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9c64: 9122a000     	add	x0, x0, #0x8a8
    9c68: 52803581     	mov	w1, #0x1ac              // =428
    9c6c: 913d8042     	add	x2, x2, #0xf60
    9c70: 97ffdfe2     	bl	0x1bf8 <.text+0xbf8>
    9c74: 14000000     	b	0x9c74 <.text+0x8c74>
    9c78: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9c7c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9c80: 913db821     	add	x1, x1, #0xf6e
    9c84: 2a1f03e2     	mov	w2, wzr
    9c88: 2a1f03e3     	mov	w3, wzr
    9c8c: 2a1f03e4     	mov	w4, wzr
    9c90: 97ffdf9a     	bl	0x1af8 <.text+0xaf8>
    9c94: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9c98: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9c9c: 9122a000     	add	x0, x0, #0x8a8
    9ca0: 52803641     	mov	w1, #0x1b2              // =434
    9ca4: 913d8042     	add	x2, x2, #0xf60
    9ca8: 97ffdfd4     	bl	0x1bf8 <.text+0xbf8>
    9cac: 14000000     	b	0x9cac <.text+0x8cac>
    9cb0: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9cb4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9cb8: 913db821     	add	x1, x1, #0xf6e
    9cbc: 2a1f03e2     	mov	w2, wzr
    9cc0: 2a1f03e3     	mov	w3, wzr
    9cc4: 2a1f03e4     	mov	w4, wzr
    9cc8: 97ffdf8c     	bl	0x1af8 <.text+0xaf8>
    9ccc: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9cd0: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9cd4: 9122a000     	add	x0, x0, #0x8a8
    9cd8: 528036c1     	mov	w1, #0x1b6              // =438
    9cdc: 913d8042     	add	x2, x2, #0xf60
    9ce0: 97ffdfc6     	bl	0x1bf8 <.text+0xbf8>
    9ce4: 14000000     	b	0x9ce4 <.text+0x8ce4>
    9ce8: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9cec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9cf0: 913db821     	add	x1, x1, #0xf6e
    9cf4: 2a1f03e2     	mov	w2, wzr
    9cf8: 2a1f03e3     	mov	w3, wzr
    9cfc: 2a1f03e4     	mov	w4, wzr
    9d00: 97ffdf7e     	bl	0x1af8 <.text+0xaf8>
    9d04: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9d08: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9d0c: 9122a000     	add	x0, x0, #0x8a8
    9d10: 52803ac1     	mov	w1, #0x1d6              // =470
    9d14: 913d8042     	add	x2, x2, #0xf60
    9d18: 97ffdfb8     	bl	0x1bf8 <.text+0xbf8>
    9d1c: 14000000     	b	0x9d1c <.text+0x8d1c>
    9d20: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9d24: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9d28: 913db821     	add	x1, x1, #0xf6e
    9d2c: 2a1f03e2     	mov	w2, wzr
    9d30: 2a1f03e3     	mov	w3, wzr
    9d34: 2a1f03e4     	mov	w4, wzr
    9d38: 97ffdf70     	bl	0x1af8 <.text+0xaf8>
    9d3c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9d40: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9d44: 9122a000     	add	x0, x0, #0x8a8
    9d48: 52803f61     	mov	w1, #0x1fb              // =507
    9d4c: 913d8042     	add	x2, x2, #0xf60
    9d50: 97ffdfaa     	bl	0x1bf8 <.text+0xbf8>
    9d54: 14000000     	b	0x9d54 <.text+0x8d54>
    9d58: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9d5c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9d60: 913db821     	add	x1, x1, #0xf6e
    9d64: 2a1f03e2     	mov	w2, wzr
    9d68: 2a1f03e3     	mov	w3, wzr
    9d6c: 2a1f03e4     	mov	w4, wzr
    9d70: 97ffdf62     	bl	0x1af8 <.text+0xaf8>
    9d74: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9d78: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9d7c: 9122a000     	add	x0, x0, #0x8a8
    9d80: 52804081     	mov	w1, #0x204              // =516
    9d84: 913d8042     	add	x2, x2, #0xf60
    9d88: 97ffdf9c     	bl	0x1bf8 <.text+0xbf8>
    9d8c: 14000000     	b	0x9d8c <.text+0x8d8c>
    9d90: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9d94: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9d98: 913db821     	add	x1, x1, #0xf6e
    9d9c: 2a1f03e2     	mov	w2, wzr
    9da0: 2a1f03e3     	mov	w3, wzr
    9da4: 2a1f03e4     	mov	w4, wzr
    9da8: 97ffdf54     	bl	0x1af8 <.text+0xaf8>
    9dac: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9db0: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9db4: 9122a000     	add	x0, x0, #0x8a8
    9db8: 52804801     	mov	w1, #0x240              // =576
    9dbc: 913d8042     	add	x2, x2, #0xf60
    9dc0: 97ffdf8e     	bl	0x1bf8 <.text+0xbf8>
    9dc4: 14000000     	b	0x9dc4 <.text+0x8dc4>
    9dc8: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9dcc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9dd0: 913db821     	add	x1, x1, #0xf6e
    9dd4: 2a1f03e2     	mov	w2, wzr
    9dd8: 2a1f03e3     	mov	w3, wzr
    9ddc: 2a1f03e4     	mov	w4, wzr
    9de0: 97ffdf46     	bl	0x1af8 <.text+0xaf8>
    9de4: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9de8: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9dec: 9122a000     	add	x0, x0, #0x8a8
    9df0: 528004c1     	mov	w1, #0x26               // =38
    9df4: 913d8042     	add	x2, x2, #0xf60
    9df8: 97ffdf80     	bl	0x1bf8 <.text+0xbf8>
    9dfc: 14000000     	b	0x9dfc <.text+0x8dfc>
    9e00: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9e04: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9e08: 913db821     	add	x1, x1, #0xf6e
    9e0c: 2a1f03e2     	mov	w2, wzr
    9e10: 2a1f03e3     	mov	w3, wzr
    9e14: 2a1f03e4     	mov	w4, wzr
    9e18: 97ffdf38     	bl	0x1af8 <.text+0xaf8>
    9e1c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9e20: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9e24: 9122a000     	add	x0, x0, #0x8a8
    9e28: 52800721     	mov	w1, #0x39               // =57
    9e2c: 913d8042     	add	x2, x2, #0xf60
    9e30: 97ffdf72     	bl	0x1bf8 <.text+0xbf8>
    9e34: 14000000     	b	0x9e34 <.text+0x8e34>
    9e38: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    9e3c: 910003fd     	mov	x29, sp
    9e40: b40000a0     	cbz	x0, 0x9e54 <.text+0x8e54>
    9e44: b9408008     	ldr	w8, [x0, #0x80]
    9e48: 0a010100     	and	w0, w8, w1
    9e4c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    9e50: d65f03c0     	ret
    9e54: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9e58: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9e5c: 913db821     	add	x1, x1, #0xf6e
    9e60: 2a1f03e2     	mov	w2, wzr
    9e64: 2a1f03e3     	mov	w3, wzr
    9e68: 2a1f03e4     	mov	w4, wzr
    9e6c: 97ffdf23     	bl	0x1af8 <.text+0xaf8>
    9e70: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9e74: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9e78: 9122a000     	add	x0, x0, #0x8a8
    9e7c: 52808681     	mov	w1, #0x434              // =1076
    9e80: 913d8042     	add	x2, x2, #0xf60
    9e84: 97ffdf5d     	bl	0x1bf8 <.text+0xbf8>
    9e88: 14000000     	b	0x9e88 <.text+0x8e88>
    9e8c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    9e90: 910003fd     	mov	x29, sp
    9e94: b4000120     	cbz	x0, 0x9eb8 <.text+0x8eb8>
    9e98: b40002c1     	cbz	x1, 0x9ef0 <.text+0x8ef0>
    9e9c: b9408008     	ldr	w8, [x0, #0x80]
    9ea0: aa0103e0     	mov	x0, x1
    9ea4: b9408029     	ldr	w9, [x1, #0x80]
    9ea8: 2a080128     	orr	w8, w9, w8
    9eac: b9008028     	str	w8, [x1, #0x80]
    9eb0: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    9eb4: d65f03c0     	ret
    9eb8: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9ebc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9ec0: 913db821     	add	x1, x1, #0xf6e
    9ec4: 2a1f03e2     	mov	w2, wzr
    9ec8: 2a1f03e3     	mov	w3, wzr
    9ecc: 2a1f03e4     	mov	w4, wzr
    9ed0: 97ffdf0a     	bl	0x1af8 <.text+0xaf8>
    9ed4: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9ed8: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9edc: 9122a000     	add	x0, x0, #0x8a8
    9ee0: 52808ae1     	mov	w1, #0x457              // =1111
    9ee4: 913d8042     	add	x2, x2, #0xf60
    9ee8: 97ffdf44     	bl	0x1bf8 <.text+0xbf8>
    9eec: 14000000     	b	0x9eec <.text+0x8eec>
    9ef0: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9ef4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9ef8: 913db821     	add	x1, x1, #0xf6e
    9efc: 2a1f03e2     	mov	w2, wzr
    9f00: 2a1f03e3     	mov	w3, wzr
    9f04: 2a1f03e4     	mov	w4, wzr
    9f08: 97ffdefc     	bl	0x1af8 <.text+0xaf8>
    9f0c: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9f10: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9f14: 9122a000     	add	x0, x0, #0x8a8
    9f18: 52808ae1     	mov	w1, #0x457              // =1111
    9f1c: 913d8042     	add	x2, x2, #0xf60
    9f20: 97ffdf36     	bl	0x1bf8 <.text+0xbf8>
    9f24: 14000000     	b	0x9f24 <.text+0x8f24>
    9f28: 34000041     	cbz	w1, 0x9f30 <.text+0x8f30>
    9f2c: 14000005     	b	0x9f40 <.text+0x8f40>
    9f30: b9406c08     	ldr	w8, [x0, #0x6c]
    9f34: 32000108     	orr	w8, w8, #0x1
    9f38: b9006c08     	str	w8, [x0, #0x6c]
    9f3c: 17fffde1     	b	0x96c0 <.text+0x86c0>
    9f40: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9f44: f9000bf5     	str	x21, [sp, #0x10]
    9f48: a9024ff4     	stp	x20, x19, [sp, #0x20]
    9f4c: 910003fd     	mov	x29, sp
    9f50: b40001a0     	cbz	x0, 0x9f84 <.text+0x8f84>
    9f54: f9401014     	ldr	x20, [x0, #0x20]
    9f58: aa0003f3     	mov	x19, x0
    9f5c: b4000314     	cbz	x20, 0x9fbc <.text+0x8fbc>
    9f60: 90000048     	adrp	x8, 0x11000
    9f64: b94a7100     	ldr	w0, [x8, #0xa70]
    9f68: 94000cdf     	bl	0xd2e4 <.text+0xc2e4>
    9f6c: aa0003f5     	mov	x21, x0
    9f70: b4000420     	cbz	x0, 0x9ff4 <.text+0x8ff4>
    9f74: aa1503e0     	mov	x0, x21
    9f78: aa1303e1     	mov	x1, x19
    9f7c: 940001a8     	bl	0xa61c <.text+0x961c>
    9f80: 14000024     	b	0xa010 <.text+0x9010>
    9f84: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9f88: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9f8c: 913db821     	add	x1, x1, #0xf6e
    9f90: 2a1f03e2     	mov	w2, wzr
    9f94: 2a1f03e3     	mov	w3, wzr
    9f98: 2a1f03e4     	mov	w4, wzr
    9f9c: 97ffded7     	bl	0x1af8 <.text+0xaf8>
    9fa0: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9fa4: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9fa8: 9122a000     	add	x0, x0, #0x8a8
    9fac: 528027a1     	mov	w1, #0x13d              // =317
    9fb0: 913d8042     	add	x2, x2, #0xf60
    9fb4: 97ffdf11     	bl	0x1bf8 <.text+0xbf8>
    9fb8: 14000000     	b	0x9fb8 <.text+0x8fb8>
    9fbc: 90000021     	adrp	x1, 0xd000 <.text+0xc000>
    9fc0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    9fc4: 913db821     	add	x1, x1, #0xf6e
    9fc8: 2a1f03e2     	mov	w2, wzr
    9fcc: 2a1f03e3     	mov	w3, wzr
    9fd0: 2a1f03e4     	mov	w4, wzr
    9fd4: 97ffdec9     	bl	0x1af8 <.text+0xaf8>
    9fd8: d0000020     	adrp	x0, 0xf000 <.text+0xe000>
    9fdc: 90000022     	adrp	x2, 0xd000 <.text+0xc000>
    9fe0: 9122a000     	add	x0, x0, #0x8a8
    9fe4: 528027c1     	mov	w1, #0x13e              // =318
    9fe8: 913d8042     	add	x2, x2, #0xf60
    9fec: 97ffdf03     	bl	0x1bf8 <.text+0xbf8>
    9ff0: 14000000     	b	0x9ff0 <.text+0x8ff0>
    9ff4: 90000048     	adrp	x8, 0x11000
    9ff8: b94a9908     	ldr	w8, [x8, #0xa98]
    9ffc: 350000a8     	cbnz	w8, 0xa010 <.text+0x9010>
    a000: f9403e88     	ldr	x8, [x20, #0x78]
    a004: a9402500     	ldp	x0, x9, [x8]
    a008: f9400128     	ldr	x8, [x9]
    a00c: d63f0100     	blr	x8
    a010: f9401688     	ldr	x8, [x20, #0x28]
    a014: aa1403e0     	mov	x0, x20
    a018: f9003a93     	str	x19, [x20, #0x70]
    a01c: aa1303e1     	mov	x1, x19
    a020: f9400108     	ldr	x8, [x8]
    a024: d63f0100     	blr	x8
    a028: b9003280     	str	w0, [x20, #0x30]
    a02c: aa1403e0     	mov	x0, x20
    a030: aa1303e1     	mov	x1, x19
    a034: 9400007a     	bl	0xa21c <.text+0x921c>
    a038: b9409a88     	ldr	w8, [x20, #0x98]
    a03c: 11040108     	add	w8, w8, #0x100
    a040: b9009a88     	str	w8, [x20, #0x98]
    a044: b9406a69     	ldr	w9, [x19, #0x68]
    a048: 52000129     	eor	w9, w9, #0x1
    a04c: 290d2269     	stp	w9, w8, [x19, #0x68]
    a050: f9400288     	ldr	x8, [x20]
    a054: f9003a9f     	str	xzr, [x20, #0x70]
    a058: f9404a89     	ldr	x9, [x20, #0x90]
    a05c: b9402108     	ldr	w8, [x8, #0x20]
    a060: b9000128     	str	w8, [x9]
    a064: 39420268     	ldrb	w8, [x19, #0x80]
    a068: 360002a8     	tbz	w8, #0x0, 0xa0bc <.text+0x90bc>
    a06c: f9401268     	ldr	x8, [x19, #0x20]
    a070: f9400108     	ldr	x8, [x8]
    a074: b9402109     	ldr	w9, [x8, #0x20]
    a078: 32170129     	orr	w9, w9, #0x200
    a07c: b9002109     	str	w9, [x8, #0x20]
    a080: 90000009     	adrp	x9, 0xa000 <.text+0x9000>
    a084: f9404668     	ldr	x8, [x19, #0x88]
    a088: 91049129     	add	x9, x9, #0x124
    a08c: eb09011f     	cmp	x8, x9
    a090: 54000100     	b.eq	0xa0b0 <.text+0x90b0>
    a094: f0ffffe9     	adrp	x9, 0x9000 <.text+0x8000>
    a098: 913ca129     	add	x9, x9, #0xf28
    a09c: eb09011f     	cmp	x8, x9
    a0a0: 540000e1     	b.ne	0xa0bc <.text+0x90bc>
    a0a4: 90ffffc8     	adrp	x8, 0x2000 <.text+0x1000>
    a0a8: 91248108     	add	x8, x8, #0x920
    a0ac: 14000003     	b	0xa0b8 <.text+0x90b8>
    a0b0: 90ffffc8     	adrp	x8, 0x2000 <.text+0x1000>
    a0b4: 91261108     	add	x8, x8, #0x984
    a0b8: f9004668     	str	x8, [x19, #0x88]
    a0bc: b40000f5     	cbz	x21, 0xa0d8 <.text+0x90d8>
    a0c0: aa1503e0     	mov	x0, x21
    a0c4: aa1303e1     	mov	x1, x19
    a0c8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a0cc: f9400bf5     	ldr	x21, [sp, #0x10]
    a0d0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a0d4: 1400016a     	b	0xa67c <.text+0x967c>
    a0d8: f0000028     	adrp	x8, 0x11000
    a0dc: b94a9908     	ldr	w8, [x8, #0xa98]
    a0e0: 350000a8     	cbnz	w8, 0xa0f4 <.text+0x90f4>
    a0e4: f9403e88     	ldr	x8, [x20, #0x78]
    a0e8: a9402500     	ldp	x0, x9, [x8]
    a0ec: f9400528     	ldr	x8, [x9, #0x8]
    a0f0: d63f0100     	blr	x8
    a0f4: aa1303e0     	mov	x0, x19
    a0f8: f9400bf5     	ldr	x21, [sp, #0x10]
    a0fc: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a100: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a104: 17fffd6f     	b	0x96c0 <.text+0x86c0>
    a108: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a10c: 910003fd     	mov	x29, sp
    a110: aa0103e0     	mov	x0, x1
    a114: 97ffff8b     	bl	0x9f40 <.text+0x8f40>
    a118: 2a1f03e0     	mov	w0, wzr
    a11c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a120: d65f03c0     	ret
    a124: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a128: 910003fd     	mov	x29, sp
    a12c: 340002e1     	cbz	w1, 0xa188 <.text+0x9188>
    a130: f9403808     	ldr	x8, [x0, #0x70]
    a134: 52802001     	mov	w1, #0x100              // =256
    a138: 2a1f03e2     	mov	w2, wzr
    a13c: aa1f03e3     	mov	x3, xzr
    a140: 2a1f03e4     	mov	w4, wzr
    a144: f9400900     	ldr	x0, [x8, #0x10]
    a148: 94000e35     	bl	0xda1c <.text+0xca1c>
    a14c: 34000280     	cbz	w0, 0xa19c <.text+0x919c>
    a150: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a154: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a158: 913db821     	add	x1, x1, #0xf6e
    a15c: 2a1f03e2     	mov	w2, wzr
    a160: 2a1f03e3     	mov	w3, wzr
    a164: 2a1f03e4     	mov	w4, wzr
    a168: 97ffde64     	bl	0x1af8 <.text+0xaf8>
    a16c: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a170: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a174: 9122a000     	add	x0, x0, #0x8a8
    a178: 52805021     	mov	w1, #0x281              // =641
    a17c: 913d8042     	add	x2, x2, #0xf60
    a180: 97ffde9e     	bl	0x1bf8 <.text+0xbf8>
    a184: 14000000     	b	0xa184 <.text+0x9184>
    a188: b9406c08     	ldr	w8, [x0, #0x6c]
    a18c: 32000108     	orr	w8, w8, #0x1
    a190: b9006c08     	str	w8, [x0, #0x6c]
    a194: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a198: 17fffd4a     	b	0x96c0 <.text+0x86c0>
    a19c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a1a0: d65f03c0     	ret
    a1a4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a1a8: f9000bf3     	str	x19, [sp, #0x10]
    a1ac: 910003fd     	mov	x29, sp
    a1b0: 52800021     	mov	w1, #0x1                // =1
    a1b4: aa0003f3     	mov	x19, x0
    a1b8: 97ffe6c0     	bl	0x3cb8 <.text+0x2cb8>
    a1bc: b9403268     	ldr	w8, [x19, #0x30]
    a1c0: 7108011f     	cmp	w8, #0x200
    a1c4: 540000c1     	b.ne	0xa1dc <.text+0x91dc>
    a1c8: aa1303e0     	mov	x0, x19
    a1cc: f9400bf3     	ldr	x19, [sp, #0x10]
    a1d0: 2a1f03e1     	mov	w1, wzr
    a1d4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a1d8: 17ffe3e5     	b	0x316c <.text+0x216c>
    a1dc: b9406a68     	ldr	w8, [x19, #0x68]
    a1e0: 52800309     	mov	w9, #0x18               // =24
    a1e4: 9100e26a     	add	x10, x19, #0x38
    a1e8: f9404662     	ldr	x2, [x19, #0x88]
    a1ec: aa1303e0     	mov	x0, x19
    a1f0: d2400108     	eor	x8, x8, #0x1
    a1f4: 9b097d08     	mul	x8, x8, x9
    a1f8: b828695f     	str	wzr, [x10, x8]
    a1fc: b9406a68     	ldr	w8, [x19, #0x68]
    a200: f9400bf3     	ldr	x19, [sp, #0x10]
    a204: 9b097d08     	mul	x8, x8, x9
    a208: b8686948     	ldr	w8, [x10, x8]
    a20c: 7100011f     	cmp	w8, #0x0
    a210: 1a9f07e1     	cset	w1, ne
    a214: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a218: d61f0040     	br	x2
    a21c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a220: a90157f6     	stp	x22, x21, [sp, #0x10]
    a224: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a228: 910003fd     	mov	x29, sp
    a22c: f9400008     	ldr	x8, [x0]
    a230: aa0003f3     	mov	x19, x0
    a234: b9403014     	ldr	w20, [x0, #0x30]
    a238: aa0103f5     	mov	x21, x1
    a23c: b9402108     	ldr	w8, [x8, #0x20]
    a240: 37100088     	tbnz	w8, #0x2, 0xa250 <.text+0x9250>
    a244: b9406a69     	ldr	w9, [x19, #0x68]
    a248: 6b09029f     	cmp	w20, w9
    a24c: 1a893294     	csel	w20, w20, w9, lo
    a250: 370002c8     	tbnz	w8, #0x0, 0xa2a8 <.text+0x92a8>
    a254: b9403668     	ldr	w8, [x19, #0x34]
    a258: 6b08029f     	cmp	w20, w8
    a25c: 54000261     	b.ne	0xa2a8 <.text+0x92a8>
    a260: b9404269     	ldr	w9, [x19, #0x40]
    a264: b9406a68     	ldr	w8, [x19, #0x68]
    a268: b9403a6a     	ldr	w10, [x19, #0x38]
    a26c: 6b08013f     	cmp	w9, w8
    a270: 1a883129     	csel	w9, w9, w8, lo
    a274: 6b09015f     	cmp	w10, w9
    a278: 54000181     	b.ne	0xa2a8 <.text+0x92a8>
    a27c: f9400a69     	ldr	x9, [x19, #0x10]
    a280: b9402129     	ldr	w9, [x9, #0x20]
    a284: 340000e9     	cbz	w9, 0xa2a0 <.text+0x92a0>
    a288: b9404669     	ldr	w9, [x19, #0x44]
    a28c: b9403e6a     	ldr	w10, [x19, #0x3c]
    a290: 6b08013f     	cmp	w9, w8
    a294: 1a883128     	csel	w8, w9, w8, lo
    a298: 6b08015f     	cmp	w10, w8
    a29c: 54000061     	b.ne	0xa2a8 <.text+0x92a8>
    a2a0: 394202a8     	ldrb	w8, [x21, #0x80]
    a2a4: 361002a8     	tbz	w8, #0x2, 0xa2f8 <.text+0x92f8>
    a2a8: 94000a95     	bl	0xccfc <.text+0xbcfc>
    a2ac: f9400a68     	ldr	x8, [x19, #0x10]
    a2b0: aa0003f6     	mov	x22, x0
    a2b4: aa1303e0     	mov	x0, x19
    a2b8: aa1503e1     	mov	x1, x21
    a2bc: 2a1403e2     	mov	w2, w20
    a2c0: f9400508     	ldr	x8, [x8, #0x8]
    a2c4: d63f0100     	blr	x8
    a2c8: 2a0003f4     	mov	w20, w0
    a2cc: 94000a8c     	bl	0xccfc <.text+0xbcfc>
    a2d0: f9404a68     	ldr	x8, [x19, #0x90]
    a2d4: aa0003e1     	mov	x1, x0
    a2d8: aa1603e0     	mov	x0, x22
    a2dc: 91002102     	add	x2, x8, #0x8
    a2e0: 97ffe136     	bl	0x27b8 <.text+0x17b8>
    a2e4: 9101a268     	add	x8, x19, #0x68
    a2e8: fd402260     	ldr	d0, [x19, #0x40]
    a2ec: 0d40c901     	ld1r	{ v1.2s }, [x8]
    a2f0: 2ea16c00     	umin	v0.2s, v0.2s, v1.2s
    a2f4: fd001e60     	str	d0, [x19, #0x38]
    a2f8: aa1303e0     	mov	x0, x19
    a2fc: 2a1403e1     	mov	w1, w20
    a300: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a304: a94157f6     	ldp	x22, x21, [sp, #0x10]
    a308: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a30c: 17fffc86     	b	0x9524 <.text+0x8524>
    a310: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a314: f9000bf5     	str	x21, [sp, #0x10]
    a318: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a31c: 910003fd     	mov	x29, sp
    a320: b4000600     	cbz	x0, 0xa3e0 <.text+0x93e0>
    a324: f9400008     	ldr	x8, [x0]
    a328: aa0003f3     	mov	x19, x0
    a32c: 2a0103f4     	mov	w20, w1
    a330: 39408109     	ldrb	w9, [x8, #0x20]
    a334: 37100249     	tbnz	w9, #0x2, 0xa37c <.text+0x937c>
    a338: b9406a69     	ldr	w9, [x19, #0x68]
    a33c: 6b14013f     	cmp	w9, w20
    a340: 540001e2     	b.hs	0xa37c <.text+0x937c>
    a344: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a348: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a34c: 913db821     	add	x1, x1, #0xf6e
    a350: 2a1f03e2     	mov	w2, wzr
    a354: 2a1f03e3     	mov	w3, wzr
    a358: 2a1f03e4     	mov	w4, wzr
    a35c: 97ffdde7     	bl	0x1af8 <.text+0xaf8>
    a360: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a364: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a368: 9122a000     	add	x0, x0, #0x8a8
    a36c: 52808261     	mov	w1, #0x413              // =1043
    a370: 913d8042     	add	x2, x2, #0xf60
    a374: 97ffde21     	bl	0x1bf8 <.text+0xbf8>
    a378: 14000000     	b	0xa378 <.text+0x9378>
    a37c: f9405260     	ldr	x0, [x19, #0xa0]
    a380: b0000023     	adrp	x3, 0xf000 <.text+0xe000>
    a384: f9400105     	ldr	x5, [x8]
    a388: 912b9863     	add	x3, x3, #0xae6
    a38c: 52800061     	mov	w1, #0x3                // =3
    a390: 52800062     	mov	w2, #0x3                // =3
    a394: aa1303e4     	mov	x4, x19
    a398: 2a1403e6     	mov	w6, w20
    a39c: 94000d11     	bl	0xd7e0 <.text+0xc7e0>
    a3a0: f0000035     	adrp	x21, 0x11000
    a3a4: b94a9aa8     	ldr	w8, [x21, #0xa98]
    a3a8: 350000a8     	cbnz	w8, 0xa3bc <.text+0x93bc>
    a3ac: f9403e68     	ldr	x8, [x19, #0x78]
    a3b0: a9402500     	ldp	x0, x9, [x8]
    a3b4: f9400128     	ldr	x8, [x9]
    a3b8: d63f0100     	blr	x8
    a3bc: aa1303e0     	mov	x0, x19
    a3c0: 2a1403e1     	mov	w1, w20
    a3c4: 97fffc58     	bl	0x9524 <.text+0x8524>
    a3c8: b94a9aa8     	ldr	w8, [x21, #0xa98]
    a3cc: 34000268     	cbz	w8, 0xa418 <.text+0x9418>
    a3d0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a3d4: f9400bf5     	ldr	x21, [sp, #0x10]
    a3d8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a3dc: d65f03c0     	ret
    a3e0: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a3e4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a3e8: 913db821     	add	x1, x1, #0xf6e
    a3ec: 2a1f03e2     	mov	w2, wzr
    a3f0: 2a1f03e3     	mov	w3, wzr
    a3f4: 2a1f03e4     	mov	w4, wzr
    a3f8: 97ffddc0     	bl	0x1af8 <.text+0xaf8>
    a3fc: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a400: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a404: 9122a000     	add	x0, x0, #0x8a8
    a408: 52808221     	mov	w1, #0x411              // =1041
    a40c: 913d8042     	add	x2, x2, #0xf60
    a410: 97ffddfa     	bl	0x1bf8 <.text+0xbf8>
    a414: 14000000     	b	0xa414 <.text+0x9414>
    a418: f9403e68     	ldr	x8, [x19, #0x78]
    a41c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a420: f9400bf5     	ldr	x21, [sp, #0x10]
    a424: a9402500     	ldp	x0, x9, [x8]
    a428: f9400521     	ldr	x1, [x9, #0x8]
    a42c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a430: d61f0020     	br	x1
    a434: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a438: 910003fd     	mov	x29, sp
    a43c: b4000080     	cbz	x0, 0xa44c <.text+0x944c>
    a440: b9408000     	ldr	w0, [x0, #0x80]
    a444: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a448: d65f03c0     	ret
    a44c: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a450: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a454: 913db821     	add	x1, x1, #0xf6e
    a458: 2a1f03e2     	mov	w2, wzr
    a45c: 2a1f03e3     	mov	w3, wzr
    a460: 2a1f03e4     	mov	w4, wzr
    a464: 97ffdda5     	bl	0x1af8 <.text+0xaf8>
    a468: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a46c: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a470: 9122a000     	add	x0, x0, #0x8a8
    a474: 52808841     	mov	w1, #0x442              // =1090
    a478: 913d8042     	add	x2, x2, #0xf60
    a47c: 97ffdddf     	bl	0x1bf8 <.text+0xbf8>
    a480: 14000000     	b	0xa480 <.text+0x9480>
    a484: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a488: f9000bf3     	str	x19, [sp, #0x10]
    a48c: 910003fd     	mov	x29, sp
    a490: b40002a0     	cbz	x0, 0xa4e4 <.text+0x94e4>
    a494: f0000028     	adrp	x8, 0x11000
    a498: aa0003f3     	mov	x19, x0
    a49c: b94a9908     	ldr	w8, [x8, #0xa98]
    a4a0: 350000a8     	cbnz	w8, 0xa4b4 <.text+0x94b4>
    a4a4: f9403e68     	ldr	x8, [x19, #0x78]
    a4a8: a9402500     	ldp	x0, x9, [x8]
    a4ac: f9400128     	ldr	x8, [x9]
    a4b0: d63f0100     	blr	x8
    a4b4: f9400269     	ldr	x9, [x19]
    a4b8: f0000028     	adrp	x8, 0x11000
    a4bc: b9409a65     	ldr	w5, [x19, #0x98]
    a4c0: b0000023     	adrp	x3, 0xf000 <.text+0xe000>
    a4c4: f9400bf3     	ldr	x19, [sp, #0x10]
    a4c8: 912ccc63     	add	x3, x3, #0xb33
    a4cc: f9450d00     	ldr	x0, [x8, #0xa18]
    a4d0: 52800041     	mov	w1, #0x2                // =2
    a4d4: f9400124     	ldr	x4, [x9]
    a4d8: 52800022     	mov	w2, #0x1                // =1
    a4dc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a4e0: 14000cc0     	b	0xd7e0 <.text+0xc7e0>
    a4e4: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a4e8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a4ec: 913db821     	add	x1, x1, #0xf6e
    a4f0: 2a1f03e2     	mov	w2, wzr
    a4f4: 2a1f03e3     	mov	w3, wzr
    a4f8: 2a1f03e4     	mov	w4, wzr
    a4fc: 97ffdd7f     	bl	0x1af8 <.text+0xaf8>
    a500: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a504: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a508: 9122a000     	add	x0, x0, #0x8a8
    a50c: 52808d41     	mov	w1, #0x46a              // =1130
    a510: 913d8042     	add	x2, x2, #0xf60
    a514: 97ffddb9     	bl	0x1bf8 <.text+0xbf8>
    a518: 14000000     	b	0xa518 <.text+0x9518>
    a51c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a520: f9000bf3     	str	x19, [sp, #0x10]
    a524: 910003fd     	mov	x29, sp
    a528: b4000280     	cbz	x0, 0xa578 <.text+0x9578>
    a52c: f0000028     	adrp	x8, 0x11000
    a530: aa0003f3     	mov	x19, x0
    a534: b94a9908     	ldr	w8, [x8, #0xa98]
    a538: 350000a8     	cbnz	w8, 0xa54c <.text+0x954c>
    a53c: f9403e68     	ldr	x8, [x19, #0x78]
    a540: a9402500     	ldp	x0, x9, [x8]
    a544: f9400528     	ldr	x8, [x9, #0x8]
    a548: d63f0100     	blr	x8
    a54c: f9400269     	ldr	x9, [x19]
    a550: f0000028     	adrp	x8, 0x11000
    a554: f9400bf3     	ldr	x19, [sp, #0x10]
    a558: b0000023     	adrp	x3, 0xf000 <.text+0xe000>
    a55c: 912da463     	add	x3, x3, #0xb69
    a560: 52800021     	mov	w1, #0x1                // =1
    a564: f9450d00     	ldr	x0, [x8, #0xa18]
    a568: 52800022     	mov	w2, #0x1                // =1
    a56c: f9400124     	ldr	x4, [x9]
    a570: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a574: 14000c9b     	b	0xd7e0 <.text+0xc7e0>
    a578: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a57c: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a580: 913db821     	add	x1, x1, #0xf6e
    a584: 2a1f03e2     	mov	w2, wzr
    a588: 2a1f03e3     	mov	w3, wzr
    a58c: 2a1f03e4     	mov	w4, wzr
    a590: 97ffdd5a     	bl	0x1af8 <.text+0xaf8>
    a594: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a598: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a59c: 9122a000     	add	x0, x0, #0x8a8
    a5a0: 52809001     	mov	w1, #0x480              // =1152
    a5a4: 913d8042     	add	x2, x2, #0xf60
    a5a8: 97ffdd94     	bl	0x1bf8 <.text+0xbf8>
    a5ac: 14000000     	b	0xa5ac <.text+0x95ac>
    a5b0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    a5b4: 910003fd     	mov	x29, sp
    a5b8: 94000b21     	bl	0xd23c <.text+0xc23c>
    a5bc: f0000028     	adrp	x8, 0x11000
    a5c0: 2a1f03e1     	mov	w1, wzr
    a5c4: b90a7100     	str	w0, [x8, #0xa70]
    a5c8: 2a1f03e0     	mov	w0, wzr
    a5cc: 940009e6     	bl	0xcd64 <.text+0xbd64>
    a5d0: f0000028     	adrp	x8, 0x11000
    a5d4: f9053d00     	str	x0, [x8, #0xa78]
    a5d8: b4000060     	cbz	x0, 0xa5e4 <.text+0x95e4>
    a5dc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    a5e0: d65f03c0     	ret
    a5e4: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a5e8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a5ec: 913db821     	add	x1, x1, #0xf6e
    a5f0: 2a1f03e2     	mov	w2, wzr
    a5f4: 2a1f03e3     	mov	w3, wzr
    a5f8: 2a1f03e4     	mov	w4, wzr
    a5fc: 97ffdd3f     	bl	0x1af8 <.text+0xaf8>
    a600: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a604: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a608: 91335400     	add	x0, x0, #0xcd5
    a60c: 913d8042     	add	x2, x2, #0xf60
    a610: 52800781     	mov	w1, #0x3c               // =60
    a614: 97ffdd79     	bl	0x1bf8 <.text+0xbf8>
    a618: 14000000     	b	0xa618 <.text+0x9618>
    a61c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a620: a9014ff4     	stp	x20, x19, [sp, #0x10]
    a624: 910003fd     	mov	x29, sp
    a628: f9401033     	ldr	x19, [x1, #0x20]
    a62c: aa0003f4     	mov	x20, x0
    a630: aa0103e0     	mov	x0, x1
    a634: 52800021     	mov	w1, #0x1                // =1
    a638: 97fffe00     	bl	0x9e38 <.text+0x8e38>
    a63c: b9400e88     	ldr	w8, [x20, #0xc]
    a640: f0000029     	adrp	x9, 0x11000
    a644: b94a9929     	ldr	w9, [x9, #0xa98]
    a648: 0a000108     	and	w8, w8, w0
    a64c: b9000e88     	str	w8, [x20, #0xc]
    a650: 350000a9     	cbnz	w9, 0xa664 <.text+0x9664>
    a654: f9403e68     	ldr	x8, [x19, #0x78]
    a658: a9402500     	ldp	x0, x9, [x8]
    a65c: f9400128     	ldr	x8, [x9]
    a660: d63f0100     	blr	x8
    a664: 9100e280     	add	x0, x20, #0x38
    a668: aa1303e1     	mov	x1, x19
    a66c: f9004674     	str	x20, [x19, #0x88]
    a670: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    a674: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a678: 17fff838     	b	0x8758 <.text+0x7758>
    a67c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a680: a90157f6     	stp	x22, x21, [sp, #0x10]
    a684: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a688: 910003fd     	mov	x29, sp
    a68c: 9100e016     	add	x22, x0, #0x38
    a690: aa0003f5     	mov	x21, x0
    a694: f9401034     	ldr	x20, [x1, #0x20]
    a698: aa1603e0     	mov	x0, x22
    a69c: aa0103f3     	mov	x19, x1
    a6a0: 97fff84f     	bl	0x87dc <.text+0x77dc>
    a6a4: eb00029f     	cmp	x20, x0
    a6a8: 540001e0     	b.eq	0xa6e4 <.text+0x96e4>
    a6ac: f0000001     	adrp	x1, 0xd000 <.text+0xc000>
    a6b0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    a6b4: 913db821     	add	x1, x1, #0xf6e
    a6b8: 2a1f03e2     	mov	w2, wzr
    a6bc: 2a1f03e3     	mov	w3, wzr
    a6c0: 2a1f03e4     	mov	w4, wzr
    a6c4: 97ffdd0d     	bl	0x1af8 <.text+0xaf8>
    a6c8: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    a6cc: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    a6d0: 91335400     	add	x0, x0, #0xcd5
    a6d4: 52805281     	mov	w1, #0x294              // =660
    a6d8: 913d8042     	add	x2, x2, #0xf60
    a6dc: 97ffdd47     	bl	0x1bf8 <.text+0xbf8>
    a6e0: 14000000     	b	0xa6e0 <.text+0x96e0>
    a6e4: 39426288     	ldrb	w8, [x20, #0x98]
    a6e8: 371001c8     	tbnz	w8, #0x2, 0xa720 <.text+0x9720>
    a6ec: f0000028     	adrp	x8, 0x11000
    a6f0: f900469f     	str	xzr, [x20, #0x88]
    a6f4: b94a9908     	ldr	w8, [x8, #0xa98]
    a6f8: 350000a8     	cbnz	w8, 0xa70c <.text+0x970c>
    a6fc: f9403e88     	ldr	x8, [x20, #0x78]
    a700: a9402500     	ldp	x0, x9, [x8]
    a704: f9400528     	ldr	x8, [x9, #0x8]
    a708: d63f0100     	blr	x8
    a70c: aa1303e0     	mov	x0, x19
    a710: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a714: a94157f6     	ldp	x22, x21, [sp, #0x10]
    a718: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a71c: 17fffbe8     	b	0x96bc <.text+0x86bc>
    a720: aa1603e0     	mov	x0, x22
    a724: 97fff860     	bl	0x88a4 <.text+0x78a4>
    a728: b4000080     	cbz	x0, 0xa738 <.text+0x9738>
    a72c: b9409808     	ldr	w8, [x0, #0x98]
    a730: 321e0108     	orr	w8, w8, #0x4
    a734: b9009808     	str	w8, [x0, #0x98]
    a738: 910122a0     	add	x0, x21, #0x48
    a73c: aa1403e1     	mov	x1, x20
    a740: 97fff839     	bl	0x8824 <.text+0x7824>
    a744: 910162a0     	add	x0, x21, #0x58
    a748: aa1303e1     	mov	x1, x19
    a74c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a750: a94157f6     	ldp	x22, x21, [sp, #0x10]
    a754: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a758: 17fff833     	b	0x8824 <.text+0x7824>
    a75c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a760: f9000bf3     	str	x19, [sp, #0x10]
    a764: 910003fd     	mov	x29, sp
    a768: 2a0203f3     	mov	w19, w2
    a76c: 340000a2     	cbz	w2, 0xa780 <.text+0x9780>
    a770: 94000976     	bl	0xcd48 <.text+0xbd48>
    a774: b0000023     	adrp	x3, 0xf000 <.text+0xe000>
    a778: 913b8063     	add	x3, x3, #0xee0
    a77c: 14000004     	b	0xa78c <.text+0x978c>
    a780: 94000976     	bl	0xcd58 <.text+0xbd58>
    a784: b0000023     	adrp	x3, 0xf000 <.text+0xe000>
    a788: 913ac863     	add	x3, x3, #0xeb2
    a78c: f0000028     	adrp	x8, 0x11000
    a790: 2a1f03e1     	mov	w1, wzr
    a794: 2a1f03e2     	mov	w2, wzr
    a798: f9450d00     	ldr	x0, [x8, #0xa18]
    a79c: 94000c11     	bl	0xd7e0 <.text+0xc7e0>
    a7a0: 2a1303e0     	mov	w0, w19
    a7a4: f9400bf3     	ldr	x19, [sp, #0x10]
    a7a8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a7ac: d65f03c0     	ret
    a7b0: d65f03c0     	ret
    a7b4: b40000a2     	cbz	x2, 0xa7c8 <.text+0x97c8>
    a7b8: aa0003e8     	mov	x8, x0
    a7bc: f1000442     	subs	x2, x2, #0x1
    a7c0: 38001501     	strb	w1, [x8], #0x1
    a7c4: 54ffffc1     	b.ne	0xa7bc <.text+0x97bc>
    a7c8: d65f03c0     	ret
    a7cc: aa0003e9     	mov	x9, x0
    a7d0: f240081f     	tst	x0, #0x7
    a7d4: 54000160     	b.eq	0xa800 <.text+0x9800>
    a7d8: 927df008     	and	x8, x0, #0xfffffffffffffff8
    a7dc: 9100040a     	add	x10, x0, #0x1
    a7e0: 91002109     	add	x9, x8, #0x8
    a7e4: aa0003e8     	mov	x8, x0
    a7e8: 3940010b     	ldrb	w11, [x8]
    a7ec: 3400020b     	cbz	w11, 0xa82c <.text+0x982c>
    a7f0: 91000508     	add	x8, x8, #0x1
    a7f4: f240095f     	tst	x10, #0x7
    a7f8: 9100054a     	add	x10, x10, #0x1
    a7fc: 54ffff61     	b.ne	0xa7e8 <.text+0x97e8>
    a800: d1002528     	sub	x8, x9, #0x9
    a804: b207dbe9     	mov	x9, #-0x101010101010102 // =-72340172838076674
    a808: f29fdfe9     	movk	x9, #0xfeff
    a80c: f840910a     	ldur	x10, [x8, #0x9]
    a810: 91002108     	add	x8, x8, #0x8
    a814: 8b09014b     	add	x11, x10, x9
    a818: 8a2a016a     	bic	x10, x11, x10
    a81c: f201c15f     	tst	x10, #0x8080808080808080
    a820: 54ffff60     	b.eq	0xa80c <.text+0x980c>
    a824: 38401d09     	ldrb	w9, [x8, #0x1]!
    a828: 35ffffe9     	cbnz	w9, 0xa824 <.text+0x9824>
    a82c: cb000100     	sub	x0, x8, x0
    a830: d65f03c0     	ret
    a834: b4000242     	cbz	x2, 0xa87c <.text+0x987c>
    a838: 39400008     	ldrb	w8, [x0]
    a83c: 340001a8     	cbz	w8, 0xa870 <.text+0x9870>
    a840: d1000449     	sub	x9, x2, #0x1
    a844: 9100040a     	add	x10, x0, #0x1
    a848: 3940002b     	ldrb	w11, [x1]
    a84c: f1000529     	subs	x9, x9, #0x1
    a850: 1a9f37ec     	cset	w12, hs
    a854: 7100017f     	cmp	w11, #0x0
    a858: 7a401984     	ccmp	w12, #0x0, #0x4, ne
    a85c: 7a4b1100     	ccmp	w8, w11, #0x0, ne
    a860: 54000081     	b.ne	0xa870 <.text+0x9870>
    a864: 38401548     	ldrb	w8, [x10], #0x1
    a868: 91000421     	add	x1, x1, #0x1
    a86c: 35fffee8     	cbnz	w8, 0xa848 <.text+0x9848>
    a870: 39400029     	ldrb	w9, [x1]
    a874: 4b090100     	sub	w0, w8, w9
    a878: d65f03c0     	ret
    a87c: 2a1f03e0     	mov	w0, wzr
    a880: d65f03c0     	ret
    a884: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    a888: f9000bf3     	str	x19, [sp, #0x10]
    a88c: 910003fd     	mov	x29, sp
    a890: f0000033     	adrp	x19, 0x11000
    a894: f9454268     	ldr	x8, [x19, #0xa80]
    a898: b4000088     	cbz	x8, 0xa8a8 <.text+0x98a8>
    a89c: f9400bf3     	ldr	x19, [sp, #0x10]
    a8a0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    a8a4: d65f03c0     	ret
    a8a8: f0000028     	adrp	x8, 0x11000
    a8ac: f9440908     	ldr	x8, [x8, #0x810]
    a8b0: b4ffff68     	cbz	x8, 0xa89c <.text+0x989c>
    a8b4: f940a108     	ldr	x8, [x8, #0x140]
    a8b8: b4ffff28     	cbz	x8, 0xa89c <.text+0x989c>
    a8bc: f0000020     	adrp	x0, 0x11000
    a8c0: f0000022     	adrp	x2, 0x11000
    a8c4: 9101a000     	add	x0, x0, #0x68
    a8c8: 912a0042     	add	x2, x2, #0xa80
    a8cc: aa1f03e1     	mov	x1, xzr
    a8d0: d63f0100     	blr	x8
    a8d4: b6fffe40     	tbz	x0, #0x3f, 0xa89c <.text+0x989c>
    a8d8: f905427f     	str	xzr, [x19, #0xa80]
    a8dc: 17fffff0     	b	0xa89c <.text+0x989c>
    a8e0: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    a8e4: f9000bf7     	str	x23, [sp, #0x10]
    a8e8: a90257f6     	stp	x22, x21, [sp, #0x20]
    a8ec: a9034ff4     	stp	x20, x19, [sp, #0x30]
    a8f0: 910003fd     	mov	x29, sp
    a8f4: f0000008     	adrp	x8, 0xd000 <.text+0xc000>
    a8f8: aa0403f3     	mov	x19, x4
    a8fc: aa0303f4     	mov	x20, x3
    a900: 2a0003f6     	mov	w22, w0
    a904: 2a0203f5     	mov	w21, w2
    a908: 2a0103f7     	mov	w23, w1
    a90c: 396ed508     	ldrb	w8, [x8, #0xbb5]
    a910: 12001c09     	and	w9, w0, #0xff
    a914: 7100053f     	cmp	w9, #0x1
    a918: 54000041     	b.ne	0xa920 <.text+0x9920>
    a91c: 370000e8     	tbnz	w8, #0x0, 0xa938 <.text+0x9938>
    a920: 7100093f     	cmp	w9, #0x2
    a924: 54000041     	b.ne	0xa92c <.text+0x992c>
    a928: 37080088     	tbnz	w8, #0x1, 0xa938 <.text+0x9938>
    a92c: 71000d3f     	cmp	w9, #0x3
    a930: 54000221     	b.ne	0xa974 <.text+0x9974>
    a934: 36100208     	tbz	w8, #0x2, 0xa974 <.text+0x9974>
    a938: 97ffffd3     	bl	0xa884 <.text+0x9884>
    a93c: f0000028     	adrp	x8, 0x11000
    a940: f9454108     	ldr	x8, [x8, #0xa80]
    a944: b4000188     	cbz	x8, 0xa974 <.text+0x9974>
    a948: f9400105     	ldr	x5, [x8]
    a94c: 2a1603e0     	mov	w0, w22
    a950: 2a1703e1     	mov	w1, w23
    a954: 2a1503e2     	mov	w2, w21
    a958: aa1403e3     	mov	x3, x20
    a95c: aa1303e4     	mov	x4, x19
    a960: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    a964: a94257f6     	ldp	x22, x21, [sp, #0x20]
    a968: f9400bf7     	ldr	x23, [sp, #0x10]
    a96c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    a970: d61f00a0     	br	x5
    a974: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    a978: b2410be0     	mov	x0, #-0x7ffffffffffffffd // =-9223372036854775805
    a97c: a94257f6     	ldp	x22, x21, [sp, #0x20]
    a980: f9400bf7     	ldr	x23, [sp, #0x10]
    a984: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    a988: d65f03c0     	ret
    a98c: f0000008     	adrp	x8, 0xd000 <.text+0xc000>
    a990: 396ed508     	ldrb	w8, [x8, #0xbb5]
    a994: 12000100     	and	w0, w8, #0x1
    a998: d65f03c0     	ret
    a99c: f0000008     	adrp	x8, 0xd000 <.text+0xc000>
    a9a0: 396ed508     	ldrb	w8, [x8, #0xbb5]
    a9a4: 53010500     	ubfx	w0, w8, #1, #1
    a9a8: d65f03c0     	ret
    a9ac: f0000008     	adrp	x8, 0xd000 <.text+0xc000>
    a9b0: 396ed508     	ldrb	w8, [x8, #0xbb5]
    a9b4: 53020900     	ubfx	w0, w8, #2, #1
    a9b8: d65f03c0     	ret
    a9bc: f0000023     	adrp	x3, 0x11000
    a9c0: 2a1f03e2     	mov	w2, wzr
    a9c4: 91006063     	add	x3, x3, #0x18
    a9c8: aa1f03e4     	mov	x4, xzr
    a9cc: 17ffffc5     	b	0xa8e0 <.text+0x98e0>
    a9d0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    a9d4: f9000bf5     	str	x21, [sp, #0x10]
    a9d8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    a9dc: 910003fd     	mov	x29, sp
    a9e0: f0000028     	adrp	x8, 0x11000
    a9e4: 396a2109     	ldrb	w9, [x8, #0xa88]
    a9e8: 340000a9     	cbz	w9, 0xa9fc <.text+0x99fc>
    a9ec: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    a9f0: f9400bf5     	ldr	x21, [sp, #0x10]
    a9f4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    a9f8: d65f03c0     	ret
    a9fc: 52800029     	mov	w9, #0x1                // =1
    aa00: 392a2109     	strb	w9, [x8, #0xa88]
    aa04: 940006c1     	bl	0xc508 <.text+0xb508>
    aa08: b4ffff20     	cbz	x0, 0xa9ec <.text+0x99ec>
    aa0c: aa0003f3     	mov	x19, x0
    aa10: 94000c42     	bl	0xdb18 <.text+0xcb18>
    aa14: b4fffec0     	cbz	x0, 0xa9ec <.text+0x99ec>
    aa18: aa0003f4     	mov	x20, x0
    aa1c: 9400003f     	bl	0xab18 <.text+0x9b18>
    aa20: b9400288     	ldr	w8, [x20]
    aa24: 1280000a     	mov	w10, #-0x1              // =-1
    aa28: b9400a89     	ldr	w9, [x20, #0x8]
    aa2c: 1ac82148     	lsl	w8, w10, w8
    aa30: 2a2803e8     	mvn	w8, w8
    aa34: 93407d08     	sxtw	x8, w8
    aa38: 8a080008     	and	x8, x0, x8
    aa3c: 9ac92515     	lsr	x21, x8, x9
    aa40: f1002ebf     	cmp	x21, #0xb
    aa44: 54fffd48     	b.hi	0xa9ec <.text+0x99ec>
    aa48: 94000037     	bl	0xab24 <.text+0x9b24>
    aa4c: 8b150e75     	add	x21, x19, x21, lsl #3
    aa50: f900a6a0     	str	x0, [x21, #0x148]
    aa54: 94000037     	bl	0xab30 <.text+0x9b30>
    aa58: f900d6a0     	str	x0, [x21, #0x1a8]
    aa5c: 94000038     	bl	0xab3c <.text+0x9b3c>
    aa60: f90106a0     	str	x0, [x21, #0x208]
    aa64: 94000039     	bl	0xab48 <.text+0x9b48>
    aa68: f90136a0     	str	x0, [x21, #0x268]
    aa6c: 9400003a     	bl	0xab54 <.text+0x9b54>
    aa70: f90166a0     	str	x0, [x21, #0x2c8]
    aa74: 9400003b     	bl	0xab60 <.text+0x9b60>
    aa78: f90196a0     	str	x0, [x21, #0x328]
    aa7c: 9400003c     	bl	0xab6c <.text+0x9b6c>
    aa80: f901c6a0     	str	x0, [x21, #0x388]
    aa84: 9400003d     	bl	0xab78 <.text+0x9b78>
    aa88: f901f6a0     	str	x0, [x21, #0x3e8]
    aa8c: 9400003e     	bl	0xab84 <.text+0x9b84>
    aa90: f90226a0     	str	x0, [x21, #0x448]
    aa94: 9400003f     	bl	0xab90 <.text+0x9b90>
    aa98: f90256a0     	str	x0, [x21, #0x4a8]
    aa9c: 94000040     	bl	0xab9c <.text+0x9b9c>
    aaa0: f90286a0     	str	x0, [x21, #0x508]
    aaa4: f9402288     	ldr	x8, [x20, #0x40]
    aaa8: b9403108     	ldr	w8, [x8, #0x30]
    aaac: b9056a68     	str	w8, [x19, #0x568]
    aab0: f9402288     	ldr	x8, [x20, #0x40]
    aab4: b9403508     	ldr	w8, [x8, #0x34]
    aab8: b9056e68     	str	w8, [x19, #0x56c]
    aabc: f9402288     	ldr	x8, [x20, #0x40]
    aac0: b9400908     	ldr	w8, [x8, #0x8]
    aac4: b9057268     	str	w8, [x19, #0x570]
    aac8: f9402288     	ldr	x8, [x20, #0x40]
    aacc: b9400d08     	ldr	w8, [x8, #0xc]
    aad0: b9057668     	str	w8, [x19, #0x574]
    aad4: 17ffffc6     	b	0xa9ec <.text+0x99ec>
    aad8: d10083ff     	sub	sp, sp, #0x20
    aadc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    aae0: 910043fd     	add	x29, sp, #0x10
    aae4: 97ffffbb     	bl	0xa9d0 <.text+0x99d0>
    aae8: 94000688     	bl	0xc508 <.text+0xb508>
    aaec: b4000060     	cbz	x0, 0xaaf8 <.text+0x9af8>
    aaf0: 5280bb01     	mov	w1, #0x5d8              // =1496
    aaf4: 94000bf0     	bl	0xdab4 <.text+0xcab4>
    aaf8: 97ffdde0     	bl	0x2278 <.text+0x1278>
    aafc: f90007ff     	str	xzr, [sp, #0x8]
    ab00: f94007e8     	ldr	x8, [sp, #0x8]
    ab04: b4ffffe8     	cbz	x8, 0xab00 <.text+0x9b00>
    ab08: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ab0c: 910083ff     	add	sp, sp, #0x20
    ab10: d65f03c0     	ret
    ab14: 00000000     	udf	#0x0
    ab18: d53800a0     	mrs	x0, MPIDR_EL1
    ab1c: d5033fdf     	isb
    ab20: d65f03c0     	ret
    ab24: d538c000     	mrs	x0, VBAR_EL1
    ab28: d5033fdf     	isb
    ab2c: d65f03c0     	ret
    ab30: d538d080     	mrs	x0, TPIDR_EL1
    ab34: d5033fdf     	isb
    ab38: d65f03c0     	ret
    ab3c: d5382000     	mrs	x0, TTBR0_EL1
    ab40: d5033fdf     	isb
    ab44: d65f03c0     	ret
    ab48: d5382040     	mrs	x0, TCR_EL1
    ab4c: d5033fdf     	isb
    ab50: d65f03c0     	ret
    ab54: d538a200     	mrs	x0, MAIR_EL1
    ab58: d5033fdf     	isb
    ab5c: d65f03c0     	ret
    ab60: d5381040     	mrs	x0, CPACR_EL1
    ab64: d5033fdf     	isb
    ab68: d65f03c0     	ret
    ab6c: d5381000     	mrs	x0, SCTLR_EL1
    ab70: d5033fdf     	isb
    ab74: d65f03c0     	ret
    ab78: d53be300     	mrs	x0, CNTV_TVAL_EL0
    ab7c: d5033fdf     	isb
    ab80: d65f03c0     	ret
    ab84: d53be340     	mrs	x0, CNTV_CVAL_EL0
    ab88: d5033fdf     	isb
    ab8c: d65f03c0     	ret
    ab90: d53be320     	mrs	x0, CNTV_CTL_EL0
    ab94: d5033fdf     	isb
    ab98: d65f03c0     	ret
    ab9c: d538c100     	mrs	x0, ISR_EL1
    aba0: d5033fdf     	isb
    aba4: d65f03c0     	ret
    aba8: f101003f     	cmp	x1, #0x40
    abac: 54000042     	b.hs	0xabb4 <.text+0x9bb4>
    abb0: 140000c0     	b	0xaeb0 <.text+0x9eb0>
    abb4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    abb8: 910003fd     	mov	x29, sp
    abbc: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    abc0: b0000022     	adrp	x2, 0xf000 <.text+0xe000>
    abc4: 913dc000     	add	x0, x0, #0xf70
    abc8: 52800421     	mov	w1, #0x21               // =33
    abcc: 913df042     	add	x2, x2, #0xf7c
    abd0: 97ffdc0a     	bl	0x1bf8 <.text+0xbf8>
    abd4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    abd8: 14000000     	b	0xabd8 <.text+0x9bd8>
    abdc: 34000041     	cbz	w1, 0xabe4 <.text+0x9be4>
    abe0: 140000b6     	b	0xaeb8 <.text+0x9eb8>
    abe4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    abe8: 910003fd     	mov	x29, sp
    abec: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    abf0: b0000022     	adrp	x2, 0xf000 <.text+0xe000>
    abf4: 913e1c00     	add	x0, x0, #0xf87
    abf8: 528004c1     	mov	w1, #0x26               // =38
    abfc: 913e7042     	add	x2, x2, #0xf9c
    ac00: 97ffdbfe     	bl	0x1bf8 <.text+0xbf8>
    ac04: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    ac08: 14000000     	b	0xac08 <.text+0x9c08>
    ac0c: d10083ff     	sub	sp, sp, #0x20
    ac10: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ac14: 910043fd     	add	x29, sp, #0x10
    ac18: 97ffffb0     	bl	0xaad8 <.text+0x9ad8>
    ac1c: 97ffff6d     	bl	0xa9d0 <.text+0x99d0>
    ac20: f90007ff     	str	xzr, [sp, #0x8]
    ac24: f94007e8     	ldr	x8, [sp, #0x8]
    ac28: b5000068     	cbnz	x8, 0xac34 <.text+0x9c34>
    ac2c: 940000b3     	bl	0xaef8 <.text+0x9ef8>
    ac30: 17fffffd     	b	0xac24 <.text+0x9c24>
    ac34: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ac38: 910083ff     	add	sp, sp, #0x20
    ac3c: d65f03c0     	ret
    ac40: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    ac44: 910003fd     	mov	x29, sp
    ac48: 370001c0     	tbnz	w0, #0x0, 0xac80 <.text+0x9c80>
    ac4c: aa1f03e8     	mov	x8, xzr
    ac50: b40002c0     	cbz	x0, 0xaca8 <.text+0x9ca8>
    ac54: b40002a1     	cbz	x1, 0xaca8 <.text+0x9ca8>
    ac58: 79400008     	ldrh	w8, [x0]
    ac5c: 34000208     	cbz	w8, 0xac9c <.text+0x9c9c>
    ac60: 52800028     	mov	w8, #0x1                // =1
    ac64: eb08003f     	cmp	x1, x8
    ac68: 540001e0     	b.eq	0xaca4 <.text+0x9ca4>
    ac6c: 78687809     	ldrh	w9, [x0, x8, lsl #1]
    ac70: 91000508     	add	x8, x8, #0x1
    ac74: 35ffff89     	cbnz	w9, 0xac64 <.text+0x9c64>
    ac78: d1000508     	sub	x8, x8, #0x1
    ac7c: 1400000b     	b	0xaca8 <.text+0x9ca8>
    ac80: b0000020     	adrp	x0, 0xf000 <.text+0xe000>
    ac84: b0000022     	adrp	x2, 0xf000 <.text+0xe000>
    ac88: 913ea400     	add	x0, x0, #0xfa9
    ac8c: 913ed842     	add	x2, x2, #0xfb6
    ac90: 52800fc1     	mov	w1, #0x7e               // =126
    ac94: 97ffdbd9     	bl	0x1bf8 <.text+0xbf8>
    ac98: 14000000     	b	0xac98 <.text+0x9c98>
    ac9c: aa1f03e8     	mov	x8, xzr
    aca0: 14000002     	b	0xaca8 <.text+0x9ca8>
    aca4: aa0103e8     	mov	x8, x1
    aca8: aa0803e0     	mov	x0, x8
    acac: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    acb0: d65f03c0     	ret
    acb4: aa1f03e8     	mov	x8, xzr
    acb8: b40001e0     	cbz	x0, 0xacf4 <.text+0x9cf4>
    acbc: b40001c1     	cbz	x1, 0xacf4 <.text+0x9cf4>
    acc0: 39400008     	ldrb	w8, [x0]
    acc4: 34000128     	cbz	w8, 0xace8 <.text+0x9ce8>
    acc8: 52800028     	mov	w8, #0x1                // =1
    accc: eb08003f     	cmp	x1, x8
    acd0: 54000100     	b.eq	0xacf0 <.text+0x9cf0>
    acd4: 38686809     	ldrb	w9, [x0, x8]
    acd8: 91000508     	add	x8, x8, #0x1
    acdc: 35ffff89     	cbnz	w9, 0xaccc <.text+0x9ccc>
    ace0: d1000508     	sub	x8, x8, #0x1
    ace4: 14000004     	b	0xacf4 <.text+0x9cf4>
    ace8: aa1f03e8     	mov	x8, xzr
    acec: 14000002     	b	0xacf4 <.text+0x9cf4>
    acf0: aa0103e8     	mov	x8, x1
    acf4: aa0803e0     	mov	x0, x8
    acf8: d65f03c0     	ret
    acfc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    ad00: 910003fd     	mov	x29, sp
    ad04: b40001e0     	cbz	x0, 0xad40 <.text+0x9d40>
    ad08: 39400008     	ldrb	w8, [x0]
    ad0c: 34000288     	cbz	w8, 0xad5c <.text+0x9d5c>
    ad10: f0000009     	adrp	x9, 0xd000 <.text+0xc000>
    ad14: aa1f03e8     	mov	x8, xzr
    ad18: 9100040a     	add	x10, x0, #0x1
    ad1c: b94bb929     	ldr	w9, [x9, #0xbb8]
    ad20: 34000069     	cbz	w9, 0xad2c <.text+0x9d2c>
    ad24: eb09011f     	cmp	x8, x9
    ad28: 54000202     	b.hs	0xad68 <.text+0x9d68>
    ad2c: 91000500     	add	x0, x8, #0x1
    ad30: 3868694b     	ldrb	w11, [x10, x8]
    ad34: aa0003e8     	mov	x8, x0
    ad38: 35ffff4b     	cbnz	w11, 0xad20 <.text+0x9d20>
    ad3c: 14000009     	b	0xad60 <.text+0x9d60>
    ad40: d0000020     	adrp	x0, 0x10000 <.text+0xf000>
    ad44: d0000022     	adrp	x2, 0x10000 <.text+0xf000>
    ad48: 9101ec00     	add	x0, x0, #0x7b
    ad4c: 52804e61     	mov	w1, #0x273              // =627
    ad50: 91021042     	add	x2, x2, #0x84
    ad54: 97ffdba9     	bl	0x1bf8 <.text+0xbf8>
    ad58: 14000000     	b	0xad58 <.text+0x9d58>
    ad5c: aa1f03e0     	mov	x0, xzr
    ad60: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    ad64: d65f03c0     	ret
    ad68: d0000020     	adrp	x0, 0x10000 <.text+0xf000>
    ad6c: d0000022     	adrp	x2, 0x10000 <.text+0xf000>
    ad70: 9101ec00     	add	x0, x0, #0x7b
    ad74: 52804f61     	mov	w1, #0x27b              // =635
    ad78: 9105e442     	add	x2, x2, #0x179
    ad7c: 97ffdb9f     	bl	0x1bf8 <.text+0xbf8>
    ad80: 14000000     	b	0xad80 <.text+0x9d80>
    ad84: d10083ff     	sub	sp, sp, #0x20
    ad88: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ad8c: 910043fd     	add	x29, sp, #0x10
    ad90: b4000160     	cbz	x0, 0xadbc <.text+0x9dbc>
    ad94: 39400008     	ldrb	w8, [x0]
    ad98: 381fc3a8     	sturb	w8, [x29, #-0x4]
    ad9c: 39400408     	ldrb	w8, [x0, #0x1]
    ada0: 390023e8     	strb	w8, [sp, #0x8]
    ada4: 385fc3a0     	ldurb	w0, [x29, #-0x4]
    ada8: 394023e8     	ldrb	w8, [sp, #0x8]
    adac: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    adb0: 33185d00     	bfi	w0, w8, #8, #24
    adb4: 910083ff     	add	sp, sp, #0x20
    adb8: d65f03c0     	ret
    adbc: d0000020     	adrp	x0, 0x10000 <.text+0xf000>
    adc0: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    adc4: 910c0400     	add	x0, x0, #0x301
    adc8: 52800481     	mov	w1, #0x24               // =36
    adcc: 91308042     	add	x2, x2, #0xc20
    add0: 97ffdb8a     	bl	0x1bf8 <.text+0xbf8>
    add4: 14000000     	b	0xadd4 <.text+0x9dd4>
    add8: d10083ff     	sub	sp, sp, #0x20
    addc: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ade0: 910043fd     	add	x29, sp, #0x10
    ade4: b4000280     	cbz	x0, 0xae34 <.text+0x9e34>
    ade8: 39400008     	ldrb	w8, [x0]
    adec: 390013e8     	strb	w8, [sp, #0x4]
    adf0: 39400408     	ldrb	w8, [x0, #0x1]
    adf4: 390003e8     	strb	w8, [sp]
    adf8: 394013e8     	ldrb	w8, [sp, #0x4]
    adfc: 394003e9     	ldrb	w9, [sp]
    ae00: 3940080a     	ldrb	w10, [x0, #0x2]
    ae04: 33181d28     	bfi	w8, w9, #8, #8
    ae08: 381fc3aa     	sturb	w10, [x29, #-0x4]
    ae0c: 39400c0a     	ldrb	w10, [x0, #0x3]
    ae10: 390023ea     	strb	w10, [sp, #0x8]
    ae14: 385fc3aa     	ldurb	w10, [x29, #-0x4]
    ae18: 394023eb     	ldrb	w11, [sp, #0x8]
    ae1c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ae20: 33101d48     	bfi	w8, w10, #16, #8
    ae24: 33081d68     	bfi	w8, w11, #24, #8
    ae28: 2a0803e0     	mov	w0, w8
    ae2c: 910083ff     	add	sp, sp, #0x20
    ae30: d65f03c0     	ret
    ae34: d0000020     	adrp	x0, 0x10000 <.text+0xf000>
    ae38: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    ae3c: 910c0400     	add	x0, x0, #0x301
    ae40: 52801301     	mov	w1, #0x98               // =152
    ae44: 91308042     	add	x2, x2, #0xc20
    ae48: 97ffdb6c     	bl	0x1bf8 <.text+0xbf8>
    ae4c: 14000000     	b	0xae4c <.text+0x9e4c>
    ae50: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ae54: a9014ff4     	stp	x20, x19, [sp, #0x10]
    ae58: 910003fd     	mov	x29, sp
    ae5c: b40001c0     	cbz	x0, 0xae94 <.text+0x9e94>
    ae60: aa0003f3     	mov	x19, x0
    ae64: 97ffffdd     	bl	0xadd8 <.text+0x9dd8>
    ae68: 2a0003f4     	mov	w20, w0
    ae6c: 91001260     	add	x0, x19, #0x4
    ae70: 97ffffda     	bl	0xadd8 <.text+0x9dd8>
    ae74: 2a0003e0     	mov	w0, w0
    ae78: 52800401     	mov	w1, #0x20               // =32
    ae7c: 2a1403f3     	mov	w19, w20
    ae80: 97ffff4a     	bl	0xaba8 <.text+0x9ba8>
    ae84: aa130000     	orr	x0, x0, x19
    ae88: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    ae8c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ae90: d65f03c0     	ret
    ae94: d0000020     	adrp	x0, 0x10000 <.text+0xf000>
    ae98: f0000002     	adrp	x2, 0xd000 <.text+0xc000>
    ae9c: 910c0400     	add	x0, x0, #0x301
    aea0: 52801a61     	mov	w1, #0xd3               // =211
    aea4: 91308042     	add	x2, x2, #0xc20
    aea8: 97ffdb54     	bl	0x1bf8 <.text+0xbf8>
    aeac: 14000000     	b	0xaeac <.text+0x9eac>
    aeb0: 9ac12000     	lsl	x0, x0, x1
    aeb4: d65f03c0     	ret
    aeb8: b40000a2     	cbz	x2, 0xaecc <.text+0x9ecc>
    aebc: 2a0103e8     	mov	w8, w1
    aec0: 9ac80808     	udiv	x8, x0, x8
    aec4: 1b018108     	msub	w8, w8, w1, w0
    aec8: b9000048     	str	w8, [x2]
    aecc: 2a0103e8     	mov	w8, w1
    aed0: 9ac80800     	udiv	x0, x0, x8
    aed4: d65f03c0     	ret
		...
    aee0: d280001d     	mov	x29, #0x0               // =0
    aee4: aa0003fe     	mov	x30, x0
    aee8: 9100007f     	mov	sp, x3
    aeec: aa0103e0     	mov	x0, x1
    aef0: aa0203e1     	mov	x1, x2
    aef4: d65f03c0     	ret
    aef8: d503201f     	nop
    aefc: d503201f     	nop
    af00: d503201f     	nop
    af04: d503201f     	nop
    af08: d503201f     	nop
    af0c: d65f03c0     	ret
    af10: d100c3ff     	sub	sp, sp, #0x30
    af14: a9027bfd     	stp	x29, x30, [sp, #0x20]
    af18: 910083fd     	add	x29, sp, #0x20
    af1c: aa0203e8     	mov	x8, x2
    af20: 910003e4     	mov	x4, sp
    af24: a9402869     	ldp	x9, x10, [x3]
    af28: aa1f03e2     	mov	x2, xzr
    af2c: aa1f03e5     	mov	x5, xzr
    af30: a941306b     	ldp	x11, x12, [x3, #0x10]
    af34: aa0803e3     	mov	x3, x8
    af38: a9002be9     	stp	x9, x10, [sp]
    af3c: a90133eb     	stp	x11, x12, [sp, #0x10]
    af40: 94000039     	bl	0xb024 <.text+0xa024>
    af44: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    af48: 9100c3ff     	add	sp, sp, #0x30
    af4c: d65f03c0     	ret
    af50: d10403ff     	sub	sp, sp, #0x100
    af54: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    af58: 9103c3fd     	add	x29, sp, #0xf0
    af5c: aa0203e8     	mov	x8, x2
    af60: 910003e9     	mov	x9, sp
    af64: 928004ea     	mov	x10, #-0x28             // =-40
    af68: d101a3ab     	sub	x11, x29, #0x68
    af6c: a93993a3     	stp	x3, x4, [x29, #-0x68]
    af70: f2dff00a     	movk	x10, #0xff80, lsl #32
    af74: a93a9ba5     	stp	x5, x6, [x29, #-0x58]
    af78: 91020129     	add	x9, x9, #0x80
    af7c: 9100a16b     	add	x11, x11, #0x28
    af80: 910043ac     	add	x12, x29, #0x10
    af84: d10083a4     	sub	x4, x29, #0x20
    af88: aa1f03e2     	mov	x2, xzr
    af8c: aa0803e3     	mov	x3, x8
    af90: aa1f03e5     	mov	x5, xzr
    af94: f81b83a7     	stur	x7, [x29, #-0x48]
    af98: ad0007e0     	stp	q0, q1, [sp]
    af9c: ad010fe2     	stp	q2, q3, [sp, #0x20]
    afa0: ad0217e4     	stp	q4, q5, [sp, #0x40]
    afa4: ad031fe6     	stp	q6, q7, [sp, #0x60]
    afa8: a93d2ba9     	stp	x9, x10, [x29, #-0x30]
    afac: a93c2fac     	stp	x12, x11, [x29, #-0x40]
    afb0: a93e2fac     	stp	x12, x11, [x29, #-0x20]
    afb4: a93f2ba9     	stp	x9, x10, [x29, #-0x10]
    afb8: 9400001b     	bl	0xb024 <.text+0xa024>
    afbc: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    afc0: 910403ff     	add	sp, sp, #0x100
    afc4: d65f03c0     	ret
    afc8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    afcc: f9000bf5     	str	x21, [sp, #0x10]
    afd0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    afd4: 910003fd     	mov	x29, sp
    afd8: d0000035     	adrp	x21, 0x10000 <.text+0xf000>
    afdc: aa0203f3     	mov	x19, x2
    afe0: aa0003f4     	mov	x20, x0
    afe4: 910d8ab5     	add	x21, x21, #0x362
    afe8: 3900001f     	strb	wzr, [x0]
    afec: 910073a2     	add	x2, x29, #0x1c
    aff0: aa0103e0     	mov	x0, x1
    aff4: 2a1303e1     	mov	w1, w19
    aff8: 97fffef9     	bl	0xabdc <.text+0x9bdc>
    affc: b9401fa8     	ldr	w8, [x29, #0x1c]
    b000: aa0003e1     	mov	x1, x0
    b004: 38686aa8     	ldrb	w8, [x21, x8]
    b008: 38001e88     	strb	w8, [x20, #0x1]!
    b00c: b5ffff00     	cbnz	x0, 0xafec <.text+0x9fec>
    b010: aa1403e0     	mov	x0, x20
    b014: f9400bf5     	ldr	x21, [sp, #0x10]
    b018: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    b01c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    b020: d65f03c0     	ret
    b024: d104c3ff     	sub	sp, sp, #0x130
    b028: a90d7bfd     	stp	x29, x30, [sp, #0xd0]
    b02c: a90e6ffc     	stp	x28, x27, [sp, #0xe0]
    b030: a90f67fa     	stp	x26, x25, [sp, #0xf0]
    b034: a9105ff8     	stp	x24, x23, [sp, #0x100]
    b038: a91157f6     	stp	x22, x21, [sp, #0x110]
    b03c: a9124ff4     	stp	x20, x19, [sp, #0x120]
    b040: 910343fd     	add	x29, sp, #0xd0
    b044: d0000028     	adrp	x8, 0x11000
    b048: aa0503f8     	mov	x24, x5
    b04c: aa0403e5     	mov	x5, x4
    b050: aa0103f5     	mov	x21, x1
    b054: aa0303fa     	mov	x26, x3
    b058: aa0203f3     	mov	x19, x2
    b05c: f9400108     	ldr	x8, [x8]
    b060: aa0003f6     	mov	x22, x0
    b064: f81f03a8     	stur	x8, [x29, #-0x10]
    b068: b4000141     	cbz	x1, 0xb090 <.text+0xa090>
    b06c: b5000156     	cbnz	x22, 0xb094 <.text+0xa094>
    b070: 37680133     	tbnz	w19, #0xd, 0xb094 <.text+0xa094>
    b074: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b078: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b07c: 911af400     	add	x0, x0, #0x6bd
    b080: 52804961     	mov	w1, #0x24b              // =587
    b084: 911cd842     	add	x2, x2, #0x736
    b088: 97ffdadc     	bl	0x1bf8 <.text+0xbf8>
    b08c: 14000000     	b	0xb08c <.text+0xa08c>
    b090: 36680133     	tbz	w19, #0xd, 0xb0b4 <.text+0xa0b4>
    b094: b500011a     	cbnz	x26, 0xb0b4 <.text+0xa0b4>
    b098: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b09c: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b0a0: 911af400     	add	x0, x0, #0x6bd
    b0a4: 52804a61     	mov	w1, #0x253              // =595
    b0a8: 9121f442     	add	x2, x2, #0x87d
    b0ac: 97ffdad3     	bl	0x1bf8 <.text+0xbf8>
    b0b0: 14000000     	b	0xb0b0 <.text+0xa0b0>
    b0b4: 373001d3     	tbnz	w19, #0x6, 0xb0ec <.text+0xa0ec>
    b0b8: d0000008     	adrp	x8, 0xd000 <.text+0xc000>
    b0bc: 52800031     	mov	w17, #0x1               // =1
    b0c0: b94bb908     	ldr	w8, [x8, #0xbb8]
    b0c4: 340002e8     	cbz	w8, 0xb120 <.text+0xa120>
    b0c8: eb15011f     	cmp	x8, x21
    b0cc: 540002a2     	b.hs	0xb120 <.text+0xa120>
    b0d0: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b0d4: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b0d8: 911af400     	add	x0, x0, #0x6bd
    b0dc: 52804c41     	mov	w1, #0x262              // =610
    b0e0: 911d3c42     	add	x2, x2, #0x74f
    b0e4: 97ffdac5     	bl	0x1bf8 <.text+0xbf8>
    b0e8: 14000000     	b	0xb0e8 <.text+0xa0e8>
    b0ec: d0000008     	adrp	x8, 0xd000 <.text+0xc000>
    b0f0: 52800051     	mov	w17, #0x2               // =2
    b0f4: b94bbd08     	ldr	w8, [x8, #0xbbc]
    b0f8: 34000148     	cbz	w8, 0xb120 <.text+0xa120>
    b0fc: eb15011f     	cmp	x8, x21
    b100: 54000102     	b.hs	0xb120 <.text+0xa120>
    b104: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b108: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b10c: 911af400     	add	x0, x0, #0x6bd
    b110: 52804b81     	mov	w1, #0x25c              // =604
    b114: 91225842     	add	x2, x2, #0x896
    b118: 97ffdab8     	bl	0x1bf8 <.text+0xbf8>
    b11c: 14000000     	b	0xb11c <.text+0xa11c>
    b120: f81a03b1     	stur	x17, [x29, #-0x60]
    b124: f90037e5     	str	x5, [sp, #0x68]
    b128: 37400233     	tbnz	w19, #0x8, 0xb16c <.text+0xa16c>
    b12c: d0000008     	adrp	x8, 0xd000 <.text+0xc000>
    b130: b94bb914     	ldr	w20, [x8, #0xbb8]
    b134: 340003d4     	cbz	w20, 0xb1ac <.text+0xa1ac>
    b138: 11000697     	add	w23, w20, #0x1
    b13c: aa1a03e0     	mov	x0, x26
    b140: aa1703e1     	mov	x1, x23
    b144: 97fffedc     	bl	0xacb4 <.text+0x9cb4>
    b148: eb14001f     	cmp	x0, x20
    b14c: 54007649     	b.ls	0xc014 <.text+0xb014>
    b150: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b154: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b158: 911af400     	add	x0, x0, #0x6bd
    b15c: 52804ea1     	mov	w1, #0x275              // =629
    b160: 91259442     	add	x2, x2, #0x965
    b164: 97ffdaa5     	bl	0x1bf8 <.text+0xbf8>
    b168: 14000000     	b	0xb168 <.text+0xa168>
    b16c: d0000008     	adrp	x8, 0xd000 <.text+0xc000>
    b170: b94bbd14     	ldr	w20, [x8, #0xbbc]
    b174: 340002d4     	cbz	w20, 0xb1cc <.text+0xa1cc>
    b178: 11000697     	add	w23, w20, #0x1
    b17c: aa1a03e0     	mov	x0, x26
    b180: aa1703e1     	mov	x1, x23
    b184: 97fffeaf     	bl	0xac40 <.text+0x9c40>
    b188: eb14001f     	cmp	x0, x20
    b18c: 54007549     	b.ls	0xc034 <.text+0xb034>
    b190: b0000020     	adrp	x0, 0x10000 <.text+0xf000>
    b194: b0000022     	adrp	x2, 0x10000 <.text+0xf000>
    b198: 911af400     	add	x0, x0, #0x6bd
    b19c: 52804dc1     	mov	w1, #0x26e              // =622
    b1a0: 91236442     	add	x2, x2, #0x8d9
    b1a4: 97ffda95     	bl	0x1bf8 <.text+0xbf8>
    b1a8: 14000000     	b	0xb1a8 <.text+0xa1a8>
    b1ac: 52801ff7     	mov	w23, #0xff              // =255
    b1b0: 5280003b     	mov	w27, #0x1               // =1
    b1b4: 37680133     	tbnz	w19, #0xd, 0xb1d8 <.text+0xa1d8>
    b1b8: b4007495     	cbz	x21, 0xc048 <.text+0xb048>
    b1bc: b5000176     	cbnz	x22, 0xb1e8 <.text+0xa1e8>
    b1c0: aa1f03f4     	mov	x20, xzr
    b1c4: aa1f03e0     	mov	x0, xzr
    b1c8: 1400000b     	b	0xb1f4 <.text+0xa1f4>
    b1cc: 529ffff7     	mov	w23, #0xffff            // =65535
    b1d0: 5280005b     	mov	w27, #0x2               // =2
    b1d4: 366fff33     	tbz	w19, #0xd, 0xb1b8 <.text+0xa1b8>
    b1d8: aa1f03f4     	mov	x20, xzr
    b1dc: aa1f03e0     	mov	x0, xzr
    b1e0: b40000b6     	cbz	x22, 0xb1f4 <.text+0xa1f4>
    b1e4: b4000095     	cbz	x21, 0xb1f4 <.text+0xa1f4>
    b1e8: d10006a8     	sub	x8, x21, #0x1
    b1ec: aa1603f4     	mov	x20, x22
    b1f0: 9b085a20     	madd	x0, x17, x8, x22
    b1f4: 39400348     	ldrb	w8, [x26]
    b1f8: 37400073     	tbnz	w19, #0x8, 0xb204 <.text+0xa204>
    b1fc: aa1f03e9     	mov	x9, xzr
    b200: 14000003     	b	0xb20c <.text+0xa20c>
    b204: 39400749     	ldrb	w9, [x26, #0x1]
    b208: d378dd29     	lsl	x9, x9, #8
    b20c: 2a080128     	orr	w8, w9, w8
    b210: f90023f4     	str	x20, [sp, #0x40]
    b214: ea170108     	ands	x8, x8, x23
    b218: f81c03a8     	stur	x8, [x29, #-0x40]
    b21c: 54006dc0     	b.eq	0xbfd4 <.text+0xafd4>
    b220: b000002e     	adrp	x14, 0x10000 <.text+0xf000>
    b224: aa1f03e1     	mov	x1, xzr
    b228: 52842802     	mov	w2, #0x2140             // =8512
    b22c: 5280003e     	mov	w30, #0x1               // =1
    b230: 52804024     	mov	w4, #0x201              // =513
    b234: 52800159     	mov	w25, #0xa               // =10
    b238: 1280000d     	mov	w13, #-0x1              // =-1
    b23c: aa1303f5     	mov	x21, x19
    b240: 910c39ce     	add	x14, x14, #0x30e
    b244: d37ffb76     	lsl	x22, x27, #1
    b248: f81a83b8     	stur	x24, [x29, #-0x58]
    b24c: f9002be0     	str	x0, [sp, #0x50]
    b250: b4000074     	cbz	x20, 0xb25c <.text+0xa25c>
    b254: eb00029f     	cmp	x20, x0
    b258: 54006c22     	b.hs	0xbfdc <.text+0xafdc>
    b25c: 8a0202b5     	and	x21, x21, x2
    b260: 12003d08     	and	w8, w8, #0xffff
    b264: 7100291f     	cmp	w8, #0xa
    b268: 54000f80     	b.eq	0xb458 <.text+0xa458>
    b26c: 7100351f     	cmp	w8, #0xd
    b270: 54000fc0     	b.eq	0xb468 <.text+0xa468>
    b274: 7100951f     	cmp	w8, #0x25
    b278: 54001001     	b.ne	0xb478 <.text+0xa478>
    b27c: f85a83a9     	ldur	x9, [x29, #-0x58]
    b280: aa1f03fc     	mov	x28, xzr
    b284: aa1f03ef     	mov	x15, xzr
    b288: 52800023     	mov	w3, #0x1                // =1
    b28c: 8b1b0358     	add	x24, x26, x27
    b290: 39400308     	ldrb	w8, [x24]
    b294: 37400073     	tbnz	w19, #0x8, 0xb2a0 <.text+0xa2a0>
    b298: aa1f03ea     	mov	x10, xzr
    b29c: 14000003     	b	0xb2a8 <.text+0xa2a8>
    b2a0: 3940070a     	ldrb	w10, [x24, #0x1]
    b2a4: d378dd4a     	lsl	x10, x10, #8
    b2a8: 2a080148     	orr	w8, w10, w8
    b2ac: 8a170108     	and	x8, x8, x23
    b2b0: 7100a51f     	cmp	w8, #0x29
    b2b4: f81c03a8     	stur	x8, [x29, #-0x40]
    b2b8: 5400048d     	b.le	0xb348 <.text+0xa348>
    b2bc: 5100a90a     	sub	w10, w8, #0x2a
    b2c0: 7100895f     	cmp	w10, #0x22
    b2c4: 540004c8     	b.hi	0xb35c <.text+0xa35c>
    b2c8: 1000008b     	adr	x11, 0xb2d8 <.text+0xa2d8>
    b2cc: 386a69cc     	ldrb	w12, [x14, x10]
    b2d0: 8b0c096b     	add	x11, x11, x12, lsl #2
    b2d4: d61f0160     	br	x11
    b2d8: d100c10a     	sub	x10, x8, #0x30
    b2dc: f100255f     	cmp	x10, #0x9
    b2e0: 54000268     	b.hi	0xb32c <.text+0xa32c>
    b2e4: aa1f03fc     	mov	x28, xzr
    b2e8: 9b192388     	madd	x8, x28, x25, x8
    b2ec: d100c11c     	sub	x28, x8, #0x30
    b2f0: 37400073     	tbnz	w19, #0x8, 0xb2fc <.text+0xa2fc>
    b2f4: aa1f03e8     	mov	x8, xzr
    b2f8: 14000004     	b	0xb308 <.text+0xa308>
    b2fc: 8b160348     	add	x8, x26, x22
    b300: 39400508     	ldrb	w8, [x8, #0x1]
    b304: d378dd08     	lsl	x8, x8, #8
    b308: 38766b4a     	ldrb	w10, [x26, x22]
    b30c: 8b1b035a     	add	x26, x26, x27
    b310: 2a0a0108     	orr	w8, w8, w10
    b314: 8a170108     	and	x8, x8, x23
    b318: d100c10a     	sub	x10, x8, #0x30
    b31c: f100295f     	cmp	x10, #0xa
    b320: f81c03a8     	stur	x8, [x29, #-0x40]
    b324: 54fffe23     	b.lo	0xb2e8 <.text+0xa2e8>
    b328: 14000002     	b	0xb330 <.text+0xa330>
    b32c: aa1f03fc     	mov	x28, xzr
    b330: b27702a8     	orr	x8, x21, #0x200
    b334: 721502bf     	tst	w21, #0x800
    b338: 9a8812b5     	csel	x21, x21, x8, ne
    b33c: 9a831383     	csel	x3, x28, x3, ne
    b340: 9a9c11ef     	csel	x15, x15, x28, ne
    b344: 17ffffd2     	b	0xb28c <.text+0xa28c>
    b348: 7100811f     	cmp	w8, #0x20
    b34c: 54000ac1     	b.ne	0xb4a4 <.text+0xa4a4>
    b350: b27e02b5     	orr	x21, x21, #0x4
    b354: aa1803fa     	mov	x26, x24
    b358: 17ffffcd     	b	0xb28c <.text+0xa28c>
    b35c: 7101b11f     	cmp	w8, #0x6c
    b360: 54000a81     	b.ne	0xb4b0 <.text+0xa4b0>
    b364: b27c02b5     	orr	x21, x21, #0x10
    b368: aa1803fa     	mov	x26, x24
    b36c: 17ffffc8     	b	0xb28c <.text+0xa28c>
    b370: 375802d5     	tbnz	w21, #0xb, 0xb3c8 <.text+0xa3c8>
    b374: b27702b5     	orr	x21, x21, #0x200
    b378: b4000309     	cbz	x9, 0xb3d8 <.text+0xa3d8>
    b37c: f840852f     	ldr	x15, [x9], #0x8
    b380: aa1803fa     	mov	x26, x24
    b384: 17ffffc2     	b	0xb28c <.text+0xa28c>
    b388: b27f02b5     	orr	x21, x21, #0x2
    b38c: aa1803fa     	mov	x26, x24
    b390: 17ffffbf     	b	0xb28c <.text+0xa28c>
    b394: b27d02b5     	orr	x21, x21, #0x8
    b398: aa1803fa     	mov	x26, x24
    b39c: 17ffffbc     	b	0xb28c <.text+0xa28c>
    b3a0: b24002b5     	orr	x21, x21, #0x1
    b3a4: aa1803fa     	mov	x26, x24
    b3a8: 17ffffb9     	b	0xb28c <.text+0xa28c>
    b3ac: b27502b5     	orr	x21, x21, #0x800
    b3b0: aa1803fa     	mov	x26, x24
    b3b4: 17ffffb6     	b	0xb28c <.text+0xa28c>
    b3b8: 4a5519aa     	eor	w10, w13, w21, lsr #6
    b3bc: 927b014a     	and	x10, x10, #0x20
    b3c0: aa150155     	orr	x21, x10, x21
    b3c4: 17ffffc5     	b	0xb2d8 <.text+0xa2d8>
    b3c8: b40001a9     	cbz	x9, 0xb3fc <.text+0xa3fc>
    b3cc: f8408523     	ldr	x3, [x9], #0x8
    b3d0: aa1803fa     	mov	x26, x24
    b3d4: 17ffffae     	b	0xb28c <.text+0xa28c>
    b3d8: b98018a8     	ldrsw	x8, [x5, #0x18]
    b3dc: 36f80228     	tbz	w8, #0x1f, 0xb420 <.text+0xa420>
    b3e0: 11002109     	add	w9, w8, #0x8
    b3e4: 3100211f     	cmn	w8, #0x8
    b3e8: b90018a9     	str	w9, [x5, #0x18]
    b3ec: 540001a8     	b.hi	0xb420 <.text+0xa420>
    b3f0: f94004a9     	ldr	x9, [x5, #0x8]
    b3f4: 8b080128     	add	x8, x9, x8
    b3f8: 1400000d     	b	0xb42c <.text+0xa42c>
    b3fc: b98018a8     	ldrsw	x8, [x5, #0x18]
    b400: 36f801e8     	tbz	w8, #0x1f, 0xb43c <.text+0xa43c>
    b404: 11002109     	add	w9, w8, #0x8
    b408: 3100211f     	cmn	w8, #0x8
    b40c: b90018a9     	str	w9, [x5, #0x18]
    b410: 54000168     	b.hi	0xb43c <.text+0xa43c>
    b414: f94004a9     	ldr	x9, [x5, #0x8]
    b418: 8b080128     	add	x8, x9, x8
    b41c: 1400000b     	b	0xb448 <.text+0xa448>
    b420: f94000a8     	ldr	x8, [x5]
    b424: 91002109     	add	x9, x8, #0x8
    b428: f90000a9     	str	x9, [x5]
    b42c: f940010f     	ldr	x15, [x8]
    b430: aa1f03e9     	mov	x9, xzr
    b434: aa1803fa     	mov	x26, x24
    b438: 17ffff95     	b	0xb28c <.text+0xa28c>
    b43c: f94000a8     	ldr	x8, [x5]
    b440: 91002109     	add	x9, x8, #0x8
    b444: f90000a9     	str	x9, [x5]
    b448: f9400103     	ldr	x3, [x8]
    b44c: aa1f03e9     	mov	x9, xzr
    b450: aa1803fa     	mov	x26, x24
    b454: 17ffff8e     	b	0xb28c <.text+0xa28c>
    b458: 8b1b0349     	add	x9, x26, x27
    b45c: 374004d3     	tbnz	w19, #0x8, 0xb4f4 <.text+0xa4f4>
    b460: aa1f03ea     	mov	x10, xzr
    b464: 14000026     	b	0xb4fc <.text+0xa4fc>
    b468: 8b1b0349     	add	x9, x26, x27
    b46c: 37400653     	tbnz	w19, #0x8, 0xb534 <.text+0xa534>
    b470: aa1f03ea     	mov	x10, xzr
    b474: 14000032     	b	0xb53c <.text+0xa53c>
    b478: aa1f03ef     	mov	x15, xzr
    b47c: aa1f03fc     	mov	x28, xzr
    b480: 2a1f03e6     	mov	w6, wzr
    b484: aa1f03e8     	mov	x8, xzr
    b488: d10103ac     	sub	x12, x29, #0x40
    b48c: b27602b5     	orr	x21, x21, #0x400
    b490: 52800023     	mov	w3, #0x1                // =1
    b494: aa1a03f8     	mov	x24, x26
    b498: b81b43bf     	stur	wzr, [x29, #-0x4c]
    b49c: 5280002d     	mov	w13, #0x1               // =1
    b4a0: 14000039     	b	0xb584 <.text+0xa584>
    b4a4: 35000068     	cbnz	w8, 0xb4b0 <.text+0xa4b0>
    b4a8: aa1f03e3     	mov	x3, xzr
    b4ac: aa1a03f8     	mov	x24, x26
    b4b0: 71015d1f     	cmp	w8, #0x57
    b4b4: 540020cd     	b.le	0xb8cc <.text+0xa8cc>
    b4b8: 5101850a     	sub	w10, w8, #0x61
    b4bc: 52800410     	mov	w16, #0x20              // =32
    b4c0: 5280061a     	mov	w26, #0x30              // =48
    b4c4: 71005d5f     	cmp	w10, #0x17
    b4c8: 54002468     	b.hi	0xb954 <.text+0xa954>
    b4cc: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    b4d0: 910cc98c     	add	x12, x12, #0x332
    b4d4: 10000088     	adr	x8, 0xb4e4 <.text+0xa4e4>
    b4d8: 786a798b     	ldrh	w11, [x12, x10, lsl #1]
    b4dc: 8b0b0908     	add	x8, x8, x11, lsl #2
    b4e0: d61f0100     	br	x8
    b4e4: b4003ec9     	cbz	x9, 0xbcbc <.text+0xacbc>
    b4e8: 91002128     	add	x8, x9, #0x8
    b4ec: f81a83a8     	stur	x8, [x29, #-0x58]
    b4f0: 1400021b     	b	0xbd5c <.text+0xad5c>
    b4f4: 39400528     	ldrb	w8, [x9, #0x1]
    b4f8: d378dd0a     	lsl	x10, x8, #8
    b4fc: 3940012b     	ldrb	w11, [x9]
    b500: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    b504: aa1f03ef     	mov	x15, xzr
    b508: aa1f03fc     	mov	x28, xzr
    b50c: 2a1f03e6     	mov	w6, wzr
    b510: aa1f03e8     	mov	x8, xzr
    b514: 52800023     	mov	w3, #0x1                // =1
    b518: 9129798c     	add	x12, x12, #0xa5e
    b51c: 2a0b014a     	orr	w10, w10, w11
    b520: b81b43bf     	stur	wzr, [x29, #-0x4c]
    b524: 8a17014a     	and	x10, x10, x23
    b528: f100355f     	cmp	x10, #0xd
    b52c: 9a9a0138     	csel	x24, x9, x26, eq
    b530: 14000013     	b	0xb57c <.text+0xa57c>
    b534: 39400528     	ldrb	w8, [x9, #0x1]
    b538: d378dd0a     	lsl	x10, x8, #8
    b53c: 3940012b     	ldrb	w11, [x9]
    b540: aa1f03ef     	mov	x15, xzr
    b544: aa1f03fc     	mov	x28, xzr
    b548: b81b43bf     	stur	wzr, [x29, #-0x4c]
    b54c: 2a1f03e6     	mov	w6, wzr
    b550: aa1f03e8     	mov	x8, xzr
    b554: 52800023     	mov	w3, #0x1                // =1
    b558: 2a0b014a     	orr	w10, w10, w11
    b55c: b000002b     	adrp	x11, 0x10000 <.text+0xf000>
    b560: 8a17014a     	and	x10, x10, x23
    b564: 9129796b     	add	x11, x11, #0xa5e
    b568: f100295f     	cmp	x10, #0xa
    b56c: 9a9a0138     	csel	x24, x9, x26, eq
    b570: b0000029     	adrp	x9, 0x10000 <.text+0xf000>
    b574: 91298529     	add	x9, x9, #0xa61
    b578: 9a89016c     	csel	x12, x11, x9, eq
    b57c: 5280002d     	mov	w13, #0x1               // =1
    b580: f81c03aa     	stur	x10, [x29, #-0x40]
    b584: 52800410     	mov	w16, #0x20              // =32
    b588: 5280061a     	mov	w26, #0x30              // =48
    b58c: f27602bf     	tst	x21, #0x400
    b590: 529fffe9     	mov	w9, #0xffff             // =65535
    b594: 52801fea     	mov	w10, #0xff              // =255
    b598: 9a890149     	csel	x9, x10, x9, eq
    b59c: 9a9e07ca     	cinc	x10, x30, ne
    b5a0: 37600275     	tbnz	w21, #0xc, 0xb5ec <.text+0xa5ec>
    b5a4: aa1f03fc     	mov	x28, xzr
    b5a8: aa0c03e7     	mov	x7, x12
    b5ac: 9100058b     	add	x11, x12, #0x1
    b5b0: 385ff16c     	ldurb	w12, [x11, #-0x1]
    b5b4: b500008c     	cbnz	x12, 0xb5c4 <.text+0xa5c4>
    b5b8: 36501a55     	tbz	w21, #0xa, 0xb900 <.text+0xa900>
    b5bc: 3940016e     	ldrb	w14, [x11]
    b5c0: 34001a4e     	cbz	w14, 0xb908 <.text+0xa908>
    b5c4: eb03039f     	cmp	x28, x3
    b5c8: 54000043     	b.lo	0xb5d0 <.text+0xa5d0>
    b5cc: 37580195     	tbnz	w21, #0xb, 0xb5fc <.text+0xa5fc>
    b5d0: 3940016e     	ldrb	w14, [x11]
    b5d4: 33185dcc     	bfi	w12, w14, #8, #24
    b5d8: ea09019f     	tst	x12, x9
    b5dc: 54000100     	b.eq	0xb5fc <.text+0xa5fc>
    b5e0: 9100079c     	add	x28, x28, #0x1
    b5e4: 8b0a016b     	add	x11, x11, x10
    b5e8: 17fffff2     	b	0xb5b0 <.text+0xa5b0>
    b5ec: f27602bf     	tst	x21, #0x400
    b5f0: 9280002a     	mov	x10, #-0x2              // =-2
    b5f4: aa0c03e7     	mov	x7, x12
    b5f8: 9a8a154a     	cinc	x10, x10, eq
    b5fc: eb1c007f     	cmp	x3, x28
    b600: 8a0402ac     	and	x12, x21, x4
    b604: 9a9c806b     	csel	x11, x3, x28, hi
    b608: f108019f     	cmp	x12, #0x200
    b60c: 540002a1     	b.ne	0xb660 <.text+0xa660>
    b610: cb0b01ee     	sub	x14, x15, x11
    b614: 9b1105c1     	madd	x1, x14, x17, x1
    b618: 37680255     	tbnz	w21, #0xd, 0xb660 <.text+0xa660>
    b61c: b4000234     	cbz	x20, 0xb660 <.text+0xa660>
    b620: eb00029f     	cmp	x20, x0
    b624: 540001e2     	b.hs	0xb660 <.text+0xa660>
    b628: f10005df     	cmp	x14, #0x1
    b62c: 540001ab     	b.lt	0xb660 <.text+0xa660>
    b630: aa0f03e3     	mov	x3, x15
    b634: 5280002f     	mov	w15, #0x1               // =1
    b638: 39000290     	strb	w16, [x20]
    b63c: 36300053     	tbz	w19, #0x6, 0xb644 <.text+0xa644>
    b640: 3900069f     	strb	wzr, [x20, #0x1]
    b644: 8b110294     	add	x20, x20, x17
    b648: eb0e01ff     	cmp	x15, x14
    b64c: 5400008a     	b.ge	0xb65c <.text+0xa65c>
    b650: 910005ef     	add	x15, x15, #0x1
    b654: eb00029f     	cmp	x20, x0
    b658: 54ffff03     	b.lo	0xb638 <.text+0xa638>
    b65c: aa0303ef     	mov	x15, x3
    b660: 3600040d     	tbz	w13, #0x0, 0xb6e0 <.text+0xa6e0>
    b664: cb1c016d     	sub	x13, x11, x28
    b668: 37680215     	tbnz	w21, #0xd, 0xb6a8 <.text+0xa6a8>
    b66c: b40001f4     	cbz	x20, 0xb6a8 <.text+0xa6a8>
    b670: f10005bf     	cmp	x13, #0x1
    b674: 540001ab     	b.lt	0xb6a8 <.text+0xa6a8>
    b678: eb00029f     	cmp	x20, x0
    b67c: 54000162     	b.hs	0xb6a8 <.text+0xa6a8>
    b680: 5280002e     	mov	w14, #0x1               // =1
    b684: 39000290     	strb	w16, [x20]
    b688: 36300053     	tbz	w19, #0x6, 0xb690 <.text+0xa690>
    b68c: 3900069f     	strb	wzr, [x20, #0x1]
    b690: 8b110294     	add	x20, x20, x17
    b694: eb0d01df     	cmp	x14, x13
    b698: 5400008a     	b.ge	0xb6a8 <.text+0xa6a8>
    b69c: 910005ce     	add	x14, x14, #0x1
    b6a0: eb00029f     	cmp	x20, x0
    b6a4: 54ffff03     	b.lo	0xb684 <.text+0xa684>
    b6a8: 9b1105a1     	madd	x1, x13, x17, x1
    b6ac: b85b43b0     	ldur	w16, [x29, #-0x4c]
    b6b0: 34000570     	cbz	w16, 0xb75c <.text+0xa75c>
    b6b4: 8b110021     	add	x1, x1, x17
    b6b8: 37680535     	tbnz	w21, #0xd, 0xb75c <.text+0xa75c>
    b6bc: b4000514     	cbz	x20, 0xb75c <.text+0xa75c>
    b6c0: aa0f03e3     	mov	x3, x15
    b6c4: eb00029f     	cmp	x20, x0
    b6c8: 540004c2     	b.hs	0xb760 <.text+0xa760>
    b6cc: 39000290     	strb	w16, [x20]
    b6d0: 36300053     	tbz	w19, #0x6, 0xb6d8 <.text+0xa6d8>
    b6d4: 3900069f     	strb	wzr, [x20, #0x1]
    b6d8: 8b110294     	add	x20, x20, x17
    b6dc: 14000021     	b	0xb760 <.text+0xa760>
    b6e0: b85b43b0     	ldur	w16, [x29, #-0x4c]
    b6e4: 34000150     	cbz	w16, 0xb70c <.text+0xa70c>
    b6e8: 8b110021     	add	x1, x1, x17
    b6ec: 37680115     	tbnz	w21, #0xd, 0xb70c <.text+0xa70c>
    b6f0: b40000f4     	cbz	x20, 0xb70c <.text+0xa70c>
    b6f4: eb00029f     	cmp	x20, x0
    b6f8: 540000a2     	b.hs	0xb70c <.text+0xa70c>
    b6fc: 39000290     	strb	w16, [x20]
    b700: 36300053     	tbz	w19, #0x6, 0xb708 <.text+0xa708>
    b704: 3900069f     	strb	wzr, [x20, #0x1]
    b708: 8b110294     	add	x20, x20, x17
    b70c: cb1c016d     	sub	x13, x11, x28
    b710: 9b1105a1     	madd	x1, x13, x17, x1
    b714: 37680255     	tbnz	w21, #0xd, 0xb75c <.text+0xa75c>
    b718: b4000234     	cbz	x20, 0xb75c <.text+0xa75c>
    b71c: aa0f03e3     	mov	x3, x15
    b720: f10005bf     	cmp	x13, #0x1
    b724: 540001eb     	b.lt	0xb760 <.text+0xa760>
    b728: eb00029f     	cmp	x20, x0
    b72c: 540001a2     	b.hs	0xb760 <.text+0xa760>
    b730: 5280002e     	mov	w14, #0x1               // =1
    b734: 3900029a     	strb	w26, [x20]
    b738: 36300053     	tbz	w19, #0x6, 0xb740 <.text+0xa740>
    b73c: 3900069f     	strb	wzr, [x20, #0x1]
    b740: 8b110294     	add	x20, x20, x17
    b744: eb0d01df     	cmp	x14, x13
    b748: 540000ca     	b.ge	0xb760 <.text+0xa760>
    b74c: 910005ce     	add	x14, x14, #0x1
    b750: eb00029f     	cmp	x20, x0
    b754: 54ffff03     	b.lo	0xb734 <.text+0xa734>
    b758: 14000002     	b	0xb760 <.text+0xa760>
    b75c: aa0f03e3     	mov	x3, x15
    b760: 7100021f     	cmp	w16, #0x0
    b764: 1a9f07ef     	cset	w15, ne
    b768: eb0f039f     	cmp	x28, x15
    b76c: 54000609     	b.ls	0xb82c <.text+0xa82c>
    b770: 910004ed     	add	x13, x7, #0x1
    b774: 385ff1ae     	ldurb	w14, [x13, #-0x1]
    b778: 350000ae     	cbnz	w14, 0xb78c <.text+0xa78c>
    b77c: f100095f     	cmp	x10, #0x2
    b780: 5400056b     	b.lt	0xb82c <.text+0xa82c>
    b784: 394001b0     	ldrb	w16, [x13]
    b788: 34000530     	cbz	w16, 0xb82c <.text+0xa82c>
    b78c: 37680175     	tbnz	w21, #0xd, 0xb7b8 <.text+0xa7b8>
    b790: b4000154     	cbz	x20, 0xb7b8 <.text+0xa7b8>
    b794: eb00029f     	cmp	x20, x0
    b798: 54000102     	b.hs	0xb7b8 <.text+0xa7b8>
    b79c: 394001b0     	ldrb	w16, [x13]
    b7a0: 3900028e     	strb	w14, [x20]
    b7a4: 36300093     	tbz	w19, #0x6, 0xb7b4 <.text+0xa7b4>
    b7a8: 0a10212e     	and	w14, w9, w16, lsl #8
    b7ac: 53087dce     	lsr	w14, w14, #8
    b7b0: 3900068e     	strb	w14, [x20, #0x1]
    b7b4: 8b110294     	add	x20, x20, x17
    b7b8: 8b110021     	add	x1, x1, x17
    b7bc: 910005ee     	add	x14, x15, #0x1
    b7c0: 34000086     	cbz	w6, 0xb7d0 <.text+0xa7d0>
    b7c4: 91000508     	add	x8, x8, #0x1
    b7c8: f1000d1f     	cmp	x8, #0x3
    b7cc: 540000c0     	b.eq	0xb7e4 <.text+0xa7e4>
    b7d0: 8b0a01ad     	add	x13, x13, x10
    b7d4: aa0e03ef     	mov	x15, x14
    b7d8: eb1c01df     	cmp	x14, x28
    b7dc: 54fffcc3     	b.lo	0xb774 <.text+0xa774>
    b7e0: 14000013     	b	0xb82c <.text+0xa82c>
    b7e4: 910009ee     	add	x14, x15, #0x2
    b7e8: eb1c01df     	cmp	x14, x28
    b7ec: 540001c2     	b.hs	0xb824 <.text+0xa824>
    b7f0: aa1f03e8     	mov	x8, xzr
    b7f4: 8b110021     	add	x1, x1, x17
    b7f8: 376ffed5     	tbnz	w21, #0xd, 0xb7d0 <.text+0xa7d0>
    b7fc: b4fffeb4     	cbz	x20, 0xb7d0 <.text+0xa7d0>
    b800: eb00029f     	cmp	x20, x0
    b804: 54fffe62     	b.hs	0xb7d0 <.text+0xa7d0>
    b808: 52800588     	mov	w8, #0x2c               // =44
    b80c: 39000288     	strb	w8, [x20]
    b810: 36300053     	tbz	w19, #0x6, 0xb818 <.text+0xa818>
    b814: 3900069f     	strb	wzr, [x20, #0x1]
    b818: aa1f03e8     	mov	x8, xzr
    b81c: 8b110294     	add	x20, x20, x17
    b820: 17ffffec     	b	0xb7d0 <.text+0xa7d0>
    b824: aa1f03e8     	mov	x8, xzr
    b828: 17ffffea     	b	0xb7d0 <.text+0xa7d0>
    b82c: f108059f     	cmp	x12, #0x201
    b830: 54000301     	b.ne	0xb890 <.text+0xa890>
    b834: cb0b0068     	sub	x8, x3, x11
    b838: b000002e     	adrp	x14, 0x10000 <.text+0xf000>
    b83c: 1280000d     	mov	w13, #-0x1              // =-1
    b840: 910c39ce     	add	x14, x14, #0x30e
    b844: 9b110501     	madd	x1, x8, x17, x1
    b848: 376802b5     	tbnz	w21, #0xd, 0xb89c <.text+0xa89c>
    b84c: b4000294     	cbz	x20, 0xb89c <.text+0xa89c>
    b850: f100051f     	cmp	x8, #0x1
    b854: 5400024b     	b.lt	0xb89c <.text+0xa89c>
    b858: eb00029f     	cmp	x20, x0
    b85c: 54000202     	b.hs	0xb89c <.text+0xa89c>
    b860: 52800029     	mov	w9, #0x1                // =1
    b864: 5280040a     	mov	w10, #0x20              // =32
    b868: 3900028a     	strb	w10, [x20]
    b86c: 36300053     	tbz	w19, #0x6, 0xb874 <.text+0xa874>
    b870: 3900069f     	strb	wzr, [x20, #0x1]
    b874: 8b110294     	add	x20, x20, x17
    b878: eb08013f     	cmp	x9, x8
    b87c: 5400010a     	b.ge	0xb89c <.text+0xa89c>
    b880: 91000529     	add	x9, x9, #0x1
    b884: eb00029f     	cmp	x20, x0
    b888: 54ffff03     	b.lo	0xb868 <.text+0xa868>
    b88c: 14000004     	b	0xb89c <.text+0xa89c>
    b890: b000002e     	adrp	x14, 0x10000 <.text+0xf000>
    b894: 1280000d     	mov	w13, #-0x1              // =-1
    b898: 910c39ce     	add	x14, x14, #0x30e
    b89c: 8b1b031a     	add	x26, x24, x27
    b8a0: 39400348     	ldrb	w8, [x26]
    b8a4: 37400073     	tbnz	w19, #0x8, 0xb8b0 <.text+0xa8b0>
    b8a8: aa1f03e9     	mov	x9, xzr
    b8ac: 14000003     	b	0xb8b8 <.text+0xa8b8>
    b8b0: 39400749     	ldrb	w9, [x26, #0x1]
    b8b4: d378dd29     	lsl	x9, x9, #8
    b8b8: 2a080128     	orr	w8, w9, w8
    b8bc: ea170108     	ands	x8, x8, x23
    b8c0: f81c03a8     	stur	x8, [x29, #-0x40]
    b8c4: 54ffcc61     	b.ne	0xb250 <.text+0xa250>
    b8c8: 140001c5     	b	0xbfdc <.text+0xafdc>
    b8cc: 52800410     	mov	w16, #0x20              // =32
    b8d0: 5280061a     	mov	w26, #0x30              // =48
    b8d4: 7100291f     	cmp	w8, #0xa
    b8d8: 540001c0     	b.eq	0xb910 <.text+0xa910>
    b8dc: 7100351f     	cmp	w8, #0xd
    b8e0: 54000200     	b.eq	0xb920 <.text+0xa920>
    b8e4: 71014d1f     	cmp	w8, #0x53
    b8e8: 540003a1     	b.ne	0xb95c <.text+0xa95c>
    b8ec: b27602b5     	orr	x21, x21, #0x400
    b8f0: b4000209     	cbz	x9, 0xb930 <.text+0xa930>
    b8f4: 91002128     	add	x8, x9, #0x8
    b8f8: f81a83a8     	stur	x8, [x29, #-0x58]
    b8fc: 14000024     	b	0xb98c <.text+0xa98c>
    b900: 5280002a     	mov	w10, #0x1               // =1
    b904: 17ffff3e     	b	0xb5fc <.text+0xa5fc>
    b908: 5280004a     	mov	w10, #0x2               // =2
    b90c: 17ffff3c     	b	0xb5fc <.text+0xa5fc>
    b910: 8b1b030a     	add	x10, x24, x27
    b914: 374018f3     	tbnz	w19, #0x8, 0xbc30 <.text+0xac30>
    b918: aa1f03eb     	mov	x11, xzr
    b91c: 140000c7     	b	0xbc38 <.text+0xac38>
    b920: 8b1b030a     	add	x10, x24, x27
    b924: 37401a73     	tbnz	w19, #0x8, 0xbc70 <.text+0xac70>
    b928: aa1f03eb     	mov	x11, xzr
    b92c: 140000d3     	b	0xbc78 <.text+0xac78>
    b930: b98018a8     	ldrsw	x8, [x5, #0x18]
    b934: 36f80248     	tbz	w8, #0x1f, 0xb97c <.text+0xa97c>
    b938: 11002109     	add	w9, w8, #0x8
    b93c: 3100211f     	cmn	w8, #0x8
    b940: b90018a9     	str	w9, [x5, #0x18]
    b944: 540001c8     	b.hi	0xb97c <.text+0xa97c>
    b948: f94004a9     	ldr	x9, [x5, #0x8]
    b94c: 8b080129     	add	x9, x9, x8
    b950: 1400000e     	b	0xb988 <.text+0xa988>
    b954: 7101611f     	cmp	w8, #0x58
    b958: 54000440     	b.eq	0xb9e0 <.text+0xa9e0>
    b95c: b81b43bf     	stur	wzr, [x29, #-0x4c]
    b960: 2a1f03e6     	mov	w6, wzr
    b964: aa1f03e8     	mov	x8, xzr
    b968: d10103ac     	sub	x12, x29, #0x40
    b96c: b27602b5     	orr	x21, x21, #0x400
    b970: 5280002d     	mov	w13, #0x1               // =1
    b974: f81a83a9     	stur	x9, [x29, #-0x58]
    b978: 17ffff05     	b	0xb58c <.text+0xa58c>
    b97c: f94000a9     	ldr	x9, [x5]
    b980: 91002128     	add	x8, x9, #0x8
    b984: f90000a8     	str	x8, [x5]
    b988: f81a83bf     	stur	xzr, [x29, #-0x58]
    b98c: f9400129     	ldr	x9, [x9]
    b990: 9275faaa     	and	x10, x21, #0xfffffffffffffbff
    b994: b81b43bf     	stur	wzr, [x29, #-0x4c]
    b998: 2a1f03e6     	mov	w6, wzr
    b99c: aa1f03e8     	mov	x8, xzr
    b9a0: 5280002d     	mov	w13, #0x1               // =1
    b9a4: f100013f     	cmp	x9, #0x0
    b9a8: 9a950155     	csel	x21, x10, x21, eq
    b9ac: b000002a     	adrp	x10, 0x10000 <.text+0xf000>
    b9b0: 9127a14a     	add	x10, x10, #0x9e8
    b9b4: 9a89014c     	csel	x12, x10, x9, eq
    b9b8: d34c2ea9     	lsl	x9, x21, #52
    b9bc: 8a89fc63     	and	x3, x3, x9, asr #63
    b9c0: 17fffef3     	b	0xb58c <.text+0xa58c>
    b9c4: b40018e9     	cbz	x9, 0xbce0 <.text+0xace0>
    b9c8: 91002128     	add	x8, x9, #0x8
    b9cc: f81a83a8     	stur	x8, [x29, #-0x58]
    b9d0: 140000f0     	b	0xbd90 <.text+0xad90>
    b9d4: 928006c8     	mov	x8, #-0x37              // =-55
    b9d8: 8a0802a8     	and	x8, x21, x8
    b9dc: b27c0115     	orr	x21, x8, #0x10
    b9e0: b27b02b5     	orr	x21, x21, #0x20
    b9e4: b27902b5     	orr	x21, x21, #0x80
    b9e8: 37380075     	tbnz	w21, #0x7, 0xb9f4 <.text+0xa9f4>
    b9ec: 927efaa8     	and	x8, x21, #0xfffffffffffffffd
    b9f0: b2720115     	orr	x21, x8, #0x4000
    b9f4: 37200095     	tbnz	w21, #0x4, 0xba04 <.text+0xaa04>
    b9f8: b40001e9     	cbz	x9, 0xba34 <.text+0xaa34>
    b9fc: b8808528     	ldrsw	x8, [x9], #0x8
    ba00: 14000003     	b	0xba0c <.text+0xaa0c>
    ba04: b40002a9     	cbz	x9, 0xba58 <.text+0xaa58>
    ba08: f8408528     	ldr	x8, [x9], #0x8
    ba0c: f81a83a9     	stur	x9, [x29, #-0x58]
    ba10: 14000025     	b	0xbaa4 <.text+0xaaa4>
    ba14: b4001789     	cbz	x9, 0xbd04 <.text+0xad04>
    ba18: 91002128     	add	x8, x9, #0x8
    ba1c: f81a83a8     	stur	x8, [x29, #-0x58]
    ba20: 14000117     	b	0xbe7c <.text+0xae7c>
    ba24: b4001829     	cbz	x9, 0xbd28 <.text+0xad28>
    ba28: 91002128     	add	x8, x9, #0x8
    ba2c: f81a83a8     	stur	x8, [x29, #-0x58]
    ba30: 14000143     	b	0xbf3c <.text+0xaf3c>
    ba34: b98018a8     	ldrsw	x8, [x5, #0x18]
    ba38: 36f80228     	tbz	w8, #0x1f, 0xba7c <.text+0xaa7c>
    ba3c: 11002109     	add	w9, w8, #0x8
    ba40: 3100211f     	cmn	w8, #0x8
    ba44: b90018a9     	str	w9, [x5, #0x18]
    ba48: 540001a8     	b.hi	0xba7c <.text+0xaa7c>
    ba4c: f94004a9     	ldr	x9, [x5, #0x8]
    ba50: 8b080128     	add	x8, x9, x8
    ba54: 1400000d     	b	0xba88 <.text+0xaa88>
    ba58: b98018a8     	ldrsw	x8, [x5, #0x18]
    ba5c: 36f801a8     	tbz	w8, #0x1f, 0xba90 <.text+0xaa90>
    ba60: 11002109     	add	w9, w8, #0x8
    ba64: 3100211f     	cmn	w8, #0x8
    ba68: b90018a9     	str	w9, [x5, #0x18]
    ba6c: 54000128     	b.hi	0xba90 <.text+0xaa90>
    ba70: f94004a9     	ldr	x9, [x5, #0x8]
    ba74: 8b080128     	add	x8, x9, x8
    ba78: 14000009     	b	0xba9c <.text+0xaa9c>
    ba7c: f94000a8     	ldr	x8, [x5]
    ba80: 91002109     	add	x9, x8, #0x8
    ba84: f90000a9     	str	x9, [x5]
    ba88: b9800108     	ldrsw	x8, [x8]
    ba8c: 14000005     	b	0xbaa0 <.text+0xaaa0>
    ba90: f94000a8     	ldr	x8, [x5]
    ba94: 91002109     	add	x9, x8, #0x8
    ba98: f90000a9     	str	x9, [x5]
    ba9c: f9400108     	ldr	x8, [x8]
    baa0: f81a83bf     	stur	xzr, [x29, #-0x58]
    baa4: 531d72a9     	lsl	w9, w21, #3
    baa8: f27f02bf     	tst	x21, #0x2
    baac: 121b0129     	and	w9, w9, #0x20
    bab0: 5280056a     	mov	w10, #0x2b              // =43
    bab4: 1a8a012a     	csel	w10, w9, w10, eq
    bab8: a9058fe1     	stp	x1, x3, [sp, #0x58]
    babc: f90027ef     	str	x15, [sp, #0x48]
    bac0: 37180095     	tbnz	w21, #0x3, 0xbad0 <.text+0xaad0>
    bac4: 37380215     	tbnz	w21, #0x7, 0xbb04 <.text+0xab04>
    bac8: 2a1f03fc     	mov	w28, wzr
    bacc: 14000006     	b	0xbae4 <.text+0xaae4>
    bad0: 373801b5     	tbnz	w21, #0x7, 0xbb04 <.text+0xab04>
    bad4: 52800029     	mov	w9, #0x1                // =1
    bad8: 927afab5     	and	x21, x21, #0xffffffffffffffdf
    badc: 5280003c     	mov	w28, #0x1               // =1
    bae0: f90033e9     	str	x9, [sp, #0x60]
    bae4: b6f80228     	tbz	x8, #0x3f, 0xbb28 <.text+0xab28>
    bae8: 37700215     	tbnz	w21, #0xe, 0xbb28 <.text+0xab28>
    baec: cb0803fa     	neg	x26, x8
    baf0: 528005a8     	mov	w8, #0x2d               // =45
    baf4: b27f02b5     	orr	x21, x21, #0x2
    baf8: aa1903e2     	mov	x2, x25
    bafc: b81b43a8     	stur	w8, [x29, #-0x4c]
    bb00: 14000011     	b	0xbb44 <.text+0xab44>
    bb04: 927c02a9     	and	x9, x21, #0x10
    bb08: f100011f     	cmp	x8, #0x0
    bb0c: fa40b920     	ccmp	x9, #0x0, #0x0, lt
    bb10: 92407d09     	and	x9, x8, #0xffffffff
    bb14: 2a1f03fc     	mov	w28, wzr
    bb18: 52800202     	mov	w2, #0x10               // =16
    bb1c: b81b43aa     	stur	w10, [x29, #-0x4c]
    bb20: 9a88013a     	csel	x26, x9, x8, eq
    bb24: 14000008     	b	0xbb44 <.text+0xab44>
    bb28: 52880209     	mov	w9, #0x4010             // =16400
    bb2c: b81b43aa     	stur	w10, [x29, #-0x4c]
    bb30: 8a0902a9     	and	x9, x21, x9
    bb34: 92407d0a     	and	x10, x8, #0xffffffff
    bb38: f140113f     	cmp	x9, #0x4, lsl #12       // =0x4000
    bb3c: aa1903e2     	mov	x2, x25
    bb40: 9a88015a     	csel	x26, x10, x8, eq
    bb44: d100e3a0     	sub	x0, x29, #0x38
    bb48: aa1a03e1     	mov	x1, x26
    bb4c: 97fffd1f     	bl	0xafc8 <.text+0x9fc8>
    bb50: f94033ee     	ldr	x14, [sp, #0x60]
    bb54: d100e3a9     	sub	x9, x29, #0x38
    bb58: cb090009     	sub	x9, x0, x9
    bb5c: aa1c03e6     	mov	x6, x28
    bb60: aa0e0348     	orr	x8, x26, x14
    bb64: f100011f     	cmp	x8, #0x0
    bb68: b201f3e8     	mov	x8, #-0x5555555555555556 // =-6148914691236517206
    bb6c: 9a8903e9     	csel	x9, xzr, x9, eq
    bb70: f2955568     	movk	x8, #0xaaab
    bb74: 9bc87d28     	umulh	x8, x9, x8
    bb78: d341fd0a     	lsr	x10, x8, #1
    bb7c: d37ff94a     	lsl	x10, x10, #1
    bb80: 8b480548     	add	x8, x10, x8, lsr #1
    bb84: eb080128     	subs	x8, x9, x8
    bb88: aa0903ea     	mov	x10, x9
    bb8c: d2400508     	eor	x8, x8, #0x3
    bb90: 9a8803e8     	csel	x8, xzr, x8, eq
    bb94: 3400023c     	cbz	w28, 0xbbd8 <.text+0xabd8>
    bb98: f85a03b1     	ldur	x17, [x29, #-0x60]
    bb9c: 52842802     	mov	w2, #0x2140             // =8512
    bba0: f94037e5     	ldr	x5, [sp, #0x68]
    bba4: 5280003e     	mov	w30, #0x1               // =1
    bba8: a94507e0     	ldp	x0, x1, [sp, #0x50]
    bbac: 52804024     	mov	w4, #0x201              // =513
    bbb0: 52800410     	mov	w16, #0x20              // =32
    bbb4: f94027ef     	ldr	x15, [sp, #0x48]
    bbb8: 5280061a     	mov	w26, #0x30              // =48
    bbbc: b4000209     	cbz	x9, 0xbbfc <.text+0xabfc>
    bbc0: b201f3eb     	mov	x11, #-0x5555555555555556 // =-6148914691236517206
    bbc4: d100052a     	sub	x10, x9, #0x1
    bbc8: f295556b     	movk	x11, #0xaaab
    bbcc: 9bcb7d4a     	umulh	x10, x10, x11
    bbd0: 8b4a052a     	add	x10, x9, x10, lsr #1
    bbd4: 1400000a     	b	0xbbfc <.text+0xabfc>
    bbd8: f85a03b1     	ldur	x17, [x29, #-0x60]
    bbdc: 52842802     	mov	w2, #0x2140             // =8512
    bbe0: f94037e5     	ldr	x5, [sp, #0x68]
    bbe4: 5280003e     	mov	w30, #0x1               // =1
    bbe8: a94507e0     	ldp	x0, x1, [sp, #0x50]
    bbec: 52804024     	mov	w4, #0x201              // =513
    bbf0: 52800410     	mov	w16, #0x20              // =32
    bbf4: f94027ef     	ldr	x15, [sp, #0x48]
    bbf8: 5280061a     	mov	w26, #0x30              // =48
    bbfc: b85b43ab     	ldur	w11, [x29, #-0x4c]
    bc00: d100e3ac     	sub	x12, x29, #0x38
    bc04: 8b09018c     	add	x12, x12, x9
    bc08: 2a1f03ed     	mov	w13, wzr
    bc0c: 7100017f     	cmp	w11, #0x0
    bc10: 5281442b     	mov	w11, #0xa21             // =2593
    bc14: 8a0b02ab     	and	x11, x21, x11
    bc18: 9a8e05c9     	cinc	x9, x14, ne
    bc1c: 9a8a055c     	cinc	x28, x10, ne
    bc20: f108817f     	cmp	x11, #0x220
    bc24: b27402b5     	orr	x21, x21, #0x1000
    bc28: 9a8901e3     	csel	x3, x15, x9, eq
    bc2c: 17fffe58     	b	0xb58c <.text+0xa58c>
    bc30: 39400548     	ldrb	w8, [x10, #0x1]
    bc34: d378dd0b     	lsl	x11, x8, #8
    bc38: 3940014c     	ldrb	w12, [x10]
    bc3c: 2a1f03e6     	mov	w6, wzr
    bc40: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bc44: aa1f03e8     	mov	x8, xzr
    bc48: 5280002d     	mov	w13, #0x1               // =1
    bc4c: f81a83a9     	stur	x9, [x29, #-0x58]
    bc50: 2a0c016b     	orr	w11, w11, w12
    bc54: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    bc58: 8a17016b     	and	x11, x11, x23
    bc5c: 9129798c     	add	x12, x12, #0xa5e
    bc60: f100357f     	cmp	x11, #0xd
    bc64: 9a980158     	csel	x24, x10, x24, eq
    bc68: f81c03ab     	stur	x11, [x29, #-0x40]
    bc6c: 17fffe48     	b	0xb58c <.text+0xa58c>
    bc70: 39400548     	ldrb	w8, [x10, #0x1]
    bc74: d378dd0b     	lsl	x11, x8, #8
    bc78: 3940014c     	ldrb	w12, [x10]
    bc7c: 2a1f03e6     	mov	w6, wzr
    bc80: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bc84: aa1f03e8     	mov	x8, xzr
    bc88: 5280002d     	mov	w13, #0x1               // =1
    bc8c: f81a83a9     	stur	x9, [x29, #-0x58]
    bc90: 2a0c016b     	orr	w11, w11, w12
    bc94: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    bc98: 8a17016b     	and	x11, x11, x23
    bc9c: 9129798c     	add	x12, x12, #0xa5e
    bca0: f100297f     	cmp	x11, #0xa
    bca4: 9a980158     	csel	x24, x10, x24, eq
    bca8: b000002a     	adrp	x10, 0x10000 <.text+0xf000>
    bcac: 9129854a     	add	x10, x10, #0xa61
    bcb0: f81c03ab     	stur	x11, [x29, #-0x40]
    bcb4: 9a8a018c     	csel	x12, x12, x10, eq
    bcb8: 17fffe35     	b	0xb58c <.text+0xa58c>
    bcbc: b98018a8     	ldrsw	x8, [x5, #0x18]
    bcc0: 36f80468     	tbz	w8, #0x1f, 0xbd4c <.text+0xad4c>
    bcc4: 11002109     	add	w9, w8, #0x8
    bcc8: 3100211f     	cmn	w8, #0x8
    bccc: b90018a9     	str	w9, [x5, #0x18]
    bcd0: 540003e8     	b.hi	0xbd4c <.text+0xad4c>
    bcd4: f94004a9     	ldr	x9, [x5, #0x8]
    bcd8: 8b080129     	add	x9, x9, x8
    bcdc: 1400001f     	b	0xbd58 <.text+0xad58>
    bce0: b98018a8     	ldrsw	x8, [x5, #0x18]
    bce4: 36f804e8     	tbz	w8, #0x1f, 0xbd80 <.text+0xad80>
    bce8: 11002109     	add	w9, w8, #0x8
    bcec: 3100211f     	cmn	w8, #0x8
    bcf0: b90018a9     	str	w9, [x5, #0x18]
    bcf4: 54000468     	b.hi	0xbd80 <.text+0xad80>
    bcf8: f94004a9     	ldr	x9, [x5, #0x8]
    bcfc: 8b080129     	add	x9, x9, x8
    bd00: 14000023     	b	0xbd8c <.text+0xad8c>
    bd04: b98018a8     	ldrsw	x8, [x5, #0x18]
    bd08: 36f80b28     	tbz	w8, #0x1f, 0xbe6c <.text+0xae6c>
    bd0c: 11002109     	add	w9, w8, #0x8
    bd10: 3100211f     	cmn	w8, #0x8
    bd14: b90018a9     	str	w9, [x5, #0x18]
    bd18: 54000aa8     	b.hi	0xbe6c <.text+0xae6c>
    bd1c: f94004a9     	ldr	x9, [x5, #0x8]
    bd20: 8b080129     	add	x9, x9, x8
    bd24: 14000055     	b	0xbe78 <.text+0xae78>
    bd28: b98018a8     	ldrsw	x8, [x5, #0x18]
    bd2c: 36f81008     	tbz	w8, #0x1f, 0xbf2c <.text+0xaf2c>
    bd30: 11002109     	add	w9, w8, #0x8
    bd34: 3100211f     	cmn	w8, #0x8
    bd38: b90018a9     	str	w9, [x5, #0x18]
    bd3c: 54000f88     	b.hi	0xbf2c <.text+0xaf2c>
    bd40: f94004a9     	ldr	x9, [x5, #0x8]
    bd44: 8b080129     	add	x9, x9, x8
    bd48: 1400007c     	b	0xbf38 <.text+0xaf38>
    bd4c: f94000a9     	ldr	x9, [x5]
    bd50: 91002128     	add	x8, x9, #0x8
    bd54: f90000a8     	str	x8, [x5]
    bd58: f81a83bf     	stur	xzr, [x29, #-0x58]
    bd5c: 79400129     	ldrh	w9, [x9]
    bd60: 2a1f03e6     	mov	w6, wzr
    bd64: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bd68: aa1f03e8     	mov	x8, xzr
    bd6c: d10123ac     	sub	x12, x29, #0x48
    bd70: b27602b5     	orr	x21, x21, #0x400
    bd74: 5280002d     	mov	w13, #0x1               // =1
    bd78: f81b83a9     	stur	x9, [x29, #-0x48]
    bd7c: 17fffe04     	b	0xb58c <.text+0xa58c>
    bd80: f94000a9     	ldr	x9, [x5]
    bd84: 91002128     	add	x8, x9, #0x8
    bd88: f90000a8     	str	x8, [x5]
    bd8c: f81a83bf     	stur	xzr, [x29, #-0x58]
    bd90: f940013a     	ldr	x26, [x9]
    bd94: b40005fa     	cbz	x26, 0xbe50 <.text+0xae50>
    bd98: aa1a03e0     	mov	x0, x26
    bd9c: a9058fe1     	stp	x1, x3, [sp, #0x58]
    bda0: f90027ef     	str	x15, [sp, #0x48]
    bda4: 97fffc0d     	bl	0xadd8 <.text+0x9dd8>
    bda8: b81b43a0     	stur	w0, [x29, #-0x4c]
    bdac: 91001340     	add	x0, x26, #0x4
    bdb0: 97fffbf5     	bl	0xad84 <.text+0x9d84>
    bdb4: b9003fe0     	str	w0, [sp, #0x3c]
    bdb8: 91001b40     	add	x0, x26, #0x6
    bdbc: 97fffbf2     	bl	0xad84 <.text+0x9d84>
    bdc0: b9403fef     	ldr	w15, [sp, #0x3c]
    bdc4: b0000023     	adrp	x3, 0x10000 <.text+0xf000>
    bdc8: 39402347     	ldrb	w7, [x26, #0x8]
    bdcc: 12003c06     	and	w6, w0, #0xffff
    bdd0: 39402748     	ldrb	w8, [x26, #0x9]
    bdd4: aa1f03e2     	mov	x2, xzr
    bdd8: 39402b49     	ldrb	w9, [x26, #0xa]
    bddc: d100e3a0     	sub	x0, x29, #0x38
    bde0: 39402f4a     	ldrb	w10, [x26, #0xb]
    bde4: 12003de5     	and	w5, w15, #0xffff
    bde8: 3940334b     	ldrb	w11, [x26, #0xc]
    bdec: 528004c1     	mov	w1, #0x26               // =38
    bdf0: 3940374c     	ldrb	w12, [x26, #0xd]
    bdf4: 91280863     	add	x3, x3, #0xa02
    bdf8: 39403b4d     	ldrb	w13, [x26, #0xe]
    bdfc: 39403f4e     	ldrb	w14, [x26, #0xf]
    be00: b85b43a4     	ldur	w4, [x29, #-0x4c]
    be04: b90023ec     	str	w12, [sp, #0x20]
    be08: b9002bed     	str	w13, [sp, #0x28]
    be0c: b90033ee     	str	w14, [sp, #0x30]
    be10: b9001beb     	str	w11, [sp, #0x18]
    be14: b90013ea     	str	w10, [sp, #0x10]
    be18: b9000be9     	str	w9, [sp, #0x8]
    be1c: b90003e8     	str	w8, [sp]
    be20: 940000a6     	bl	0xc0b8 <.text+0xb0b8>
    be24: a9458fe1     	ldp	x1, x3, [sp, #0x58]
    be28: d100e3ac     	sub	x12, x29, #0x38
    be2c: 52804024     	mov	w4, #0x201              // =513
    be30: a94483ef     	ldp	x15, x0, [sp, #0x48]
    be34: 5280003e     	mov	w30, #0x1               // =1
    be38: 52842802     	mov	w2, #0x2140             // =8512
    be3c: f94037e5     	ldr	x5, [sp, #0x68]
    be40: 2a1f03e6     	mov	w6, wzr
    be44: f85a03b1     	ldur	x17, [x29, #-0x60]
    be48: aa1f03e8     	mov	x8, xzr
    be4c: 17fffd93     	b	0xb498 <.text+0xa498>
    be50: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    be54: b81b43bf     	stur	wzr, [x29, #-0x4c]
    be58: 2a1f03e6     	mov	w6, wzr
    be5c: aa1f03e8     	mov	x8, xzr
    be60: 5280002d     	mov	w13, #0x1               // =1
    be64: 9127d98c     	add	x12, x12, #0x9f6
    be68: 17fffdc7     	b	0xb584 <.text+0xa584>
    be6c: f94000a9     	ldr	x9, [x5]
    be70: 91002128     	add	x8, x9, #0x8
    be74: f90000a8     	str	x8, [x5]
    be78: f81a83bf     	stur	xzr, [x29, #-0x58]
    be7c: f9400124     	ldr	x4, [x9]
    be80: b7f80104     	tbnz	x4, #0x3f, 0xbea0 <.text+0xaea0>
    be84: f100149f     	cmp	x4, #0x5
    be88: 54000228     	b.hi	0xbecc <.text+0xaecc>
    be8c: b0000028     	adrp	x8, 0x10000 <.text+0xf000>
    be90: 52800329     	mov	w9, #0x19               // =25
    be94: 910dc908     	add	x8, x8, #0x372
    be98: 9b09208c     	madd	x12, x4, x9, x8
    be9c: 14000009     	b	0xbec0 <.text+0xaec0>
    bea0: 9240f888     	and	x8, x4, #0x7fffffffffffffff
    bea4: d1000508     	sub	x8, x8, #0x1
    bea8: f100811f     	cmp	x8, #0x20
    beac: 54000108     	b.hi	0xbecc <.text+0xaecc>
    beb0: 528002a9     	mov	w9, #0x15               // =21
    beb4: b000002a     	adrp	x10, 0x10000 <.text+0xf000>
    beb8: 9110214a     	add	x10, x10, #0x408
    bebc: 9b09290c     	madd	x12, x8, x9, x10
    bec0: d100e3a8     	sub	x8, x29, #0x38
    bec4: eb08019f     	cmp	x12, x8
    bec8: 54000261     	b.ne	0xbf14 <.text+0xaf14>
    becc: a9058fe1     	stp	x1, x3, [sp, #0x58]
    bed0: b0000023     	adrp	x3, 0x10000 <.text+0xf000>
    bed4: d100e3a0     	sub	x0, x29, #0x38
    bed8: 528004c1     	mov	w1, #0x26               // =38
    bedc: aa1f03e2     	mov	x2, xzr
    bee0: 91296463     	add	x3, x3, #0xa59
    bee4: aa0f03fa     	mov	x26, x15
    bee8: 94000074     	bl	0xc0b8 <.text+0xb0b8>
    beec: a9458fe1     	ldp	x1, x3, [sp, #0x58]
    bef0: d100e3ac     	sub	x12, x29, #0x38
    bef4: aa1a03ef     	mov	x15, x26
    bef8: f9402be0     	ldr	x0, [sp, #0x50]
    befc: 5280003e     	mov	w30, #0x1               // =1
    bf00: f94037e5     	ldr	x5, [sp, #0x68]
    bf04: 52842802     	mov	w2, #0x2140             // =8512
    bf08: f85a03b1     	ldur	x17, [x29, #-0x60]
    bf0c: 5280061a     	mov	w26, #0x30              // =48
    bf10: 52800410     	mov	w16, #0x20              // =32
    bf14: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bf18: 2a1f03e6     	mov	w6, wzr
    bf1c: aa1f03e8     	mov	x8, xzr
    bf20: 5280002d     	mov	w13, #0x1               // =1
    bf24: 52804024     	mov	w4, #0x201              // =513
    bf28: 17fffd99     	b	0xb58c <.text+0xa58c>
    bf2c: f94000a9     	ldr	x9, [x5]
    bf30: 91002128     	add	x8, x9, #0x8
    bf34: f90000a8     	str	x8, [x5]
    bf38: f81a83bf     	stur	xzr, [x29, #-0x58]
    bf3c: f9400128     	ldr	x8, [x9]
    bf40: b40003e8     	cbz	x8, 0xbfbc <.text+0xafbc>
    bf44: 39400904     	ldrb	w4, [x8, #0x2]
    bf48: d100e3a0     	sub	x0, x29, #0x38
    bf4c: 39400d05     	ldrb	w5, [x8, #0x3]
    bf50: aa1f03e2     	mov	x2, xzr
    bf54: 79400106     	ldrh	w6, [x8]
    bf58: aa0f03fa     	mov	x26, x15
    bf5c: 39401107     	ldrb	w7, [x8, #0x4]
    bf60: 39401508     	ldrb	w8, [x8, #0x5]
    bf64: a9058fe1     	stp	x1, x3, [sp, #0x58]
    bf68: b0000023     	adrp	x3, 0x10000 <.text+0xf000>
    bf6c: 528004c1     	mov	w1, #0x26               // =38
    bf70: 9128fc63     	add	x3, x3, #0xa3f
    bf74: b90003e8     	str	w8, [sp]
    bf78: 94000050     	bl	0xc0b8 <.text+0xb0b8>
    bf7c: a9458fe1     	ldp	x1, x3, [sp, #0x58]
    bf80: d100e3ac     	sub	x12, x29, #0x38
    bf84: aa1a03ef     	mov	x15, x26
    bf88: f9402be0     	ldr	x0, [sp, #0x50]
    bf8c: 52804024     	mov	w4, #0x201              // =513
    bf90: f94037e5     	ldr	x5, [sp, #0x68]
    bf94: 5280003e     	mov	w30, #0x1               // =1
    bf98: f85a03b1     	ldur	x17, [x29, #-0x60]
    bf9c: 52842802     	mov	w2, #0x2140             // =8512
    bfa0: 5280061a     	mov	w26, #0x30              // =48
    bfa4: 52800410     	mov	w16, #0x20              // =32
    bfa8: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bfac: 2a1f03e6     	mov	w6, wzr
    bfb0: aa1f03e8     	mov	x8, xzr
    bfb4: 5280002d     	mov	w13, #0x1               // =1
    bfb8: 17fffd75     	b	0xb58c <.text+0xa58c>
    bfbc: b000002c     	adrp	x12, 0x10000 <.text+0xf000>
    bfc0: b81b43bf     	stur	wzr, [x29, #-0x4c]
    bfc4: 2a1f03e6     	mov	w6, wzr
    bfc8: 5280002d     	mov	w13, #0x1               // =1
    bfcc: 9128cd8c     	add	x12, x12, #0xa33
    bfd0: 17fffd6f     	b	0xb58c <.text+0xa58c>
    bfd4: aa1f03e1     	mov	x1, xzr
    bfd8: aa1303f5     	mov	x21, x19
    bfdc: 37680195     	tbnz	w21, #0xd, 0xc00c <.text+0xb00c>
    bfe0: b4000514     	cbz	x20, 0xc080 <.text+0xb080>
    bfe4: 8b110008     	add	x8, x0, x17
    bfe8: eb08029f     	cmp	x20, x8
    bfec: 54000082     	b.hs	0xbffc <.text+0xaffc>
    bff0: 3900029f     	strb	wzr, [x20]
    bff4: 36300053     	tbz	w19, #0x6, 0xbffc <.text+0xaffc>
    bff8: 3900069f     	strb	wzr, [x20, #0x1]
    bffc: f94023e8     	ldr	x8, [sp, #0x40]
    c000: cb080288     	sub	x8, x20, x8
    c004: 9ad10d00     	sdiv	x0, x8, x17
    c008: 14000011     	b	0xc04c <.text+0xb04c>
    c00c: 9ad10820     	udiv	x0, x1, x17
    c010: 1400000f     	b	0xc04c <.text+0xb04c>
    c014: aa1a03e0     	mov	x0, x26
    c018: aa1703e1     	mov	x1, x23
    c01c: 97fffb26     	bl	0xacb4 <.text+0x9cb4>
    c020: eb14001f     	cmp	x0, x20
    c024: 54000128     	b.hi	0xc048 <.text+0xb048>
    c028: 52801ff7     	mov	w23, #0xff              // =255
    c02c: 5280003b     	mov	w27, #0x1               // =1
    c030: 1400001d     	b	0xc0a4 <.text+0xb0a4>
    c034: aa1a03e0     	mov	x0, x26
    c038: aa1703e1     	mov	x1, x23
    c03c: 97fffb01     	bl	0xac40 <.text+0x9c40>
    c040: eb14001f     	cmp	x0, x20
    c044: 540002c9     	b.ls	0xc09c <.text+0xb09c>
    c048: aa1f03e0     	mov	x0, xzr
    c04c: b0000029     	adrp	x9, 0x11000
    c050: f85f03a8     	ldur	x8, [x29, #-0x10]
    c054: f9400129     	ldr	x9, [x9]
    c058: eb08013f     	cmp	x9, x8
    c05c: 540002c1     	b.ne	0xc0b4 <.text+0xb0b4>
    c060: a9524ff4     	ldp	x20, x19, [sp, #0x120]
    c064: a95157f6     	ldp	x22, x21, [sp, #0x110]
    c068: a9505ff8     	ldp	x24, x23, [sp, #0x100]
    c06c: a94f67fa     	ldp	x26, x25, [sp, #0xf0]
    c070: a94e6ffc     	ldp	x28, x27, [sp, #0xe0]
    c074: a94d7bfd     	ldp	x29, x30, [sp, #0xd0]
    c078: 9104c3ff     	add	sp, sp, #0x130
    c07c: d65f03c0     	ret
    c080: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c084: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c088: 911af400     	add	x0, x0, #0x6bd
    c08c: 52809f81     	mov	w1, #0x4fc              // =1276
    c090: 91308042     	add	x2, x2, #0xc20
    c094: 97ffd6d9     	bl	0x1bf8 <.text+0xbf8>
    c098: 14000000     	b	0xc098 <.text+0xb098>
    c09c: 529ffff7     	mov	w23, #0xffff            // =65535
    c0a0: 5280005b     	mov	w27, #0x2               // =2
    c0a4: f85a03b1     	ldur	x17, [x29, #-0x60]
    c0a8: f94037e5     	ldr	x5, [sp, #0x68]
    c0ac: 366f8873     	tbz	w19, #0xd, 0xb1b8 <.text+0xa1b8>
    c0b0: 17fffc4a     	b	0xb1d8 <.text+0xa1d8>
    c0b4: 97ffd407     	bl	0x10d0 <.text+0xd0>
    c0b8: d103c3ff     	sub	sp, sp, #0xf0
    c0bc: a90e7bfd     	stp	x29, x30, [sp, #0xe0]
    c0c0: 910383fd     	add	x29, sp, #0xe0
    c0c4: 910003e8     	mov	x8, sp
    c0c8: 928003e9     	mov	x9, #-0x20              // =-32
    c0cc: d10183aa     	sub	x10, x29, #0x60
    c0d0: a93a17a4     	stp	x4, x5, [x29, #-0x60]
    c0d4: f2dff009     	movk	x9, #0xff80, lsl #32
    c0d8: 91020108     	add	x8, x8, #0x80
    c0dc: 9100814a     	add	x10, x10, #0x20
    c0e0: 910043ab     	add	x11, x29, #0x10
    c0e4: d10103a4     	sub	x4, x29, #0x40
    c0e8: aa1f03e5     	mov	x5, xzr
    c0ec: a93b1fa6     	stp	x6, x7, [x29, #-0x50]
    c0f0: ad0007e0     	stp	q0, q1, [sp]
    c0f4: ad010fe2     	stp	q2, q3, [sp, #0x20]
    c0f8: ad0217e4     	stp	q4, q5, [sp, #0x40]
    c0fc: ad031fe6     	stp	q6, q7, [sp, #0x60]
    c100: a93f27a8     	stp	x8, x9, [x29, #-0x10]
    c104: a93e2bab     	stp	x11, x10, [x29, #-0x20]
    c108: a93c2bab     	stp	x11, x10, [x29, #-0x40]
    c10c: a93d27a8     	stp	x8, x9, [x29, #-0x30]
    c110: 97fffbc5     	bl	0xb024 <.text+0xa024>
    c114: a94e7bfd     	ldp	x29, x30, [sp, #0xe0]
    c118: 9103c3ff     	add	sp, sp, #0xf0
    c11c: d65f03c0     	ret
    c120: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    c124: 910003fd     	mov	x29, sp
    c128: b4000302     	cbz	x2, 0xc188 <.text+0xb188>
    c12c: d1000448     	sub	x8, x2, #0x1
    c130: ab08001f     	cmn	x0, x8
    c134: 54000103     	b.lo	0xc154 <.text+0xb154>
    c138: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c13c: 90000022     	adrp	x2, 0x10000 <.text+0xf000>
    c140: 91298c00     	add	x0, x0, #0xa63
    c144: 52800661     	mov	w1, #0x33               // =51
    c148: 9129d042     	add	x2, x2, #0xa74
    c14c: 97ffd6ab     	bl	0x1bf8 <.text+0xbf8>
    c150: 14000000     	b	0xc150 <.text+0xb150>
    c154: ab08003f     	cmn	x1, x8
    c158: 54000103     	b.lo	0xc178 <.text+0xb178>
    c15c: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c160: 90000022     	adrp	x2, 0x10000 <.text+0xf000>
    c164: 91298c00     	add	x0, x0, #0xa63
    c168: 52800681     	mov	w1, #0x34               // =52
    c16c: 912adc42     	add	x2, x2, #0xab7
    c170: 97ffd6a2     	bl	0x1bf8 <.text+0xbf8>
    c174: 14000000     	b	0xc174 <.text+0xb174>
    c178: eb01001f     	cmp	x0, x1
    c17c: 54000060     	b.eq	0xc188 <.text+0xb188>
    c180: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    c184: 1400001a     	b	0xc1ec <.text+0xb1ec>
    c188: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    c18c: d65f03c0     	ret
    c190: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c194: a90157f6     	stp	x22, x21, [sp, #0x10]
    c198: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c19c: 910003fd     	mov	x29, sp
    c1a0: aa0103f3     	mov	x19, x1
    c1a4: aa0003f4     	mov	x20, x0
    c1a8: 97fffb2a     	bl	0xae50 <.text+0x9e50>
    c1ac: aa0003f5     	mov	x21, x0
    c1b0: aa1303e0     	mov	x0, x19
    c1b4: 97fffb27     	bl	0xae50 <.text+0x9e50>
    c1b8: aa0003f6     	mov	x22, x0
    c1bc: 91002280     	add	x0, x20, #0x8
    c1c0: 97fffb24     	bl	0xae50 <.text+0x9e50>
    c1c4: aa0003f4     	mov	x20, x0
    c1c8: 91002260     	add	x0, x19, #0x8
    c1cc: 97fffb21     	bl	0xae50 <.text+0x9e50>
    c1d0: eb1602bf     	cmp	x21, x22
    c1d4: fa400280     	ccmp	x20, x0, #0x0, eq
    c1d8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c1dc: a94157f6     	ldp	x22, x21, [sp, #0x10]
    c1e0: 1a9f17e0     	cset	w0, eq
    c1e4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c1e8: d65f03c0     	ret
    c1ec: f240081f     	tst	x0, #0x7
    c1f0: 54000180     	b.eq	0xc220 <.text+0xb220>
    c1f4: f240041f     	tst	x0, #0x3
    c1f8: 54000540     	b.eq	0xc2a0 <.text+0xb2a0>
    c1fc: eb00003f     	cmp	x1, x0
    c200: 540003c9     	b.ls	0xc278 <.text+0xb278>
    c204: b4000c02     	cbz	x2, 0xc384 <.text+0xb384>
    c208: aa0003e8     	mov	x8, x0
    c20c: 38401429     	ldrb	w9, [x1], #0x1
    c210: f1000442     	subs	x2, x2, #0x1
    c214: 38001509     	strb	w9, [x8], #0x1
    c218: 54ffffa1     	b.ne	0xc20c <.text+0xb20c>
    c21c: 1400005a     	b	0xc384 <.text+0xb384>
    c220: f100205f     	cmp	x2, #0x8
    c224: 54fffe83     	b.lo	0xc1f4 <.text+0xb1f4>
    c228: 92400828     	and	x8, x1, #0x7
    c22c: b5fffe48     	cbnz	x8, 0xc1f4 <.text+0xb1f4>
    c230: eb00003f     	cmp	x1, x0
    c234: 54000629     	b.ls	0xc2f8 <.text+0xb2f8>
    c238: aa0003e8     	mov	x8, x0
    c23c: aa0203e9     	mov	x9, x2
    c240: f840842a     	ldr	x10, [x1], #0x8
    c244: d1002129     	sub	x9, x9, #0x8
    c248: f1001d3f     	cmp	x9, #0x7
    c24c: f800850a     	str	x10, [x8], #0x8
    c250: 54ffff88     	b.hi	0xc240 <.text+0xb240>
    c254: f2400849     	ands	x9, x2, #0x7
    c258: 54000960     	b.eq	0xc384 <.text+0xb384>
    c25c: aa1f03ea     	mov	x10, xzr
    c260: 386a682b     	ldrb	w11, [x1, x10]
    c264: 382a690b     	strb	w11, [x8, x10]
    c268: 9100054a     	add	x10, x10, #0x1
    c26c: eb0a013f     	cmp	x9, x10
    c270: 54ffff81     	b.ne	0xc260 <.text+0xb260>
    c274: 14000044     	b	0xc384 <.text+0xb384>
    c278: 54000862     	b.hs	0xc384 <.text+0xb384>
    c27c: b4000842     	cbz	x2, 0xc384 <.text+0xb384>
    c280: d1000428     	sub	x8, x1, #0x1
    c284: d1000409     	sub	x9, x0, #0x1
    c288: 3862690a     	ldrb	w10, [x8, x2]
    c28c: f100044b     	subs	x11, x2, #0x1
    c290: 3822692a     	strb	w10, [x9, x2]
    c294: aa0b03e2     	mov	x2, x11
    c298: 54ffff81     	b.ne	0xc288 <.text+0xb288>
    c29c: 1400003a     	b	0xc384 <.text+0xb384>
    c2a0: f100105f     	cmp	x2, #0x4
    c2a4: 54fffac3     	b.lo	0xc1fc <.text+0xb1fc>
    c2a8: 92400428     	and	x8, x1, #0x3
    c2ac: b5fffa88     	cbnz	x8, 0xc1fc <.text+0xb1fc>
    c2b0: eb00003f     	cmp	x1, x0
    c2b4: 54000469     	b.ls	0xc340 <.text+0xb340>
    c2b8: aa0003e8     	mov	x8, x0
    c2bc: aa0203e9     	mov	x9, x2
    c2c0: b840442a     	ldr	w10, [x1], #0x4
    c2c4: d1001129     	sub	x9, x9, #0x4
    c2c8: f1000d3f     	cmp	x9, #0x3
    c2cc: b800450a     	str	w10, [x8], #0x4
    c2d0: 54ffff88     	b.hi	0xc2c0 <.text+0xb2c0>
    c2d4: f2400449     	ands	x9, x2, #0x3
    c2d8: 54000560     	b.eq	0xc384 <.text+0xb384>
    c2dc: aa1f03ea     	mov	x10, xzr
    c2e0: 386a682b     	ldrb	w11, [x1, x10]
    c2e4: 382a690b     	strb	w11, [x8, x10]
    c2e8: 9100054a     	add	x10, x10, #0x1
    c2ec: eb0a013f     	cmp	x9, x10
    c2f0: 54ffff81     	b.ne	0xc2e0 <.text+0xb2e0>
    c2f4: 14000024     	b	0xc384 <.text+0xb384>
    c2f8: 54000462     	b.hs	0xc384 <.text+0xb384>
    c2fc: 8b020008     	add	x8, x0, x2
    c300: 8b020029     	add	x9, x1, x2
    c304: f240084a     	ands	x10, x2, #0x7
    c308: 540000e0     	b.eq	0xc324 <.text+0xb324>
    c30c: 927df042     	and	x2, x2, #0xfffffffffffffff8
    c310: 385ffd2b     	ldrb	w11, [x9, #-0x1]!
    c314: f100054a     	subs	x10, x10, #0x1
    c318: 381ffd0b     	strb	w11, [x8, #-0x1]!
    c31c: 54ffffa1     	b.ne	0xc310 <.text+0xb310>
    c320: b4000322     	cbz	x2, 0xc384 <.text+0xb384>
    c324: d1002129     	sub	x9, x9, #0x8
    c328: d1002108     	sub	x8, x8, #0x8
    c32c: f85f852a     	ldr	x10, [x9], #-0x8
    c330: f1002042     	subs	x2, x2, #0x8
    c334: f81f850a     	str	x10, [x8], #-0x8
    c338: 54ffffa1     	b.ne	0xc32c <.text+0xb32c>
    c33c: 14000012     	b	0xc384 <.text+0xb384>
    c340: 54000222     	b.hs	0xc384 <.text+0xb384>
    c344: 8b020008     	add	x8, x0, x2
    c348: 8b020029     	add	x9, x1, x2
    c34c: f240044a     	ands	x10, x2, #0x3
    c350: 540000e0     	b.eq	0xc36c <.text+0xb36c>
    c354: 927ef442     	and	x2, x2, #0xfffffffffffffffc
    c358: 385ffd2b     	ldrb	w11, [x9, #-0x1]!
    c35c: f100054a     	subs	x10, x10, #0x1
    c360: 381ffd0b     	strb	w11, [x8, #-0x1]!
    c364: 54ffffa1     	b.ne	0xc358 <.text+0xb358>
    c368: b40000e2     	cbz	x2, 0xc384 <.text+0xb384>
    c36c: d1001129     	sub	x9, x9, #0x4
    c370: d1001108     	sub	x8, x8, #0x4
    c374: b85fc52a     	ldr	w10, [x9], #-0x4
    c378: f1001042     	subs	x2, x2, #0x4
    c37c: b81fc50a     	str	w10, [x8], #-0x4
    c380: 54ffffa1     	b.ne	0xc374 <.text+0xb374>
    c384: d65f03c0     	ret
    c388: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    c38c: 910003fd     	mov	x29, sp
    c390: 940005c0     	bl	0xda90 <.text+0xca90>
    c394: b4000140     	cbz	x0, 0xc3bc <.text+0xb3bc>
    c398: f9400803     	ldr	x3, [x0, #0x10]
    c39c: 90000028     	adrp	x8, 0x10000 <.text+0xf000>
    c3a0: 912bd508     	add	x8, x8, #0xaf5
    c3a4: b0000022     	adrp	x2, 0x11000
    c3a8: 912a4042     	add	x2, x2, #0xa90
    c3ac: aa0803e0     	mov	x0, x8
    c3b0: 2a1f03e1     	mov	w1, wzr
    c3b4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    c3b8: d61f0060     	br	x3
    c3bc: b2410fe0     	mov	x0, #-0x7ffffffffffffff9 // =-9223372036854775801
    c3c0: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    c3c4: d65f03c0     	ret
    c3c8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c3cc: f9000bf5     	str	x21, [sp, #0x10]
    c3d0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c3d4: 910003fd     	mov	x29, sp
    c3d8: b0000035     	adrp	x21, 0x11000
    c3dc: aa0103f3     	mov	x19, x1
    c3e0: aa0003f4     	mov	x20, x0
    c3e4: f9454aa8     	ldr	x8, [x21, #0xa90]
    c3e8: b5000088     	cbnz	x8, 0xc3f8 <.text+0xb3f8>
    c3ec: 97ffffe7     	bl	0xc388 <.text+0xb388>
    c3f0: f9454aa8     	ldr	x8, [x21, #0xa90]
    c3f4: b4000108     	cbz	x8, 0xc414 <.text+0xb414>
    c3f8: f9400902     	ldr	x2, [x8, #0x10]
    c3fc: aa1403e0     	mov	x0, x20
    c400: aa1303e1     	mov	x1, x19
    c404: f9400bf5     	ldr	x21, [sp, #0x10]
    c408: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c40c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c410: d61f0040     	br	x2
    c414: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c418: aa1f03e0     	mov	x0, xzr
    c41c: f9400bf5     	ldr	x21, [sp, #0x10]
    c420: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c424: d65f03c0     	ret
    c428: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c42c: f9000bf5     	str	x21, [sp, #0x10]
    c430: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c434: 910003fd     	mov	x29, sp
    c438: b0000035     	adrp	x21, 0x11000
    c43c: aa0103f3     	mov	x19, x1
    c440: aa0003f4     	mov	x20, x0
    c444: f9454aa8     	ldr	x8, [x21, #0xa90]
    c448: b5000088     	cbnz	x8, 0xc458 <.text+0xb458>
    c44c: 97ffffcf     	bl	0xc388 <.text+0xb388>
    c450: f9454aa8     	ldr	x8, [x21, #0xa90]
    c454: b4000108     	cbz	x8, 0xc474 <.text+0xb474>
    c458: f9401902     	ldr	x2, [x8, #0x30]
    c45c: aa1403e0     	mov	x0, x20
    c460: aa1303e1     	mov	x1, x19
    c464: f9400bf5     	ldr	x21, [sp, #0x10]
    c468: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c46c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c470: d61f0040     	br	x2
    c474: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c478: aa1f03e0     	mov	x0, xzr
    c47c: f9400bf5     	ldr	x21, [sp, #0x10]
    c480: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c484: d65f03c0     	ret
    c488: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c48c: f9000bf3     	str	x19, [sp, #0x10]
    c490: 910003fd     	mov	x29, sp
    c494: b0000033     	adrp	x19, 0x11000
    c498: f9454a68     	ldr	x8, [x19, #0xa90]
    c49c: b5000088     	cbnz	x8, 0xc4ac <.text+0xb4ac>
    c4a0: 97ffffba     	bl	0xc388 <.text+0xb388>
    c4a4: f9454a68     	ldr	x8, [x19, #0xa90]
    c4a8: b40000a8     	cbz	x8, 0xc4bc <.text+0xb4bc>
    c4ac: f9401500     	ldr	x0, [x8, #0x28]
    c4b0: f9400bf3     	ldr	x19, [sp, #0x10]
    c4b4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c4b8: d61f0000     	br	x0
    c4bc: f9400bf3     	ldr	x19, [sp, #0x10]
    c4c0: aa1f03e0     	mov	x0, xzr
    c4c4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c4c8: d65f03c0     	ret
    c4cc: 52800060     	mov	w0, #0x3                // =3
    c4d0: 52800021     	mov	w1, #0x1                // =1
    c4d4: 17ffffd5     	b	0xc428 <.text+0xb428>
    c4d8: d5087620     	dc	ivac, x0
    c4dc: d65f03c0     	ret
    c4e0: d50b7a20     	dc	cvac, x0
    c4e4: d65f03c0     	ret
    c4e8: d50b7e20     	dc	civac, x0
    c4ec: d65f03c0     	ret
    c4f0: d5033f9f     	dsb	sy
    c4f4: d65f03c0     	ret
    c4f8: d5033fdf     	isb
    c4fc: d65f03c0     	ret
    c500: d2800020     	mov	x0, #0x1                // =1
    c504: d65f03c0     	ret
    c508: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    c50c: 910003fd     	mov	x29, sp
    c510: b0000020     	adrp	x0, 0x11000
    c514: 9100e000     	add	x0, x0, #0x38
    c518: 97ffd6b4     	bl	0x1fe8 <.text+0xfe8>
    c51c: b4000040     	cbz	x0, 0xc524 <.text+0xb524>
    c520: f9400c00     	ldr	x0, [x0, #0x18]
    c524: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    c528: d65f03c0     	ret
    c52c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c530: f9000bf3     	str	x19, [sp, #0x10]
    c534: 910003fd     	mov	x29, sp
    c538: eb03003f     	cmp	x1, x3
    c53c: 9a833033     	csel	x19, x1, x3, lo
    c540: aa0203e1     	mov	x1, x2
    c544: aa1303e2     	mov	x2, x19
    c548: 97fffef6     	bl	0xc120 <.text+0xb120>
    c54c: aa1303e0     	mov	x0, x19
    c550: f9400bf3     	ldr	x19, [sp, #0x10]
    c554: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c558: d65f03c0     	ret
    c55c: 1400057c     	b	0xdb4c <.text+0xcb4c>
    c560: 1400057d     	b	0xdb54 <.text+0xcb54>
    c564: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c568: f9000bf3     	str	x19, [sp, #0x10]
    c56c: 910003fd     	mov	x29, sp
    c570: b40003e0     	cbz	x0, 0xc5ec <.text+0xb5ec>
    c574: aa0003f3     	mov	x19, x0
    c578: 39401008     	ldrb	w8, [x0, #0x4]
    c57c: f9400400     	ldr	x0, [x0, #0x8]
    c580: 37000088     	tbnz	w8, #0x0, 0xc590 <.text+0xb590>
    c584: f9400bf3     	ldr	x19, [sp, #0x10]
    c588: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c58c: 17ffd6bd     	b	0x2080 <.text+0x1080>
    c590: 97ffd6cc     	bl	0x20c0 <.text+0x10c0>
    c594: 72001c1f     	tst	w0, #0xff
    c598: 54000220     	b.eq	0xc5dc <.text+0xb5dc>
    c59c: f9400a68     	ldr	x8, [x19, #0x10]
    c5a0: 5280004a     	mov	w10, #0x2               // =2
    c5a4: b9401a69     	ldr	w9, [x19, #0x18]
    c5a8: f100011f     	cmp	x8, #0x0
    c5ac: 9a880548     	csinc	x8, x10, x8, eq
    c5b0: eb09011f     	cmp	x8, x9
    c5b4: f9000a68     	str	x8, [x19, #0x10]
    c5b8: 54000069     	b.ls	0xc5c4 <.text+0xb5c4>
    c5bc: b9001a68     	str	w8, [x19, #0x18]
    c5c0: 14000003     	b	0xc5cc <.text+0xb5cc>
    c5c4: f100091f     	cmp	x8, #0x2
    c5c8: 540000a3     	b.lo	0xc5dc <.text+0xb5dc>
    c5cc: b9401e68     	ldr	w8, [x19, #0x1c]
    c5d0: 11000508     	add	w8, w8, #0x1
    c5d4: b9001e68     	str	w8, [x19, #0x1c]
    c5d8: 14000005     	b	0xc5ec <.text+0xb5ec>
    c5dc: f9400660     	ldr	x0, [x19, #0x8]
    c5e0: 97ffd6a8     	bl	0x2080 <.text+0x1080>
    c5e4: 52800028     	mov	w8, #0x1                // =1
    c5e8: f9000a68     	str	x8, [x19, #0x10]
    c5ec: f9400bf3     	ldr	x19, [sp, #0x10]
    c5f0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c5f4: d65f03c0     	ret
    c5f8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c5fc: f9000bf3     	str	x19, [sp, #0x10]
    c600: 910003fd     	mov	x29, sp
    c604: b4000200     	cbz	x0, 0xc644 <.text+0xb644>
    c608: aa0003f3     	mov	x19, x0
    c60c: 39401008     	ldrb	w8, [x0, #0x4]
    c610: f9400400     	ldr	x0, [x0, #0x8]
    c614: 37000088     	tbnz	w8, #0x0, 0xc624 <.text+0xb624>
    c618: f9400bf3     	ldr	x19, [sp, #0x10]
    c61c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c620: 17ffd6a0     	b	0x20a0 <.text+0x10a0>
    c624: 97ffd6a7     	bl	0x20c0 <.text+0x10c0>
    c628: 72001c1f     	tst	w0, #0xff
    c62c: 54000120     	b.eq	0xc650 <.text+0xb650>
    c630: f9400a68     	ldr	x8, [x19, #0x10]
    c634: b4000108     	cbz	x8, 0xc654 <.text+0xb654>
    c638: f1000508     	subs	x8, x8, #0x1
    c63c: f9000a68     	str	x8, [x19, #0x10]
    c640: 540000c0     	b.eq	0xc658 <.text+0xb658>
    c644: f9400bf3     	ldr	x19, [sp, #0x10]
    c648: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c64c: d65f03c0     	ret
    c650: 14000000     	b	0xc650 <.text+0xb650>
    c654: 14000000     	b	0xc654 <.text+0xb654>
    c658: f9400660     	ldr	x0, [x19, #0x8]
    c65c: 17ffffef     	b	0xc618 <.text+0xb618>
    c660: b4000080     	cbz	x0, 0xc670 <.text+0xb670>
    c664: f9401400     	ldr	x0, [x0, #0x28]
    c668: b4000040     	cbz	x0, 0xc670 <.text+0xb670>
    c66c: 1400048a     	b	0xd894 <.text+0xc894>
    c670: d65f03c0     	ret
    c674: b4000080     	cbz	x0, 0xc684 <.text+0xb684>
    c678: f9401400     	ldr	x0, [x0, #0x28]
    c67c: b4000040     	cbz	x0, 0xc684 <.text+0xb684>
    c680: 14000489     	b	0xd8a4 <.text+0xc8a4>
    c684: d65f03c0     	ret
    c688: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c68c: a90157f6     	stp	x22, x21, [sp, #0x10]
    c690: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c694: 910003fd     	mov	x29, sp
    c698: b40003e0     	cbz	x0, 0xc714 <.text+0xb714>
    c69c: aa0203f4     	mov	x20, x2
    c6a0: 2a0103f6     	mov	w22, w1
    c6a4: 2a1f03e1     	mov	w1, wzr
    c6a8: 52800602     	mov	w2, #0x30               // =48
    c6ac: 2a0303f3     	mov	w19, w3
    c6b0: aa0003f5     	mov	x21, x0
    c6b4: 97fff840     	bl	0xa7b4 <.text+0x97b4>
    c6b8: 710022df     	cmp	w22, #0x8
    c6bc: 52800108     	mov	w8, #0x8                // =8
    c6c0: 1a8882c8     	csel	w8, w22, w8, hi
    c6c4: 9100a2a1     	add	x1, x21, #0x28
    c6c8: 52800200     	mov	w0, #0x10               // =16
    c6cc: aa1f03e2     	mov	x2, xzr
    c6d0: b9001aa8     	str	w8, [x21, #0x18]
    c6d4: 940004d9     	bl	0xda38 <.text+0xca38>
    c6d8: 340003a0     	cbz	w0, 0xc74c <.text+0xb74c>
    c6dc: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c6e0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c6e4: 913db821     	add	x1, x1, #0xf6e
    c6e8: 2a1f03e2     	mov	w2, wzr
    c6ec: 2a1f03e3     	mov	w3, wzr
    c6f0: 2a1f03e4     	mov	w4, wzr
    c6f4: 97ffd501     	bl	0x1af8 <.text+0xaf8>
    c6f8: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c6fc: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c700: 912c1000     	add	x0, x0, #0xb04
    c704: 52802101     	mov	w1, #0x108              // =264
    c708: 913d8042     	add	x2, x2, #0xf60
    c70c: 97ffd53b     	bl	0x1bf8 <.text+0xbf8>
    c710: 14000000     	b	0xc710 <.text+0xb710>
    c714: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c718: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c71c: 913db821     	add	x1, x1, #0xf6e
    c720: 2a1f03e2     	mov	w2, wzr
    c724: 2a1f03e3     	mov	w3, wzr
    c728: 2a1f03e4     	mov	w4, wzr
    c72c: 97ffd4f3     	bl	0x1af8 <.text+0xaf8>
    c730: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c734: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c738: 912c1000     	add	x0, x0, #0xb04
    c73c: 913d8042     	add	x2, x2, #0xf60
    c740: 52801fe1     	mov	w1, #0xff               // =255
    c744: 97ffd52d     	bl	0x1bf8 <.text+0xbf8>
    c748: 14000000     	b	0xc748 <.text+0xb748>
    c74c: 34000153     	cbz	w19, 0xc774 <.text+0xb774>
    c750: b40001b4     	cbz	x20, 0xc784 <.text+0xb784>
    c754: aa1503e0     	mov	x0, x21
    c758: aa1403e1     	mov	x1, x20
    c75c: 2a1303e2     	mov	w2, w19
    c760: b9000ab3     	str	w19, [x21, #0x8]
    c764: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c768: a94157f6     	ldp	x22, x21, [sp, #0x10]
    c76c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c770: 14000013     	b	0xc7bc <.text+0xb7bc>
    c774: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c778: a94157f6     	ldp	x22, x21, [sp, #0x10]
    c77c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c780: d65f03c0     	ret
    c784: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c788: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c78c: 913db821     	add	x1, x1, #0xf6e
    c790: 2a1f03e2     	mov	w2, wzr
    c794: 2a1f03e3     	mov	w3, wzr
    c798: 2a1f03e4     	mov	w4, wzr
    c79c: 97ffd4d7     	bl	0x1af8 <.text+0xaf8>
    c7a0: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c7a4: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c7a8: 912c1000     	add	x0, x0, #0xb04
    c7ac: 52802181     	mov	w1, #0x10c              // =268
    c7b0: 913d8042     	add	x2, x2, #0xf60
    c7b4: 97ffd511     	bl	0x1bf8 <.text+0xbf8>
    c7b8: 14000000     	b	0xc7b8 <.text+0xb7b8>
    c7bc: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c7c0: f9000bf5     	str	x21, [sp, #0x10]
    c7c4: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c7c8: 910003fd     	mov	x29, sp
    c7cc: b4000280     	cbz	x0, 0xc81c <.text+0xb81c>
    c7d0: aa0103f4     	mov	x20, x1
    c7d4: b4000401     	cbz	x1, 0xc854 <.text+0xb854>
    c7d8: 2a0203f5     	mov	w21, w2
    c7dc: 71003c5f     	cmp	w2, #0xf
    c7e0: 54000568     	b.hi	0xc88c <.text+0xb88c>
    c7e4: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c7e8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c7ec: 913db821     	add	x1, x1, #0xf6e
    c7f0: 2a1f03e2     	mov	w2, wzr
    c7f4: 2a1f03e3     	mov	w3, wzr
    c7f8: 2a1f03e4     	mov	w4, wzr
    c7fc: 97ffd4bf     	bl	0x1af8 <.text+0xaf8>
    c800: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c804: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c808: 912c1000     	add	x0, x0, #0xb04
    c80c: 52801541     	mov	w1, #0xaa               // =170
    c810: 913d8042     	add	x2, x2, #0xf60
    c814: 97ffd4f9     	bl	0x1bf8 <.text+0xbf8>
    c818: 14000000     	b	0xc818 <.text+0xb818>
    c81c: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c820: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c824: 913db821     	add	x1, x1, #0xf6e
    c828: 2a1f03e2     	mov	w2, wzr
    c82c: 2a1f03e3     	mov	w3, wzr
    c830: 2a1f03e4     	mov	w4, wzr
    c834: 97ffd4b1     	bl	0x1af8 <.text+0xaf8>
    c838: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c83c: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c840: 912c1000     	add	x0, x0, #0xb04
    c844: 528014a1     	mov	w1, #0xa5               // =165
    c848: 913d8042     	add	x2, x2, #0xf60
    c84c: 97ffd4eb     	bl	0x1bf8 <.text+0xbf8>
    c850: 14000000     	b	0xc850 <.text+0xb850>
    c854: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c858: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c85c: 913db821     	add	x1, x1, #0xf6e
    c860: 2a1f03e2     	mov	w2, wzr
    c864: 2a1f03e3     	mov	w3, wzr
    c868: 2a1f03e4     	mov	w4, wzr
    c86c: 97ffd4a3     	bl	0x1af8 <.text+0xaf8>
    c870: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c874: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c878: 912c1000     	add	x0, x0, #0xb04
    c87c: 528014c1     	mov	w1, #0xa6               // =166
    c880: 913d8042     	add	x2, x2, #0xf60
    c884: 97ffd4dd     	bl	0x1bf8 <.text+0xbf8>
    c888: 14000000     	b	0xc888 <.text+0xb888>
    c88c: b9000a95     	str	w21, [x20, #0x8]
    c890: aa0003f3     	mov	x19, x0
    c894: f9401400     	ldr	x0, [x0, #0x28]
    c898: b4000040     	cbz	x0, 0xc8a0 <.text+0xb8a0>
    c89c: 940003fe     	bl	0xd894 <.text+0xc894>
    c8a0: f9400268     	ldr	x8, [x19]
    c8a4: f9000288     	str	x8, [x20]
    c8a8: b9400e68     	ldr	w8, [x19, #0xc]
    c8ac: f9401660     	ldr	x0, [x19, #0x28]
    c8b0: f9000274     	str	x20, [x19]
    c8b4: 11000508     	add	w8, w8, #0x1
    c8b8: b9000e68     	str	w8, [x19, #0xc]
    c8bc: b4000040     	cbz	x0, 0xc8c4 <.text+0xb8c4>
    c8c0: 940003f9     	bl	0xd8a4 <.text+0xc8a4>
    c8c4: b9401a68     	ldr	w8, [x19, #0x18]
    c8c8: 510042b5     	sub	w21, w21, #0x10
    c8cc: 6b0802bf     	cmp	w21, w8
    c8d0: 54000223     	b.lo	0xc914 <.text+0xb914>
    c8d4: 91003294     	add	x20, x20, #0xc
    c8d8: aa1303e0     	mov	x0, x19
    c8dc: aa1403e1     	mov	x1, x20
    c8e0: 940000eb     	bl	0xcc8c <.text+0xbc8c>
    c8e4: aa1303e0     	mov	x0, x19
    c8e8: 97ffff5e     	bl	0xc660 <.text+0xb660>
    c8ec: b9401e68     	ldr	w8, [x19, #0x1c]
    c8f0: aa1303e0     	mov	x0, x19
    c8f4: 11000508     	add	w8, w8, #0x1
    c8f8: b9001e68     	str	w8, [x19, #0x1c]
    c8fc: 97ffff5e     	bl	0xc674 <.text+0xb674>
    c900: b9401a68     	ldr	w8, [x19, #0x18]
    c904: 8b080294     	add	x20, x20, x8
    c908: 4b0802b5     	sub	w21, w21, w8
    c90c: 6b0802bf     	cmp	w21, w8
    c910: 54fffe42     	b.hs	0xc8d8 <.text+0xb8d8>
    c914: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    c918: f9400bf5     	ldr	x21, [sp, #0x10]
    c91c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    c920: d65f03c0     	ret
    c924: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    c928: f9000bf5     	str	x21, [sp, #0x10]
    c92c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    c930: 910003fd     	mov	x29, sp
    c934: 7100205f     	cmp	w2, #0x8
    c938: 52800108     	mov	w8, #0x8                // =8
    c93c: 1a888048     	csel	w8, w2, w8, hi
    c940: 321e07e9     	orr	w9, wzr, #0xc
    c944: 7100003f     	cmp	w1, #0x0
    c948: f9000fbf     	str	xzr, [x29, #0x18]
    c94c: 1b012508     	madd	w8, w8, w1, w9
    c950: 1a8803f5     	csel	w21, wzr, w8, eq
    c954: b40002a0     	cbz	x0, 0xc9a8 <.text+0xb9a8>
    c958: aa0003f3     	mov	x19, x0
    c95c: 910063a1     	add	x1, x29, #0x18
    c960: 2a1503e0     	mov	w0, w21
    c964: 2a0203f4     	mov	w20, w2
    c968: 9400043b     	bl	0xda54 <.text+0xca54>
    c96c: 340003a0     	cbz	w0, 0xc9e0 <.text+0xb9e0>
    c970: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c974: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c978: 913db821     	add	x1, x1, #0xf6e
    c97c: 2a1f03e2     	mov	w2, wzr
    c980: 2a1f03e3     	mov	w3, wzr
    c984: 2a1f03e4     	mov	w4, wzr
    c988: 97ffd45c     	bl	0x1af8 <.text+0xaf8>
    c98c: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c990: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c994: 912c1000     	add	x0, x0, #0xb04
    c998: 528025a1     	mov	w1, #0x12d              // =301
    c99c: 913d8042     	add	x2, x2, #0xf60
    c9a0: 97ffd496     	bl	0x1bf8 <.text+0xbf8>
    c9a4: 14000000     	b	0xc9a4 <.text+0xb9a4>
    c9a8: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    c9ac: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    c9b0: 913db821     	add	x1, x1, #0xf6e
    c9b4: 2a1f03e2     	mov	w2, wzr
    c9b8: 2a1f03e3     	mov	w3, wzr
    c9bc: 2a1f03e4     	mov	w4, wzr
    c9c0: 97ffd44e     	bl	0x1af8 <.text+0xaf8>
    c9c4: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    c9c8: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    c9cc: 912c1000     	add	x0, x0, #0xb04
    c9d0: 52802581     	mov	w1, #0x12c              // =300
    c9d4: 913d8042     	add	x2, x2, #0xf60
    c9d8: 97ffd488     	bl	0x1bf8 <.text+0xbf8>
    c9dc: 14000000     	b	0xc9dc <.text+0xb9dc>
    c9e0: f9400fa2     	ldr	x2, [x29, #0x18]
    c9e4: aa1303e0     	mov	x0, x19
    c9e8: 2a1403e1     	mov	w1, w20
    c9ec: 2a1503e3     	mov	w3, w21
    c9f0: 97ffff26     	bl	0xc688 <.text+0xb688>
    c9f4: 90000008     	adrp	x8, 0xc000 <.text+0xb000>
    c9f8: f9400bf5     	ldr	x21, [sp, #0x10]
    c9fc: 91284108     	add	x8, x8, #0xa10
    ca00: f9001268     	str	x8, [x19, #0x20]
    ca04: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    ca08: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    ca0c: d65f03c0     	ret
    ca10: d10083ff     	sub	sp, sp, #0x20
    ca14: a9017bfd     	stp	x29, x30, [sp, #0x10]
    ca18: 910043fd     	add	x29, sp, #0x10
    ca1c: 910023e1     	add	x1, sp, #0x8
    ca20: f90007ff     	str	xzr, [sp, #0x8]
    ca24: 9400040c     	bl	0xda54 <.text+0xca54>
    ca28: f94007e8     	ldr	x8, [sp, #0x8]
    ca2c: 7100001f     	cmp	w0, #0x0
    ca30: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    ca34: 9a9f0100     	csel	x0, x8, xzr, eq
    ca38: 910083ff     	add	sp, sp, #0x20
    ca3c: d65f03c0     	ret
    ca40: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ca44: a9014ff4     	stp	x20, x19, [sp, #0x10]
    ca48: 910003fd     	mov	x29, sp
    ca4c: b4000240     	cbz	x0, 0xca94 <.text+0xba94>
    ca50: aa0103f4     	mov	x20, x1
    ca54: b40003c1     	cbz	x1, 0xcacc <.text+0xbacc>
    ca58: 29400682     	ldp	w2, w1, [x20]
    ca5c: aa0003f3     	mov	x19, x0
    ca60: 97ffffb1     	bl	0xc924 <.text+0xb924>
    ca64: b9400a88     	ldr	w8, [x20, #0x8]
    ca68: 340000e8     	cbz	w8, 0xca84 <.text+0xba84>
    ca6c: b9401a69     	ldr	w9, [x19, #0x18]
    ca70: 5280010a     	mov	w10, #0x8               // =8
    ca74: 7100213f     	cmp	w9, #0x8
    ca78: 1a8a8129     	csel	w9, w9, w10, hi
    ca7c: 321e07ea     	orr	w10, wzr, #0xc
    ca80: 1b082928     	madd	w8, w9, w8, w10
    ca84: b9000a68     	str	w8, [x19, #0x8]
    ca88: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    ca8c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ca90: d65f03c0     	ret
    ca94: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    ca98: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    ca9c: 913db821     	add	x1, x1, #0xf6e
    caa0: 2a1f03e2     	mov	w2, wzr
    caa4: 2a1f03e3     	mov	w3, wzr
    caa8: 2a1f03e4     	mov	w4, wzr
    caac: 97ffd413     	bl	0x1af8 <.text+0xaf8>
    cab0: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cab4: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cab8: 912c1000     	add	x0, x0, #0xb04
    cabc: 528029a1     	mov	w1, #0x14d              // =333
    cac0: 913d8042     	add	x2, x2, #0xf60
    cac4: 97ffd44d     	bl	0x1bf8 <.text+0xbf8>
    cac8: 14000000     	b	0xcac8 <.text+0xbac8>
    cacc: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    cad0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cad4: 913db821     	add	x1, x1, #0xf6e
    cad8: 2a1f03e2     	mov	w2, wzr
    cadc: 2a1f03e3     	mov	w3, wzr
    cae0: 2a1f03e4     	mov	w4, wzr
    cae4: 97ffd405     	bl	0x1af8 <.text+0xaf8>
    cae8: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    caec: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    caf0: 912c1000     	add	x0, x0, #0xb04
    caf4: 528029c1     	mov	w1, #0x14e              // =334
    caf8: 913d8042     	add	x2, x2, #0xf60
    cafc: 97ffd43f     	bl	0x1bf8 <.text+0xbf8>
    cb00: 14000000     	b	0xcb00 <.text+0xbb00>
    cb04: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    cb08: a9014ff4     	stp	x20, x19, [sp, #0x10]
    cb0c: 910003fd     	mov	x29, sp
    cb10: b4000260     	cbz	x0, 0xcb5c <.text+0xbb5c>
    cb14: aa0003f3     	mov	x19, x0
    cb18: 94000023     	bl	0xcba4 <.text+0xbba4>
    cb1c: b50003e0     	cbnz	x0, 0xcb98 <.text+0xbb98>
    cb20: f9401268     	ldr	x8, [x19, #0x20]
    cb24: b4000388     	cbz	x8, 0xcb94 <.text+0xbb94>
    cb28: b9400a74     	ldr	w20, [x19, #0x8]
    cb2c: 34000354     	cbz	w20, 0xcb94 <.text+0xbb94>
    cb30: 2a1403e0     	mov	w0, w20
    cb34: d63f0100     	blr	x8
    cb38: b4000300     	cbz	x0, 0xcb98 <.text+0xbb98>
    cb3c: aa0003e1     	mov	x1, x0
    cb40: aa1303e0     	mov	x0, x19
    cb44: 2a1403e2     	mov	w2, w20
    cb48: 97ffff1d     	bl	0xc7bc <.text+0xb7bc>
    cb4c: aa1303e0     	mov	x0, x19
    cb50: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    cb54: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cb58: 14000013     	b	0xcba4 <.text+0xbba4>
    cb5c: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    cb60: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cb64: 913db821     	add	x1, x1, #0xf6e
    cb68: 2a1f03e2     	mov	w2, wzr
    cb6c: 2a1f03e3     	mov	w3, wzr
    cb70: 2a1f03e4     	mov	w4, wzr
    cb74: 97ffd3e1     	bl	0x1af8 <.text+0xaf8>
    cb78: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cb7c: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cb80: 912c1000     	add	x0, x0, #0xb04
    cb84: 52802c21     	mov	w1, #0x161              // =353
    cb88: 913d8042     	add	x2, x2, #0xf60
    cb8c: 97ffd41b     	bl	0x1bf8 <.text+0xbf8>
    cb90: 14000000     	b	0xcb90 <.text+0xbb90>
    cb94: aa1f03e0     	mov	x0, xzr
    cb98: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    cb9c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cba0: d65f03c0     	ret
    cba4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    cba8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    cbac: 910003fd     	mov	x29, sp
    cbb0: aa0003f3     	mov	x19, x0
    cbb4: 97fffeab     	bl	0xc660 <.text+0xb660>
    cbb8: f9400a74     	ldr	x20, [x19, #0x10]
    cbbc: b4000074     	cbz	x20, 0xcbc8 <.text+0xbbc8>
    cbc0: f9400288     	ldr	x8, [x20]
    cbc4: f9000a68     	str	x8, [x19, #0x10]
    cbc8: aa1303e0     	mov	x0, x19
    cbcc: 97fffeaa     	bl	0xc674 <.text+0xb674>
    cbd0: aa1403e0     	mov	x0, x20
    cbd4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    cbd8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cbdc: d65f03c0     	ret
    cbe0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    cbe4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    cbe8: 910003fd     	mov	x29, sp
    cbec: b4000180     	cbz	x0, 0xcc1c <.text+0xbc1c>
    cbf0: aa0103f4     	mov	x20, x1
    cbf4: b4000301     	cbz	x1, 0xcc54 <.text+0xbc54>
    cbf8: aa0003f3     	mov	x19, x0
    cbfc: 97fffe99     	bl	0xc660 <.text+0xb660>
    cc00: f9400a68     	ldr	x8, [x19, #0x10]
    cc04: aa1303e0     	mov	x0, x19
    cc08: f9000288     	str	x8, [x20]
    cc0c: f9000a74     	str	x20, [x19, #0x10]
    cc10: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    cc14: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cc18: 17fffe97     	b	0xc674 <.text+0xb674>
    cc1c: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    cc20: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cc24: 913db821     	add	x1, x1, #0xf6e
    cc28: 2a1f03e2     	mov	w2, wzr
    cc2c: 2a1f03e3     	mov	w3, wzr
    cc30: 2a1f03e4     	mov	w4, wzr
    cc34: 97ffd3b1     	bl	0x1af8 <.text+0xaf8>
    cc38: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cc3c: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cc40: 912c1000     	add	x0, x0, #0xb04
    cc44: 52802fe1     	mov	w1, #0x17f              // =383
    cc48: 913d8042     	add	x2, x2, #0xf60
    cc4c: 97ffd3eb     	bl	0x1bf8 <.text+0xbf8>
    cc50: 14000000     	b	0xcc50 <.text+0xbc50>
    cc54: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    cc58: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cc5c: 913db821     	add	x1, x1, #0xf6e
    cc60: 2a1f03e2     	mov	w2, wzr
    cc64: 2a1f03e3     	mov	w3, wzr
    cc68: 2a1f03e4     	mov	w4, wzr
    cc6c: 97ffd3a3     	bl	0x1af8 <.text+0xaf8>
    cc70: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cc74: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cc78: 912c1000     	add	x0, x0, #0xb04
    cc7c: 913d8042     	add	x2, x2, #0xf60
    cc80: 52803001     	mov	w1, #0x180              // =384
    cc84: 97ffd3dd     	bl	0x1bf8 <.text+0xbf8>
    cc88: 14000000     	b	0xcc88 <.text+0xbc88>
    cc8c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    cc90: a9014ff4     	stp	x20, x19, [sp, #0x10]
    cc94: 910003fd     	mov	x29, sp
    cc98: b4000161     	cbz	x1, 0xccc4 <.text+0xbcc4>
    cc9c: aa0103f3     	mov	x19, x1
    cca0: aa0003f4     	mov	x20, x0
    cca4: 97fffe6f     	bl	0xc660 <.text+0xb660>
    cca8: f9400a88     	ldr	x8, [x20, #0x10]
    ccac: aa1403e0     	mov	x0, x20
    ccb0: f9000268     	str	x8, [x19]
    ccb4: f9000a93     	str	x19, [x20, #0x10]
    ccb8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    ccbc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ccc0: 17fffe6d     	b	0xc674 <.text+0xb674>
    ccc4: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    ccc8: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cccc: 913db821     	add	x1, x1, #0xf6e
    ccd0: 2a1f03e2     	mov	w2, wzr
    ccd4: 2a1f03e3     	mov	w3, wzr
    ccd8: 2a1f03e4     	mov	w4, wzr
    ccdc: 97ffd387     	bl	0x1af8 <.text+0xaf8>
    cce0: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cce4: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cce8: 912c1000     	add	x0, x0, #0xb04
    ccec: 52800d81     	mov	w1, #0x6c               // =108
    ccf0: 913d8042     	add	x2, x2, #0xf60
    ccf4: 97ffd3c1     	bl	0x1bf8 <.text+0xbf8>
    ccf8: 14000000     	b	0xccf8 <.text+0xbcf8>
    ccfc: 17ffd4e0     	b	0x207c <.text+0x107c>
    cd00: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    cd04: f9000bf3     	str	x19, [sp, #0x10]
    cd08: 910003fd     	mov	x29, sp
    cd0c: 2a0003f3     	mov	w19, w0
    cd10: 11001000     	add	w0, w0, #0x4
    cd14: 910063a1     	add	x1, x29, #0x18
    cd18: f9000fbf     	str	xzr, [x29, #0x18]
    cd1c: 9400034e     	bl	0xda54 <.text+0xca54>
    cd20: 2a0003e8     	mov	w8, w0
    cd24: aa1f03e0     	mov	x0, xzr
    cd28: 350000a8     	cbnz	w8, 0xcd3c <.text+0xbd3c>
    cd2c: f9400fa8     	ldr	x8, [x29, #0x18]
    cd30: b9000113     	str	w19, [x8]
    cd34: f9400fa8     	ldr	x8, [x29, #0x18]
    cd38: 91001100     	add	x0, x8, #0x4
    cd3c: f9400bf3     	ldr	x19, [sp, #0x10]
    cd40: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cd44: d65f03c0     	ret
    cd48: b0000028     	adrp	x8, 0x11000
    cd4c: 52800029     	mov	w9, #0x1                // =1
    cd50: b90a9909     	str	w9, [x8, #0xa98]
    cd54: d65f03c0     	ret
    cd58: b0000028     	adrp	x8, 0x11000
    cd5c: b90a991f     	str	wzr, [x8, #0xa98]
    cd60: d65f03c0     	ret
    cd64: d100c3ff     	sub	sp, sp, #0x30
    cd68: a9017bfd     	stp	x29, x30, [sp, #0x10]
    cd6c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    cd70: 910043fd     	add	x29, sp, #0x10
    cd74: 7100041f     	cmp	w0, #0x1
    cd78: f90007ff     	str	xzr, [sp, #0x8]
    cd7c: 540000e1     	b.ne	0xcd98 <.text+0xbd98>
    cd80: b0000020     	adrp	x0, 0x11000
    cd84: 911d6000     	add	x0, x0, #0x758
    cd88: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    cd8c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    cd90: 9100c3ff     	add	sp, sp, #0x30
    cd94: d65f03c0     	ret
    cd98: 2a0103f3     	mov	w19, w1
    cd9c: 2a0003f4     	mov	w20, w0
    cda0: 910023e1     	add	x1, sp, #0x8
    cda4: 52800300     	mov	w0, #0x18               // =24
    cda8: 9400032b     	bl	0xda54 <.text+0xca54>
    cdac: 340001e0     	cbz	w0, 0xcde8 <.text+0xbde8>
    cdb0: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    cdb4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    cdb8: 913db821     	add	x1, x1, #0xf6e
    cdbc: 2a1f03e2     	mov	w2, wzr
    cdc0: 2a1f03e3     	mov	w3, wzr
    cdc4: 2a1f03e4     	mov	w4, wzr
    cdc8: 97ffd34c     	bl	0x1af8 <.text+0xaf8>
    cdcc: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cdd0: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cdd4: 912c3c00     	add	x0, x0, #0xb0f
    cdd8: 52800981     	mov	w1, #0x4c               // =76
    cddc: 913d8042     	add	x2, x2, #0xf60
    cde0: 97ffd386     	bl	0x1bf8 <.text+0xbf8>
    cde4: 14000000     	b	0xcde4 <.text+0xbde4>
    cde8: f94007e0     	ldr	x0, [sp, #0x8]
    cdec: b4fffce0     	cbz	x0, 0xcd88 <.text+0xbd88>
    cdf0: 2a1f03e1     	mov	w1, wzr
    cdf4: 52800302     	mov	w2, #0x18               // =24
    cdf8: 97fff66f     	bl	0xa7b4 <.text+0x97b4>
    cdfc: f94007e0     	ldr	x0, [sp, #0x8]
    ce00: 2a1403e1     	mov	w1, w20
    ce04: 2a1303e2     	mov	w2, w19
    ce08: b9001013     	str	w19, [x0, #0x10]
    ce0c: 94000031     	bl	0xced0 <.text+0xbed0>
    ce10: 340000a0     	cbz	w0, 0xce24 <.text+0xbe24>
    ce14: f94007e0     	ldr	x0, [sp, #0x8]
    ce18: 94000316     	bl	0xda70 <.text+0xca70>
    ce1c: aa1f03e0     	mov	x0, xzr
    ce20: 17ffffda     	b	0xcd88 <.text+0xbd88>
    ce24: f94007e0     	ldr	x0, [sp, #0x8]
    ce28: 17ffffd8     	b	0xcd88 <.text+0xbd88>
    ce2c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ce30: f9000bf3     	str	x19, [sp, #0x10]
    ce34: 910003fd     	mov	x29, sp
    ce38: b40001e0     	cbz	x0, 0xce74 <.text+0xbe74>
    ce3c: aa0003f3     	mov	x19, x0
    ce40: b0000028     	adrp	x8, 0x11000
    ce44: 911d6108     	add	x8, x8, #0x758
    ce48: eb08001f     	cmp	x0, x8
    ce4c: 54000140     	b.eq	0xce74 <.text+0xbe74>
    ce50: f9400668     	ldr	x8, [x19, #0x8]
    ce54: f9400908     	ldr	x8, [x8, #0x10]
    ce58: b4000148     	cbz	x8, 0xce80 <.text+0xbe80>
    ce5c: f9400260     	ldr	x0, [x19]
    ce60: d63f0100     	blr	x8
    ce64: aa1303e0     	mov	x0, x19
    ce68: f9400bf3     	ldr	x19, [sp, #0x10]
    ce6c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ce70: 14000300     	b	0xda70 <.text+0xca70>
    ce74: f9400bf3     	ldr	x19, [sp, #0x10]
    ce78: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    ce7c: d65f03c0     	ret
    ce80: b0000001     	adrp	x1, 0xd000 <.text+0xc000>
    ce84: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    ce88: 913db821     	add	x1, x1, #0xf6e
    ce8c: 2a1f03e2     	mov	w2, wzr
    ce90: 2a1f03e3     	mov	w3, wzr
    ce94: 2a1f03e4     	mov	w4, wzr
    ce98: 97ffd318     	bl	0x1af8 <.text+0xaf8>
    ce9c: 90000020     	adrp	x0, 0x10000 <.text+0xf000>
    cea0: b0000002     	adrp	x2, 0xd000 <.text+0xc000>
    cea4: 912c3c00     	add	x0, x0, #0xb0f
    cea8: 913d8042     	add	x2, x2, #0xf60
    ceac: 52800c01     	mov	w1, #0x60               // =96
    ceb0: 97ffd352     	bl	0x1bf8 <.text+0xbf8>
    ceb4: 14000000     	b	0xceb4 <.text+0xbeb4>
    ceb8: 2a1f03e0     	mov	w0, wzr
    cebc: d65f03c0     	ret
    cec0: 2a1f03e0     	mov	w0, wzr
    cec4: d65f03c0     	ret
    cec8: 2a1f03e0     	mov	w0, wzr
    cecc: d65f03c0     	ret
    ced0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    ced4: f9000bf3     	str	x19, [sp, #0x10]
    ced8: 910003fd     	mov	x29, sp
    cedc: aa0003f3     	mov	x19, x0
    cee0: 7100083f     	cmp	w1, #0x2
    cee4: 52800208     	mov	w8, #0x10               // =16
    cee8: 52800809     	mov	w9, #0x40               // =64
    ceec: 1a880120     	csel	w0, w9, w8, eq
    cef0: aa1303e1     	mov	x1, x19
    cef4: aa1f03e2     	mov	x2, xzr
    cef8: 940002d0     	bl	0xda38 <.text+0xca38>
    cefc: 35000080     	cbnz	w0, 0xcf0c <.text+0xbf0c>
    cf00: b0000028     	adrp	x8, 0x11000
    cf04: 911e2108     	add	x8, x8, #0x788
    cf08: f9000668     	str	x8, [x19, #0x8]
    cf0c: f9400bf3     	ldr	x19, [sp, #0x10]
    cf10: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    cf14: d65f03c0     	ret
    cf18: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    cf1c: 910003fd     	mov	x29, sp
    cf20: 9400025d     	bl	0xd894 <.text+0xc894>
    cf24: 2a1f03e0     	mov	w0, wzr
    cf28: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    cf2c: d65f03c0     	ret
    cf30: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    cf34: 910003fd     	mov	x29, sp
    cf38: 9400025b     	bl	0xd8a4 <.text+0xc8a4>
    cf3c: 2a1f03e0     	mov	w0, wzr
    cf40: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    cf44: d65f03c0     	ret
    cf48: 52800022     	mov	w2, #0x1                // =1
    cf4c: 2a1f03e3     	mov	w3, wzr
    cf50: 2a1f03e4     	mov	w4, wzr
    cf54: 1400001a     	b	0xcfbc <.text+0xbfbc>
    cf58: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    cf5c: f9000bf5     	str	x21, [sp, #0x10]
    cf60: a9024ff4     	stp	x20, x19, [sp, #0x20]
    cf64: 910003fd     	mov	x29, sp
    cf68: f900003f     	str	xzr, [x1]
    cf6c: b40001e0     	cbz	x0, 0xcfa8 <.text+0xbfa8>
    cf70: f9401c15     	ldr	x21, [x0, #0x38]
    cf74: b40001b5     	cbz	x21, 0xcfa8 <.text+0xbfa8>
    cf78: 910042a0     	add	x0, x21, #0x10
    cf7c: aa0103f3     	mov	x19, x1
    cf80: 97fffee1     	bl	0xcb04 <.text+0xbb04>
    cf84: b4000120     	cbz	x0, 0xcfa8 <.text+0xbfa8>
    cf88: b9402aa2     	ldr	w2, [x21, #0x28]
    cf8c: 2a1f03e1     	mov	w1, wzr
    cf90: aa0003f4     	mov	x20, x0
    cf94: 97fff608     	bl	0xa7b4 <.text+0x97b4>
    cf98: 91004288     	add	x8, x20, #0x10
    cf9c: 2a1f03e0     	mov	w0, wzr
    cfa0: f9000268     	str	x8, [x19]
    cfa4: 14000002     	b	0xcfac <.text+0xbfac>
    cfa8: 12800000     	mov	w0, #-0x1               // =-1
    cfac: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    cfb0: f9400bf5     	ldr	x21, [sp, #0x10]
    cfb4: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    cfb8: d65f03c0     	ret
    cfbc: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    cfc0: a90167fa     	stp	x26, x25, [sp, #0x10]
    cfc4: a9025ff8     	stp	x24, x23, [sp, #0x20]
    cfc8: a90357f6     	stp	x22, x21, [sp, #0x30]
    cfcc: a9044ff4     	stp	x20, x19, [sp, #0x40]
    cfd0: 910003fd     	mov	x29, sp
    cfd4: b4000200     	cbz	x0, 0xd014 <.text+0xc014>
    cfd8: aa0103f8     	mov	x24, x1
    cfdc: 12800016     	mov	w22, #-0x1              // =-1
    cfe0: b40001c1     	cbz	x1, 0xd018 <.text+0xc018>
    cfe4: f9401c19     	ldr	x25, [x0, #0x38]
    cfe8: aa0003f3     	mov	x19, x0
    cfec: b4000179     	cbz	x25, 0xd018 <.text+0xc018>
    cff0: 2a0403f5     	mov	w21, w4
    cff4: 2a0303f4     	mov	w20, w3
    cff8: 2a0203f7     	mov	w23, w2
    cffc: d100431a     	sub	x26, x24, #0x10
    d000: 340001a3     	cbz	w3, 0xd034 <.text+0xc034>
    d004: f9400348     	ldr	x8, [x26]
    d008: b40001c8     	cbz	x8, 0xd040 <.text+0xc040>
    d00c: 2a1f03f6     	mov	w22, wzr
    d010: 14000002     	b	0xd018 <.text+0xc018>
    d014: 12800016     	mov	w22, #-0x1              // =-1
    d018: 2a1603e0     	mov	w0, w22
    d01c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    d020: a94357f6     	ldp	x22, x21, [sp, #0x30]
    d024: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    d028: a94167fa     	ldp	x26, x25, [sp, #0x10]
    d02c: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    d030: d65f03c0     	ret
    d034: f9401260     	ldr	x0, [x19, #0x20]
    d038: 94000217     	bl	0xd894 <.text+0xc894>
    d03c: 14000007     	b	0xd058 <.text+0xc058>
    d040: f9400728     	ldr	x8, [x25, #0x8]
    d044: eb1a011f     	cmp	x8, x26
    d048: 54fffe20     	b.eq	0xd00c <.text+0xc00c>
    d04c: f9400328     	ldr	x8, [x25]
    d050: eb1a011f     	cmp	x8, x26
    d054: 54fffdc0     	b.eq	0xd00c <.text+0xc00c>
    d058: 7100029f     	cmp	w20, #0x0
    d05c: f81f031f     	stur	xzr, [x24, #-0x10]
    d060: 1a9f07e8     	cset	w8, ne
    d064: b81f8308     	stur	w8, [x24, #-0x8]
    d068: b9404329     	ldr	w9, [x25, #0x40]
    d06c: f9400728     	ldr	x8, [x25, #0x8]
    d070: 11000529     	add	w9, w9, #0x1
    d074: b9004329     	str	w9, [x25, #0x40]
    d078: b4000108     	cbz	x8, 0xd098 <.text+0xc098>
    d07c: 710006ff     	cmp	w23, #0x1
    d080: 540002a1     	b.ne	0xd0d4 <.text+0xc0d4>
    d084: 2a1f03f6     	mov	w22, wzr
    d088: f900011a     	str	x26, [x8]
    d08c: f900073a     	str	x26, [x25, #0x8]
    d090: 35fffc54     	cbnz	w20, 0xd018 <.text+0xc018>
    d094: 14000015     	b	0xd0e8 <.text+0xc0e8>
    d098: a9006b3a     	stp	x26, x26, [x25]
    d09c: f9401668     	ldr	x8, [x19, #0x28]
    d0a0: b40002a8     	cbz	x8, 0xd0f4 <.text+0xc0f4>
    d0a4: 2a1f03f6     	mov	w22, wzr
    d0a8: 350001f5     	cbnz	w21, 0xd0e4 <.text+0xc0e4>
    d0ac: f9400900     	ldr	x0, [x8, #0x10]
    d0b0: b40001a0     	cbz	x0, 0xd0e4 <.text+0xc0e4>
    d0b4: 52802001     	mov	w1, #0x100              // =256
    d0b8: 2a1f03e2     	mov	w2, wzr
    d0bc: aa1f03e3     	mov	x3, xzr
    d0c0: 2a1f03e4     	mov	w4, wzr
    d0c4: 94000256     	bl	0xda1c <.text+0xca1c>
    d0c8: 2a0003f6     	mov	w22, w0
    d0cc: 35fffa74     	cbnz	w20, 0xd018 <.text+0xc018>
    d0d0: 14000006     	b	0xd0e8 <.text+0xc0e8>
    d0d4: f9400328     	ldr	x8, [x25]
    d0d8: 2a1f03f6     	mov	w22, wzr
    d0dc: f9000348     	str	x8, [x26]
    d0e0: f900033a     	str	x26, [x25]
    d0e4: 35fff9b4     	cbnz	w20, 0xd018 <.text+0xc018>
    d0e8: f9401260     	ldr	x0, [x19, #0x20]
    d0ec: 940001ee     	bl	0xd8a4 <.text+0xc8a4>
    d0f0: 17ffffca     	b	0xd018 <.text+0xc018>
    d0f4: 2a1f03f6     	mov	w22, wzr
    d0f8: 35fff914     	cbnz	w20, 0xd018 <.text+0xc018>
    d0fc: 17fffffb     	b	0xd0e8 <.text+0xc0e8>
    d100: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    d104: 910003fd     	mov	x29, sp
    d108: b4000120     	cbz	x0, 0xd12c <.text+0xc12c>
    d10c: f9401408     	ldr	x8, [x0, #0x28]
    d110: 52802001     	mov	w1, #0x100              // =256
    d114: 2a1f03e2     	mov	w2, wzr
    d118: aa1f03e3     	mov	x3, xzr
    d11c: 2a1f03e4     	mov	w4, wzr
    d120: f9400900     	ldr	x0, [x8, #0x10]
    d124: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    d128: 1400023d     	b	0xda1c <.text+0xca1c>
    d12c: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d130: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d134: 913db821     	add	x1, x1, #0xf6e
    d138: 2a1f03e2     	mov	w2, wzr
    d13c: 2a1f03e3     	mov	w3, wzr
    d140: 2a1f03e4     	mov	w4, wzr
    d144: 97ffd26d     	bl	0x1af8 <.text+0xaf8>
    d148: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d14c: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d150: 912c6c00     	add	x0, x0, #0xb1b
    d154: 913d8042     	add	x2, x2, #0xf60
    d158: 52803f01     	mov	w1, #0x1f8              // =504
    d15c: 97ffd2a7     	bl	0x1bf8 <.text+0xbf8>
    d160: 14000000     	b	0xd160 <.text+0xc160>
    d164: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    d168: f9000bf5     	str	x21, [sp, #0x10]
    d16c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    d170: 910003fd     	mov	x29, sp
    d174: 90000035     	adrp	x21, 0x11000
    d178: aa0003f3     	mov	x19, x0
    d17c: f94552a8     	ldr	x8, [x21, #0xaa0]
    d180: b5000108     	cbnz	x8, 0xd1a0 <.text+0xc1a0>
    d184: 90000034     	adrp	x20, 0x11000
    d188: 52800800     	mov	w0, #0x40               // =64
    d18c: 912a8294     	add	x20, x20, #0xaa0
    d190: aa1f03e2     	mov	x2, xzr
    d194: aa1403e1     	mov	x1, x20
    d198: 94000228     	bl	0xda38 <.text+0xca38>
    d19c: f9400288     	ldr	x8, [x20]
    d1a0: aa0803e0     	mov	x0, x8
    d1a4: 940001bc     	bl	0xd894 <.text+0xc894>
    d1a8: b9400268     	ldr	w8, [x19]
    d1ac: 11000514     	add	w20, w8, #0x1
    d1b0: b9000274     	str	w20, [x19]
    d1b4: f94552a0     	ldr	x0, [x21, #0xaa0]
    d1b8: 940001bb     	bl	0xd8a4 <.text+0xc8a4>
    d1bc: 2a1403e0     	mov	w0, w20
    d1c0: f9400bf5     	ldr	x21, [sp, #0x10]
    d1c4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    d1c8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    d1cc: d65f03c0     	ret
    d1d0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    d1d4: f9000bf5     	str	x21, [sp, #0x10]
    d1d8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    d1dc: 910003fd     	mov	x29, sp
    d1e0: 90000035     	adrp	x21, 0x11000
    d1e4: aa0003f3     	mov	x19, x0
    d1e8: f94552a8     	ldr	x8, [x21, #0xaa0]
    d1ec: b5000108     	cbnz	x8, 0xd20c <.text+0xc20c>
    d1f0: 90000034     	adrp	x20, 0x11000
    d1f4: 52800800     	mov	w0, #0x40               // =64
    d1f8: 912a8294     	add	x20, x20, #0xaa0
    d1fc: aa1f03e2     	mov	x2, xzr
    d200: aa1403e1     	mov	x1, x20
    d204: 9400020d     	bl	0xda38 <.text+0xca38>
    d208: f9400288     	ldr	x8, [x20]
    d20c: aa0803e0     	mov	x0, x8
    d210: 940001a1     	bl	0xd894 <.text+0xc894>
    d214: b9400268     	ldr	w8, [x19]
    d218: 51000514     	sub	w20, w8, #0x1
    d21c: b9000274     	str	w20, [x19]
    d220: f94552a0     	ldr	x0, [x21, #0xaa0]
    d224: 940001a0     	bl	0xd8a4 <.text+0xc8a4>
    d228: 2a1403e0     	mov	w0, w20
    d22c: f9400bf5     	ldr	x21, [sp, #0x10]
    d230: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    d234: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    d238: d65f03c0     	ret
    d23c: d100c3ff     	sub	sp, sp, #0x30
    d240: a9017bfd     	stp	x29, x30, [sp, #0x10]
    d244: f90013f3     	str	x19, [sp, #0x20]
    d248: 910043fd     	add	x29, sp, #0x10
    d24c: 90000028     	adrp	x8, 0x11000
    d250: 52800109     	mov	w9, #0x8                // =8
    d254: b21c03ea     	mov	x10, #0x1000000010      // =68719476752
    d258: b94aa913     	ldr	w19, [x8, #0xaa8]
    d25c: b9000be9     	str	w9, [sp, #0x8]
    d260: f90003ea     	str	x10, [sp]
    d264: 1100066b     	add	w11, w19, #0x1
    d268: 71002a7f     	cmp	w19, #0xa
    d26c: b90aa90b     	str	w11, [x8, #0xaa8]
    d270: 540001e3     	b.lo	0xd2ac <.text+0xc2ac>
    d274: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d278: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d27c: 913db821     	add	x1, x1, #0xf6e
    d280: 2a1f03e2     	mov	w2, wzr
    d284: 2a1f03e3     	mov	w3, wzr
    d288: 2a1f03e4     	mov	w4, wzr
    d28c: 97ffd21b     	bl	0x1af8 <.text+0xaf8>
    d290: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d294: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d298: 912cac00     	add	x0, x0, #0xb2b
    d29c: 52800861     	mov	w1, #0x43               // =67
    d2a0: 913d8042     	add	x2, x2, #0xf60
    d2a4: 97ffd255     	bl	0x1bf8 <.text+0xbf8>
    d2a8: 14000000     	b	0xd2a8 <.text+0xc2a8>
    d2ac: 94000070     	bl	0xd46c <.text+0xc46c>
    d2b0: 52800708     	mov	w8, #0x38               // =56
    d2b4: 90000029     	adrp	x9, 0x11000
    d2b8: 912ac129     	add	x9, x9, #0xab0
    d2bc: 910003e1     	mov	x1, sp
    d2c0: 9b082668     	madd	x8, x19, x8, x9
    d2c4: f8008500     	str	x0, [x8], #0x8
    d2c8: aa0803e0     	mov	x0, x8
    d2cc: 97fffddd     	bl	0xca40 <.text+0xba40>
    d2d0: 2a1303e0     	mov	w0, w19
    d2d4: f94013f3     	ldr	x19, [sp, #0x20]
    d2d8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    d2dc: 9100c3ff     	add	sp, sp, #0x30
    d2e0: d65f03c0     	ret
    d2e4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    d2e8: f9000bf5     	str	x21, [sp, #0x10]
    d2ec: a9024ff4     	stp	x20, x19, [sp, #0x20]
    d2f0: 910003fd     	mov	x29, sp
    d2f4: 52800708     	mov	w8, #0x38               // =56
    d2f8: 90000029     	adrp	x9, 0x11000
    d2fc: 912ac129     	add	x9, x9, #0xab0
    d300: 9ba82414     	umaddl	x20, w0, w8, x9
    d304: f9400280     	ldr	x0, [x20]
    d308: 94000018     	bl	0xd368 <.text+0xc368>
    d30c: f9400288     	ldr	x8, [x20]
    d310: aa0003f3     	mov	x19, x0
    d314: aa0803e0     	mov	x0, x8
    d318: 94000041     	bl	0xd41c <.text+0xc41c>
    d31c: b40000c0     	cbz	x0, 0xd334 <.text+0xc334>
    d320: f9400415     	ldr	x21, [x0, #0x8]
    d324: b94002a8     	ldr	w8, [x21]
    d328: 34000108     	cbz	w8, 0xd348 <.text+0xc348>
    d32c: f9400000     	ldr	x0, [x0]
    d330: b5ffff80     	cbnz	x0, 0xd320 <.text+0xc320>
    d334: f9400280     	ldr	x0, [x20]
    d338: aa1303e1     	mov	x1, x19
    d33c: 94000024     	bl	0xd3cc <.text+0xc3cc>
    d340: aa1f03e0     	mov	x0, xzr
    d344: 14000005     	b	0xd358 <.text+0xc358>
    d348: f9400280     	ldr	x0, [x20]
    d34c: aa1303e1     	mov	x1, x19
    d350: 9400001f     	bl	0xd3cc <.text+0xc3cc>
    d354: f94006a0     	ldr	x0, [x21, #0x8]
    d358: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    d35c: f9400bf5     	ldr	x21, [sp, #0x10]
    d360: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    d364: d65f03c0     	ret
    d368: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    d36c: f9000bf3     	str	x19, [sp, #0x10]
    d370: 910003fd     	mov	x29, sp
    d374: b4000100     	cbz	x0, 0xd394 <.text+0xc394>
    d378: f9400c13     	ldr	x19, [x0, #0x18]
    d37c: 91002260     	add	x0, x19, #0x8
    d380: 97ffff79     	bl	0xd164 <.text+0xc164>
    d384: aa1303e0     	mov	x0, x19
    d388: f9400bf3     	ldr	x19, [sp, #0x10]
    d38c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    d390: d65f03c0     	ret
    d394: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d398: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d39c: 913db821     	add	x1, x1, #0xf6e
    d3a0: 2a1f03e2     	mov	w2, wzr
    d3a4: 2a1f03e3     	mov	w3, wzr
    d3a8: 2a1f03e4     	mov	w4, wzr
    d3ac: 97ffd1d3     	bl	0x1af8 <.text+0xaf8>
    d3b0: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d3b4: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d3b8: 912ce000     	add	x0, x0, #0xb38
    d3bc: 52801261     	mov	w1, #0x93               // =147
    d3c0: 913d8042     	add	x2, x2, #0xf60
    d3c4: 97ffd20d     	bl	0x1bf8 <.text+0xbf8>
    d3c8: 14000000     	b	0xd3c8 <.text+0xc3c8>
    d3cc: b4000061     	cbz	x1, 0xd3d8 <.text+0xc3d8>
    d3d0: 91002020     	add	x0, x1, #0x8
    d3d4: 17ffff7f     	b	0xd1d0 <.text+0xc1d0>
    d3d8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    d3dc: 910003fd     	mov	x29, sp
    d3e0: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d3e4: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d3e8: 913db821     	add	x1, x1, #0xf6e
    d3ec: 2a1f03e2     	mov	w2, wzr
    d3f0: 2a1f03e3     	mov	w3, wzr
    d3f4: 2a1f03e4     	mov	w4, wzr
    d3f8: 97ffd1c0     	bl	0x1af8 <.text+0xaf8>
    d3fc: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d400: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d404: 912ce000     	add	x0, x0, #0xb38
    d408: 528014e1     	mov	w1, #0xa7               // =167
    d40c: 913d8042     	add	x2, x2, #0xf60
    d410: 97ffd1fa     	bl	0x1bf8 <.text+0xbf8>
    d414: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    d418: 14000000     	b	0xd418 <.text+0xc418>
    d41c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    d420: 910003fd     	mov	x29, sp
    d424: b4000080     	cbz	x0, 0xd434 <.text+0xc434>
    d428: f9400000     	ldr	x0, [x0]
    d42c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    d430: d65f03c0     	ret
    d434: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d438: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d43c: 913db821     	add	x1, x1, #0xf6e
    d440: 2a1f03e2     	mov	w2, wzr
    d444: 2a1f03e3     	mov	w3, wzr
    d448: 2a1f03e4     	mov	w4, wzr
    d44c: 97ffd1ab     	bl	0x1af8 <.text+0xaf8>
    d450: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d454: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d458: 912ce000     	add	x0, x0, #0xb38
    d45c: 528022a1     	mov	w1, #0x115              // =277
    d460: 913d8042     	add	x2, x2, #0xf60
    d464: 97ffd1e5     	bl	0x1bf8 <.text+0xbf8>
    d468: 14000000     	b	0xd468 <.text+0xc468>
    d46c: d10103ff     	sub	sp, sp, #0x40
    d470: a9027bfd     	stp	x29, x30, [sp, #0x20]
    d474: f9001bf3     	str	x19, [sp, #0x30]
    d478: 910083fd     	add	x29, sp, #0x20
    d47c: 90000033     	adrp	x19, 0x11000
    d480: f9000fbf     	str	xzr, [x29, #0x18]
    d484: 39750268     	ldrb	w8, [x19, #0xd40]
    d488: 37000288     	tbnz	w8, #0x0, 0xd4d8 <.text+0xc4d8>
    d48c: d2800209     	mov	x9, #0x10               // =16
    d490: d280040a     	mov	x10, #0x20              // =32
    d494: 90000020     	adrp	x0, 0x11000
    d498: 52800208     	mov	w8, #0x10               // =16
    d49c: f2c00809     	movk	x9, #0x40, lsl #32
    d4a0: f2c0020a     	movk	x10, #0x10, lsl #32
    d4a4: 91338000     	add	x0, x0, #0xce0
    d4a8: 910043e1     	add	x1, sp, #0x10
    d4ac: b9001be8     	str	w8, [sp, #0x18]
    d4b0: f9000be9     	str	x9, [sp, #0x10]
    d4b4: b9000be8     	str	w8, [sp, #0x8]
    d4b8: f90003ea     	str	x10, [sp]
    d4bc: 97fffd61     	bl	0xca40 <.text+0xba40>
    d4c0: 90000020     	adrp	x0, 0x11000
    d4c4: 910003e1     	mov	x1, sp
    d4c8: 91344000     	add	x0, x0, #0xd10
    d4cc: 97fffd5d     	bl	0xca40 <.text+0xba40>
    d4d0: 52800028     	mov	w8, #0x1                // =1
    d4d4: 39350268     	strb	w8, [x19, #0xd40]
    d4d8: 910063a1     	add	x1, x29, #0x18
    d4dc: 52800400     	mov	w0, #0x20               // =32
    d4e0: 9400015d     	bl	0xda54 <.text+0xca54>
    d4e4: 340001e0     	cbz	w0, 0xd520 <.text+0xc520>
    d4e8: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d4ec: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d4f0: 913db821     	add	x1, x1, #0xf6e
    d4f4: 2a1f03e2     	mov	w2, wzr
    d4f8: 2a1f03e3     	mov	w3, wzr
    d4fc: 2a1f03e4     	mov	w4, wzr
    d500: 97ffd17e     	bl	0x1af8 <.text+0xaf8>
    d504: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d508: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d50c: 912ce000     	add	x0, x0, #0xb38
    d510: 52802881     	mov	w1, #0x144              // =324
    d514: 913d8042     	add	x2, x2, #0xf60
    d518: 97ffd1b8     	bl	0x1bf8 <.text+0xbf8>
    d51c: 14000000     	b	0xd51c <.text+0xc51c>
    d520: f9400fa8     	ldr	x8, [x29, #0x18]
    d524: 2a1f03e1     	mov	w1, wzr
    d528: f900011f     	str	xzr, [x8]
    d52c: 97fffe0e     	bl	0xcd64 <.text+0xbd64>
    d530: f9400fa8     	ldr	x8, [x29, #0x18]
    d534: f9000500     	str	x0, [x8, #0x8]
    d538: 90000020     	adrp	x0, 0x11000
    d53c: 91344000     	add	x0, x0, #0xd10
    d540: 97fffd71     	bl	0xcb04 <.text+0xbb04>
    d544: b4000160     	cbz	x0, 0xd570 <.text+0xc570>
    d548: 2a1f03e1     	mov	w1, wzr
    d54c: 52800402     	mov	w2, #0x20               // =32
    d550: aa0003f3     	mov	x19, x0
    d554: 97fff498     	bl	0xa7b4 <.text+0x97b4>
    d558: f9400fa0     	ldr	x0, [x29, #0x18]
    d55c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    d560: a9014c13     	stp	x19, x19, [x0, #0x10]
    d564: f9401bf3     	ldr	x19, [sp, #0x30]
    d568: 910103ff     	add	sp, sp, #0x40
    d56c: d65f03c0     	ret
    d570: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d574: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d578: 913db821     	add	x1, x1, #0xf6e
    d57c: 2a1f03e2     	mov	w2, wzr
    d580: 2a1f03e3     	mov	w3, wzr
    d584: 2a1f03e4     	mov	w4, wzr
    d588: 97ffd15c     	bl	0x1af8 <.text+0xaf8>
    d58c: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d590: 90000002     	adrp	x2, 0xd000 <.text+0xc000>
    d594: 912ce000     	add	x0, x0, #0xb38
    d598: 52802941     	mov	w1, #0x14a              // =330
    d59c: 913d8042     	add	x2, x2, #0xf60
    d5a0: 97ffd196     	bl	0x1bf8 <.text+0xbf8>
    d5a4: 14000000     	b	0xd5a4 <.text+0xc5a4>
    d5a8: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    d5ac: f9000bf5     	str	x21, [sp, #0x10]
    d5b0: a9024ff4     	stp	x20, x19, [sp, #0x20]
    d5b4: 910003fd     	mov	x29, sp
    d5b8: 90000035     	adrp	x21, 0x11000
    d5bc: aa0103f3     	mov	x19, x1
    d5c0: 528001c9     	mov	w9, #0xe                // =14
    d5c4: aa0003f4     	mov	x20, x0
    d5c8: f946a6a8     	ldr	x8, [x21, #0xd48]
    d5cc: b9001fa9     	str	w9, [x29, #0x1c]
    d5d0: b4000108     	cbz	x8, 0xd5f0 <.text+0xc5f0>
    d5d4: f9404508     	ldr	x8, [x8, #0x88]
    d5d8: 910073a0     	add	x0, x29, #0x1c
    d5dc: aa1403e1     	mov	x1, x20
    d5e0: aa1303e2     	mov	x2, x19
    d5e4: d63f0100     	blr	x8
    d5e8: b9401fa0     	ldr	w0, [x29, #0x1c]
    d5ec: 1400000c     	b	0xd61c <.text+0xc61c>
    d5f0: 90000028     	adrp	x8, 0x11000
    d5f4: 90000020     	adrp	x0, 0x11000
    d5f8: 90000022     	adrp	x2, 0x11000
    d5fc: 91022000     	add	x0, x0, #0x88
    d600: 91352042     	add	x2, x2, #0xd48
    d604: aa1f03e1     	mov	x1, xzr
    d608: f9440908     	ldr	x8, [x8, #0x810]
    d60c: f940a108     	ldr	x8, [x8, #0x140]
    d610: d63f0100     	blr	x8
    d614: b40000c0     	cbz	x0, 0xd62c <.text+0xc62c>
    d618: 528001c0     	mov	w0, #0xe                // =14
    d61c: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    d620: f9400bf5     	ldr	x21, [sp, #0x10]
    d624: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    d628: d65f03c0     	ret
    d62c: f946a6a8     	ldr	x8, [x21, #0xd48]
    d630: 17ffffe9     	b	0xd5d4 <.text+0xc5d4>
    d634: d10083ff     	sub	sp, sp, #0x20
    d638: a9017bfd     	stp	x29, x30, [sp, #0x10]
    d63c: 910043fd     	add	x29, sp, #0x10
    d640: 90000028     	adrp	x8, 0x11000
    d644: f90007ff     	str	xzr, [sp, #0x8]
    d648: f946a508     	ldr	x8, [x8, #0xd48]
    d64c: b4000108     	cbz	x8, 0xd66c <.text+0xc66c>
    d650: f9405508     	ldr	x8, [x8, #0xa8]
    d654: aa0103e2     	mov	x2, x1
    d658: aa0003e1     	mov	x1, x0
    d65c: 910023e0     	add	x0, sp, #0x8
    d660: d63f0100     	blr	x8
    d664: f94007e0     	ldr	x0, [sp, #0x8]
    d668: 14000002     	b	0xd670 <.text+0xc670>
    d66c: aa1f03e0     	mov	x0, xzr
    d670: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    d674: 910083ff     	add	sp, sp, #0x20
    d678: d65f03c0     	ret
    d67c: d10143ff     	sub	sp, sp, #0x50
    d680: a9017bfd     	stp	x29, x30, [sp, #0x10]
    d684: a9025ff8     	stp	x24, x23, [sp, #0x20]
    d688: a90357f6     	stp	x22, x21, [sp, #0x30]
    d68c: a9044ff4     	stp	x20, x19, [sp, #0x40]
    d690: 910043fd     	add	x29, sp, #0x10
    d694: 90000038     	adrp	x24, 0x11000
    d698: 2a0403f3     	mov	w19, w4
    d69c: 2a0303f4     	mov	w20, w3
    d6a0: 2a0203f5     	mov	w21, w2
    d6a4: aa0103f6     	mov	x22, x1
    d6a8: 528001c9     	mov	w9, #0xe                // =14
    d6ac: f946a708     	ldr	x8, [x24, #0xd48]
    d6b0: aa0003f7     	mov	x23, x0
    d6b4: b81fc3a9     	stur	w9, [x29, #-0x4]
    d6b8: b4000168     	cbz	x8, 0xd6e4 <.text+0xc6e4>
    d6bc: f9407908     	ldr	x8, [x8, #0xf0]
    d6c0: d10013a0     	sub	x0, x29, #0x4
    d6c4: aa1703e1     	mov	x1, x23
    d6c8: aa1603e2     	mov	x2, x22
    d6cc: 2a1503e3     	mov	w3, w21
    d6d0: 2a1403e4     	mov	w4, w20
    d6d4: 2a1303e5     	mov	w5, w19
    d6d8: d63f0100     	blr	x8
    d6dc: b85fc3a0     	ldur	w0, [x29, #-0x4]
    d6e0: 1400000c     	b	0xd710 <.text+0xc710>
    d6e4: 90000028     	adrp	x8, 0x11000
    d6e8: 90000020     	adrp	x0, 0x11000
    d6ec: 90000022     	adrp	x2, 0x11000
    d6f0: 91022000     	add	x0, x0, #0x88
    d6f4: 91352042     	add	x2, x2, #0xd48
    d6f8: aa1f03e1     	mov	x1, xzr
    d6fc: f9440908     	ldr	x8, [x8, #0x810]
    d700: f940a108     	ldr	x8, [x8, #0x140]
    d704: d63f0100     	blr	x8
    d708: b4000100     	cbz	x0, 0xd728 <.text+0xc728>
    d70c: 528001c0     	mov	w0, #0xe                // =14
    d710: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    d714: a94357f6     	ldp	x22, x21, [sp, #0x30]
    d718: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    d71c: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    d720: 910143ff     	add	sp, sp, #0x50
    d724: d65f03c0     	ret
    d728: f946a708     	ldr	x8, [x24, #0xd48]
    d72c: 17ffffe4     	b	0xd6bc <.text+0xc6bc>
    d730: d10083ff     	sub	sp, sp, #0x20
    d734: a9017bfd     	stp	x29, x30, [sp, #0x10]
    d738: 910043fd     	add	x29, sp, #0x10
    d73c: 90000028     	adrp	x8, 0x11000
    d740: f946a509     	ldr	x9, [x8, #0xd48]
    d744: 528001c8     	mov	w8, #0xe                // =14
    d748: b81fc3a8     	stur	w8, [x29, #-0x4]
    d74c: b4000149     	cbz	x9, 0xd774 <.text+0xc774>
    d750: f9409128     	ldr	x8, [x9, #0x120]
    d754: aa0403e5     	mov	x5, x4
    d758: 2a0303e4     	mov	w4, w3
    d75c: 2a0203e3     	mov	w3, w2
    d760: aa0103e2     	mov	x2, x1
    d764: aa0003e1     	mov	x1, x0
    d768: d10013a0     	sub	x0, x29, #0x4
    d76c: d63f0100     	blr	x8
    d770: b85fc3a8     	ldur	w8, [x29, #-0x4]
    d774: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    d778: 2a0803e0     	mov	w0, w8
    d77c: 910083ff     	add	sp, sp, #0x20
    d780: d65f03c0     	ret
    d784: d10083ff     	sub	sp, sp, #0x20
    d788: a9017bfd     	stp	x29, x30, [sp, #0x10]
    d78c: 910043fd     	add	x29, sp, #0x10
    d790: 90000028     	adrp	x8, 0x11000
    d794: b81fc3bf     	stur	wzr, [x29, #-0x4]
    d798: f946a508     	ldr	x8, [x8, #0xd48]
    d79c: b40000e8     	cbz	x8, 0xd7b8 <.text+0xc7b8>
    d7a0: f9409508     	ldr	x8, [x8, #0x128]
    d7a4: aa0003e1     	mov	x1, x0
    d7a8: d10013a0     	sub	x0, x29, #0x4
    d7ac: d63f0100     	blr	x8
    d7b0: b85fc3a0     	ldur	w0, [x29, #-0x4]
    d7b4: 14000002     	b	0xd7bc <.text+0xc7bc>
    d7b8: 2a1f03e0     	mov	w0, wzr
    d7bc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    d7c0: 910083ff     	add	sp, sp, #0x20
    d7c4: d65f03c0     	ret
    d7c8: 90000028     	adrp	x8, 0x11000
    d7cc: f946a508     	ldr	x8, [x8, #0xd48]
    d7d0: b4000068     	cbz	x8, 0xd7dc <.text+0xc7dc>
    d7d4: f9409901     	ldr	x1, [x8, #0x130]
    d7d8: d61f0020     	br	x1
    d7dc: d65f03c0     	ret
    d7e0: d10403ff     	sub	sp, sp, #0x100
    d7e4: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    d7e8: 9103c3fd     	add	x29, sp, #0xf0
    d7ec: 90000029     	adrp	x9, 0x11000
    d7f0: aa0303e8     	mov	x8, x3
    d7f4: 2a0203e3     	mov	w3, w2
    d7f8: 2a0103e2     	mov	w2, w1
    d7fc: aa0003e1     	mov	x1, x0
    d800: 528001c0     	mov	w0, #0xe                // =14
    d804: f946a52a     	ldr	x10, [x9, #0xd48]
    d808: a93997a4     	stp	x4, x5, [x29, #-0x68]
    d80c: a93a9fa6     	stp	x6, x7, [x29, #-0x58]
    d810: ad0007e0     	stp	q0, q1, [sp]
    d814: ad010fe2     	stp	q2, q3, [sp, #0x20]
    d818: ad0217e4     	stp	q4, q5, [sp, #0x40]
    d81c: ad031fe6     	stp	q6, q7, [sp, #0x60]
    d820: b81fc3a0     	stur	w0, [x29, #-0x4]
    d824: b400026a     	cbz	x10, 0xd870 <.text+0xc870>
    d828: f946a529     	ldr	x9, [x9, #0xd48]
    d82c: 928003ea     	mov	x10, #-0x20             // =-32
    d830: 910003eb     	mov	x11, sp
    d834: d101a3ad     	sub	x13, x29, #0x68
    d838: f2dff00a     	movk	x10, #0xff80, lsl #32
    d83c: 910043ac     	add	x12, x29, #0x10
    d840: 9102016b     	add	x11, x11, #0x80
    d844: 910081ad     	add	x13, x13, #0x20
    d848: f9409d29     	ldr	x9, [x9, #0x138]
    d84c: d10013a0     	sub	x0, x29, #0x4
    d850: d10123a5     	sub	x5, x29, #0x48
    d854: aa0803e4     	mov	x4, x8
    d858: a93eabab     	stp	x11, x10, [x29, #-0x18]
    d85c: a93db7ac     	stp	x12, x13, [x29, #-0x28]
    d860: a93bb7ac     	stp	x12, x13, [x29, #-0x48]
    d864: a93cabab     	stp	x11, x10, [x29, #-0x38]
    d868: d63f0120     	blr	x9
    d86c: b85fc3a0     	ldur	w0, [x29, #-0x4]
    d870: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    d874: 910403ff     	add	sp, sp, #0x100
    d878: d65f03c0     	ret
    d87c: 2a1f03e0     	mov	w0, wzr
    d880: d65f03c0     	ret
    d884: 12800000     	mov	w0, #-0x1               // =-1
    d888: d65f03c0     	ret
    d88c: 12800000     	mov	w0, #-0x1               // =-1
    d890: d65f03c0     	ret
    d894: b4000060     	cbz	x0, 0xd8a0 <.text+0xc8a0>
    d898: f9400800     	ldr	x0, [x0, #0x10]
    d89c: 17ffd216     	b	0x20f4 <.text+0x10f4>
    d8a0: d65f03c0     	ret
    d8a4: b4000060     	cbz	x0, 0xd8b0 <.text+0xc8b0>
    d8a8: f9400800     	ldr	x0, [x0, #0x10]
    d8ac: 17ffd21f     	b	0x2128 <.text+0x1128>
    d8b0: d65f03c0     	ret
    d8b4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    d8b8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    d8bc: 910003fd     	mov	x29, sp
    d8c0: b4000400     	cbz	x0, 0xd940 <.text+0xc940>
    d8c4: 90000034     	adrp	x20, 0x11000
    d8c8: aa0003f3     	mov	x19, x0
    d8cc: 39754288     	ldrb	w8, [x20, #0xd50]
    d8d0: 7100051f     	cmp	w8, #0x1
    d8d4: 540000a1     	b.ne	0xd8e8 <.text+0xc8e8>
    d8d8: f0000001     	adrp	x1, 0x10000 <.text+0xf000>
    d8dc: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d8e0: 912d1c21     	add	x1, x1, #0xb47
    d8e4: 97ffd085     	bl	0x1af8 <.text+0xaf8>
    d8e8: 52800028     	mov	w8, #0x1                // =1
    d8ec: 91004269     	add	x9, x19, #0x10
    d8f0: 39354288     	strb	w8, [x20, #0xd50]
    d8f4: 90000034     	adrp	x20, 0x11000
    d8f8: b9400268     	ldr	w8, [x19]
    d8fc: 9135c294     	add	x20, x20, #0xd70
    d900: b9001288     	str	w8, [x20, #0x10]
    d904: f9400668     	ldr	x8, [x19, #0x8]
    d908: 90000033     	adrp	x19, 0x11000
    d90c: f906ae69     	str	x9, [x19, #0xd58]
    d910: f9000e88     	str	x8, [x20, #0x18]
    d914: 94000018     	bl	0xd974 <.text+0xc974>
    d918: 90000028     	adrp	x8, 0x11000
    d91c: f946ae60     	ldr	x0, [x19, #0xd58]
    d920: 90000022     	adrp	x2, 0x11000
    d924: aa1403e1     	mov	x1, x20
    d928: 9135a042     	add	x2, x2, #0xd68
    d92c: f946b108     	ldr	x8, [x8, #0xd60]
    d930: f9400503     	ldr	x3, [x8, #0x8]
    d934: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    d938: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    d93c: d61f0060     	br	x3
    d940: 90000028     	adrp	x8, 0x11000
    d944: f946b508     	ldr	x8, [x8, #0xd68]
    d948: b4000088     	cbz	x8, 0xd958 <.text+0xc958>
    d94c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    d950: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    d954: d65f03c0     	ret
    d958: 94000007     	bl	0xd974 <.text+0xc974>
    d95c: 90000028     	adrp	x8, 0x11000
    d960: 90000022     	adrp	x2, 0x11000
    d964: 9135a042     	add	x2, x2, #0xd68
    d968: aa1f03e0     	mov	x0, xzr
    d96c: aa1f03e1     	mov	x1, xzr
    d970: 17ffffef     	b	0xd92c <.text+0xc92c>
    d974: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    d978: 910003fd     	mov	x29, sp
    d97c: 90000028     	adrp	x8, 0x11000
    d980: 90000020     	adrp	x0, 0x11000
    d984: 90000022     	adrp	x2, 0x11000
    d988: 91026000     	add	x0, x0, #0x98
    d98c: 91358042     	add	x2, x2, #0xd60
    d990: aa1f03e1     	mov	x1, xzr
    d994: f9440908     	ldr	x8, [x8, #0x810]
    d998: f940a108     	ldr	x8, [x8, #0x140]
    d99c: d63f0100     	blr	x8
    d9a0: b6f80180     	tbz	x0, #0x3f, 0xd9d0 <.text+0xc9d0>
    d9a4: 90000001     	adrp	x1, 0xd000 <.text+0xc000>
    d9a8: aa0003e2     	mov	x2, x0
    d9ac: 912d7021     	add	x1, x1, #0xb5c
    d9b0: 52b00000     	mov	w0, #-0x80000000        // =-2147483648
    d9b4: 97ffd051     	bl	0x1af8 <.text+0xaf8>
    d9b8: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d9bc: f0000002     	adrp	x2, 0x10000 <.text+0xf000>
    d9c0: 912dec00     	add	x0, x0, #0xb7b
    d9c4: 52800e61     	mov	w1, #0x73               // =115
    d9c8: 912e3842     	add	x2, x2, #0xb8e
    d9cc: 97ffd08b     	bl	0x1bf8 <.text+0xbf8>
    d9d0: 90000028     	adrp	x8, 0x11000
    d9d4: f946b108     	ldr	x8, [x8, #0xd60]
    d9d8: b4000068     	cbz	x8, 0xd9e4 <.text+0xc9e4>
    d9dc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    d9e0: d65f03c0     	ret
    d9e4: f0000000     	adrp	x0, 0x10000 <.text+0xf000>
    d9e8: f0000002     	adrp	x2, 0x10000 <.text+0xf000>
    d9ec: 912dec00     	add	x0, x0, #0xb7b
    d9f0: 52800e81     	mov	w1, #0x74               // =116
    d9f4: 912e8842     	add	x2, x2, #0xba2
    d9f8: 97ffd080     	bl	0x1bf8 <.text+0xbf8>
    d9fc: 14000000     	b	0xd9fc <.text+0xc9fc>
    da00: 90000028     	adrp	x8, 0x11000
    da04: f946b508     	ldr	x8, [x8, #0xd68]
    da08: b4000068     	cbz	x8, 0xda14 <.text+0xca14>
    da0c: f9401903     	ldr	x3, [x8, #0x30]
    da10: d61f0060     	br	x3
    da14: 12800000     	mov	w0, #-0x1               // =-1
    da18: d65f03c0     	ret
    da1c: 90000028     	adrp	x8, 0x11000
    da20: f946b508     	ldr	x8, [x8, #0xd68]
    da24: b4000068     	cbz	x8, 0xda30 <.text+0xca30>
    da28: f9401d05     	ldr	x5, [x8, #0x38]
    da2c: d61f00a0     	br	x5
    da30: 12800000     	mov	w0, #-0x1               // =-1
    da34: d65f03c0     	ret
    da38: 90000028     	adrp	x8, 0x11000
    da3c: f946b508     	ldr	x8, [x8, #0xd68]
    da40: b4000068     	cbz	x8, 0xda4c <.text+0xca4c>
    da44: f9402d03     	ldr	x3, [x8, #0x58]
    da48: d61f0060     	br	x3
    da4c: 12800000     	mov	w0, #-0x1               // =-1
    da50: d65f03c0     	ret
    da54: 90000028     	adrp	x8, 0x11000
    da58: f946b508     	ldr	x8, [x8, #0xd68]
    da5c: b4000068     	cbz	x8, 0xda68 <.text+0xca68>
    da60: f9404902     	ldr	x2, [x8, #0x90]
    da64: d61f0040     	br	x2
    da68: 12800000     	mov	w0, #-0x1               // =-1
    da6c: d65f03c0     	ret
    da70: 90000028     	adrp	x8, 0x11000
    da74: f946b508     	ldr	x8, [x8, #0xd68]
    da78: b4000068     	cbz	x8, 0xda84 <.text+0xca84>
    da7c: f9404d01     	ldr	x1, [x8, #0x98]
    da80: d61f0020     	br	x1
    da84: 12800000     	mov	w0, #-0x1               // =-1
    da88: d65f03c0     	ret
    da8c: 17fffaa8     	b	0xc52c <.text+0xb52c>
    da90: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    da94: 910003fd     	mov	x29, sp
    da98: 90000020     	adrp	x0, 0x11000
    da9c: 9100a000     	add	x0, x0, #0x28
    daa0: 97ffd152     	bl	0x1fe8 <.text+0xfe8>
    daa4: b4000040     	cbz	x0, 0xdaac <.text+0xcaac>
    daa8: f9400c00     	ldr	x0, [x0, #0x18]
    daac: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    dab0: d65f03c0     	ret
    dab4: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    dab8: a90157f6     	stp	x22, x21, [sp, #0x10]
    dabc: a9024ff4     	stp	x20, x19, [sp, #0x20]
    dac0: 910003fd     	mov	x29, sp
    dac4: aa0103f5     	mov	x21, x1
    dac8: aa0003f3     	mov	x19, x0
    dacc: 94000016     	bl	0xdb24 <.text+0xcb24>
    dad0: cb0003e8     	neg	x8, x0
    dad4: 8b150276     	add	x22, x19, x21
    dad8: 8a130115     	and	x21, x8, x19
    dadc: eb1602bf     	cmp	x21, x22
    dae0: 540000e2     	b.hs	0xdafc <.text+0xcafc>
    dae4: aa0003f4     	mov	x20, x0
    dae8: aa1503e0     	mov	x0, x21
    daec: 97fffa7f     	bl	0xc4e8 <.text+0xb4e8>
    daf0: 8b1402b5     	add	x21, x21, x20
    daf4: eb1602bf     	cmp	x21, x22
    daf8: 54ffff83     	b.lo	0xdae8 <.text+0xcae8>
    dafc: 97fffa7d     	bl	0xc4f0 <.text+0xb4f0>
    db00: 97fffa7e     	bl	0xc4f8 <.text+0xb4f8>
    db04: aa1303e0     	mov	x0, x19
    db08: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    db0c: a94157f6     	ldp	x22, x21, [sp, #0x10]
    db10: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    db14: d65f03c0     	ret
    db18: 90000020     	adrp	x0, 0x11000
    db1c: 911e8000     	add	x0, x0, #0x7a0
    db20: d65f03c0     	ret
    db24: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    db28: 910003fd     	mov	x29, sp
    db2c: 94000006     	bl	0xdb44 <.text+0xcb44>
    db30: 53104c08     	ubfx	w8, w0, #16, #4
    db34: 52800089     	mov	w9, #0x4                // =4
    db38: 1ac82120     	lsl	w0, w9, w8
    db3c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    db40: d65f03c0     	ret
    db44: d53b0020     	mrs	x0, CTR_EL0
    db48: d65f03c0     	ret
    db4c: d53be000     	mrs	x0, CNTFRQ_EL0
    db50: d65f03c0     	ret
    db54: d53be040     	mrs	x0, CNTVCT_EL0
    db58: d65f03c0     	ret
    db5c: 5353410a     	<unknown>
    db60: 5f545245     	<unknown>
    db64: 5f494645     	<unknown>
    db68: 4f525245     	<unknown>
    db6c: 53282052     	<unknown>
    db70: 75746174     	<unknown>
    db74: 203d2073     	<unknown>
    db78: 0a297225     	bic	w5, w17, w9, lsl #28
    db7c: 69724400     	ldpsw	x0, x17, [x0, #-0x70]
    db80: 45726576     	addhnt	z22.b, z11.h, z18.h
    db84: 7972746e     	ldrh	w14, [x3, #0x193a]
    db88: 6e696f50     	umin	v16.8h, v26.8h, v9.8h
    db8c: 00632e74     	<unknown>
    db90: 49464521     	<unknown>
    db94: 5252455f     	<unknown>
    db98: 2820524f     	stnp	w15, w20, [x18, #-0x100]
    db9c: 74617453     	<unknown>
    dba0: 00297375     	<unknown>
    dba4: 4461704e     	<unknown>
    dba8: 41006578     	<unknown>
    dbac: 476f7475     	<unknown>
    dbb0: 632e6e65     	<unknown>
    dbb4: 00000600     	udf	#0x600
    dbb8: 000f4240     	<unknown>
    dbbc: 000f4240     	<unknown>
    dbc0: 80000400     	<unknown>
    dbc4: 00000000     	udf	#0x0
    dbc8: 504e0a00     	adr	x0, 0xa9d0a
    dbcc: 45522041     	<unknown>
    dbd0: 49544f4d     	<unknown>
    dbd4: 6920474e     	stgp	x14, x17, [x26, #-0x400]
    dbd8: 4f4e2073     	smlal2	v19.4s, v3.8h, v14.h[0]
    dbdc: 75532054     	<unknown>
    dbe0: 726f7070     	<unknown>
    dbe4: 0a646574     	bic	w20, w11, w4, lsr #25
    dbe8: 62654400     	<unknown>
    dbec: 694c6775     	ldpsw	x21, x25, [x27, #0x60]
    dbf0: 00632e62     	<unknown>
    dbf4: 6d726f46     	ldp	d6, d27, [x26, #-0xe0]
    dbf8: 21207461     	<unknown>
    dbfc: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
    dc00: 64696f76     	<unknown>
    dc04: 20292a20     	<unknown>
    dc08: 41002930     	<unknown>
    dc0c: 52455353     	<unknown>
    dc10: 61252054     	<unknown>
    dc14: 64252b20     	bfmul	z0.h, z25.h, z5.h[0]
    dc18: 6125203a     	<unknown>
    dc1c: 0020000a     	<unknown>
    dc20: 66667542     	<unknown>
    dc24: 21207265     	<unknown>
    dc28: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
    dc2c: 64696f76     	<unknown>
    dc30: 20292a20     	<unknown>
    dc34: 55002930     	<unknown>
    dc38: 52696665     	<unknown>
    dc3c: 69746e75     	ldpsw	x21, x27, [x19, #-0x60]
    dc40: 6553656d     	fcmeq	p13.h, p1/z, z11.h, z19.h
    dc44: 63697672     	<unknown>
    dc48: 61547365     	<unknown>
    dc4c: 4c656c62     	<unknown>
    dc50: 632e6269     	<unknown>
    dc54: 54526700     	b.eq	0xb2934
    dc58: 203d2120     	<unknown>
    dc5c: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dc60: 2a206469     	orn	w9, w3, w0, lsl #25
    dc64: 29302029     	stp	w9, w8, [x1, #-0x80]
    dc68: 66655500     	<unknown>
    dc6c: 6f6f4269     	mls	v9.8h, v19.8h, v15.h[2]
    dc70: 72655374     	<unknown>
    dc74: 65636976     	fnmls	z22.h, p2/m, z11.h, z3.h
    dc78: 62615473     	<unknown>
    dc7c: 694c656c     	ldpsw	x12, x25, [x11, #0x60]
    dc80: 00632e62     	<unknown>
    dc84: 616d4967     	<unknown>
    dc88: 61486567     	<unknown>
    dc8c: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    dc90: 203d2120     	<unknown>
    dc94: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dc98: 2a206469     	orn	w9, w3, w0, lsl #25
    dc9c: 29302029     	stp	w9, w8, [x1, #-0x80]
    dca0: 54536700     	b.eq	0xb4980
    dca4: 203d2120     	<unknown>
    dca8: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dcac: 2a206469     	orn	w9, w3, w0, lsl #25
    dcb0: 29302029     	stp	w9, w8, [x1, #-0x80]
    dcb4: 53426700     	<unknown>
    dcb8: 203d2120     	<unknown>
    dcbc: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dcc0: 2a206469     	orn	w9, w3, w0, lsl #25
    dcc4: 29302029     	stp	w9, w8, [x1, #-0x80]
    dcc8: 66655500     	<unknown>
    dccc: 62694c69     	<unknown>
    dcd0: 5400632e     	b.al	0xe934 <.text+0xd934>
    dcd4: 656c6261     	fnmls	z1.h, p0/m, z19.h, z12.h
    dcd8: 64697547     	<unknown>
    dcdc: 203d2120     	<unknown>
    dce0: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dce4: 2a206469     	orn	w9, w3, w0, lsl #25
    dce8: 29302029     	stp	w9, w8, [x1, #-0x80]
    dcec: 62615400     	<unknown>
    dcf0: 2120656c     	<unknown>
    dcf4: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
    dcf8: 64696f76     	<unknown>
    dcfc: 20292a20     	<unknown>
    dd00: 50002930     	adr	x16, 0xe226 <.text+0xd226>
    dd04: 6f746f72     	<unknown>
    dd08: 476c6f63     	<unknown>
    dd0c: 20646975     	<unknown>
    dd10: 28203d21     	stnp	w1, w15, [x9, #-0x100]
    dd14: 696f7628     	ldpsw	x8, x29, [x17, #-0x88]
    dd18: 292a2064     	stp	w4, w8, [x3, #-0xb0]
    dd1c: 00293020     	<unknown>
    dd20: 69746f4e     	ldpsw	x14, x27, [x26, #-0x60]
    dd24: 75467966     	<unknown>
    dd28: 6974636e     	ldpsw	x14, x24, [x27, #-0x60]
    dd2c: 21206e6f     	<unknown>
    dd30: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
    dd34: 64696f76     	<unknown>
    dd38: 20292a20     	<unknown>
    dd3c: 52002930     	eor	w16, w9, #0x7ff
    dd40: 73696765     	<unknown>
    dd44: 74617274     	<unknown>
    dd48: 206e6f69     	<unknown>
    dd4c: 28203d21     	stnp	w1, w15, [x9, #-0x100]
    dd50: 696f7628     	ldpsw	x8, x29, [x17, #-0x88]
    dd54: 292a2064     	stp	w4, w8, [x3, #-0xb0]
    dd58: 00293020     	<unknown>
    dd5c: 656d614e     	fnmls	z14.h, p0/m, z10.h, z13.h
    dd60: 203d2120     	<unknown>
    dd64: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    dd68: 2a206469     	orn	w9, w3, w0, lsl #25
    dd6c: 29302029     	stp	w9, w8, [x1, #-0x80]
    dd70: 746f4e00     	<unknown>
    dd74: 54796669     	b.ls	0x100a40
    dd78: 3c206c70     	<unknown>
    dd7c: 3133203d     	adds	w29, w1, #0xcc8
    dd80: 636f4c00     	<unknown>
    dd84: 3d21206b     	str	b11, [x3, #0x848]
    dd88: 76282820     	<unknown>
    dd8c: 2064696f     	<unknown>
    dd90: 3020292a     	adr	x10, 0x4e2b5
    dd94: 72500029     	<unknown>
    dd98: 69726f69     	ldpsw	x9, x27, [x27, #-0x70]
    dd9c: 3c207974     	str	b20, [x11, x0, lsl #0]
    dda0: 3133203d     	adds	w29, w1, #0xcc8
    dda4: 636f4c00     	<unknown>
    dda8: 4c3e2d6b     	<unknown>
    ddac: 206b636f     	<unknown>
    ddb0: 45203d3d     	<unknown>
    ddb4: 6f4c6966     	umlsl2	v6.4s, v11.8h, v12.h[4]
    ddb8: 65526b63     	fcmeq	p3.h, p2/z, z27.h, z18.h
    ddbc: 7361656c     	<unknown>
    ddc0: 4c006465     	st1	{ v5.8h, v6.8h, v7.8h }, [x3]
    ddc4: 2d6b636f     	ldp	s15, s24, [x27, #-0xa8]
    ddc8: 636f4c3e     	<unknown>
    ddcc: 3d21206b     	str	b11, [x3, #0x848]
    ddd0: 69664520     	ldpsw	x0, x17, [x9, #-0xd0]
    ddd4: 6b636f4c     	<unknown>
    ddd8: 6e696e55     	umin	v21.8h, v18.8h, v9.8h
    dddc: 61697469     	<unknown>
    dde0: 657a696c     	fnmls	z12.h, p2/m, z11.h, z26.h
    dde4: 6f4c0064     	mla	v4.8h, v3.8h, v12.h[0]
    dde8: 3e2d6b63     	<unknown>
    ddec: 6b636f4c     	<unknown>
    ddf0: 203d3d20     	<unknown>
    ddf4: 4c696645     	<unknown>
    ddf8: 416b636f     	<unknown>
    ddfc: 69757163     	ldpsw	x3, x28, [x11, #-0x58]
    de00: 00646572     	<unknown>
    de04: 656d614e     	fnmls	z14.h, p0/m, z10.h, z13.h
    de08: 203d2120     	<unknown>
    de0c: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    de10: 2a206469     	orn	w9, w3, w0, lsl #25
    de14: 29302029     	stp	w9, w8, [x1, #-0x80]
    de18: 20262620     	<unknown>
    de1c: 64697547     	<unknown>
    de20: 203d2120     	<unknown>
    de24: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    de28: 2a206469     	orn	w9, w3, w0, lsl #25
    de2c: 29302029     	stp	w9, w8, [x1, #-0x80]
    de30: 20262620     	<unknown>
    de34: 756c6156     	<unknown>
    de38: 3d212065     	str	b5, [x3, #0x848]
    de3c: 76282820     	<unknown>
    de40: 2064696f     	<unknown>
    de44: 3020292a     	adr	x10, 0x4e369
    de48: 562a0029     	<unknown>
    de4c: 65756c61     	fnmls	z1.h, p3/m, z3.h, z21.h
    de50: 203d2120     	<unknown>
    de54: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
    de58: 2a206469     	orn	w9, w3, w0, lsl #25
    de5c: 29302029     	stp	w9, w8, [x1, #-0x80]
    de60: 70755300     	adr	x0, 0xf88c3
    de64: 74726f70     	<unknown>
    de68: 614c6465     	<unknown>
    de6c: 6175676e     	<unknown>
    de70: 20736567     	<unknown>
    de74: 28203d21     	stnp	w1, w15, [x9, #-0x100]
    de78: 696f7628     	ldpsw	x8, x29, [x17, #-0x88]
    de7c: 292a2064     	stp	w4, w8, [x3, #-0xb0]
    de80: 00293020     	<unknown>
    de84: 4c626f48     	<unknown>
    de88: 632e6269     	<unknown>
    de8c: 6f486d00     	<unknown>
    de90: 73694c62     	<unknown>
    de94: 3d212074     	str	b20, [x3, #0x848]
    de98: 76282820     	<unknown>
    de9c: 2064696f     	<unknown>
    dea0: 3020292a     	adr	x10, 0x4e3c5
    dea4: 6f480029     	mla	v9.8h, v1.8h, v8.h[0]
    dea8: 61745362     	<unknown>
    deac: 21207472     	<unknown>
    deb0: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
    deb4: 64696f76     	<unknown>
    deb8: 20292a20     	<unknown>
    debc: 28002930     	stnp	w16, w10, [x9]
    dec0: 4f4f4228     	<unknown>
    dec4: 4e41454c     	<unknown>
    dec8: 3d302829     	str	b9, [x1, #0xc0a]
    decc: 2929313d     	stp	w29, w12, [x9, #-0xb8]
    ded0: 6d724100     	ldp	d0, d16, [x8, #-0xe0]
    ded4: 68637241     	<unknown>
    ded8: 656d6954     	fnmls	z20.h, p2/m, z10.h, z13.h
    dedc: 62694c72     	<unknown>
    dee0: 4100632e     	<unknown>
    dee4: 65476d72     	fcmne	p2.h, p3/z, z11.h, z7.h
    dee8: 6972656e     	ldpsw	x14, x25, [x11, #-0x70]
    deec: 6d695463     	ldp	d3, d21, [x3, #-0x170]
    def0: 65477265     	fcmeq	p5.h, p4/z, z19.h, z7.h
    def4: 6d695474     	ldp	d20, d21, [x3, #-0x170]
    def8: 72467265     	<unknown>
    defc: 28207165     	stnp	w5, w28, [x11, #-0x100]
    df00: 3d212029     	str	b9, [x1, #0x848]
    df04: 41003020     	<unknown>
    df08: 41204d52     	<unknown>
    df0c: 69686372     	ldpsw	x18, x24, [x27, #-0xc0]
    df10: 74636574     	<unknown>
    df14: 6c617275     	ldnp	d21, d28, [x19, #-0x1f0]
    df18: 6d695420     	ldp	d0, d21, [x1, #-0x170]
    df1c: 69207265     	stgp	x5, x28, [x19, #-0x400]
    df20: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    df24: 76612074     	<unknown>
    df28: 616c6961     	<unknown>
    df2c: 20656c62     	<unknown>
    df30: 74206e69     	<unknown>
    df34: 43206568     	<unknown>
    df38: 202c5550     	<unknown>
    df3c: 636e6568     	<unknown>
    df40: 68742065     	<unknown>
    df44: 6c207369     	stnp	d9, d28, [x27, #-0x200]
    df48: 61726269     	<unknown>
    df4c: 63207972     	<unknown>
    df50: 6f6e6e61     	<unknown>
    df54: 65622074     	fmls	z20.h, p0/m, z3.h, z2.h
    df58: 65737520     	fnmls	z0.h, p5/m, z9.h, z19.h
    df5c: 000a2e64     	<unknown>
    df60: 6e2f0030     	uaddl2	v16.8h, v1.16b, v15.16b
    df64: 692f6170     	stgp	x16, x24, [x11, #-0x220]
    df68: 74735f6e     	<unknown>
    df6c: 6e00006d     	ext	v13.16b, v3.16b, v0.16b, #0x0
    df70: 632e6170     	<unknown>
    df74: 41504e00     	<unknown>
    df78: 676f4c20     	<unknown>
    df7c: 61706e00     	<unknown>
    df80: 6d69745f     	ldp	d31, d29, [x2, #-0x170]
    df84: 695f7265     	ldpsw	x5, x28, [x19, #0xf8]
    df88: 0074696e     	<unknown>
    df8c: 696e692f     	ldpsw	x15, x26, [x9, #-0x90]
    df90: 69742f74     	ldpsw	x20, x11, [x27, #-0x60]
    df94: 0072656d     	<unknown>
    df98: 67676f74     	<unknown>
    df9c: 4700656c     	<unknown>
    dfa0: 462e4600     	<unknown>
    dfa4: 4e314646     	sshl	v6.16b, v18.16b, v17.16b
    dfa8: 435f4150     	<unknown>
    dfac: 4e45494c     	<unknown>
    dfb0: 45525f54     	usubwt	z20.h, z26.h, z18.b
    dfb4: 56524553     	<unknown>
    dfb8: 00314445     	<unknown>
    dfbc: 5f41504e     	<unknown>
    dfc0: 45494c43     	uaddwt	z3.h, z2.h, z9.b
    dfc4: 525f544e     	<unknown>
    dfc8: 52455345     	<unknown>
    dfcc: 32444556     	<unknown>
    dfd0: 41504e00     	<unknown>
    dfd4: 494c435f     	<unknown>
    dfd8: 5f544e45     	<unknown>
    dfdc: 54535543     	b.lo	0xb4a84
    dfe0: 00314d4f     	<unknown>
    dfe4: 5f41504e     	<unknown>
    dfe8: 45494c43     	uaddwt	z3.h, z2.h, z9.b
    dfec: 435f544e     	<unknown>
    dff0: 4f545355     	<unknown>
    dff4: 4e00324d     	tbx	v13.16b, { v18.16b, v19.16b }, v0.16b
    dff8: 435f4150     	<unknown>
    dffc: 4e45494c     	<unknown>
    e000: 55435f54     	<unknown>
    e004: 4d4f5453     	<unknown>
    e008: 504e0033     	adr	x19, 0xaa00e
    e00c: 4c435f41     	<unknown>
    e010: 544e4549     	b.ls	0xaa8b8
    e014: 5355435f     	<unknown>
    e018: 344d4f54     	cbz	w20, 0xa8a00
    e01c: 41504e00     	<unknown>
    e020: 494c435f     	<unknown>
    e024: 5f544e45     	<unknown>
    e028: 54535543     	b.lo	0xb4ad0
    e02c: 00354d4f     	<unknown>
    e030: 5f41504e     	<unknown>
    e034: 45494c43     	uaddwt	z3.h, z2.h, z9.b
    e038: 435f544e     	<unknown>
    e03c: 4f545355     	<unknown>
    e040: 4e00364d     	<unknown>
    e044: 435f4150     	<unknown>
    e048: 4e45494c     	<unknown>
    e04c: 45525f54     	usubwt	z20.h, z26.h, z18.b
    e050: 52495551     	<unknown>
    e054: 4e004445     	<unknown>
    e058: 435f4150     	<unknown>
    e05c: 4e45494c     	<unknown>
    e060: 53495f54     	<unknown>
    e064: 5248434f     	<unknown>
    e068: 554f4e4f     	<unknown>
    e06c: 504e0053     	adr	x19, 0xaa076
    e070: 4c435f41     	<unknown>
    e074: 544e4549     	b.ls	0xaa91c
    e078: 504d495f     	adr	xzr, 0xa89a2
    e07c: 45534c55     	uaddwt	z21.h, z2.h, z19.b
    e080: 41504e00     	<unknown>
    e084: 494c435f     	<unknown>
    e088: 5f544e45     	<unknown>
    e08c: 494d494c     	<unknown>
    e090: 414d5f54     	<unknown>
    e094: 504e0058     	adr	x24, 0xaa09e
    e098: 4c435f41     	<unknown>
    e09c: 544e4549     	b.ls	0xaa944
    e0a0: 4345565f     	<unknown>
    e0a4: 00524f54     	<unknown>
    e0a8: 5f41504e     	<unknown>
    e0ac: 45494c43     	uaddwt	z3.h, z2.h, z9.b
    e0b0: 535f544e     	<unknown>
    e0b4: 52505055     	<unknown>
    e0b8: 49535345     	<unknown>
    e0bc: 00454c42     	<unknown>
    e0c0: 5f41504e     	<unknown>
    e0c4: 45494c43     	uaddwt	z3.h, z2.h, z9.b
    e0c8: 535f544e     	<unknown>
    e0cc: 52505055     	<unknown>
    e0d0: 49535345     	<unknown>
    e0d4: 5f454c42     	<unknown>
    e0d8: 54434556     	bc.vs	0x94980
    e0dc: 6e00524f     	ext	v15.16b, v18.16b, v0.16b, #0xa
    e0e0: 635f6170     	<unknown>
    e0e4: 74616572     	<unknown>
    e0e8: 79735f65     	ldrh	w5, [x27, #0x19ae]
    e0ec: 635f636e     	<unknown>
    e0f0: 6e65696c     	<unknown>
    e0f4: 72282074     	ands	w20, w3, #0xff000001
    e0f8: 756f7365     	<unknown>
    e0fc: 3a656372     	<unknown>
    e100: 73252220     	<unknown>
    e104: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e108: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e10c: 203a746e     	<unknown>
    e110: 22732522     	<unknown>
    e114: 63282029     	<unknown>
    e118: 6e65696c     	<unknown>
    e11c: 79745f74     	ldrh	w20, [x27, #0x1a2e]
    e120: 203a6570     	<unknown>
    e124: 00297325     	<unknown>
    e128: 646e6509     	<unknown>
    e12c: 61706e20     	<unknown>
    e130: 6572635f     	fnmls	z31.h, p0/m, z26.h, z18.h
    e134: 5f657461     	sqshl	d1, d3, #0x25
    e138: 636e7973     	<unknown>
    e13c: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    e140: 20746e65     	<unknown>
    e144: 6e616828     	fcvtxn2	v8.4s, v1.2d
    e148: 3a656c64     	<unknown>
    e14c: 25783020     	whilewr	p0.h, x1, x24
    e150: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e154: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    e158: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    e15c: 2522203a     	<unknown>
    e160: 20292273     	<unknown>
    e164: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    e168: 3a746e65     	<unknown>
    e16c: 73252220     	<unknown>
    e170: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e174: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e178: 745f746e     	<unknown>
    e17c: 3a657079     	<unknown>
    e180: 29732520     	ldp	w0, w9, [x9, #-0x68]
    e184: 46090020     	<unknown>
    e188: 454c4941     	uaddwb	z1.h, z10.h, z12.b
    e18c: 706e2044     	adr	x4, 0xea597
    e190: 72635f61     	<unknown>
    e194: 65746165     	fnmls	z5.h, p0/m, z11.h, z20.h
    e198: 6e79735f     	uabdl2	v31.4s, v26.8h, v25.8h
    e19c: 6c635f63     	ldnp	d3, d23, [x27, #-0x1d0]
    e1a0: 746e6569     	<unknown>
    e1a4: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e1a8: 72756f73     	<unknown>
    e1ac: 203a6563     	<unknown>
    e1b0: 22732522     	<unknown>
    e1b4: 63282029     	<unknown>
    e1b8: 6e65696c     	<unknown>
    e1bc: 22203a74     	<unknown>
    e1c0: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e1c4: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e1c8: 746e6569     	<unknown>
    e1cc: 7079745f     	adr	xzr, 0x101057
    e1d0: 25203a65     	<unknown>
    e1d4: 46002973     	<unknown>
    e1d8: 454c4941     	uaddwb	z1.h, z10.h, z12.b
    e1dc: 706e2044     	adr	x4, 0xea5e7
    e1e0: 72635f61     	<unknown>
    e1e4: 65746165     	fnmls	z5.h, p0/m, z11.h, z20.h
    e1e8: 7973615f     	ldrh	wzr, [x10, #0x19b0]
    e1ec: 635f636e     	<unknown>
    e1f0: 6e65696c     	<unknown>
    e1f4: 72282074     	ands	w20, w3, #0xff000001
    e1f8: 756f7365     	<unknown>
    e1fc: 3a656372     	<unknown>
    e200: 73252220     	<unknown>
    e204: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e208: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e20c: 203a746e     	<unknown>
    e210: 22732522     	<unknown>
    e214: 63282029     	<unknown>
    e218: 6e65696c     	<unknown>
    e21c: 79745f74     	ldrh	w20, [x27, #0x1a2e]
    e220: 203a6570     	<unknown>
    e224: 3a297325     	<unknown>
    e228: 2041504e     	<unknown>
    e22c: 67726174     	<unknown>
    e230: 63207465     	<unknown>
    e234: 69666e6f     	ldpsw	x15, x27, [x19, #-0xd0]
    e238: 61727567     	<unknown>
    e23c: 6e6f6974     	<unknown>
    e240: 656f6420     	fnmls	z0.h, p1/m, z1.h, z15.h
    e244: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    e248: 75732074     	<unknown>
    e24c: 726f7070     	<unknown>
    e250: 73612074     	<unknown>
    e254: 20636e79     	<unknown>
    e258: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e25c: 0073746e     	<unknown>
    e260: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e264: 61657263     	<unknown>
    e268: 615f6574     	<unknown>
    e26c: 636e7973     	<unknown>
    e270: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    e274: 20746e65     	<unknown>
    e278: 73657228     	<unknown>
    e27c: 6372756f     	<unknown>
    e280: 22203a65     	<unknown>
    e284: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e288: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e28c: 746e6569     	<unknown>
    e290: 2522203a     	<unknown>
    e294: 20292273     	<unknown>
    e298: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    e29c: 5f746e65     	<unknown>
    e2a0: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    e2a4: 7325203a     	<unknown>
    e2a8: 706e0029     	adr	x9, 0xea2af
    e2ac: 6c635f61     	ldnp	d1, d23, [x27, #-0x1d0]
    e2b0: 746e6569     	<unknown>
    e2b4: 0900632e     	<unknown>
    e2b8: 20646e65     	<unknown>
    e2bc: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e2c0: 61657263     	<unknown>
    e2c4: 615f6574     	<unknown>
    e2c8: 636e7973     	<unknown>
    e2cc: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    e2d0: 20746e65     	<unknown>
    e2d4: 6e616828     	fcvtxn2	v8.4s, v1.2d
    e2d8: 3a656c64     	<unknown>
    e2dc: 25783020     	whilewr	p0.h, x1, x24
    e2e0: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e2e4: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    e2e8: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    e2ec: 2522203a     	<unknown>
    e2f0: 20292273     	<unknown>
    e2f4: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    e2f8: 3a746e65     	<unknown>
    e2fc: 73252220     	<unknown>
    e300: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e304: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e308: 745f746e     	<unknown>
    e30c: 3a657079     	<unknown>
    e310: 29732520     	ldp	w0, w9, [x9, #-0x68]
    e314: 46090020     	<unknown>
    e318: 454c4941     	uaddwb	z1.h, z10.h, z12.b
    e31c: 706e2044     	adr	x4, 0xea727
    e320: 72635f61     	<unknown>
    e324: 65746165     	fnmls	z5.h, p0/m, z11.h, z20.h
    e328: 7973615f     	ldrh	wzr, [x10, #0x19b0]
    e32c: 635f636e     	<unknown>
    e330: 6e65696c     	<unknown>
    e334: 72282074     	ands	w20, w3, #0xff000001
    e338: 756f7365     	<unknown>
    e33c: 3a656372     	<unknown>
    e340: 73252220     	<unknown>
    e344: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e348: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e34c: 203a746e     	<unknown>
    e350: 22732522     	<unknown>
    e354: 63282029     	<unknown>
    e358: 6e65696c     	<unknown>
    e35c: 79745f74     	ldrh	w20, [x27, #0x1a2e]
    e360: 203a6570     	<unknown>
    e364: 00297325     	<unknown>
    e368: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e36c: 75737369     	<unknown>
    e370: 696c5f65     	ldpsw	x5, x23, [x27, #-0xa0]
    e374: 5f74696d     	<unknown>
    e378: 5f78616d     	<unknown>
    e37c: 75716572     	<unknown>
    e380: 20747365     	<unknown>
    e384: 6e616828     	fcvtxn2	v8.4s, v1.2d
    e388: 3a656c64     	<unknown>
    e38c: 25783020     	whilewr	p0.h, x1, x24
    e390: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e394: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e398: 203a746e     	<unknown>
    e39c: 22732522     	<unknown>
    e3a0: 6d282029     	stp	d9, d8, [x1, #-0x180]
    e3a4: 203a7861     	<unknown>
    e3a8: 20296425     	<unknown>
    e3ac: 73657228     	<unknown>
    e3b0: 6372756f     	<unknown>
    e3b4: 22203a65     	<unknown>
    e3b8: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e3bc: 63612820     	<unknown>
    e3c0: 65766974     	fnmls	z20.h, p2/m, z11.h, z22.h
    e3c4: 78616d5f     	<unknown>
    e3c8: 6425203a     	fmul	z26.h, z1.h, z5.h[0]
    e3cc: 75630029     	<unknown>
    e3d0: 6d6f7473     	ldp	d19, d29, [x3, #-0x110]
    e3d4: 71657200     	subs	w0, w16, #0x95c, lsl #12 // =0x95c000
    e3d8: 65726975     	fnmls	z21.h, p2/m, z11.h, z18.h
    e3dc: 75730064     	<unknown>
    e3e0: 65727070     	fnmls	z16.h, p4/m, z3.h, z18.h
    e3e4: 62697373     	<unknown>
    e3e8: 6e00656c     	<unknown>
    e3ec: 695f6170     	ldpsw	x16, x24, [x11, #0xf8]
    e3f0: 65757373     	fnmls	z19.h, p4/m, z27.h, z21.h
    e3f4: 5f73255f     	srshr	d31, d10, #0xd
    e3f8: 75716572     	<unknown>
    e3fc: 20747365     	<unknown>
    e400: 6e616828     	fcvtxn2	v8.4s, v1.2d
    e404: 3a656c64     	<unknown>
    e408: 25783020     	whilewr	p0.h, x1, x24
    e40c: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e410: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e414: 203a746e     	<unknown>
    e418: 22732522     	<unknown>
    e41c: 72282029     	ands	w9, w1, #0xff000001
    e420: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    e424: 203a7473     	<unknown>
    e428: 20297525     	<unknown>
    e42c: 73657228     	<unknown>
    e430: 6372756f     	<unknown>
    e434: 22203a65     	<unknown>
    e438: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e43c: 74612820     	<unknown>
    e440: 203a7274     	<unknown>
    e444: 30257830     	adr	x16, 0x59349
    e448: 00297838     	<unknown>
    e44c: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e450: 75737369     	<unknown>
    e454: 73255f65     	<unknown>
    e458: 7165725f     	cmp	w18, #0x95c, lsl #12    // =0x95c000
    e45c: 74736575     	<unknown>
    e460: 636e755f     	<unknown>
    e464: 69646e6f     	ldpsw	x15, x27, [x19, #-0xe0]
    e468: 6e6f6974     	<unknown>
    e46c: 28206c61     	stnp	w1, w27, [x3, #-0x100]
    e470: 646e6168     	<unknown>
    e474: 203a656c     	<unknown>
    e478: 70257830     	adr	x16, 0x5937f
    e47c: 63282029     	<unknown>
    e480: 6e65696c     	<unknown>
    e484: 22203a74     	<unknown>
    e488: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e48c: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e490: 73657571     	<unknown>
    e494: 25203a74     	<unknown>
    e498: 28202975     	stnp	w21, w10, [x11, #-0x100]
    e49c: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    e4a0: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    e4a4: 2522203a     	<unknown>
    e4a8: 20292273     	<unknown>
    e4ac: 74746128     	<unknown>
    e4b0: 30203a72     	adr	x18, 0x4ebfd
    e4b4: 38302578     	<unknown>
    e4b8: 6e002978     	ext	v24.16b, v11.16b, v0.16b, #0x5
    e4bc: 6d5f6170     	ldp	d16, d24, [x11, #0x1f0]
    e4c0: 6669646f     	<unknown>
    e4c4: 65725f79     	fnmla	z25.h, p7/m, z27.h, z18.h
    e4c8: 73657571     	<unknown>
    e4cc: 68282074     	<unknown>
    e4d0: 6c646e61     	ldnp	d1, d27, [x19, #-0x1c0]
    e4d4: 30203a65     	adr	x5, 0x4ec21
    e4d8: 29702578     	ldp	w24, w9, [x11, #-0x80]
    e4dc: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e4e0: 746e6569     	<unknown>
    e4e4: 2522203a     	<unknown>
    e4e8: 20292273     	<unknown>
    e4ec: 6c656428     	ldnp	d8, d25, [x1, #-0x1b0]
    e4f0: 203a6174     	<unknown>
    e4f4: 20296425     	<unknown>
    e4f8: 73657228     	<unknown>
    e4fc: 6372756f     	<unknown>
    e500: 22203a65     	<unknown>
    e504: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e508: 74612820     	<unknown>
    e50c: 203a7274     	<unknown>
    e510: 30257830     	adr	x16, 0x59415
    e514: 00297838     	<unknown>
    e518: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e51c: 75737369     	<unknown>
    e520: 6d695f65     	ldp	d5, d23, [x27, #-0x170]
    e524: 736c7570     	<unknown>
    e528: 65725f65     	fnmla	z5.h, p7/m, z27.h, z18.h
    e52c: 73657571     	<unknown>
    e530: 68282074     	<unknown>
    e534: 6c646e61     	ldnp	d1, d27, [x19, #-0x1c0]
    e538: 30203a65     	adr	x5, 0x4ec85
    e53c: 29702578     	ldp	w24, w9, [x11, #-0x80]
    e540: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e544: 746e6569     	<unknown>
    e548: 2522203a     	<unknown>
    e54c: 20292273     	<unknown>
    e550: 73657228     	<unknown>
    e554: 6372756f     	<unknown>
    e558: 22203a65     	<unknown>
    e55c: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e560: 74612820     	<unknown>
    e564: 203a7274     	<unknown>
    e568: 30257830     	adr	x16, 0x5946d
    e56c: 00297838     	<unknown>
    e570: 7375635f     	<unknown>
    e574: 5f6d6f74     	<unknown>
    e578: 61706e00     	<unknown>
    e57c: 7373695f     	<unknown>
    e580: 765f6575     	<unknown>
    e584: 6f746365     	umlsl2	v5.4s, v27.8h, v4.h[3]
    e588: 65725f72     	fnmla	z18.h, p7/m, z27.h, z18.h
    e58c: 73657571     	<unknown>
    e590: 20292874     	<unknown>
    e594: 77206e6f     	<unknown>
    e598: 676e6f72     	<unknown>
    e59c: 696c6320     	ldpsw	x0, x24, [x25, #-0xa0]
    e5a0: 20746e65     	<unknown>
    e5a4: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    e5a8: 61682820     	<unknown>
    e5ac: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    e5b0: 2578303a     	whilerw	p10.h, x1, x24
    e5b4: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e5b8: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    e5bc: 7325223a     	<unknown>
    e5c0: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e5c4: 746e6f63     	<unknown>
    e5c8: 61756e69     	<unknown>
    e5cc: 6e6f6974     	<unknown>
    e5d0: 7830203a     	ldeorh	w16, w26, [x1]
    e5d4: 00297025     	<unknown>
    e5d8: 735f005f     	<unknown>
    e5dc: 72707075     	<unknown>
    e5e0: 69737365     	ldpsw	x5, x28, [x27, #-0x68]
    e5e4: 5f656c62     	<unknown>
    e5e8: 61706e00     	<unknown>
    e5ec: 7373695f     	<unknown>
    e5f0: 73256575     	<unknown>
    e5f4: 74636576     	<unknown>
    e5f8: 725f726f     	<unknown>
    e5fc: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    e600: 28207473     	stnp	w19, w29, [x3, #-0x100]
    e604: 646e6168     	<unknown>
    e608: 203a656c     	<unknown>
    e60c: 70257830     	adr	x16, 0x59513
    e610: 63282029     	<unknown>
    e614: 6e65696c     	<unknown>
    e618: 22203a74     	<unknown>
    e61c: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e620: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e624: 72756f73     	<unknown>
    e628: 203a6563     	<unknown>
    e62c: 22732522     	<unknown>
    e630: 61282029     	<unknown>
    e634: 3a727474     	<unknown>
    e638: 25783020     	whilewr	p0.h, x1, x24
    e63c: 29783830     	ldp	w16, w14, [x1, #-0x40]
    e640: 756e2820     	<unknown>
    e644: 6c655f6d     	ldnp	d13, d23, [x27, #-0x1b0]
    e648: 3a736d65     	<unknown>
    e64c: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    e650: 25783000     	whilewr	p0.h, x0, x24
    e654: 20783830     	<unknown>
    e658: 61706e00     	<unknown>
    e65c: 7373695f     	<unknown>
    e660: 73256575     	<unknown>
    e664: 74636576     	<unknown>
    e668: 725f726f     	<unknown>
    e66c: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    e670: 28207473     	stnp	w19, w29, [x3, #-0x100]
    e674: 646e6168     	<unknown>
    e678: 203a656c     	<unknown>
    e67c: 20297025     	<unknown>
    e680: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    e684: 3a746e65     	<unknown>
    e688: 73252220     	<unknown>
    e68c: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e690: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    e694: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    e698: 2522203a     	<unknown>
    e69c: 20292273     	<unknown>
    e6a0: 74746128     	<unknown>
    e6a4: 30203a72     	adr	x18, 0x4edf1
    e6a8: 38302578     	<unknown>
    e6ac: 28202978     	stnp	w24, w10, [x11, #-0x100]
    e6b0: 5f6d756e     	sqshl	d14, d11, #0x2d
    e6b4: 6d656c65     	ldp	d5, d27, [x3, #-0x1b0]
    e6b8: 25203a73     	<unknown>
    e6bc: 28202964     	stnp	w4, w10, [x11, #-0x100]
    e6c0: 74636576     	<unknown>
    e6c4: 203a726f     	<unknown>
    e6c8: 00297025     	<unknown>
    e6cc: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e6d0: 75737369     	<unknown>
    e6d4: 6e695f65     	uqrshl	v5.8h, v27.8h, v9.8h
    e6d8: 6e726574     	umax	v20.8h, v11.8h, v18.8h
    e6dc: 725f6c61     	<unknown>
    e6e0: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    e6e4: 28207473     	stnp	w19, w29, [x3, #-0x100]
    e6e8: 646e6168     	<unknown>
    e6ec: 203a656c     	<unknown>
    e6f0: 70257830     	adr	x16, 0x595f7
    e6f4: 63282029     	<unknown>
    e6f8: 6e65696c     	<unknown>
    e6fc: 22203a74     	<unknown>
    e700: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e704: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e708: 72756f73     	<unknown>
    e70c: 203a6563     	<unknown>
    e710: 22732522     	<unknown>
    e714: 61282029     	<unknown>
    e718: 3a727474     	<unknown>
    e71c: 25783020     	whilewr	p0.h, x1, x24
    e720: 29783830     	ldp	w16, w14, [x1, #-0x40]
    e724: 61706e00     	<unknown>
    e728: 6d6f635f     	ldp	d31, d24, [x26, #-0x110]
    e72c: 74656c70     	<unknown>
    e730: 65725f65     	fnmla	z5.h, p7/m, z27.h, z18.h
    e734: 73657571     	<unknown>
    e738: 68282074     	<unknown>
    e73c: 6c646e61     	ldnp	d1, d27, [x19, #-0x1c0]
    e740: 30203a65     	adr	x5, 0x4ee8d
    e744: 29702578     	ldp	w24, w9, [x11, #-0x80]
    e748: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e74c: 746e6569     	<unknown>
    e750: 2522203a     	<unknown>
    e754: 20292273     	<unknown>
    e758: 73657228     	<unknown>
    e75c: 6372756f     	<unknown>
    e760: 22203a65     	<unknown>
    e764: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e768: 74612820     	<unknown>
    e76c: 203a7274     	<unknown>
    e770: 30257830     	adr	x16, 0x59675
    e774: 00297838     	<unknown>
    e778: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e77c: 636e6163     	<unknown>
    e780: 725f6c65     	<unknown>
    e784: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    e788: 28207473     	stnp	w19, w29, [x3, #-0x100]
    e78c: 646e6168     	<unknown>
    e790: 203a656c     	<unknown>
    e794: 70257830     	adr	x16, 0x5969b
    e798: 63282029     	<unknown>
    e79c: 6e65696c     	<unknown>
    e7a0: 22203a74     	<unknown>
    e7a4: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e7a8: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e7ac: 72756f73     	<unknown>
    e7b0: 203a6563     	<unknown>
    e7b4: 22732522     	<unknown>
    e7b8: 61282029     	<unknown>
    e7bc: 3a727474     	<unknown>
    e7c0: 25783020     	whilewr	p0.h, x1, x24
    e7c4: 29783830     	ldp	w16, w14, [x1, #-0x40]
    e7c8: 61706e00     	<unknown>
    e7cc: 7365645f     	<unknown>
    e7d0: 796f7274     	ldrh	w20, [x19, #0x17b8]
    e7d4: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    e7d8: 20746e65     	<unknown>
    e7dc: 6e616828     	fcvtxn2	v8.4s, v1.2d
    e7e0: 3a656c64     	<unknown>
    e7e4: 25783020     	whilewr	p0.h, x1, x24
    e7e8: 28202970     	stnp	w16, w10, [x11, #-0x100]
    e7ec: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e7f0: 203a746e     	<unknown>
    e7f4: 22732522     	<unknown>
    e7f8: 72282029     	ands	w9, w1, #0xff000001
    e7fc: 756f7365     	<unknown>
    e800: 3a656372     	<unknown>
    e804: 73252220     	<unknown>
    e808: 09002922     	<unknown>
    e80c: 20646e65     	<unknown>
    e810: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e814: 74736564     	<unknown>
    e818: 5f796f72     	<unknown>
    e81c: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e820: 2820746e     	stnp	w14, w29, [x3, #-0x100]
    e824: 646e6168     	<unknown>
    e828: 203a656c     	<unknown>
    e82c: 70257830     	adr	x16, 0x59733
    e830: 63282029     	<unknown>
    e834: 6e65696c     	<unknown>
    e838: 22203a74     	<unknown>
    e83c: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e840: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e844: 72756f73     	<unknown>
    e848: 203a6563     	<unknown>
    e84c: 22732522     	<unknown>
    e850: 706e0029     	adr	x9, 0xea857
    e854: 65735f61     	fnmla	z1.h, p7/m, z27.h, z19.h
    e858: 6c635f74     	ldnp	d20, d23, [x27, #-0x1d0]
    e85c: 746e6569     	<unknown>
    e860: 7079745f     	adr	xzr, 0x1016eb
    e864: 65725f65     	fnmla	z5.h, p7/m, z27.h, z18.h
    e868: 72697571     	<unknown>
    e86c: 28206465     	stnp	w5, w25, [x3, #-0x100]
    e870: 646e6168     	<unknown>
    e874: 203a656c     	<unknown>
    e878: 70257830     	adr	x16, 0x5977f
    e87c: 63282029     	<unknown>
    e880: 6e65696c     	<unknown>
    e884: 22203a74     	<unknown>
    e888: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e88c: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e890: 72756f73     	<unknown>
    e894: 203a6563     	<unknown>
    e898: 22732522     	<unknown>
    e89c: 706e0029     	adr	x9, 0xea8a3
    e8a0: 65735f61     	fnmla	z1.h, p7/m, z27.h, z19.h
    e8a4: 6c635f74     	ldnp	d20, d23, [x27, #-0x1d0]
    e8a8: 746e6569     	<unknown>
    e8ac: 7079745f     	adr	xzr, 0x101737
    e8b0: 75735f65     	<unknown>
    e8b4: 65727070     	fnmls	z16.h, p4/m, z3.h, z18.h
    e8b8: 62697373     	<unknown>
    e8bc: 2820656c     	stnp	w12, w25, [x11, #-0x100]
    e8c0: 646e6168     	<unknown>
    e8c4: 203a656c     	<unknown>
    e8c8: 70257830     	adr	x16, 0x597cf
    e8cc: 63282029     	<unknown>
    e8d0: 6e65696c     	<unknown>
    e8d4: 22203a74     	<unknown>
    e8d8: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e8dc: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e8e0: 72756f73     	<unknown>
    e8e4: 203a6563     	<unknown>
    e8e8: 22732522     	<unknown>
    e8ec: 73002029     	<unknown>
    e8f0: 72707075     	<unknown>
    e8f4: 69737365     	ldpsw	x5, x28, [x27, #-0x68]
    e8f8: 32656c62     	<unknown>
    e8fc: 61706e00     	<unknown>
    e900: 7461625f     	<unknown>
    e904: 255f6863     	<unknown>
    e908: 65725f73     	fnmla	z19.h, p7/m, z27.h, z18.h
    e90c: 73657571     	<unknown>
    e910: 63282074     	<unknown>
    e914: 6e65696c     	<unknown>
    e918: 30203a74     	adr	x20, 0x4f065
    e91c: 38302578     	<unknown>
    e920: 28202978     	stnp	w24, w10, [x11, #-0x100]
    e924: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    e928: 6e5f746e     	<unknown>
    e92c: 3a656d61     	<unknown>
    e930: 73252220     	<unknown>
    e934: 28202922     	stnp	w2, w10, [x9, #-0x100]
    e938: 75716572     	<unknown>
    e93c: 3a747365     	<unknown>
    e940: 29752520     	ldp	w0, w9, [x9, #-0x58]
    e944: 616d2820     	<unknown>
    e948: 64657070     	<unknown>
    e94c: 7525203a     	<unknown>
    e950: 72282029     	ands	w9, w1, #0xff000001
    e954: 756f7365     	<unknown>
    e958: 5f656372     	<unknown>
    e95c: 656d616e     	fnmls	z14.h, p0/m, z11.h, z13.h
    e960: 2522203a     	<unknown>
    e964: 20292273     	<unknown>
    e968: 71657228     	subs	w8, w17, #0x95c, lsl #12 // =0x95c000
    e96c: 74736575     	<unknown>
    e970: 7474615f     	<unknown>
    e974: 30203a72     	adr	x18, 0x4f0c1
    e978: 38302578     	<unknown>
    e97c: 6e002978     	ext	v24.16b, v11.16b, v0.16b, #0x5
    e980: 625f6170     	<unknown>
    e984: 68637461     	<unknown>
    e988: 5f73255f     	srshr	d31, d10, #0xd
    e98c: 75716572     	<unknown>
    e990: 20747365     	<unknown>
    e994: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    e998: 3a746e65     	<unknown>
    e99c: 25783020     	whilewr	p0.h, x1, x24
    e9a0: 29783830     	ldp	w16, w14, [x1, #-0x40]
    e9a4: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    e9a8: 746e6569     	<unknown>
    e9ac: 6d616e5f     	ldp	d31, d27, [x18, #-0x1f0]
    e9b0: 22203a65     	<unknown>
    e9b4: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e9b8: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e9bc: 73657571     	<unknown>
    e9c0: 25203a74     	<unknown>
    e9c4: 28202975     	stnp	w21, w10, [x11, #-0x100]
    e9c8: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    e9cc: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    e9d0: 6d616e5f     	ldp	d31, d27, [x18, #-0x1f0]
    e9d4: 22203a65     	<unknown>
    e9d8: 29227325     	stp	w5, w28, [x25, #-0xf0]
    e9dc: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    e9e0: 73657571     	<unknown>
    e9e4: 74615f74     	<unknown>
    e9e8: 203a7274     	<unknown>
    e9ec: 30257830     	adr	x16, 0x598f1
    e9f0: 00297838     	<unknown>
    e9f4: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    e9f8: 63746162     	<unknown>
    e9fc: 73255f68     	<unknown>
    ea00: 6365765f     	<unknown>
    ea04: 5f726f74     	<unknown>
    ea08: 75716572     	<unknown>
    ea0c: 20747365     	<unknown>
    ea10: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    ea14: 3a746e65     	<unknown>
    ea18: 25783020     	whilewr	p0.h, x1, x24
    ea1c: 29783830     	ldp	w16, w14, [x1, #-0x40]
    ea20: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    ea24: 746e6569     	<unknown>
    ea28: 6d616e5f     	ldp	d31, d27, [x18, #-0x1f0]
    ea2c: 22203a65     	<unknown>
    ea30: 29227325     	stp	w5, w28, [x25, #-0xf0]
    ea34: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    ea38: 72756f73     	<unknown>
    ea3c: 6e5f6563     	<unknown>
    ea40: 3a656d61     	<unknown>
    ea44: 73252220     	<unknown>
    ea48: 28202922     	stnp	w2, w10, [x9, #-0x100]
    ea4c: 75716572     	<unknown>
    ea50: 5f747365     	sqdmlsl	s5, h27, v4.h[3]
    ea54: 72747461     	<unknown>
    ea58: 7830203a     	ldeorh	w16, w26, [x1]
    ea5c: 78383025     	ldseth	w24, w5, [x1]
    ea60: 6e282029     	usubl2	v9.8h, v1.16b, v8.16b
    ea64: 655f6d75     	fcmne	p5.h, p3/z, z11.h, z31.h
    ea68: 736d656c     	<unknown>
    ea6c: 6425203a     	fmul	z26.h, z1.h, z5.h[0]
    ea70: 65762029     	fmls	z9.h, p0/m, z1.h, z22.h
    ea74: 726f7463     	<unknown>
    ea78: 6e00203a     	ext	v26.16b, v1.16b, v0.16b, #0x4
    ea7c: 625f6170     	<unknown>
    ea80: 68637461     	<unknown>
    ea84: 5f73255f     	srshr	d31, d10, #0xd
    ea88: 74636576     	<unknown>
    ea8c: 725f726f     	<unknown>
    ea90: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    ea94: 28207473     	stnp	w19, w29, [x3, #-0x100]
    ea98: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    ea9c: 203a746e     	<unknown>
    eaa0: 30257830     	adr	x16, 0x599a5
    eaa4: 20297838     	<unknown>
    eaa8: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    eaac: 5f746e65     	<unknown>
    eab0: 656d616e     	fnmls	z14.h, p0/m, z11.h, z13.h
    eab4: 2522203a     	<unknown>
    eab8: 20292273     	<unknown>
    eabc: 73657228     	<unknown>
    eac0: 6372756f     	<unknown>
    eac4: 616e5f65     	<unknown>
    eac8: 203a656d     	<unknown>
    eacc: 22732522     	<unknown>
    ead0: 72282029     	ands	w9, w1, #0xff000001
    ead4: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    ead8: 615f7473     	<unknown>
    eadc: 3a727474     	<unknown>
    eae0: 25783020     	whilewr	p0.h, x1, x24
    eae4: 29783830     	ldp	w16, w14, [x1, #-0x40]
    eae8: 756e2820     	<unknown>
    eaec: 6c655f6d     	ldnp	d13, d23, [x27, #-0x1b0]
    eaf0: 3a736d65     	<unknown>
    eaf4: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    eaf8: 65762820     	fmls	z0.h, p2/m, z1.h, z22.h
    eafc: 726f7463     	<unknown>
    eb00: 7830203a     	ldeorh	w16, w26, [x1]
    eb04: 78383025     	ldseth	w24, w5, [x1]
    eb08: 706e0029     	adr	x9, 0xeab0f
    eb0c: 73695f61     	<unknown>
    eb10: 5f657573     	sqshl	d19, d11, #0x25
    eb14: 63746162     	<unknown>
    eb18: 65725f68     	fnmla	z8.h, p7/m, z27.h, z18.h
    eb1c: 73657571     	<unknown>
    eb20: 62282074     	<unknown>
    eb24: 68637461     	<unknown>
    eb28: 7830203a     	ldeorh	w16, w26, [x1]
    eb2c: 78383025     	ldseth	w24, w5, [x1]
    eb30: 61620029     	<unknown>
    eb34: 20686374     	<unknown>
    eb38: 636f7270     	<unknown>
    eb3c: 65737365     	fnmls	z5.h, p4/m, z27.h, z19.h
    eb40: 62282064     	<unknown>
    eb44: 68637461     	<unknown>
    eb48: 7830203a     	ldeorh	w16, w26, [x1]
    eb4c: 78383025     	ldseth	w24, w5, [x1]
    eb50: 46090029     	<unknown>
    eb54: 454c4941     	uaddwb	z1.h, z10.h, z12.b
    eb58: 706e2044     	adr	x4, 0xeaf63
    eb5c: 656e5f61     	fnmla	z1.h, p7/m, z27.h, z14.h
    eb60: 6c635f77     	ldnp	d23, d23, [x27, #-0x1d0]
    eb64: 746e6569     	<unknown>
    eb68: 73252220     	<unknown>
    eb6c: 72203a22     	ands	w2, w17, #0x7fff
    eb70: 756f7365     	<unknown>
    eb74: 20656372     	<unknown>
    eb78: 22732522     	<unknown>
    eb7c: 656f6420     	fnmls	z0.h, p1/m, z1.h, z15.h
    eb80: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    eb84: 78652074     	ldeorlh	w5, w20, [x3]
    eb88: 00747369     	<unknown>
    eb8c: 49414609     	<unknown>
    eb90: 2044454c     	<unknown>
    eb94: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    eb98: 5f77656e     	<unknown>
    eb9c: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    eba0: 2220746e     	<unknown>
    eba4: 3a227325     	<unknown>
    eba8: 73657220     	<unknown>
    ebac: 6372756f     	<unknown>
    ebb0: 73252065     	<unknown>
    ebb4: 656f6420     	fnmls	z0.h, p1/m, z1.h, z15.h
    ebb8: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    ebbc: 75732074     	<unknown>
    ebc0: 726f7070     	<unknown>
    ebc4: 6c632074     	ldnp	d20, d8, [x3, #-0x1d0]
    ebc8: 746e6569     	<unknown>
    ebcc: 70797420     	adr	x0, 0x101a53
    ebd0: 73252065     	<unknown>
    ebd4: 41460900     	<unknown>
    ebd8: 44454c49     	umlalt	z9.h, z2.b, z5.b
    ebdc: 61706e20     	<unknown>
    ebe0: 77656e5f     	<unknown>
    ebe4: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    ebe8: 20746e65     	<unknown>
    ebec: 22732522     	<unknown>
    ebf0: 6572203a     	fmls	z26.h, p0/m, z1.h, z18.h
    ebf4: 72756f73     	<unknown>
    ebf8: 22206563     	<unknown>
    ebfc: 20227325     	<unknown>
    ec00: 796c6e6f     	ldrh	w15, [x19, #0x1636]
    ec04: 70757320     	adr	x0, 0xf9a6b
    ec08: 74726f70     	<unknown>
    ec0c: 49532073     	<unknown>
    ec10: 454c474e     	saddwt	z14.h, z26.h, z12.b
    ec14: 696c6320     	ldpsw	x0, x24, [x25, #-0xa0]
    ec18: 20746e65     	<unknown>
    ec1c: 6520666f     	<unknown>
    ec20: 20686361     	<unknown>
    ec24: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    ec28: 646e6120     	<unknown>
    ec2c: 726c6120     	<unknown>
    ec30: 79646165     	ldrh	w5, [x11, #0x1230]
    ec34: 73616820     	<unknown>
    ec38: 656e6f20     	fnmls	z0.h, p3/m, z25.h, z14.h
    ec3c: 20666f20     	<unknown>
    ec40: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    ec44: 00732520     	<unknown>
    ec48: 49414609     	<unknown>
    ec4c: 2044454c     	<unknown>
    ec50: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    ec54: 5f77656e     	<unknown>
    ec58: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    ec5c: 2220746e     	<unknown>
    ec60: 3a227325     	<unknown>
    ec64: 73657220     	<unknown>
    ec68: 6372756f     	<unknown>
    ec6c: 25222065     	<unknown>
    ec70: 66202273     	<unknown>
    ec74: 656c6961     	fnmls	z1.h, p2/m, z11.h, z12.h
    ec78: 6c632064     	ldnp	d4, d8, [x3, #-0x1d0]
    ec7c: 746e6569     	<unknown>
    ec80: 65726320     	fnmls	z0.h, p0/m, z25.h, z18.h
    ec84: 20657461     	<unknown>
    ec88: 72726528     	<unknown>
    ec8c: 635f726f     	<unknown>
    ec90: 3a65646f     	<unknown>
    ec94: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    ec98: 4d453100     	<unknown>
    ec9c: 3600005d     	tbz	w29, #0x0, 0xeca4 <.text+0xdca4>
    eca0: 6e110400     	mov	v0.b[8], v0.b[0]
    eca4: 655f6170     	fcmne	p0.h, p0/z, z11.h, z31.h
    eca8: 746e6576     	<unknown>
    ecac: 6e00632e     	ext	v14.16b, v25.16b, v0.16b, #0xc
    ecb0: 635f6170     	<unknown>
    ecb4: 74616572     	<unknown>
    ecb8: 76655f65     	<unknown>
    ecbc: 20746e65     	<unknown>
    ecc0: 73657228     	<unknown>
    ecc4: 6372756f     	<unknown>
    ecc8: 22203a65     	<unknown>
    eccc: 29227325     	stp	w5, w28, [x25, #-0xf0]
    ecd0: 76652820     	<unknown>
    ecd4: 3a746e65     	<unknown>
    ecd8: 73252220     	<unknown>
    ecdc: 28202922     	stnp	w2, w10, [x9, #-0x100]
    ece0: 65707974     	fnmls	z20.h, p6/m, z11.h, z16.h
    ece4: 2522203a     	<unknown>
    ece8: 00292273     	<unknown>
    ecec: 49414609     	<unknown>
    ecf0: 2044454c     	<unknown>
    ecf4: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    ecf8: 5f77656e     	<unknown>
    ecfc: 6e657665     	uabd	v5.8h, v19.8h, v5.8h
    ed00: 25222074     	<unknown>
    ed04: 203a2273     	<unknown>
    ed08: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    ed0c: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    ed10: 73252220     	<unknown>
    ed14: 6f642022     	umlal2	v2.4s, v1.8h, v4.h[2]
    ed18: 6e207365     	uabdl2	v5.8h, v27.16b, v0.16b
    ed1c: 6520746f     	<unknown>
    ed20: 74736978     	<unknown>
    ed24: 41460900     	<unknown>
    ed28: 44454c49     	umlalt	z9.h, z2.b, z5.b
    ed2c: 61706e20     	<unknown>
    ed30: 77656e5f     	<unknown>
    ed34: 6576655f     	fnmls	z31.h, p1/m, z10.h, z22.h
    ed38: 2220746e     	<unknown>
    ed3c: 3a227325     	<unknown>
    ed40: 41504e20     	<unknown>
    ed44: 72617420     	<unknown>
    ed48: 20746567     	<unknown>
    ed4c: 666e6f63     	<unknown>
    ed50: 72756769     	<unknown>
    ed54: 6f697461     	uqshl	v1.2d, v3.2d, #0x29
    ed58: 6f64206e     	umlal2	v14.4s, v3.8h, v4.h[2]
    ed5c: 6e207365     	uabdl2	v5.8h, v27.16b, v0.16b
    ed60: 7320746f     	<unknown>
    ed64: 6f707075     	fcmla	v21.8h, v3.8h, v16.h[1], #270
    ed68: 61207472     	<unknown>
    ed6c: 636e7973     	<unknown>
    ed70: 65766520     	fnmls	z0.h, p1/m, z9.h, z22.h
    ed74: 0073746e     	<unknown>
    ed78: 6e614320     	raddhn2	v0.8h, v25.4s, v1.4s
    ed7c: 63207427     	<unknown>
    ed80: 74616572     	<unknown>
    ed84: 76652065     	<unknown>
    ed88: 20746e65     	<unknown>
    ed8c: 22732522     	<unknown>
    ed90: 61676120     	<unknown>
    ed94: 74736e69     	<unknown>
    ed98: 72616d20     	<unknown>
    ed9c: 2072656b     	<unknown>
    eda0: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    eda4: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    eda8: 73252220     	<unknown>
    edac: 706e0022     	adr	x2, 0xeadb3
    edb0: 65645f61     	fnmla	z1.h, p7/m, z27.h, z4.h
    edb4: 6f727473     	uqshl	v19.2d, v3.2d, #0x32
    edb8: 76655f79     	<unknown>
    edbc: 5f746e65     	<unknown>
    edc0: 646e6168     	<unknown>
    edc4: 2820656c     	stnp	w12, w25, [x11, #-0x100]
    edc8: 6e657665     	uabd	v5.8h, v19.8h, v5.8h
    edcc: 22203a74     	<unknown>
    edd0: 29227325     	stp	w5, w28, [x25, #-0xf0]
    edd4: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    edd8: 72756f73     	<unknown>
    eddc: 203a6563     	<unknown>
    ede0: 22732522     	<unknown>
    ede4: 706e0029     	adr	x9, 0xeadeb
    ede8: 72635f61     	<unknown>
    edec: 65746165     	fnmls	z5.h, p0/m, z11.h, z20.h
    edf0: 7375635f     	<unknown>
    edf4: 5f6d6f74     	<unknown>
    edf8: 6e657665     	uabd	v5.8h, v19.8h, v5.8h
    edfc: 65282074     	bfmls	z20.h, p0/m, z3.h, z8.h
    ee00: 746e6576     	<unknown>
    ee04: 2522203a     	<unknown>
    ee08: 00292273     	<unknown>
    ee0c: 5f41504e     	<unknown>
    ee10: 47495254     	<unknown>
    ee14: 5f524547     	<unknown>
    ee18: 45534552     	saddwt	z18.h, z10.h, z19.b
    ee1c: 44455652     	smlslt	z18.h, z18.b, z5.b
    ee20: 4556455f     	saddwt	z31.h, z10.h, z22.b
    ee24: 305f544e     	adr	x14, 0xcd8ad
    ee28: 41504e00     	<unknown>
    ee2c: 4952545f     	<unknown>
    ee30: 52454747     	<unknown>
    ee34: 5345525f     	<unknown>
    ee38: 45565245     	ssubwb	z5.h, z18.h, z22.b
    ee3c: 56455f44     	<unknown>
    ee40: 5f544e45     	<unknown>
    ee44: 504e0031     	adr	x17, 0xaae4a
    ee48: 52545f41     	<unknown>
    ee4c: 45474749     	saddwt	z9.h, z26.h, z7.b
    ee50: 45525f52     	usubwt	z18.h, z26.h, z18.b
    ee54: 56524553     	<unknown>
    ee58: 455f4445     	saddwt	z5.h, z2.h, z31.b
    ee5c: 544e4556     	bc.vs	0xab704
    ee60: 4e00325f     	tbx	v31.16b, { v18.16b, v19.16b }, v0.16b
    ee64: 545f4150     	bc.eq	0xcd68c
    ee68: 47474952     	<unknown>
    ee6c: 435f5245     	<unknown>
    ee70: 474e4148     	<unknown>
    ee74: 56455f45     	<unknown>
    ee78: 00544e45     	<unknown>
    ee7c: 5f41504e     	<unknown>
    ee80: 47495254     	<unknown>
    ee84: 5f524547     	<unknown>
    ee88: 45544157     	saddwb	z23.h, z10.h, z20.b
    ee8c: 52414d52     	<unknown>
    ee90: 56455f4b     	<unknown>
    ee94: 00544e45     	<unknown>
    ee98: 5f41504e     	<unknown>
    ee9c: 47495254     	<unknown>
    eea0: 5f524547     	<unknown>
    eea4: 45524854     	uaddwb	z20.h, z2.h, z18.b
    eea8: 4c4f4853     	<unknown>
    eeac: 56455f44     	<unknown>
    eeb0: 00544e45     	<unknown>
    eeb4: 6e6b6e75     	umin	v21.8h, v19.8h, v11.8h
    eeb8: 206e776f     	<unknown>
    eebc: 6e657665     	uabd	v5.8h, v19.8h, v5.8h
    eec0: 72742074     	<unknown>
    eec4: 65676769     	fnmls	z9.h, p1/m, z27.h, z7.h
    eec8: 79742072     	ldrh	w18, [x3, #0x1a10]
    eecc: 00006570     	udf	#0x6570
    eed0: 0000ee0c     	udf	#0xee0c
    eed4: 00000000     	udf	#0x0
    eed8: 0000ee29     	udf	#0xee29
    eedc: 00000000     	udf	#0x0
    eee0: 0000ee46     	udf	#0xee46
    eee4: 00000000     	udf	#0x0
    eee8: 0000ee63     	udf	#0xee63
    eeec: 00000000     	udf	#0x0
    eef0: 0000ee7c     	udf	#0xee7c
    eef4: 00000000     	udf	#0x0
    eef8: 0000ee98     	udf	#0xee98
    eefc: 00000000     	udf	#0x0
    ef00: 7665642f     	<unknown>
    ef04: 6c756e2f     	ldnp	d15, d27, [x17, #-0xb0]
    ef08: 706e006c     	adr	x12, 0xeaf17
    ef0c: 6c615f61     	ldnp	d1, d23, [x27, #-0x1f0]
    ef10: 65736169     	fnmls	z9.h, p0/m, z11.h, z19.h
    ef14: 6f6e5f64     	<unknown>
    ef18: 645f6564     	fcmla	z4.h, p1/m, z11.h, z31.h, #270
    ef1c: 6e006665     	<unknown>
    ef20: 675f6170     	<unknown>
    ef24: 68706172     	<unknown>
    ef28: 0900632e     	<unknown>
    ef2c: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    ef30: 69617720     	ldpsw	x0, x29, [x25, #-0xf8]
    ef34: 676e6974     	<unknown>
    ef38: 206e6f20     	<unknown>
    ef3c: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    ef40: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    ef44: 61682820     	<unknown>
    ef48: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    ef4c: 7830203a     	ldeorh	w16, w26, [x1]
    ef50: 20297025     	<unknown>
    ef54: 646f6e28     	<unknown>
    ef58: 22203a65     	<unknown>
    ef5c: 29227325     	stp	w5, w28, [x25, #-0xf0]
    ef60: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    ef64: 72756f73     	<unknown>
    ef68: 203a6563     	<unknown>
    ef6c: 22732522     	<unknown>
    ef70: 65090029     	bfadd	z9.h, z1.h, z9.h
    ef74: 6e20646e     	umax	v14.16b, v3.16b, v0.16b
    ef78: 615f6170     	<unknown>
    ef7c: 7361696c     	<unknown>
    ef80: 7365725f     	<unknown>
    ef84: 6372756f     	<unknown>
    ef88: 72282065     	ands	w5, w3, #0xff000001
    ef8c: 756f7365     	<unknown>
    ef90: 3a656372     	<unknown>
    ef94: 73252220     	<unknown>
    ef98: 28202922     	stnp	w2, w10, [x9, #-0x100]
    ef9c: 61696c61     	<unknown>
    efa0: 22203a73     	<unknown>
    efa4: 29227325     	stp	w5, w28, [x25, #-0xf0]
    efa8: 41460900     	<unknown>
    efac: 44454c49     	umlalt	z9.h, z2.b, z5.b
    efb0: 61706e20     	<unknown>
    efb4: 6665645f     	<unknown>
    efb8: 5f656e69     	<unknown>
    efbc: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    efc0: 66656420     	<unknown>
    efc4: 74696e69     	<unknown>
    efc8: 206e6f69     	<unknown>
    efcc: 4e207369     	sabdl2	v9.8h, v27.16b, v0.16b
    efd0: 004c4c55     	<unknown>
    efd4: 49414609     	<unknown>
    efd8: 2044454c     	<unknown>
    efdc: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    efe0: 69666564     	ldpsw	x4, x25, [x11, #-0xd0]
    efe4: 6e5f656e     	<unknown>
    efe8: 2065646f     	<unknown>
    efec: 22732522     	<unknown>
    eff0: 646f6e20     	<unknown>
    eff4: 616e2065     	<unknown>
    eff8: 6920656d     	stgp	x13, x25, [x11, #-0x400]
    effc: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    f000: 656c2074     	fmls	z20.h, p0/m, z3.h, z12.h
    f004: 006c6167     	<unknown>
    f008: 4c4c554e     	<unknown>
    f00c: 41460900     	<unknown>
    f010: 44454c49     	umlalt	z9.h, z2.b, z5.b
    f014: 61706e20     	<unknown>
    f018: 6665645f     	<unknown>
    f01c: 5f656e69     	<unknown>
    f020: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    f024: 73252220     	<unknown>
    f028: 61682022     	<unknown>
    f02c: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    f030: 73657220     	<unknown>
    f034: 6372756f     	<unknown>
    f038: 00736565     	<unknown>
    f03c: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f040: 69666564     	ldpsw	x4, x25, [x11, #-0xd0]
    f044: 6e5f656e     	<unknown>
    f048: 2065646f     	<unknown>
    f04c: 6e616828     	fcvtxn2	v8.4s, v1.2d
    f050: 3a656c64     	<unknown>
    f054: 25783020     	whilewr	p0.h, x1, x24
    f058: 28202970     	stnp	w16, w10, [x11, #-0x100]
    f05c: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    f060: 2522203a     	<unknown>
    f064: 20292273     	<unknown>
    f068: 73657228     	<unknown>
    f06c: 6372756f     	<unknown>
    f070: 6f632065     	umlal2	v5.4s, v3.8h, v3.h[2]
    f074: 3a746e75     	<unknown>
    f078: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    f07c: 65642820     	fmls	z0.h, p2/m, z1.h, z4.h
    f080: 646e6570     	<unknown>
    f084: 79636e65     	ldrh	w5, [x19, #0x11b6]
    f088: 756f6320     	<unknown>
    f08c: 203a746e     	<unknown>
    f090: 00296425     	<unknown>
    f094: 646f6e09     	<unknown>
    f098: 65642065     	fmls	z5.h, p0/m, z3.h, z4.h
    f09c: 646e6570     	<unknown>
    f0a0: 79636e65     	ldrh	w5, [x19, #0x11b6]
    f0a4: 61682820     	<unknown>
    f0a8: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    f0ac: 7830203a     	ldeorh	w16, w26, [x1]
    f0b0: 20297025     	<unknown>
    f0b4: 646f6e28     	<unknown>
    f0b8: 22203a65     	<unknown>
    f0bc: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f0c0: 65642820     	fmls	z0.h, p2/m, z1.h, z4.h
    f0c4: 646e6570     	<unknown>
    f0c8: 79636e65     	ldrh	w5, [x19, #0x11b6]
    f0cc: 2522203a     	<unknown>
    f0d0: 00292273     	<unknown>
    f0d4: 49414609     	<unknown>
    f0d8: 2044454c     	<unknown>
    f0dc: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f0e0: 61696c61     	<unknown>
    f0e4: 65725f73     	fnmla	z19.h, p7/m, z27.h, z18.h
    f0e8: 72756f73     	<unknown>
    f0ec: 72206563     	ands	w3, w11, #0x3ffffff
    f0f0: 756f7365     	<unknown>
    f0f4: 5f656372     	<unknown>
    f0f8: 656d616e     	fnmls	z14.h, p0/m, z11.h, z13.h
    f0fc: 20736920     	<unknown>
    f100: 4c4c554e     	<unknown>
    f104: 41460900     	<unknown>
    f108: 44454c49     	umlalt	z9.h, z2.b, z5.b
    f10c: 61706e20     	<unknown>
    f110: 696c615f     	ldpsw	xzr, x24, [x10, #-0xa0]
    f114: 725f7361     	<unknown>
    f118: 756f7365     	<unknown>
    f11c: 20656372     	<unknown>
    f120: 61696c61     	<unknown>
    f124: 616e2073     	<unknown>
    f128: 2220656d     	<unknown>
    f12c: 20227325     	<unknown>
    f130: 6e207369     	uabdl2	v9.8h, v27.16b, v0.16b
    f134: 6c20746f     	stnp	d15, d29, [x3, #-0x200]
    f138: 6c616765     	ldnp	d5, d25, [x27, #-0x1f0]
    f13c: 61706e00     	<unknown>
    f140: 696c615f     	ldpsw	xzr, x24, [x10, #-0xa0]
    f144: 725f7361     	<unknown>
    f148: 756f7365     	<unknown>
    f14c: 20656372     	<unknown>
    f150: 73657228     	<unknown>
    f154: 6372756f     	<unknown>
    f158: 22203a65     	<unknown>
    f15c: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f160: 6c612820     	ldnp	d0, d10, [x1, #-0x1f0]
    f164: 3a736169     	<unknown>
    f168: 73252220     	<unknown>
    f16c: 09002922     	<unknown>
    f170: 4c494146     	<unknown>
    f174: 72204445     	ands	w5, w2, #0x3ffff
    f178: 756f7365     	<unknown>
    f17c: 20656372     	<unknown>
    f180: 61207325     	<unknown>
    f184: 6165726c     	<unknown>
    f188: 64207964     	<unknown>
    f18c: 6e696665     	umax	v5.8h, v19.8h, v9.8h
    f190: 09006465     	<unknown>
    f194: 20646e65     	<unknown>
    f198: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f19c: 62616e65     	<unknown>
    f1a0: 6e5f656c     	<unknown>
    f1a4: 2065646f     	<unknown>
    f1a8: 646f6e28     	<unknown>
    f1ac: 22203a65     	<unknown>
    f1b0: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f1b4: 61706e00     	<unknown>
    f1b8: 7369645f     	<unknown>
    f1bc: 656c6261     	fnmls	z1.h, p0/m, z19.h, z12.h
    f1c0: 646f6e5f     	<unknown>
    f1c4: 6e282065     	usubl2	v5.8h, v3.16b, v8.16b
    f1c8: 3a65646f     	<unknown>
    f1cc: 73252220     	<unknown>
    f1d0: 09002922     	<unknown>
    f1d4: 4c494146     	<unknown>
    f1d8: 6e204445     	ushl	v5.16b, v2.16b, v0.16b
    f1dc: 645f6170     	fcmla	z16.h, p0/m, z11.h, z31.h, #270
    f1e0: 62617369     	<unknown>
    f1e4: 6e5f656c     	<unknown>
    f1e8: 2065646f     	<unknown>
    f1ec: 22732522     	<unknown>
    f1f0: 73656f64     	<unknown>
    f1f4: 746f6e20     	<unknown>
    f1f8: 76616820     	<unknown>
    f1fc: 504e2065     	adr	x5, 0xab60a
    f200: 4f4e5f41     	<unknown>
    f204: 445f4544     	smlalt	z4.h, z10.b, z31.b
    f208: 42415349     	<unknown>
    f20c: 4241454c     	<unknown>
    f210: 6120454c     	<unknown>
    f214: 69727474     	ldpsw	x20, x29, [x3, #-0x70]
    f218: 65747562     	fnmls	z2.h, p5/m, z11.h, z20.h
    f21c: 66656420     	<unknown>
    f220: 64656e69     	<unknown>
    f224: 41460900     	<unknown>
    f228: 44454c49     	umlalt	z9.h, z2.b, z5.b
    f22c: 6163203a     	<unknown>
    f230: 2074276e     	<unknown>
    f234: 61736964     	<unknown>
    f238: 20656c62     	<unknown>
    f23c: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f240: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f244: 73252220     	<unknown>
    f248: 74692022     	<unknown>
    f24c: 73616820     	<unknown>
    f250: 6e6f6e20     	umin	v0.8h, v17.8h, v15.8h
    f254: 4c554e2d     	<unknown>
    f258: 7571204c     	<unknown>
    f25c: 20797265     	<unknown>
    f260: 636e7566     	<unknown>
    f264: 6e6f6974     	<unknown>
    f268: 69640900     	ldpsw	x0, x2, [x8, #-0xe0]
    f26c: 6c626173     	ldnp	d19, d24, [x11, #-0x1e0]
    f270: 65722065     	fmls	z5.h, p0/m, z3.h, z18.h
    f274: 72756f73     	<unknown>
    f278: 28206563     	stnp	w3, w25, [x11, #-0x100]
    f27c: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f280: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f284: 2522203a     	<unknown>
    f288: 00292273     	<unknown>
    f28c: 646e6509     	<unknown>
    f290: 61706e20     	<unknown>
    f294: 7369645f     	<unknown>
    f298: 656c6261     	fnmls	z1.h, p0/m, z19.h, z12.h
    f29c: 646f6e5f     	<unknown>
    f2a0: 6e282065     	usubl2	v5.8h, v3.16b, v8.16b
    f2a4: 3a65646f     	<unknown>
    f2a8: 73252220     	<unknown>
    f2ac: 09002922     	<unknown>
    f2b0: 4c494146     	<unknown>
    f2b4: 6e204445     	ushl	v5.16b, v2.16b, v0.16b
    f2b8: 645f6170     	fcmla	z16.h, p0/m, z11.h, z31.h, #270
    f2bc: 6e696665     	umax	v5.8h, v19.8h, v9.8h
    f2c0: 616d5f65     	<unknown>
    f2c4: 72656b72     	<unknown>
    f2c8: 73252220     	<unknown>
    f2cc: 616e2022     	<unknown>
    f2d0: 6920656d     	stgp	x13, x25, [x11, #-0x400]
    f2d4: 6f6e2073     	umlal2	v19.4s, v3.8h, v14.h[2]
    f2d8: 656c2074     	fmls	z20.h, p0/m, z3.h, z12.h
    f2dc: 006c6167     	<unknown>
    f2e0: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f2e4: 69666564     	ldpsw	x4, x25, [x11, #-0xd0]
    f2e8: 6d5f656e     	ldp	d14, d25, [x11, #0x1f0]
    f2ec: 656b7261     	fnmls	z1.h, p4/m, z19.h, z11.h
    f2f0: 6d282072     	stp	d18, d8, [x3, #-0x180]
    f2f4: 656b7261     	fnmls	z1.h, p4/m, z19.h, z11.h
    f2f8: 22203a72     	<unknown>
    f2fc: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f300: 46090020     	<unknown>
    f304: 454c4941     	uaddwb	z1.h, z10.h, z12.b
    f308: 706e2044     	adr	x4, 0xeb713
    f30c: 65645f61     	fnmla	z1.h, p7/m, z27.h, z4.h
    f310: 656e6966     	fnmls	z6.h, p2/m, z11.h, z14.h
    f314: 72616d5f     	<unknown>
    f318: 5f72656b     	<unknown>
    f31c: 68746977     	<unknown>
    f320: 7474615f     	<unknown>
    f324: 75626972     	<unknown>
    f328: 20736574     	<unknown>
    f32c: 22732522     	<unknown>
    f330: 6d616e20     	ldp	d0, d27, [x17, #-0x1f0]
    f334: 73692065     	<unknown>
    f338: 746f6e20     	<unknown>
    f33c: 67656c20     	<unknown>
    f340: 09006c61     	<unknown>
    f344: 4c494146     	<unknown>
    f348: 72204445     	ands	w5, w2, #0x3ffff
    f34c: 756f7365     	<unknown>
    f350: 20656372     	<unknown>
    f354: 72747461     	<unknown>
    f358: 74756269     	<unknown>
    f35c: 61207365     	<unknown>
    f360: 6e206572     	umax	v18.16b, v11.16b, v0.16b
    f364: 6120746f     	<unknown>
    f368: 776f6c6c     	<unknown>
    f36c: 66206465     	<unknown>
    f370: 4e20726f     	sabdl2	v15.8h, v19.16b, v0.16b
    f374: 6d204150     	stp	d16, d16, [x10, #-0x200]
    f378: 656b7261     	fnmls	z1.h, p4/m, z19.h, z11.h
    f37c: 6e007372     	ext	v18.16b, v27.16b, v0.16b, #0xe
    f380: 645f6170     	fcmla	z16.h, p0/m, z11.h, z31.h, #270
    f384: 6e696665     	umax	v5.8h, v19.8h, v9.8h
    f388: 616d5f65     	<unknown>
    f38c: 72656b72     	<unknown>
    f390: 7469775f     	<unknown>
    f394: 74615f68     	<unknown>
    f398: 62697274     	<unknown>
    f39c: 73657475     	<unknown>
    f3a0: 616d2820     	<unknown>
    f3a4: 72656b72     	<unknown>
    f3a8: 2522203a     	<unknown>
    f3ac: 20292273     	<unknown>
    f3b0: 6e202000     	usubl2	v0.8h, v0.16b, v0.16b
    f3b4: 725f6170     	<unknown>
    f3b8: 756f7365     	<unknown>
    f3bc: 73656372     	<unknown>
    f3c0: 6176615f     	<unknown>
    f3c4: 62616c69     	<unknown>
    f3c8: 6320656c     	<unknown>
    f3cc: 6c706d6f     	ldnp	d15, d27, [x11, #-0x100]
    f3d0: 20657465     	<unknown>
    f3d4: 6c616328     	ldnp	d8, d24, [x25, #-0x1f0]
    f3d8: 6361626c     	<unknown>
    f3dc: 30203a6b     	adr	x11, 0x4fb29
    f3e0: 29702578     	ldp	w24, w9, [x11, #-0x80]
    f3e4: 6f632820     	umlal2	v0.4s, v1.8h, v3.h[6]
    f3e8: 7865746e     	<unknown>
    f3ec: 30203a74     	adr	x20, 0x4fb39
    f3f0: 29702578     	ldp	w24, w9, [x11, #-0x80]
    f3f4: 20200020     	<unknown>
    f3f8: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f3fc: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f400: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f404: 76615f73     	<unknown>
    f408: 616c6961     	<unknown>
    f40c: 20656c62     	<unknown>
    f410: 74696177     	<unknown>
    f414: 20676e69     	<unknown>
    f418: 72206e6f     	ands	w15, w19, #0xfffffff
    f41c: 756f7365     	<unknown>
    f420: 20656372     	<unknown>
    f424: 73657228     	<unknown>
    f428: 6372756f     	<unknown>
    f42c: 22203a65     	<unknown>
    f430: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f434: 61632820     	<unknown>
    f438: 61626c6c     	<unknown>
    f43c: 203a6b63     	<unknown>
    f440: 70257830     	adr	x16, 0x5a347
    f444: 63282029     	<unknown>
    f448: 65746e6f     	fnmls	z15.h, p3/m, z19.h, z20.h
    f44c: 203a7478     	<unknown>
    f450: 70257830     	adr	x16, 0x5a357
    f454: 52002029     	eor	w9, w1, #0x1ff
    f458: 756f7365     	<unknown>
    f45c: 20656372     	<unknown>
    f460: 69617641     	ldpsw	x1, x29, [x18, #-0xf8]
    f464: 6c62616c     	ldnp	d12, d24, [x11, #-0x1e0]
    f468: 61432065     	<unknown>
    f46c: 61626c6c     	<unknown>
    f470: 6d006b63     	stp	d3, d26, [x27]
    f474: 656b7261     	fnmls	z1.h, p4/m, z19.h, z11.h
    f478: 65722072     	fmls	z18.h, p0/m, z3.h, z18.h
    f47c: 72756f73     	<unknown>
    f480: 6e006563     	<unknown>
    f484: 00656e6f     	<unknown>
    f488: 626f6c67     	<unknown>
    f48c: 6d206c61     	stp	d1, d27, [x3, #-0x200]
    f490: 656b7261     	fnmls	z1.h, p4/m, z19.h, z11.h
    f494: 65722072     	fmls	z18.h, p0/m, z3.h, z18.h
    f498: 72756f73     	<unknown>
    f49c: 6e006563     	<unknown>
    f4a0: 6e00612f     	ext	v15.16b, v9.16b, v0.16b, #0xc
    f4a4: 635f6170     	<unknown>
    f4a8: 74616572     	<unknown>
    f4ac: 6f6e5f65     	<unknown>
    f4b0: 28206564     	stnp	w4, w25, [x11, #-0x100]
    f4b4: 646e6168     	<unknown>
    f4b8: 203a656c     	<unknown>
    f4bc: 70257830     	adr	x16, 0x5a3c3
    f4c0: 6e282029     	usubl2	v9.8h, v1.16b, v8.16b
    f4c4: 3a65646f     	<unknown>
    f4c8: 73252220     	<unknown>
    f4cc: 09002922     	<unknown>
    f4d0: 61657263     	<unknown>
    f4d4: 20646574     	<unknown>
    f4d8: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f4dc: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f4e0: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    f4e4: 72756f73     	<unknown>
    f4e8: 203a6563     	<unknown>
    f4ec: 22732522     	<unknown>
    f4f0: 68282029     	<unknown>
    f4f4: 6c646e61     	ldnp	d1, d27, [x19, #-0x1c0]
    f4f8: 30203a65     	adr	x5, 0x4fc45
    f4fc: 29702578     	ldp	w24, w9, [x11, #-0x80]
    f500: 6e692820     	<unknown>
    f504: 61697469     	<unknown>
    f508: 7473206c     	<unknown>
    f50c: 3a657461     	<unknown>
    f510: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    f514: 63612820     	<unknown>
    f518: 65766974     	fnmls	z20.h, p2/m, z11.h, z22.h
    f51c: 61747320     	<unknown>
    f520: 203a6574     	<unknown>
    f524: 00296425     	<unknown>
    f528: 646e6509     	<unknown>
    f52c: 61706e20     	<unknown>
    f530: 6572635f     	fnmls	z31.h, p0/m, z26.h, z18.h
    f534: 5f657461     	sqshl	d1, d3, #0x25
    f538: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    f53c: 61682820     	<unknown>
    f540: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    f544: 7830203a     	ldeorh	w16, w26, [x1]
    f548: 20297025     	<unknown>
    f54c: 646f6e28     	<unknown>
    f550: 22203a65     	<unknown>
    f554: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f558: 41460900     	<unknown>
    f55c: 44454c49     	umlalt	z9.h, z2.b, z5.b
    f560: 73657220     	<unknown>
    f564: 6372756f     	<unknown>
    f568: 73252065     	<unknown>
    f56c: 756c7020     	<unknown>
    f570: 206e6967     	<unknown>
    f574: 69666564     	ldpsw	x4, x25, [x11, #-0xd0]
    f578: 2064656e     	<unknown>
    f57c: 68746f62     	<unknown>
    f580: 65726320     	fnmls	z0.h, p0/m, z25.h, z18.h
    f584: 5f657461     	sqshl	d1, d3, #0x25
    f588: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    f58c: 665f746e     	<unknown>
    f590: 61206e63     	<unknown>
    f594: 6320646e     	<unknown>
    f598: 74616572     	<unknown>
    f59c: 6c635f65     	ldnp	d5, d23, [x27, #-0x1d0]
    f5a0: 746e6569     	<unknown>
    f5a4: 5f78655f     	<unknown>
    f5a8: 006e6366     	<unknown>
    f5ac: 49414609     	<unknown>
    f5b0: 2044454c     	<unknown>
    f5b4: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f5b8: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f5bc: 73252220     	<unknown>
    f5c0: 6c612022     	ldnp	d2, d8, [x1, #-0x1f0]
    f5c4: 64616572     	<unknown>
    f5c8: 78652079     	ldeorlh	w5, w25, [x3]
    f5cc: 73747369     	<unknown>
    f5d0: 6665442e     	<unknown>
    f5d4: 64656e69     	<unknown>
    f5d8: 20796220     	<unknown>
    f5dc: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    f5e0: 00732520     	<unknown>
    f5e4: 66656409     	<unknown>
    f5e8: 20656e69     	<unknown>
    f5ec: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f5f0: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f5f4: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    f5f8: 72756f73     	<unknown>
    f5fc: 203a6563     	<unknown>
    f600: 22732522     	<unknown>
    f604: 75282029     	<unknown>
    f608: 7374696e     	<unknown>
    f60c: 2522203a     	<unknown>
    f610: 28292273     	stnp	w19, w8, [x19, #-0xb8]
    f614: 74696e69     	<unknown>
    f618: 206c6169     	<unknown>
    f61c: 74617473     	<unknown>
    f620: 25203a65     	<unknown>
    f624: 6e002964     	ext	v4.16b, v11.16b, v0.16b, #0x5
    f628: 655f6170     	fcmne	p0.h, p0/z, z11.h, z31.h
    f62c: 6c62616e     	ldnp	d14, d24, [x11, #-0x1e0]
    f630: 6f6e5f65     	<unknown>
    f634: 2d206564     	stp	s4, s25, [x11, #-0x100]
    f638: 696e6920     	ldpsw	x0, x26, [x9, #-0x90]
    f63c: 6c616974     	ldnp	d20, d26, [x11, #-0x1f0]
    f640: 6e6f6320     	rsubhn2	v0.8h, v25.4s, v15.4s
    f644: 75727473     	<unknown>
    f648: 6f697463     	uqshl	v3.2d, v3.2d, #0x29
    f64c: 6e28206e     	usubl2	v14.8h, v3.16b, v8.16b
    f650: 3a65646f     	<unknown>
    f654: 73252220     	<unknown>
    f658: 09002922     	<unknown>
    f65c: 4c494146     	<unknown>
    f660: 6e204445     	ushl	v5.16b, v2.16b, v0.16b
    f664: 2065646f     	<unknown>
    f668: 22732522     	<unknown>
    f66c: 73616820     	<unknown>
    f670: 5f4f4e20     	<unknown>
    f674: 4b434f4c     	sub	w12, w26, w3, lsr #19
    f678: 74746120     	<unknown>
    f67c: 75626972     	<unknown>
    f680: 6e006574     	<unknown>
    f684: 655f6170     	fcmne	p0.h, p0/z, z11.h, z31.h
    f688: 6c62616e     	ldnp	d14, d24, [x11, #-0x1e0]
    f68c: 6e695f65     	uqrshl	v5.8h, v27.8h, v9.8h
    f690: 746e6174     	<unknown>
    f694: 65746169     	fnmls	z9.h, p0/m, z11.h, z20.h
    f698: 6f6e5f64     	<unknown>
    f69c: 28206564     	stnp	w4, w25, [x11, #-0x100]
    f6a0: 65646f6e     	fnmls	z14.h, p3/m, z27.h, z4.h
    f6a4: 2522203a     	<unknown>
    f6a8: 00292273     	<unknown>
    f6ac: 616e6509     	<unknown>
    f6b0: 20656c62     	<unknown>
    f6b4: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f6b8: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f6bc: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    f6c0: 72756f73     	<unknown>
    f6c4: 203a6563     	<unknown>
    f6c8: 22732522     	<unknown>
    f6cc: 57090029     	<unknown>
    f6d0: 494e5241     	<unknown>
    f6d4: 2d20474e     	stp	s14, s17, [x26, #-0x100]
    f6d8: 616e6520     	<unknown>
    f6dc: 6e696c62     	umin	v2.8h, v3.8h, v9.8h
    f6e0: 6f6e2067     	umlal2	v7.4s, v3.8h, v14.h[2]
    f6e4: 74206564     	<unknown>
    f6e8: 20746168     	<unknown>
    f6ec: 6e207369     	uabdl2	v9.8h, v27.16b, v0.16b
    f6f0: 6420746f     	<unknown>
    f6f4: 62617369     	<unknown>
    f6f8: 0064656c     	<unknown>
    f6fc: 00000000     	udf	#0x0
    f700: 00008994     	udf	#0x8994
    f704: 00000000     	udf	#0x0
    f708: 00008ba4     	udf	#0x8ba4
    f70c: 00000000     	udf	#0x0
    f710: 00008d24     	udf	#0x8d24
    f714: 00000000     	udf	#0x0
    f718: 00008e04     	udf	#0x8e04
    f71c: 00000000     	udf	#0x0
    f720: 00008ee8     	udf	#0x8ee8
    f724: 00000000     	udf	#0x0
    f728: 00008fe8     	udf	#0x8fe8
    f72c: 00000000     	udf	#0x0
    f730: 0000917c     	udf	#0x917c
    f734: 00000000     	udf	#0x0
    f738: 00009190     	udf	#0x9190
    f73c: 00000000     	udf	#0x0
    f740: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f744: 6e696f6a     	umin	v10.8h, v27.8h, v9.8h
    f748: 7165725f     	cmp	w18, #0x95c, lsl #12    // =0x95c000
    f74c: 74736575     	<unknown>
    f750: 4f4e2820     	smlal2	v0.4s, v1.8h, v14.h[4]
    f754: 28202950     	stnp	w16, w10, [x10, #-0x100]
    f758: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    f75c: 203a746e     	<unknown>
    f760: 70257830     	adr	x16, 0x5a667
    f764: 706e0029     	adr	x9, 0xeb76b
    f768: 6f665f61     	<unknown>
    f76c: 745f6b72     	<unknown>
    f770: 736e6172     	<unknown>
    f774: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    f778: 28206e6f     	stnp	w15, w27, [x19, #-0x100]
    f77c: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f780: 5f646e65     	<unknown>
    f784: 6e617274     	uabdl2	v20.4s, v19.8h, v1.8h
    f788: 74636173     	<unknown>
    f78c: 296e6f69     	ldp	w9, w27, [x27, #-0x90]
    f790: 61682820     	<unknown>
    f794: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    f798: 7830203a     	ldeorh	w16, w26, [x1]
    f79c: 20297025     	<unknown>
    f7a0: 61727428     	<unknown>
    f7a4: 6361736e     	<unknown>
    f7a8: 6e6f6974     	<unknown>
    f7ac: 6d616e5f     	ldp	d31, d27, [x18, #-0x1f0]
    f7b0: 22203a65     	<unknown>
    f7b4: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f7b8: 706e0020     	adr	x0, 0xeb7bf
    f7bc: 6f6a5f61     	<unknown>
    f7c0: 745f6e69     	<unknown>
    f7c4: 736e6172     	<unknown>
    f7c8: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    f7cc: 28206e6f     	stnp	w15, w27, [x19, #-0x100]
    f7d0: 29504f4e     	ldp	w14, w19, [x26, #0x80]
    f7d4: 61682820     	<unknown>
    f7d8: 656c646e     	fnmls	z14.h, p1/m, z3.h, z12.h
    f7dc: 7830203a     	ldeorh	w16, w26, [x1]
    f7e0: 20297025     	<unknown>
    f7e4: 61727428     	<unknown>
    f7e8: 6361736e     	<unknown>
    f7ec: 6e6f6974     	<unknown>
    f7f0: 6d616e5f     	ldp	d31, d27, [x18, #-0x1f0]
    f7f4: 22203a65     	<unknown>
    f7f8: 29227325     	stp	w5, w28, [x25, #-0xf0]
    f7fc: 706e0020     	adr	x0, 0xeb803
    f800: 696c5f61     	ldpsw	x1, x23, [x27, #-0xa0]
    f804: 632e7473     	<unknown>
    f808: 61706e00     	<unknown>
    f80c: 756c705f     	<unknown>
    f810: 736e6967     	<unknown>
    f814: 0000632e     	udf	#0x632e
    f818: 00008fe8     	udf	#0x8fe8
    f81c: 00000000     	udf	#0x0
    f820: ffffffff     	<unknown>
		...
    f858: 00009198     	udf	#0x9198
		...
    f868: 000091d8     	udf	#0x91d8
		...
    f898: 16120f00     	b	0xfffffffff8493498
    f89c: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f8a0: 72657571     	<unknown>
    f8a4: 00632e79     	<unknown>
    f8a8: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f8ac: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f8b0: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f8b4: 6e00632e     	ext	v14.16b, v25.16b, v0.16b, #0xc
    f8b8: 695f6170     	ldpsw	x16, x24, [x11, #0xf8]
    f8bc: 65757373     	fnmls	z19.h, p4/m, z27.h, z21.h
    f8c0: 7065645f     	adr	xzr, 0xda54b
    f8c4: 65646e65     	fnmls	z5.h, p3/m, z19.h, z4.h
    f8c8: 5f79636e     	<unknown>
    f8cc: 75716572     	<unknown>
    f8d0: 20747365     	<unknown>
    f8d4: 72756328     	<unknown>
    f8d8: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    f8dc: 3a746e65     	<unknown>
    f8e0: 25783020     	whilewr	p0.h, x1, x24
    f8e4: 28202970     	stnp	w16, w10, [x11, #-0x100]
    f8e8: 5f716572     	<unknown>
    f8ec: 65706564     	fnmls	z4.h, p1/m, z11.h, z16.h
    f8f0: 6e65646e     	umax	v14.8h, v3.8h, v5.8h
    f8f4: 203a7963     	<unknown>
    f8f8: 70257830     	adr	x16, 0x5a7ff
    f8fc: 72282029     	ands	w9, w1, #0xff000001
    f900: 735f7165     	<unknown>
    f904: 65746174     	fnmls	z20.h, p0/m, z11.h, z20.h
    f908: 7525203a     	<unknown>
    f90c: 73282029     	<unknown>
    f910: 645f7075     	fcmla	z21.h, p4/m, z3.h, z31.h, #270
    f914: 6e657065     	uabdl2	v5.4s, v3.8h, v5.8h
    f918: 636e6564     	<unknown>
    f91c: 30203a79     	adr	x25, 0x50069
    f920: 29702578     	ldp	w24, w9, [x11, #-0x80]
    f924: 75732820     	<unknown>
    f928: 74735f70     	<unknown>
    f92c: 3a657461     	<unknown>
    f930: 29752520     	ldp	w0, w9, [x9, #-0x58]
    f934: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    f938: 72756f73     	<unknown>
    f93c: 203a6563     	<unknown>
    f940: 22732522     	<unknown>
    f944: 706e0029     	adr	x9, 0xeb94b
    f948: 73695f61     	<unknown>
    f94c: 5f657573     	sqshl	d19, d11, #0x25
    f950: 65706564     	fnmls	z4.h, p1/m, z11.h, z16.h
    f954: 6e65646e     	umax	v14.8h, v3.8h, v5.8h
    f958: 725f7963     	<unknown>
    f95c: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    f960: 28207473     	stnp	w19, w29, [x3, #-0x100]
    f964: 5f727563     	sqshl	d3, d11, #0x32
    f968: 65696c63     	fnmls	z3.h, p3/m, z3.h, z9.h
    f96c: 203a746e     	<unknown>
    f970: 70257830     	adr	x16, 0x5a877
    f974: 64282029     	fmul	z9.h, z1.h, z0.h[1]
    f978: 6e657065     	uabdl2	v5.4s, v3.8h, v5.8h
    f97c: 636e6564     	<unknown>
    f980: 30203a79     	adr	x25, 0x500cd
    f984: 29702578     	ldp	w24, w9, [x11, #-0x80]
    f988: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    f98c: 73657571     	<unknown>
    f990: 25203a74     	<unknown>
    f994: 28202975     	stnp	w21, w10, [x11, #-0x100]
    f998: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    f99c: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    f9a0: 2522203a     	<unknown>
    f9a4: 00292273     	<unknown>
    f9a8: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    f9ac: 75737369     	<unknown>
    f9b0: 65645f65     	fnmla	z5.h, p7/m, z27.h, z4.h
    f9b4: 646e6570     	<unknown>
    f9b8: 79636e65     	ldrh	w5, [x19, #0x11b6]
    f9bc: 6365765f     	<unknown>
    f9c0: 5f726f74     	<unknown>
    f9c4: 75716572     	<unknown>
    f9c8: 20747365     	<unknown>
    f9cc: 72756328     	<unknown>
    f9d0: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    f9d4: 3a746e65     	<unknown>
    f9d8: 25783020     	whilewr	p0.h, x1, x24
    f9dc: 28202970     	stnp	w16, w10, [x11, #-0x100]
    f9e0: 5f716572     	<unknown>
    f9e4: 65706564     	fnmls	z4.h, p1/m, z11.h, z16.h
    f9e8: 6e65646e     	umax	v14.8h, v3.8h, v5.8h
    f9ec: 203a7963     	<unknown>
    f9f0: 70257830     	adr	x16, 0x5a8f7
    f9f4: 72282029     	ands	w9, w1, #0xff000001
    f9f8: 765f7165     	<unknown>
    f9fc: 6f746365     	umlsl2	v5.4s, v27.8h, v4.h[3]
    fa00: 30203a72     	adr	x18, 0x5014d
    fa04: 29702578     	ldp	w24, w9, [x11, #-0x80]
    fa08: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    fa0c: 756e5f71     	<unknown>
    fa10: 6c655f6d     	ldnp	d13, d23, [x27, #-0x1b0]
    fa14: 3a736d65     	<unknown>
    fa18: 29752520     	ldp	w0, w9, [x9, #-0x58]
    fa1c: 75732820     	<unknown>
    fa20: 65645f70     	fnmla	z16.h, p7/m, z27.h, z4.h
    fa24: 646e6570     	<unknown>
    fa28: 79636e65     	ldrh	w5, [x19, #0x11b6]
    fa2c: 7830203a     	ldeorh	w16, w26, [x1]
    fa30: 20297025     	<unknown>
    fa34: 70757328     	adr	x8, 0xfa89b
    fa38: 6365765f     	<unknown>
    fa3c: 3a726f74     	<unknown>
    fa40: 25783020     	whilewr	p0.h, x1, x24
    fa44: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fa48: 5f707573     	sqshl	d19, d11, #0x30
    fa4c: 5f6d756e     	sqshl	d14, d11, #0x2d
    fa50: 6d656c65     	ldp	d5, d27, [x3, #-0x1b0]
    fa54: 25203a73     	<unknown>
    fa58: 28202975     	stnp	w21, w10, [x11, #-0x100]
    fa5c: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    fa60: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    fa64: 2522203a     	<unknown>
    fa68: 00292273     	<unknown>
    fa6c: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    fa70: 75737369     	<unknown>
    fa74: 65645f65     	fnmla	z5.h, p7/m, z27.h, z4.h
    fa78: 646e6570     	<unknown>
    fa7c: 79636e65     	ldrh	w5, [x19, #0x11b6]
    fa80: 6365765f     	<unknown>
    fa84: 5f726f74     	<unknown>
    fa88: 75716572     	<unknown>
    fa8c: 20747365     	<unknown>
    fa90: 72756328     	<unknown>
    fa94: 696c635f     	ldpsw	xzr, x24, [x26, #-0xa0]
    fa98: 3a746e65     	<unknown>
    fa9c: 25783020     	whilewr	p0.h, x1, x24
    faa0: 28202970     	stnp	w16, w10, [x11, #-0x100]
    faa4: 65706564     	fnmls	z4.h, p1/m, z11.h, z16.h
    faa8: 6e65646e     	umax	v14.8h, v3.8h, v5.8h
    faac: 203a7963     	<unknown>
    fab0: 70257830     	adr	x16, 0x5a9b7
    fab4: 76282029     	<unknown>
    fab8: 6f746365     	umlsl2	v5.4s, v27.8h, v4.h[3]
    fabc: 30203a72     	adr	x18, 0x50209
    fac0: 29702578     	ldp	w24, w9, [x11, #-0x80]
    fac4: 756e2820     	<unknown>
    fac8: 6c655f6d     	ldnp	d13, d23, [x27, #-0x1b0]
    facc: 3a736d65     	<unknown>
    fad0: 29752520     	ldp	w0, w9, [x9, #-0x58]
    fad4: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    fad8: 72756f73     	<unknown>
    fadc: 203a6563     	<unknown>
    fae0: 22732522     	<unknown>
    fae4: 706e0029     	adr	x9, 0xebaeb
    fae8: 73615f61     	<unknown>
    faec: 6e676973     	<unknown>
    faf0: 7365725f     	<unknown>
    faf4: 6372756f     	<unknown>
    faf8: 74735f65     	<unknown>
    fafc: 20657461     	<unknown>
    fb00: 6e616828     	fcvtxn2	v8.4s, v1.2d
    fb04: 3a656c64     	<unknown>
    fb08: 25783020     	whilewr	p0.h, x1, x24
    fb0c: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fb10: 6f736572     	sqshlu	v18.2d, v11.2d, #0x33
    fb14: 65637275     	fnmls	z21.h, p4/m, z19.h, z3.h
    fb18: 2522203a     	<unknown>
    fb1c: 20292273     	<unknown>
    fb20: 74636128     	<unknown>
    fb24: 20657669     	<unknown>
    fb28: 74617473     	<unknown>
    fb2c: 25203a65     	<unknown>
    fb30: 6e002964     	ext	v4.16b, v11.16b, v0.16b, #0x5
    fb34: 725f6170     	<unknown>
    fb38: 756f7365     	<unknown>
    fb3c: 5f656372     	<unknown>
    fb40: 6b636f6c     	<unknown>
    fb44: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    fb48: 72756f73     	<unknown>
    fb4c: 203a6563     	<unknown>
    fb50: 22732522     	<unknown>
    fb54: 73282029     	<unknown>
    fb58: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    fb5c: 3a65636e     	<unknown>
    fb60: 25783020     	whilewr	p0.h, x1, x24
    fb64: 29783830     	ldp	w16, w14, [x1, #-0x40]
    fb68: 61706e00     	<unknown>
    fb6c: 7365725f     	<unknown>
    fb70: 6372756f     	<unknown>
    fb74: 6e755f65     	uqrshl	v5.8h, v27.8h, v21.8h
    fb78: 6b636f6c     	<unknown>
    fb7c: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    fb80: 72756f73     	<unknown>
    fb84: 203a6563     	<unknown>
    fb88: 22732522     	<unknown>
    fb8c: 72090029     	ands	w9, w1, #0x800000
    fb90: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    fb94: 63207473     	<unknown>
    fb98: 6c706d6f     	ldnp	d15, d27, [x11, #-0x100]
    fb9c: 20657465     	<unknown>
    fba0: 6e616828     	fcvtxn2	v8.4s, v1.2d
    fba4: 3a656c64     	<unknown>
    fba8: 25783020     	whilewr	p0.h, x1, x24
    fbac: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fbb0: 75716573     	<unknown>
    fbb4: 65636e65     	fnmls	z5.h, p3/m, z19.h, z3.h
    fbb8: 7830203a     	ldeorh	w16, w26, [x1]
    fbbc: 78383025     	ldseth	w24, w5, [x1]
    fbc0: 72282029     	ands	w9, w1, #0xff000001
    fbc4: 756f7365     	<unknown>
    fbc8: 20656372     	<unknown>
    fbcc: 74617473     	<unknown>
    fbd0: 65762065     	fmls	z5.h, p0/m, z3.h, z22.h
    fbd4: 726f7463     	<unknown>
    fbd8: 6d25203a     	stp	d26, d8, [x1, #-0x1b0]
    fbdc: 72090029     	ands	w9, w1, #0x800000
    fbe0: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    fbe4: 63207473     	<unknown>
    fbe8: 6c706d6f     	ldnp	d15, d27, [x11, #-0x100]
    fbec: 20657465     	<unknown>
    fbf0: 6e616828     	fcvtxn2	v8.4s, v1.2d
    fbf4: 3a656c64     	<unknown>
    fbf8: 25783020     	whilewr	p0.h, x1, x24
    fbfc: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fc00: 75716573     	<unknown>
    fc04: 65636e65     	fnmls	z5.h, p3/m, z19.h, z3.h
    fc08: 7830203a     	ldeorh	w16, w26, [x1]
    fc0c: 78383025     	ldseth	w24, w5, [x1]
    fc10: 72282029     	ands	w9, w1, #0xff000001
    fc14: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    fc18: 73207473     	<unknown>
    fc1c: 65746174     	fnmls	z20.h, p0/m, z11.h, z20.h
    fc20: 2964253a     	ldp	w26, w9, [x9, #-0xe0]
    fc24: 63612820     	<unknown>
    fc28: 65766974     	fnmls	z20.h, p2/m, z11.h, z22.h
    fc2c: 61747320     	<unknown>
    fc30: 253a6574     	whilelt	pn12.b, x11, x26, vlx4
    fc34: 09002964     	<unknown>
    fc38: 75716572     	<unknown>
    fc3c: 20747365     	<unknown>
    fc40: 63746162     	<unknown>
    fc44: 20646568     	<unknown>
    fc48: 74616228     	<unknown>
    fc4c: 203a6863     	<unknown>
    fc50: 30257830     	adr	x16, 0x5ab55
    fc54: 20297838     	<unknown>
    fc58: 696c6328     	ldpsw	x8, x24, [x25, #-0xa0]
    fc5c: 3a746e65     	<unknown>
    fc60: 25783020     	whilewr	p0.h, x1, x24
    fc64: 29783830     	ldp	w16, w14, [x1, #-0x40]
    fc68: 65732820     	fmls	z0.h, p2/m, z1.h, z19.h
    fc6c: 6e657571     	uabd	v17.8h, v11.8h, v5.8h
    fc70: 203a6563     	<unknown>
    fc74: 30257830     	adr	x16, 0x5ab79
    fc78: 00297838     	<unknown>
    fc7c: 71657209     	subs	w9, w16, #0x95c, lsl #12 // =0x95c000
    fc80: 74736575     	<unknown>
    fc84: 74616220     	<unknown>
    fc88: 64656863     	<unknown>
    fc8c: 61622820     	<unknown>
    fc90: 3a686374     	<unknown>
    fc94: 25783020     	whilewr	p0.h, x1, x24
    fc98: 29783830     	ldp	w16, w14, [x1, #-0x40]
    fc9c: 6c632820     	ldnp	d0, d10, [x1, #-0x1d0]
    fca0: 746e6569     	<unknown>
    fca4: 7830203a     	ldeorh	w16, w26, [x1]
    fca8: 78383025     	ldseth	w24, w5, [x1]
    fcac: 73282029     	<unknown>
    fcb0: 65757165     	fnmls	z5.h, p4/m, z11.h, z21.h
    fcb4: 3a65636e     	<unknown>
    fcb8: 25783020     	whilewr	p0.h, x1, x24
    fcbc: 29783830     	ldp	w16, w14, [x1, #-0x40]
    fcc0: 65722820     	fmls	z0.h, p2/m, z1.h, z18.h
    fcc4: 73657571     	<unknown>
    fcc8: 74732074     	<unknown>
    fccc: 3a657461     	<unknown>
    fcd0: 29642520     	ldp	w0, w9, [x9, #-0xe0]
    fcd4: 61706e00     	<unknown>
    fcd8: 6172745f     	<unknown>
    fcdc: 6361736e     	<unknown>
    fce0: 6e6f6974     	<unknown>
    fce4: 6e00632e     	ext	v14.16b, v25.16b, v0.16b, #0xc
    fce8: 645f6170     	fcmla	z16.h, p0/m, z11.h, z31.h, #270
    fcec: 6e696665     	umax	v5.8h, v19.8h, v9.8h
    fcf0: 72745f65     	<unknown>
    fcf4: 61736e61     	<unknown>
    fcf8: 6f697463     	uqshl	v3.2d, v3.2d, #0x29
    fcfc: 7428206e     	<unknown>
    fd00: 736e6172     	<unknown>
    fd04: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    fd08: 6e5f6e6f     	<unknown>
    fd0c: 3a656d61     	<unknown>
    fd10: 73252220     	<unknown>
    fd14: 28202922     	stnp	w2, w10, [x9, #-0x100]
    fd18: 72747461     	<unknown>
    fd1c: 74756269     	<unknown>
    fd20: 203a7365     	<unknown>
    fd24: 30257830     	adr	x16, 0x5ac29
    fd28: 20297838     	<unknown>
    fd2c: 6d756e28     	ldp	d8, d27, [x17, #-0xb0]
    fd30: 7365725f     	<unknown>
    fd34: 6372756f     	<unknown>
    fd38: 203a7365     	<unknown>
    fd3c: 00296425     	<unknown>
    fd40: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    fd44: 74736564     	<unknown>
    fd48: 5f796f72     	<unknown>
    fd4c: 6e617274     	uabdl2	v20.4s, v19.8h, v1.8h
    fd50: 74636173     	<unknown>
    fd54: 206e6f69     	<unknown>
    fd58: 6e616828     	fcvtxn2	v8.4s, v1.2d
    fd5c: 3a656c64     	<unknown>
    fd60: 25783020     	whilewr	p0.h, x1, x24
    fd64: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fd68: 6e617274     	uabdl2	v20.4s, v19.8h, v1.8h
    fd6c: 74636173     	<unknown>
    fd70: 5f6e6f69     	<unknown>
    fd74: 656d616e     	fnmls	z14.h, p0/m, z11.h, z13.h
    fd78: 2522203a     	<unknown>
    fd7c: 20292273     	<unknown>
    fd80: 61706e00     	<unknown>
    fd84: 6765625f     	<unknown>
    fd88: 745f6e69     	<unknown>
    fd8c: 736e6172     	<unknown>
    fd90: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    fd94: 28206e6f     	stnp	w15, w27, [x19, #-0x100]
    fd98: 646e6168     	<unknown>
    fd9c: 203a656c     	<unknown>
    fda0: 70257830     	adr	x16, 0x5aca7
    fda4: 74282029     	<unknown>
    fda8: 736e6172     	<unknown>
    fdac: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    fdb0: 6e5f6e6f     	<unknown>
    fdb4: 3a656d61     	<unknown>
    fdb8: 73252220     	<unknown>
    fdbc: 28202922     	stnp	w2, w10, [x9, #-0x100]
    fdc0: 72747461     	<unknown>
    fdc4: 74756269     	<unknown>
    fdc8: 203a7365     	<unknown>
    fdcc: 20296425     	<unknown>
    fdd0: 72756328     	<unknown>
    fdd4: 746e6572     	<unknown>
    fdd8: 7830203a     	ldeorh	w16, w26, [x1]
    fddc: 00297025     	<unknown>
    fde0: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    fde4: 5f646e65     	<unknown>
    fde8: 6e617274     	uabdl2	v20.4s, v19.8h, v1.8h
    fdec: 74636173     	<unknown>
    fdf0: 206e6f69     	<unknown>
    fdf4: 6e616828     	fcvtxn2	v8.4s, v1.2d
    fdf8: 3a656c64     	<unknown>
    fdfc: 25783020     	whilewr	p0.h, x1, x24
    fe00: 28202970     	stnp	w16, w10, [x11, #-0x100]
    fe04: 6e617274     	uabdl2	v20.4s, v19.8h, v1.8h
    fe08: 74636173     	<unknown>
    fe0c: 5f6e6f69     	<unknown>
    fe10: 656d616e     	fnmls	z14.h, p0/m, z11.h, z13.h
    fe14: 2522203a     	<unknown>
    fe18: 20292273     	<unknown>
    fe1c: 72756328     	<unknown>
    fe20: 746e6572     	<unknown>
    fe24: 7830203a     	ldeorh	w16, w26, [x1]
    fe28: 20297025     	<unknown>
    fe2c: 72696628     	<unknown>
    fe30: 6e615f65     	uqrshl	v5.8h, v27.8h, v1.8h
    fe34: 6f665f64     	<unknown>
    fe38: 74656772     	<unknown>
    fe3c: 6425203a     	fmul	z26.h, z1.h, z5.h[0]
    fe40: 20090029     	<unknown>
    fe44: 20646e65     	<unknown>
    fe48: 5f61706e     	sqdmlsl	s14, h3, v1.h[2]
    fe4c: 69666564     	ldpsw	x4, x25, [x11, #-0xd0]
    fe50: 745f656e     	<unknown>
    fe54: 736e6172     	<unknown>
    fe58: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    fe5c: 28206e6f     	stnp	w15, w27, [x19, #-0x100]
    fe60: 646e6168     	<unknown>
    fe64: 203a656c     	<unknown>
    fe68: 70257830     	adr	x16, 0x5ad6f
    fe6c: 74282029     	<unknown>
    fe70: 736e6172     	<unknown>
    fe74: 69746361     	ldpsw	x1, x24, [x27, #-0x60]
    fe78: 6e5f6e6f     	<unknown>
    fe7c: 3a656d61     	<unknown>
    fe80: 73252220     	<unknown>
    fe84: 28202922     	stnp	w2, w10, [x9, #-0x100]
    fe88: 72747461     	<unknown>
    fe8c: 74756269     	<unknown>
    fe90: 203a7365     	<unknown>
    fe94: 00296425     	<unknown>
    fe98: 726f632f     	<unknown>
    fe9c: 756d2f65     	<unknown>
    fea0: 2f786574     	<unknown>
    fea4: 6b636f6c     	<unknown>
    fea8: 7373656c     	<unknown>
    feac: 646f6d5f     	<unknown>
    feb0: 6f630065     	mla	v5.8h, v3.8h, v3.h[2]
    feb4: 756d6572     	<unknown>
    feb8: 5f786574     	<unknown>
    febc: 6b636f6c     	<unknown>
    fec0: 7373656c     	<unknown>
    fec4: 646f6d5f     	<unknown>
    fec8: 6f745f65     	<unknown>
    fecc: 656c6767     	fnmls	z7.h, p1/m, z27.h, z12.h
    fed0: 6f6c203a     	umlal2	v26.4s, v1.8h, v12.h[2]
    fed4: 20736b63     	<unknown>
    fed8: 62616e65     	<unknown>
    fedc: 0064656c     	<unknown>
    fee0: 65726f63     	fnmls	z3.h, p3/m, z27.h, z18.h
    fee4: 6574756d     	fnmls	z13.h, p5/m, z11.h, z20.h
    fee8: 6f6c5f78     	<unknown>
    feec: 656c6b63     	fnmls	z3.h, p2/m, z27.h, z12.h
    fef0: 6d5f7373     	ldp	d19, d28, [x27, #0x1f0]
    fef4: 5f65646f     	<unknown>
    fef8: 67676f74     	<unknown>
    fefc: 203a656c     	<unknown>
    ff00: 6b636f6c     	<unknown>
    ff04: 69642073     	ldpsw	x19, x8, [x3, #-0xe0]
    ff08: 6c626173     	ldnp	d19, d24, [x11, #-0x1e0]
    ff0c: 00006465     	udf	#0x6465
    ff10: 00008000     	udf	#0x8000
    ff14: 0000001e     	udf	#0x1e
    ff18: 0000000a     	udf	#0xa
    ff1c: 00000064     	udf	#0x64
    ff20: 0000000a     	udf	#0xa
    ff24: 0000000a     	udf	#0xa
    ff28: 0000000a     	udf	#0xa
    ff2c: 0000001e     	udf	#0x1e
    ff30: 0000000a     	udf	#0xa
    ff34: 00000032     	udf	#0x32
    ff38: 0000000a     	udf	#0xa
    ff3c: 00000020     	udf	#0x20
    ff40: 00000010     	udf	#0x10
    ff44: 00000020     	udf	#0x20
    ff48: 00000010     	udf	#0x10
    ff4c: 0000000a     	udf	#0xa
    ff50: 0000000a     	udf	#0xa
    ff54: 000000ec     	udf	#0xec
    ff58: 00000020     	udf	#0x20
    ff5c: 00000000     	udf	#0x0
    ff60: 00000001     	udf	#0x1
    ff64: 00000000     	udf	#0x0
    ff68: 0000ff10     	udf	#0xff10
    ff6c: 00000000     	udf	#0x0
    ff70: 6968534c     	ldpsw	x12, x20, [x26, #-0xc0]
    ff74: 36557466     	tbz	w6, #0xa, 0xae00 <.text+0x9e00>
    ff78: 00632e34     	<unknown>
    ff7c: 6e756f43     	umin	v3.8h, v26.8h, v21.8h
    ff80: 203c2074     	<unknown>
    ff84: 44003436     	sqrdcmlah	z22.b, z1.b, z0.b, #90
    ff88: 36557669     	tbz	w9, #0xa, 0xae54 <.text+0x9e54>
    ff8c: 32337834     	orr	w20, w1, #0xffffefff
    ff90: 616d6552     	<unknown>
    ff94: 65646e69     	fnmls	z9.h, p3/m, z19.h, z4.h
    ff98: 00632e72     	<unknown>
    ff9c: 69766944     	ldpsw	x4, x26, [x10, #-0x50]
    ffa0: 20726f73     	<unknown>
    ffa4: 30203d21     	adr	x1, 0x50749
    ffa8: 66615300     	<unknown>
    ffac: 72745365     	<unknown>
    ffb0: 2e676e69     	umin	v9.4h, v19.4h, v7.4h
    ffb4: 28280063     	stnp	w3, w0, [x3, #-0xc0]
    ffb8: 544e4955     	bc.pl	0xac8e0
    ffbc: 7453294e     	<unknown>
    ffc0: 676e6972     	<unknown>
    ffc4: 30202620     	adr	x0, 0x50489
    ffc8: 30303078     	adr	x24, 0x705d5
    ffcc: 30303030     	adr	x16, 0x705d1
    ffd0: 3d202931     	str	b17, [x9, #0x80a]
    ffd4: 0030203d     	<unknown>
    ffd8: 49552828     	<unknown>
    ffdc: 294e544e     	ldp	w14, w21, [x2, #0x70]
    ffe0: 74736544     	<unknown>
    ffe4: 74616e69     	<unknown>
    ffe8: 206e6f69     	<unknown>
    ffec: 78302026     	ldeorh	w16, w6, [x1]
    fff0: 30303030     	adr	x16, 0x705f5
    fff4: 31303030     	adds	w16, w1, #0xc0c
    fff8: 3d3d2029     	str	b9, [x1, #0xf48]
    fffc: 28003020     	stnp	w0, w12, [x1]
   10000: 4e495528     	<unknown>
   10004: 53294e54     	<unknown>
   10008: 6372756f     	<unknown>
   1000c: 20262065     	<unknown>
   10010: 30307830     	adr	x16, 0x70f15
   10014: 30303030     	adr	x16, 0x70619
   10018: 20293130     	<unknown>
   1001c: 30203d3d     	adr	x29, 0x507c1
   10020: 64644100     	bfdot	z0.s, z8.h, z4.h[0]
   10024: 73736572     	<unknown>
   10028: 65646e49     	fnmls	z9.h, p3/m, z18.h, z4.h
   1002c: 202b2078     	<unknown>
   10030: 203c2031     	<unknown>
   10034: 7a697328     	<unknown>
   10038: 20666f65     	<unknown>
   1003c: 64644128     	bfdot	z8.s, z9.h, z4.h[0]
   10040: 73736572     	<unknown>
   10044: 64413e2d     	fcmla	z13.h, p7/m, z17.h, z1.h, #90
   10048: 20297264     	<unknown>
   1004c: 6973202f     	ldpsw	x15, x8, [x1, #-0x68]
   10050: 666f657a     	<unknown>
   10054: 41282820     	<unknown>
   10058: 65726464     	fnmls	z4.h, p1/m, z3.h, z18.h
   1005c: 3e2d7373     	<unknown>
   10060: 72646441     	<unknown>
   10064: 5d305b29     	<unknown>
   10068: 2a002929     	orr	w9, w9, w0, lsl #10
   1006c: 72756f53     	<unknown>
   10070: 3c206563     	<unknown>
   10074: 31783020     	adds	w0, w1, #0xe0c, lsl #12 // =0xe0c000
   10078: 53003030     	ubfx	w16, w1, #0, #13
   1007c: 6e697274     	uabdl2	v20.4s, v19.8h, v9.8h
   10080: 00632e67     	<unknown>
   10084: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   10088: 2120676e     	<unknown>
   1008c: 2828203d     	stnp	w29, w8, [x1, #-0xc0]
   10090: 64696f76     	<unknown>
   10094: 20292a20     	<unknown>
   10098: 4c002930     	st1	{ v16.4s, v17.4s, v18.4s, v19.4s }, [x9]
   1009c: 74676e65     	<unknown>
   100a0: 203c2068     	<unknown>
   100a4: 6350675f     	<unknown>
   100a8: 69465f64     	ldpsw	x4, x23, [x27, #0x30]
   100ac: 41646578     	<unknown>
   100b0: 69754274     	ldpsw	x20, x16, [x19, #-0x58]
   100b4: 505f646c     	adr	x12, 0xced42
   100b8: 614d6463     	<unknown>
   100bc: 756d6978     	<unknown>
   100c0: 696e556d     	ldpsw	x13, x21, [x11, #-0x90]
   100c4: 65646f63     	fnmls	z3.h, p3/m, z27.h, z4.h
   100c8: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   100cc: 654c676e     	fcmeq	p14.h, p1/z, z27.h, z12.h
   100d0: 6874676e     	<unknown>
   100d4: 72745300     	<unknown>
   100d8: 657a6953     	fnmls	z19.h, p2/m, z10.h, z26.h
   100dc: 69462820     	ldpsw	x0, x10, [x1, #0x30]
   100e0: 53747372     	<unknown>
   100e4: 6e697274     	uabdl2	v20.4s, v19.8h, v9.8h
   100e8: 21202967     	<unknown>
   100ec: 0030203d     	<unknown>
   100f0: 53727453     	<unknown>
   100f4: 20657a69     	<unknown>
   100f8: 63655328     	<unknown>
   100fc: 53646e6f     	<unknown>
   10100: 6e697274     	uabdl2	v20.4s, v19.8h, v9.8h
   10104: 21202967     	<unknown>
   10108: 0030203d     	<unknown>
   1010c: 676e654c     	<unknown>
   10110: 3c206874     	str	b20, [x3, x0]
   10114: 675f203d     	<unknown>
   10118: 5f646350     	<unknown>
   1011c: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   10120: 42744164     	<unknown>
   10124: 646c6975     	<unknown>
   10128: 6463505f     	<unknown>
   1012c: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   10130: 556d756d     	<unknown>
   10134: 6f63696e     	umlsl2	v14.4s, v11.8h, v3.h[6]
   10138: 74536564     	<unknown>
   1013c: 676e6972     	<unknown>
   10140: 676e654c     	<unknown>
   10144: 53006874     	ubfx	w20, w3, #0, #27
   10148: 69537274     	ldpsw	x20, x28, [x19, #0x98]
   1014c: 2820657a     	stnp	w26, w25, [x11, #-0x100]
   10150: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   10154: 2029676e     	<unknown>
   10158: 30203d21     	adr	x1, 0x508fd
   1015c: 72745300     	<unknown>
   10160: 657a6953     	fnmls	z19.h, p2/m, z10.h, z26.h
   10164: 65532820     	fcmne	p0.h, p2/z, z1.h, #0.0
   10168: 68637261     	<unknown>
   1016c: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   10170: 2029676e     	<unknown>
   10174: 30203d21     	adr	x1, 0x50919
   10178: 6e654c00     	uqshl	v0.8h, v0.8h, v5.8h
   1017c: 20687467     	<unknown>
   10180: 675f203c     	<unknown>
   10184: 5f646350     	<unknown>
   10188: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   1018c: 42744164     	<unknown>
   10190: 646c6975     	<unknown>
   10194: 6463505f     	<unknown>
   10198: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   1019c: 416d756d     	<unknown>
   101a0: 69696373     	ldpsw	x19, x24, [x27, #-0xb8]
   101a4: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   101a8: 654c676e     	fcmeq	p14.h, p1/z, z27.h, z12.h
   101ac: 6874676e     	<unknown>
   101b0: 63734100     	<unknown>
   101b4: 74536969     	<unknown>
   101b8: 7a695372     	<unknown>
   101bc: 46282065     	<unknown>
   101c0: 74737269     	<unknown>
   101c4: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   101c8: 0029676e     	<unknown>
   101cc: 69637341     	ldpsw	x1, x28, [x26, #-0xe8]
   101d0: 72745369     	<unknown>
   101d4: 657a6953     	fnmls	z19.h, p2/m, z10.h, z26.h
   101d8: 65532820     	fcmne	p0.h, p2/z, z1.h, #0.0
   101dc: 646e6f63     	<unknown>
   101e0: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   101e4: 0029676e     	<unknown>
   101e8: 676e654c     	<unknown>
   101ec: 3c206874     	str	b20, [x3, x0]
   101f0: 675f203d     	<unknown>
   101f4: 5f646350     	<unknown>
   101f8: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   101fc: 42744164     	<unknown>
   10200: 646c6975     	<unknown>
   10204: 6463505f     	<unknown>
   10208: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   1020c: 416d756d     	<unknown>
   10210: 69696373     	ldpsw	x19, x24, [x27, #-0xb8]
   10214: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   10218: 654c676e     	fcmeq	p14.h, p1/z, z27.h, z12.h
   1021c: 6874676e     	<unknown>
   10220: 63734100     	<unknown>
   10224: 74536969     	<unknown>
   10228: 7a695372     	<unknown>
   1022c: 53282065     	<unknown>
   10230: 6e697274     	uabdl2	v20.4s, v19.8h, v9.8h
   10234: 21202967     	<unknown>
   10238: 0030203d     	<unknown>
   1023c: 69637341     	ldpsw	x1, x28, [x26, #-0xe8]
   10240: 72745369     	<unknown>
   10244: 657a6953     	fnmls	z19.h, p2/m, z10.h, z26.h
   10248: 65532820     	fcmne	p0.h, p2/z, z1.h, #0.0
   1024c: 68637261     	<unknown>
   10250: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   10254: 2029676e     	<unknown>
   10258: 30203d21     	adr	x1, 0x509fd
   1025c: 43424100     	<unknown>
   10260: 47464544     	<unknown>
   10264: 4b4a4948     	sub	w8, w10, w10, lsr #18
   10268: 4f4e4d4c     	<unknown>
   1026c: 53525150     	<unknown>
   10270: 57565554     	<unknown>
   10274: 615a5958     	<unknown>
   10278: 65646362     	fnmls	z2.h, p0/m, z27.h, z4.h
   1027c: 69686766     	ldpsw	x6, x25, [x27, #-0xc0]
   10280: 6d6c6b6a     	ldp	d10, d26, [x27, #-0x140]
   10284: 71706f6e     	subs	w14, w27, #0xc1b, lsl #12 // =0xc1b000
   10288: 75747372     	<unknown>
   1028c: 79787776     	ldrh	w22, [x27, #0x1c3a]
   10290: 3231307a     	orr	w26, w3, #0xfff8000
   10294: 36353433     	tbz	w19, #0x6, 0xa918 <.text+0x9918>
   10298: 2b393837     	<unknown>
   1029c: 6953002f     	ldpsw	x15, x0, [x1, #0x98]
   102a0: 74694278     	<unknown>
   102a4: 756f7247     	<unknown>
   102a8: 6f437370     	fcmla	v16.8h, v27.8h, v3.h[0], #270
   102ac: 6d75736e     	ldp	d14, d28, [x27, #-0xb0]
   102b0: 3d206465     	str	b5, [x3, #0x819]
   102b4: 0034203d     	<unknown>
   102b8: 74736544     	<unknown>
   102bc: 74616e69     	<unknown>
   102c0: 206e6f69     	<unknown>
   102c4: 28203d21     	stnp	w1, w15, [x9, #-0x100]
   102c8: 696f7628     	ldpsw	x8, x29, [x17, #-0x88]
   102cc: 292a2064     	stp	w4, w8, [x3, #-0xb0]
   102d0: 00293020     	<unknown>
   102d4: 756c6156     	<unknown>
   102d8: 203c2065     	<unknown>
   102dc: 00303031     	<unknown>
   102e0: 756c6156     	<unknown>
   102e4: 203c2065     	<unknown>
   102e8: 30617830     	adr	x16, 0xd31ed
   102ec: 61562800     	<unknown>
   102f0: 2065756c     	<unknown>
   102f4: 78302026     	ldeorh	w16, w6, [x1]
   102f8: 3c202966     	<unknown>
   102fc: 61783020     	<unknown>
   10300: 616e5500     	<unknown>
   10304: 6e67696c     	<unknown>
   10308: 632e6465     	<unknown>
   1030c: 2c260000     	stnp	s0, s0, [x0, #-0xd0]
   10310: 7635322f     	<unknown>
   10314: 00000038     	udf	#0x38
   10318: 00000000     	udf	#0x0
   1031c: 76760000     	<unknown>
   10320: 76767676     	<unknown>
   10324: 76767676     	<unknown>
   10328: 76767676     	<unknown>
   1032c: 76767676     	<unknown>
   10330: 01030023     	<unknown>
   10334: 0000011e     	udf	#0x11e
   10338: 011e0144     	<unknown>
   1033c: 0138011e     	<unknown>
   10340: 011e011e     	<unknown>
   10344: 011e011e     	<unknown>
   10348: 011e011e     	<unknown>
   1034c: 011e011e     	<unknown>
   10350: 011e013c     	<unknown>
   10354: 0102014c     	<unknown>
   10358: 01410150     	<unknown>
   1035c: 011e011e     	<unknown>
   10360: 31300140     	adds	w0, w10, #0xc00
   10364: 35343332     	cbnz	w18, 0x789c8
   10368: 39383736     	strb	w22, [x25, #0xe0d]
   1036c: 44434241     	smlalb	z1.h, z18.b, z3.b
   10370: 75534645     	<unknown>
   10374: 73656363     	<unknown>
   10378: 00000073     	udf	#0x73
		...
   10388: 57000000     	<unknown>
   1038c: 696e7261     	ldpsw	x1, x28, [x19, #-0x90]
   10390: 5520676e     	<unknown>
   10394: 6f6e6b6e     	umlsl2	v14.4s, v27.8h, v14.h[6]
   10398: 47206e77     	<unknown>
   1039c: 6870796c     	<unknown>
   103a0: 00000000     	udf	#0x0
   103a4: 6e726157     	rsubhn2	v23.8h, v10.4s, v18.4s
   103a8: 20676e69     	<unknown>
   103ac: 656c6544     	fnmls	z4.h, p1/m, z10.h, z12.h
   103b0: 46206574     	<unknown>
   103b4: 756c6961     	<unknown>
   103b8: 00006572     	udf	#0x6572
   103bc: 72615700     	<unknown>
   103c0: 676e696e     	<unknown>
   103c4: 69725720     	ldpsw	x0, x21, [x25, #-0x70]
   103c8: 46206574     	<unknown>
   103cc: 756c6961     	<unknown>
   103d0: 00006572     	udf	#0x6572
   103d4: 61570000     	<unknown>
   103d8: 6e696e72     	umin	v18.8h, v19.8h, v9.8h
   103dc: 75422067     	<unknown>
   103e0: 72656666     	<unknown>
   103e4: 6f6f5420     	sli	v0.2d, v1.2d, #0x2f
   103e8: 616d5320     	<unknown>
   103ec: 57006c6c     	<unknown>
   103f0: 696e7261     	ldpsw	x1, x28, [x19, #-0x90]
   103f4: 5320676e     	<unknown>
   103f8: 656c6174     	fnmls	z20.h, p0/m, z11.h, z12.h
   103fc: 74614420     	<unknown>
   10400: 00000061     	udf	#0x61
   10404: 00000000     	udf	#0x0
   10408: 64616f4c     	<unknown>
   1040c: 72724520     	<unknown>
   10410: 0000726f     	udf	#0x726f
		...
   1041c: 766e4900     	<unknown>
   10420: 64696c61     	<unknown>
   10424: 72615020     	<unknown>
   10428: 74656d61     	<unknown>
   1042c: 00007265     	udf	#0x7265
   10430: 6e550000     	<unknown>
   10434: 70707573     	adr	x19, 0xf12e3
   10438: 6574726f     	fnmls	z15.h, p4/m, z19.h, z20.h
   1043c: 00000064     	udf	#0x64
   10440: 00000000     	udf	#0x0
   10444: 42000000     	<unknown>
   10448: 42206461     	<unknown>
   1044c: 65666675     	fnmls	z21.h, p1/m, z19.h, z6.h
   10450: 69532072     	ldpsw	x18, x8, [x3, #0x98]
   10454: 0000657a     	udf	#0x657a
   10458: 00000000     	udf	#0x0
   1045c: 66667542     	<unknown>
   10460: 54207265     	b.pl	0x512ac
   10464: 53206f6f     	<unknown>
   10468: 6c6c616d     	ldnp	d13, d24, [x11, #-0x140]
   1046c: 00000000     	udf	#0x0
   10470: 746f4e00     	<unknown>
   10474: 61655220     	<unknown>
   10478: 00007964     	udf	#0x7964
		...
   10484: 65440000     	fadd	z0.h, z0.h, z4.h
   10488: 65636976     	fnmls	z22.h, p2/m, z11.h, z3.h
   1048c: 72724520     	<unknown>
   10490: 0000726f     	udf	#0x726f
   10494: 00000000     	udf	#0x0
   10498: 57000000     	<unknown>
   1049c: 65746972     	fnmls	z18.h, p2/m, z11.h, z20.h
   104a0: 6f725020     	fcmla	v0.8h, v1.8h, v18.h[1], #180
   104a4: 74636574     	<unknown>
   104a8: 00006465     	udf	#0x6465
   104ac: 00000000     	udf	#0x0
   104b0: 2074754f     	<unknown>
   104b4: 5220666f     	eor	w15, w19, #0x3ffffff
   104b8: 756f7365     	<unknown>
   104bc: 73656372     	<unknown>
   104c0: 00000000     	udf	#0x0
   104c4: 6c6f5600     	ldnp	d0, d21, [x16, #-0x110]
   104c8: 20656d75     	<unknown>
   104cc: 72726f43     	<unknown>
   104d0: 00747075     	<unknown>
   104d4: 00000000     	udf	#0x0
   104d8: 6f560000     	mla	v0.8h, v0.8h, v6.h[1]
   104dc: 656d756c     	fnmls	z12.h, p5/m, z11.h, z13.h
   104e0: 6c754620     	ldnp	d0, d17, [x17, #-0xb0]
   104e4: 0000006c     	udf	#0x6c
   104e8: 00000000     	udf	#0x0
   104ec: 4e000000     	tbl	v0.16b, { v0.16b }, v0.16b
   104f0: 654d206f     	<unknown>
   104f4: 00616964     	<unknown>
		...
   10504: 6964654d     	ldpsw	x13, x25, [x10, #-0xe0]
   10508: 68632061     	<unknown>
   1050c: 65676e61     	fnmls	z1.h, p3/m, z19.h, z7.h
   10510: 00000064     	udf	#0x64
   10514: 00000000     	udf	#0x0
   10518: 746f4e00     	<unknown>
   1051c: 756f4620     	<unknown>
   10520: 0000646e     	udf	#0x646e
		...
   1052c: 63410000     	<unknown>
   10530: 73736563     	<unknown>
   10534: 6e654420     	ushl	v0.8h, v1.8h, v5.8h
   10538: 00646569     	<unknown>
   1053c: 00000000     	udf	#0x0
   10540: 4e000000     	tbl	v0.16b, { v0.16b }, v0.16b
   10544: 6552206f     	fcmeq	p15.h, p0/z, z3.h, #0.0
   10548: 6e6f7073     	uabdl2	v19.4s, v3.8h, v15.8h
   1054c: 00006573     	udf	#0x6573
		...
   10558: 6d206f4e     	stp	d14, d27, [x26, #-0x200]
   1055c: 69707061     	ldpsw	x1, x28, [x3, #-0x80]
   10560: 0000676e     	udf	#0x676e
		...
   1056c: 6d695400     	ldp	d0, d21, [x0, #-0x170]
   10570: 756f2065     	<unknown>
   10574: 00000074     	udf	#0x74
		...
   10580: 6f4e0000     	mla	v0.8h, v0.8h, v14.h[0]
   10584: 74732074     	<unknown>
   10588: 65747261     	fnmls	z1.h, p4/m, z19.h, z20.h
   1058c: 00000064     	udf	#0x64
   10590: 00000000     	udf	#0x0
   10594: 41000000     	<unknown>
   10598: 6165726c     	<unknown>
   1059c: 73207964     	<unknown>
   105a0: 74726174     	<unknown>
   105a4: 00006465     	udf	#0x6465
   105a8: 00000000     	udf	#0x0
   105ac: 726f6241     	<unknown>
   105b0: 00646574     	<unknown>
		...
   105c0: 4d434900     	<unknown>
   105c4: 72452050     	<unknown>
   105c8: 00726f72     	<unknown>
		...
   105d4: 46540000     	<unknown>
   105d8: 45205054     	<unknown>
   105dc: 726f7272     	<unknown>
		...
   105e8: 50000000     	adr	x0, 0x105ea <.text+0xf5ea>
   105ec: 6f746f72     	<unknown>
   105f0: 206c6f63     	<unknown>
   105f4: 6f727245     	fcmla	v5.8h, v18.8h, v18.h[1], #270
   105f8: 00000072     	udf	#0x72
   105fc: 00000000     	udf	#0x0
   10600: 6f636e49     	<unknown>
   10604: 7461706d     	<unknown>
   10608: 656c6269     	fnmls	z9.h, p0/m, z19.h, z12.h
   1060c: 72655620     	<unknown>
   10610: 6e6f6973     	<unknown>
   10614: 63655300     	<unknown>
   10618: 74697275     	<unknown>
   1061c: 69562079     	ldpsw	x25, x8, [x3, #0xb0]
   10620: 74616c6f     	<unknown>
   10624: 006e6f69     	<unknown>
   10628: 52430000     	<unknown>
   1062c: 72452043     	<unknown>
   10630: 00726f72     	<unknown>
		...
   1063c: 45000000     	<unknown>
   10640: 6f20646e     	sqshlu	v14.4s, v3.4s, #0x0
   10644: 654d2066     	<unknown>
   10648: 00616964     	<unknown>
		...
   10654: 65736552     	fnmls	z18.h, p1/m, z10.h, z19.h
   10658: 64657672     	<unknown>
   1065c: 39322820     	strb	w0, [x1, #0xc8a]
   10660: 00000029     	udf	#0x29
   10664: 00000000     	udf	#0x0
   10668: 73655200     	<unknown>
   1066c: 65767265     	fnmls	z5.h, p4/m, z19.h, z22.h
   10670: 33282064     	<unknown>
   10674: 00002930     	udf	#0x2930
   10678: 00000000     	udf	#0x0
   1067c: 6e450000     	<unknown>
   10680: 666f2064     	<unknown>
   10684: 6c694620     	ldnp	d0, d17, [x17, #-0x170]
   10688: 00000065     	udf	#0x65
   1068c: 00000000     	udf	#0x0
   10690: 49000000     	<unknown>
   10694: 6c61766e     	ldnp	d14, d29, [x19, #-0x1f0]
   10698: 4c206469     	<unknown>
   1069c: 75676e61     	<unknown>
   106a0: 00656761     	<unknown>
   106a4: 00000000     	udf	#0x0
   106a8: 706d6f43     	adr	x3, 0xeb493
   106ac: 696d6f72     	ldpsw	x18, x27, [x27, #-0x98]
   106b0: 20646573     	<unknown>
   106b4: 61746144     	<unknown>
   106b8: 00000000     	udf	#0x0
   106bc: 69725000     	ldpsw	x0, x20, [x0, #-0x70]
   106c0: 694c746e     	ldpsw	x14, x29, [x3, #0x60]
   106c4: 746e4962     	<unknown>
   106c8: 616e7265     	<unknown>
   106cc: 00632e6c     	<unknown>
   106d0: 74646957     	<unknown>
   106d4: 203c2068     	<unknown>
   106d8: 28003833     	stnp	w19, w14, [x1]
   106dc: 67616c46     	<unknown>
   106e0: 20262073     	<unknown>
   106e4: 7830287e     	<unknown>
   106e8: 7c203130     	<unknown>
   106ec: 30783020     	adr	x0, 0x100cf1
   106f0: 207c2038     	<unknown>
   106f4: 30327830     	adr	x16, 0x755f9
   106f8: 30207c20     	adr	x0, 0x5167d
   106fc: 29303878     	stp	w24, w14, [x3, #-0x80]
   10700: 3d3d2029     	str	b9, [x1, #0xf48]
   10704: 28003020     	stnp	w0, w12, [x1]
   10708: 616c4628     	<unknown>
   1070c: 26207367     	<unknown>
   10710: 30783020     	adr	x0, 0x100d15
   10714: 3d202938     	str	b24, [x9, #0x80a]
   10718: 2930203d     	stp	w29, w8, [x1, #-0x80]
   1071c: 207c7c20     	<unknown>
   10720: 6c462828     	ldnp	d8, d10, [x1, #0x60]
   10724: 20736761     	<unknown>
   10728: 78302026     	ldeorh	w16, w6, [x1]
   1072c: 20293038     	<unknown>
   10730: 30203d3d     	adr	x29, 0x50ed5
   10734: 42280029     	<unknown>
   10738: 65666675     	fnmls	z21.h, p1/m, z19.h, z6.h
   1073c: 3d212072     	str	b18, [x3, #0x848]
   10740: 76282820     	<unknown>
   10744: 2064696f     	<unknown>
   10748: 3020292a     	adr	x10, 0x50c6d
   1074c: 28002929     	stnp	w9, w10, [x9]
   10750: 66667542     	<unknown>
   10754: 69537265     	ldpsw	x5, x28, [x19, #0x98]
   10758: 3c20657a     	<unknown>
   1075c: 5f28203d     	<unknown>
   10760: 64635067     	<unknown>
   10764: 7869465f     	<unknown>
   10768: 74416465     	<unknown>
   1076c: 6c697542     	ldnp	d2, d29, [x10, #-0x170]
   10770: 63505f64     	<unknown>
   10774: 78614d64     	<unknown>
   10778: 6d756d69     	ldp	d9, d27, [x11, #-0xb0]
   1077c: 69637341     	ldpsw	x1, x28, [x26, #-0xe8]
   10780: 72745369     	<unknown>
   10784: 4c676e69     	<unknown>
   10788: 74676e65     	<unknown>
   1078c: 00292968     	<unknown>
   10790: 66754228     	<unknown>
   10794: 53726566     	<unknown>
   10798: 20657a69     	<unknown>
   1079c: 28203d3c     	stnp	w28, w15, [x9, #-0x100]
   107a0: 6350675f     	<unknown>
   107a4: 69465f64     	ldpsw	x4, x23, [x27, #0x30]
   107a8: 41646578     	<unknown>
   107ac: 69754274     	ldpsw	x20, x16, [x19, #-0x58]
   107b0: 505f646c     	adr	x12, 0xcf43e
   107b4: 614d6463     	<unknown>
   107b8: 756d6978     	<unknown>
   107bc: 696e556d     	ldpsw	x13, x21, [x11, #-0x90]
   107c0: 65646f63     	fnmls	z3.h, p3/m, z27.h, z4.h
   107c4: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   107c8: 654c676e     	fcmeq	p14.h, p1/z, z27.h, z12.h
   107cc: 6874676e     	<unknown>
   107d0: 202a2029     	<unknown>
   107d4: 657a6973     	fnmls	z19.h, p2/m, z11.h, z26.h
   107d8: 2820666f     	stnp	w15, w25, [x19, #-0x100]
   107dc: 52414843     	<unknown>
   107e0: 20293631     	<unknown>
   107e4: 2931202b     	stp	w11, w8, [x1, #-0x78]
   107e8: 46282800     	<unknown>
   107ec: 7367616c     	<unknown>
   107f0: 7e202620     	<unknown>
   107f4: 30783028     	adr	x8, 0x100df9
   107f8: 207c2031     	<unknown>
   107fc: 38307830     	strb	w16, [x1, x16, lsl #0]
   10800: 30207c20     	adr	x0, 0x51785
   10804: 20303278     	<unknown>
   10808: 7830207c     	ldeorh	w16, w28, [x3]
   1080c: 29293038     	stp	w24, w12, [x1, #-0xb8]
   10810: 203d3d20     	<unknown>
   10814: 28002930     	stnp	w16, w10, [x9]
   10818: 6c462828     	ldnp	d8, d10, [x1, #0x60]
   1081c: 20736761     	<unknown>
   10820: 78302026     	ldeorh	w16, w6, [x1]
   10824: 20293830     	<unknown>
   10828: 30203d3d     	adr	x29, 0x50fcd
   1082c: 7c7c2029     	<unknown>
   10830: 46282820     	<unknown>
   10834: 7367616c     	<unknown>
   10838: 30202620     	adr	x0, 0x50cfd
   1083c: 29303878     	stp	w24, w14, [x3, #-0x80]
   10840: 203d3d20     	<unknown>
   10844: 00292930     	<unknown>
   10848: 64695728     	<unknown>
   1084c: 3c206874     	str	b20, [x3, x0]
   10850: 29383320     	stp	w0, w12, [x25, #-0x40]
   10854: 75422800     	<unknown>
   10858: 72656666     	<unknown>
   1085c: 657a6953     	fnmls	z19.h, p2/m, z10.h, z26.h
   10860: 203d3e20     	<unknown>
   10864: 64695728     	<unknown>
   10868: 2b206874     	adds	w20, w3, w0, uxtx #2
   1086c: 20293120     	<unknown>
   10870: 6e49202a     	<unknown>
   10874: 6d657263     	ldp	d3, d28, [x19, #-0x1b0]
   10878: 29746e65     	ldp	w5, w27, [x19, #-0x60]
   1087c: 6f462800     	umlal2	v0.4s, v0.8h, v6.h[4]
   10880: 74616d72     	<unknown>
   10884: 203d2120     	<unknown>
   10888: 6f762828     	umlal2	v8.4s, v1.8h, v6.h[7]
   1088c: 2a206469     	orn	w9, w3, w0, lsl #25
   10890: 29302029     	stp	w9, w8, [x1, #-0x80]
   10894: 42280029     	<unknown>
   10898: 65666675     	fnmls	z21.h, p1/m, z19.h, z6.h
   1089c: 7a695372     	<unknown>
   108a0: 3d3c2065     	str	b5, [x3, #0xf08]
   108a4: 675f2820     	<unknown>
   108a8: 5f646350     	<unknown>
   108ac: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   108b0: 42744164     	<unknown>
   108b4: 646c6975     	<unknown>
   108b8: 6463505f     	<unknown>
   108bc: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   108c0: 556d756d     	<unknown>
   108c4: 6f63696e     	umlsl2	v14.4s, v11.8h, v3.h[6]
   108c8: 74536564     	<unknown>
   108cc: 676e6972     	<unknown>
   108d0: 676e654c     	<unknown>
   108d4: 29296874     	stp	w20, w26, [x3, #-0xb8]
   108d8: 74532800     	<unknown>
   108dc: 654c6e72     	fcmne	p2.h, p3/z, z19.h, z12.h
   108e0: 2820536e     	stnp	w14, w20, [x27, #-0x100]
   108e4: 41484328     	<unknown>
   108e8: 20363152     	<unknown>
   108ec: 6f46292a     	umlal2	v10.4s, v9.8h, v6.h[4]
   108f0: 74616d72     	<unknown>
   108f4: 5f28202c     	<unknown>
   108f8: 64635067     	<unknown>
   108fc: 7869465f     	<unknown>
   10900: 74416465     	<unknown>
   10904: 6c697542     	ldnp	d2, d29, [x10, #-0x170]
   10908: 63505f64     	<unknown>
   1090c: 78614d64     	<unknown>
   10910: 6d756d69     	ldp	d9, d27, [x11, #-0xb0]
   10914: 63696e55     	<unknown>
   10918: 5365646f     	<unknown>
   1091c: 6e697274     	uabdl2	v20.4s, v19.8h, v9.8h
   10920: 6e654c67     	uqshl	v7.8h, v3.8h, v5.8h
   10924: 29687467     	ldp	w7, w29, [x3, #-0xc0]
   10928: 31202b20     	adds	w0, w25, #0x80a
   1092c: 3d3c2029     	str	b9, [x1, #0xf08]
   10930: 675f2820     	<unknown>
   10934: 5f646350     	<unknown>
   10938: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   1093c: 42744164     	<unknown>
   10940: 646c6975     	<unknown>
   10944: 6463505f     	<unknown>
   10948: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   1094c: 556d756d     	<unknown>
   10950: 6f63696e     	umlsl2	v14.4s, v11.8h, v3.h[6]
   10954: 74536564     	<unknown>
   10958: 676e6972     	<unknown>
   1095c: 676e654c     	<unknown>
   10960: 29296874     	stp	w20, w26, [x3, #-0xb8]
   10964: 73412800     	<unknown>
   10968: 53696963     	<unknown>
   1096c: 4c6e7274     	<unknown>
   10970: 20536e65     	<unknown>
   10974: 726f4628     	<unknown>
   10978: 2c74616d     	ldnp	s13, s24, [x11, #-0x60]
   1097c: 675f2820     	<unknown>
   10980: 5f646350     	<unknown>
   10984: 65786946     	fnmls	z6.h, p2/m, z10.h, z24.h
   10988: 42744164     	<unknown>
   1098c: 646c6975     	<unknown>
   10990: 6463505f     	<unknown>
   10994: 6978614d     	ldpsw	x13, x24, [x10, #-0x40]
   10998: 416d756d     	<unknown>
   1099c: 69696373     	ldpsw	x19, x24, [x27, #-0xb8]
   109a0: 69727453     	ldpsw	x19, x29, [x2, #-0x70]
   109a4: 654c676e     	fcmeq	p14.h, p1/z, z27.h, z12.h
   109a8: 6874676e     	<unknown>
   109ac: 202b2029     	<unknown>
   109b0: 3c202931     	<unknown>
   109b4: 5f28203d     	<unknown>
   109b8: 64635067     	<unknown>
   109bc: 7869465f     	<unknown>
   109c0: 74416465     	<unknown>
   109c4: 6c697542     	ldnp	d2, d29, [x10, #-0x170]
   109c8: 63505f64     	<unknown>
   109cc: 78614d64     	<unknown>
   109d0: 6d756d69     	ldp	d9, d27, [x11, #-0xb0]
   109d4: 69637341     	ldpsw	x1, x28, [x26, #-0xe8]
   109d8: 72745369     	<unknown>
   109dc: 4c676e69     	<unknown>
   109e0: 74676e65     	<unknown>
   109e4: 00292968     	<unknown>
   109e8: 6c756e3c     	ldnp	d28, d27, [x17, #-0xb0]
   109ec: 7473206c     	<unknown>
   109f0: 676e6972     	<unknown>
   109f4: 6e3c003e     	uaddl2	v30.8h, v1.16b, v28.16b
   109f8: 206c6c75     	<unknown>
   109fc: 64697567     	<unknown>
   10a00: 3025003e     	adr	x30, 0x5aa05
   10a04: 252d7838     	<unknown>
   10a08: 2d783430     	ldp	s16, s13, [x1, #-0x40]
   10a0c: 78343025     	ldseth	w20, w5, [x1]
   10a10: 3230252d     	orr	w13, w9, #0x3ff0000
   10a14: 32302578     	orr	w24, w11, #0x3ff0000
   10a18: 30252d78     	adr	x24, 0x5afc5
   10a1c: 30257832     	adr	x18, 0x5b921
   10a20: 30257832     	adr	x18, 0x5b925
   10a24: 30257832     	adr	x18, 0x5b929
   10a28: 30257832     	adr	x18, 0x5b92d
   10a2c: 30257832     	adr	x18, 0x5b931
   10a30: 3c007832     	<unknown>
   10a34: 6c6c756e     	ldnp	d14, d29, [x11, #-0x140]
   10a38: 6d697420     	ldp	d0, d29, [x1, #-0x170]
   10a3c: 25003e65     	cmplt	p5.b, p7/z, z19.b, #0x0
   10a40: 2f643230     	fcmla	v16.4h, v17.4h, v4.h[1], #90
   10a44: 64323025     	<unknown>
   10a48: 3430252f     	cbz	w15, 0x70eec
   10a4c: 25202064     	<unknown>
   10a50: 3a643230     	<unknown>
   10a54: 64323025     	<unknown>
   10a58: 38302500     	<unknown>
   10a5c: 0a0d0058     	and	w24, w2, w13
   10a60: 43000d00     	<unknown>
   10a64: 4d79706f     	<unknown>
   10a68: 72576d65     	<unknown>
   10a6c: 65707061     	fnmls	z1.h, p4/m, z3.h, z16.h
   10a70: 00632e72     	<unknown>
   10a74: 6e654c28     	uqshl	v8.8h, v1.8h, v5.8h
   10a78: 20687467     	<unknown>
   10a7c: 2931202d     	stp	w13, w8, [x1, #-0x78]
   10a80: 203d3c20     	<unknown>
   10a84: 46783028     	<unknown>
   10a88: 46464646     	<unknown>
   10a8c: 46464646     	<unknown>
   10a90: 46464646     	<unknown>
   10a94: 55464646     	<unknown>
   10a98: 2d204c4c     	stp	s12, s19, [x2, #-0x100]
   10a9c: 49552820     	<unknown>
   10aa0: 294e544e     	ldp	w14, w21, [x2, #0x70]
   10aa4: 74736544     	<unknown>
   10aa8: 74616e69     	<unknown>
   10aac: 426e6f69     	<unknown>
   10ab0: 65666675     	fnmls	z21.h, p1/m, z19.h, z6.h
   10ab4: 28002972     	stnp	w18, w10, [x11]
   10ab8: 676e654c     	<unknown>
   10abc: 2d206874     	stp	s20, s26, [x3, #-0x100]
   10ac0: 20293120     	<unknown>
   10ac4: 28203d3c     	stnp	w28, w15, [x9, #-0x100]
   10ac8: 46467830     	<unknown>
   10acc: 46464646     	<unknown>
   10ad0: 46464646     	<unknown>
   10ad4: 46464646     	<unknown>
   10ad8: 4c554646     	<unknown>
   10adc: 202d204c     	<unknown>
   10ae0: 4e495528     	<unknown>
   10ae4: 53294e54     	<unknown>
   10ae8: 6372756f     	<unknown>
   10aec: 66754265     	<unknown>
   10af0: 29726566     	ldp	w6, w25, [x11, #-0x70]
   10af4: 72655300     	<unknown>
   10af8: 506c6169     	adr	x9, 0xe9726
   10afc: 2074726f     	<unknown>
   10b00: 0062694c     	<unknown>
   10b04: 65726f43     	fnmls	z3.h, p3/m, z26.h, z18.h
   10b08: 6c6f6f50     	ldnp	d16, d27, [x26, #-0x110]
   10b0c: 4300632e     	<unknown>
   10b10: 4d65726f     	<unknown>
   10b14: 78657475     	<unknown>
   10b18: 4300632e     	<unknown>
   10b1c: 5765726f     	<unknown>
   10b20: 516b726f     	sub	w15, w19, #0xadc, lsl #12 // =0xadc000
   10b24: 65756575     	fnmls	z21.h, p1/m, z11.h, z21.h
   10b28: 4300632e     	<unknown>
   10b2c: 5465726f     	b.nv	0xdb978
   10b30: 6d45534c     	ldp	d12, d20, [x26, #0x50]
   10b34: 00632e75     	<unknown>
   10b38: 65726f43     	fnmls	z3.h, p3/m, z26.h, z18.h
   10b3c: 4d535250     	<unknown>
   10b40: 7473694c     	<unknown>
   10b44: 4d00632e     	st3	{ v14.h, v15.h, v16.h }[4], [x25]
   10b48: 6c75646f     	ldnp	d15, d25, [x3, #-0xb0]
   10b4c: 61632065     	<unknown>
   10b50: 746f6e6e     	<unknown>
   10b54: 2d657220     	ldp	s0, s28, [x17, #-0xd8]
   10b58: 74696e69     	<unknown>
   10b5c: 696c6169     	ldpsw	x9, x24, [x11, #-0xa0]
   10b60: 4420657a     	<unknown>
   10b64: 6d204c41     	stp	d1, d19, [x2, #-0x200]
   10b68: 6c75646f     	ldnp	d15, d25, [x3, #-0xb0]
   10b6c: 6e652065     	usubl2	v5.4s, v3.8h, v5.8h
   10b70: 6f726976     	umlsl2	v22.4s, v11.8h, v2.h[7]
   10b74: 6e656d6e     	umin	v14.8h, v11.8h, v5.8h
   10b78: 44000a74     	<unknown>
   10b7c: 6f4d4c41     	<unknown>
   10b80: 766e4564     	<unknown>
   10b84: 7000632e     	adr	x14, 0x117eb
   10b88: 6d467a73     	ldp	d19, d30, [x19, #0x60]
   10b8c: 45210074     	<unknown>
   10b90: 455f4946     	uaddwb	z6.h, z10.h, z31.b
   10b94: 524f5252     	<unknown>
   10b98: 74732820     	<unknown>
   10b9c: 73757461     	<unknown>
   10ba0: 70670029     	adr	x9, 0xdeba7
   10ba4: 534c4144     	<unknown>
   10ba8: 6e495359     	<unknown>
   10bac: 6e467469     	<unknown>
   10bb0: 72745063     	<unknown>
		...

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8FE606A333
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UcQ7rFJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8seEYzv31oLRE2taijE2g6IKko4hoBA9XsNWltSAEIo=; b=UcQ7rFJCIOztrQDgWu7PIj398A
	mLCZqcTL5G7U7ZSmMLBf6cP+lF6qAr5WwKf5T5EEUtFytiqpW1im2SI3mRf6+Gt0UUXlbhRQDdx5P
	oT7kPa8SI5qDAKgS3VI9lXsH6NBCLVTNoIdfQ9z1+PeCCPyy7Sd/wfq+lzBPj98Qqk5wptM77PI7W
	JiCf5BCK1m5XQuQbLBY7V08k7j6QUkebab0rHnAdcWZyb5ZMhqOORQ9NA80DKz0kdkYJjhaKUgCrk
	GaDE9J+z+kGOHLR/SQoPKmOn1mGrFOZUhaazRIqCFkFTz2CJVrZyL39kAhl9HJkEa495ROnplbSb4
	xtTy60mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjk-0000000Cgvr-27dr;
	Wed, 23 Dec 2026 07:26:12 +0000
Received: from mail-bjschn02on2071d.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::71d] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjh-0000000CgtG-0uhC
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 07:26:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=bB51ogjXxNlWGLr5kf77WylXqKmVb1EogJUQqOmUHTAohPgAyV8fZzP2EqeO7sRTfEwY3OeGffrfjUMKj3xiFAaZCoAdYqT8sVInqjNKG5vFcLSuIPJlFmmQ+Cok1gl3UIC2DFwa8OVdNMM+FsoObRzdsyG3xCTMtWPgxQynAa0JupcvlR91pzZohXcNobco1hbCWxinUfnf7/KOkTu6qfH5Idgn+cqPlUgW5VBivRKjF+TfiXpFMqLlIK+TBwCWrtO7YlN4OOeG8gX+iC5xSDKr5eGGlR7CAZVWgGtw5ZQ4FXuUDvhfbHzOwpbk2sadfDeY4auFgfPWBrhwaHFM3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BBTQ7LaZXz9BDRbqUXv8f2efRp0kNgIfxV+GpgAG49M=;
 b=S1zXz3BFGsUNuAxAZoMO2v3WahjOjAPrIm1iDVBOOjJSSkutTNhyRAVdZzsz/PJuao195FPBJfOfs3LZdAhwCRmWTRzITaS+5h3vIKitjF2KUJn5LX2frGjXDd/y7Tc4/8hPYLLp7dp6plE7MaT8k16Hd1qaFs4eMYWEOD4Fbr+U38aZbTWGpMVmO6sRyQp+lcTWcLCw9Nk3u0JttXefmIiFSK8LWqd0rSuY3lcpa+V+AvaId/Wu72fTr7T5H/r19d1LP65J1d+b+HVkMTA01A5FeQ9Cmk/FIMVaMbvWV/4kDt971xb/wpIv4p3nRnpNb0lAeZCFBDyFycrIS4CGFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 07:25:43 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 07:25:43 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Chee Hong Ang <cheehong.ang@starfivetech.com>,
	Genevieve Chan <genevieve.chan@starfivetech.com>,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/4] platform: generic: starfive: Add JHB100 support
Date: Wed, 23 Dec 2026 15:25:00 +0800
Message-ID: <20261223072503.3004847-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223072503.3004847-1-joshua.yeong@starfivetech.com>
References: <20261223072503.3004847-1-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: BJSPR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::29) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_
X-MS-Office365-Filtering-Correlation-Id: a40c2145-37ae-42b2-cee7-08df60c5f460
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|52116014|23010399003|261009223027099003|10067099003|18002099003|22082099003|3023799007|261022115727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|56012099006|38350700014;
X-Microsoft-Antispam-Message-Info: snzei5hWCB5/lhqTjcJs+if0EMKxDcCzyt1LuPLE9vTmSZ5UJcMdyLvfxOVe7Nk3COZZNFZMmq/tpz0XClC5lDPJc6tPMzPmprwhag/MHn4IBDmiEotsKgsBBjhPDz62sl/tmMGTr8+OJe21nZ/vDI6OyTYFWsrx5NvF+ONOXMF7T2KDXHRb/noUc+KC8qfF7PvoDJf2yK1EdAlRRIFkStSkRu1NraXKlcGwKVaqUP1J3pVq36jTvrqMP9uYem07wh5xUUYavBbYJFcxa2PN8K6N4Fn1XCP4BYZnObhIIOX6JhFFn1BOdTuZHibeUarQ3J4BE5cgOjKUbdHgO1P8cc7GbzFggQ/j60E9n8UYr/NLae+9aXUQCKeUTrQGnvPLzV3RuadmsQXOfs2+RBLw5UqTx8SjAgXxEqSZVZvQ1iEx6W/ZuPRPA3oEUstkZgI+kL9Xxg8Sb7Hm9YieOKuapQi7cLTmCx/G3uzqGybhb+puKTF1QlZ80Rurv2fqSFDrIrsBxTfsqMrGlC7glWykRG7csnKANgbMoHIp4C445uZTLIlUmPv6rdYcTjEznC5H
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(52116014)(23010399003)(261009223027099003)(10067099003)(18002099003)(22082099003)(3023799007)(261022115727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ngn/IlJxNrYJZar7mqqDoLFoJRUscQyAUaoQn2LCGCozd/Gw4jJAoZ8dyvcG?=
 =?us-ascii?Q?EdvZwqNDUkaMGItdwsEq/YgcbvyhHHUec5TQunK0usKEbhQlmxpuhX2KYwfZ?=
 =?us-ascii?Q?NUSHMhqee0Kt3TH6ZC/lf0WDhzhWnP39IHtHl8wKkXwrJoB9tUgQYKieyGoZ?=
 =?us-ascii?Q?mA8ftTdNnvuj6c8Dgeo69ch3H+/fxujV2elCxLV6nM6CqT78eLJVvQsxp1A3?=
 =?us-ascii?Q?jpAdl7lys3GrIZSFlRpAj34oxBfZRi7+kjRd8VndVrbvzOg5/UNX/Bjg05Cu?=
 =?us-ascii?Q?8PZr0EaQbHpgJ2enpeHlmTVbYWKtSgEyHexpxTWe+DHluz5b0RZldcsLjh3k?=
 =?us-ascii?Q?gU95eBEtbvdPxAt2sIXrYRk2UQxJKuVikCuyzsQEa9kxplK5t8dlbmyk17X1?=
 =?us-ascii?Q?98XU7NxZLGIZeJv6EgxMFSxjGKtZg0Y9Aus/5omiZGNNLlPqvOwrOKWP+Lx+?=
 =?us-ascii?Q?+c32i6YiMXlc7fXdG2ONp19s2PRweVb9M3uqlO428tXVXxIskQxRI4xieGxv?=
 =?us-ascii?Q?5KvedAilnEcFMkJCATYnkoMECtNrwymk7IKo0HQpxTcTq7bjed/lTomYAHoY?=
 =?us-ascii?Q?gUlG0+tfY+0vgPlJ2ALrtIPKa8goOl7OwyV63l2tdUIIPAbfbM/6a9RiNnpP?=
 =?us-ascii?Q?obmyHx3D9goeJ0gHHNGPhwmAYsMjBTJG0MrCj8B4bHslMYhgfUIP+DmdHWth?=
 =?us-ascii?Q?JbdKOv6n85mBpRcIEs5n+amI4sROq6w/qcc2gq1bwnWeG7PBaT5kfBEXkMyd?=
 =?us-ascii?Q?B0FIb/sKxPEDHvR92FJ/qnUcD/VYh3xFlhVo3YQLsxwHXtrr/Xv4VAliYH6N?=
 =?us-ascii?Q?vAUyJTK9AIXqP124ZtegR/j6GNHUscuNic3RrkcMzsCFVmECCpK+KC4CuIfM?=
 =?us-ascii?Q?biFMUEYqVhRmY8ucwtekOUpBzk1cyWrR179mSYX5p5IW66V8fGNvcQXuksOv?=
 =?us-ascii?Q?XVhSLVLpHGzo+kWxHh1Msqh+ZpOS2DfbAfhYOavpLtRlGYIT2yIO98RYO3Op?=
 =?us-ascii?Q?SJMIpLXziGX7qXhvI7Pp2QPUZoW96cKz83jF6FeehI+4I9u6K6C/OCGnQD8T?=
 =?us-ascii?Q?OHx+HEHyKl2km2i2PlwoJh/CAkHxwKoYKT5xQ4qCSvoAqCHT6iCSy0K1c+LV?=
 =?us-ascii?Q?uDSBElGahTupwX/2k5zLQ8wxncv7Z9TtqjflYfcE9Ic2XbYzkid0tjiUZjrr?=
 =?us-ascii?Q?3wAyPMdwbXfFamoKFX0XHeNTgu9rbBQbD+JM/YZiYAYPq1lUj5mazx3YKkBH?=
 =?us-ascii?Q?bfu9FcH8Iby+QjdCGWhpSGQoHLxZDMH/7zgBOjW/kvgLZ9MH0WROpAEqd+tK?=
 =?us-ascii?Q?bxdwFSONmjb62xMoLJWixgBbr3n6/ak47/KcFVk58NVJ1dC4GQ94XPGQg850?=
 =?us-ascii?Q?TKi5nXrki5GoBlKHGjRXmU7qGPEXDGrm/t7sz9FdqJ5+UsACObrUNyQLVrda?=
 =?us-ascii?Q?XnqeLKjLCjQn5LYabfK8YTLyyXOVN5HGvvygf6YltDjcL+U3B67MxG2ZkJhO?=
 =?us-ascii?Q?ndtC9685OKXA7mzyI8wL6ShLExUhs+HbmLl1eUd8l81/eWTfXVsRdtjy7XLT?=
 =?us-ascii?Q?kFwqT7opsEiYh139YHSc1I2coT9lMbkyYKBctVEr8WbEdvq4t3iyvXd+6/e0?=
 =?us-ascii?Q?onaKY+lh/LMqtxzZzwNZLjoM2brvtWrxtv2nq5HlbzPQ8JzQNuMD3MilIMpR?=
 =?us-ascii?Q?xy73pBXR/bDMvh3otPRdggBcckKVqd4wWRGdMtEW+goDR3oUTZ2FPI1CSgAk?=
 =?us-ascii?Q?ZP4AQJAnZuW/mvlsMPIW9VGXIzFdoJ0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a40c2145-37ae-42b2-cee7-08df60c5f460
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:25:43.6868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S6VTGdSrABkLp/WWTS8WCLnwgx0PjfZmhfssRT8yzLwxvcrDNOofxci9ZKAmCqaIxEGmEIYFEYe3qvvSWPkkmPiJagLi+RM2LODqUnisG+U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0535
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_232609_268756_B0B2A5ED 
X-CRM114-Status: GOOD (  16.54  )
X-Spam-Score: -1.9 (-)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chee Hong Ang <cheehong.ang@starfivetech.com>

Add the StarFive JHB100, a quad-core 64-bit RISC-V BMC SoC.

Its harts report the H extension in misa but do not support it, so hide
the extension from OpenSBI and from the next stage.

Signed-off-by: Chee Hong Ang <cheehong.ang@starfivetech.com>
Signed-off-by: Genevieve Chan <genevieve.chan@starfivetech.com>
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 docs/platform/generic.md             |  2 ++
 docs/platform/starfive-jhb100.md     | 21 +++++++++++++
 platform/generic/Kconfig             |  4 +++
 platform/generic/configs/defconfig   |  1 +
 platform/generic/starfive/jhb100.c   | 46 ++++++++++++++++++++++++++++
 platform/generic/starfive/objects.mk |  5 +++
 6 files changed, 79 insertions(+)
 create mode 100644 docs/platform/starfive-jhb100.md
 create mode 100644 platform/generic/starfive/jhb100.c

diff --git a/docs/platform/generic.md b/docs/platform/generic.md
index 760152a0..6b9a4c06 100644
--- a/docs/platform/generic.md
+++ b/docs/platform/generic.md
@@ -46,6 +46,7 @@ RISC-V Platforms Using Generic Platform
 * **Shakti C-class SoC Platform** (*[shakti_cclass.md]*)
 * **SiFive HiFive Unleashed** (*[sifive_fu540.md]*)
 * **Spike** (*[spike.md]*)
+* **StarFive JHB100 SoC** (*[starfive-jhb100.md]*)
 * **T-HEAD C9xx series Processors** (*[thead-c9xx.md]*)
 * **Tenstorrent Atlantis Platform** (*[tt-atlantis.md]*)
 * **OpenPiton FPGA SoC** (*[fpga-openpiton.md]*)
@@ -58,6 +59,7 @@ RISC-V Platforms Using Generic Platform
 [shakti_cclass.md]: shakti_cclass.md
 [sifive_fu540.md]: sifive_fu540.md
 [spike.md]: spike.md
+[starfive-jhb100.md]: starfive-jhb100.md
 [thead-c9xx.md]: thead-c9xx.md
 [tt-atlantis.md]: tt-atlantis.md
 [fpga-openpiton.md]: fpga-openpiton.md
diff --git a/docs/platform/starfive-jhb100.md b/docs/platform/starfive-jhb100.md
new file mode 100644
index 00000000..fb0f8922
--- /dev/null
+++ b/docs/platform/starfive-jhb100.md
@@ -0,0 +1,21 @@
+StarFive JHB100 SoC Platform
+============================
+
+The JHB100 is a quad-core 64-bit RISC-V BMC SoC from StarFive. A system
+control processor (SCP) manages power and reset, and OpenSBI talks to it with
+the RISC-V Platform Management Interface (RPMI).
+
+To build the platform-specific library and firmware images, provide the
+*PLATFORM=generic* parameter to the top level `make` command.
+
+Platform Options
+----------------
+
+The *StarFive JHB100* platform does not have any platform-specific options.
+
+Building StarFive JHB100 Platform
+---------------------------------
+
+```
+make PLATFORM=generic
+```
diff --git a/platform/generic/Kconfig b/platform/generic/Kconfig
index f7ae5f0e..391759c3 100644
--- a/platform/generic/Kconfig
+++ b/platform/generic/Kconfig
@@ -96,6 +96,10 @@ config PLATFORM_STARFIVE_JH7110
 	bool "StarFive JH7110 support"
 	default n
 
+config PLATFORM_STARFIVE_JHB100
+	bool "StarFive JHB100 support"
+	default n
+
 config PLATFORM_TENSTORRENT_ATLANTIS
 	bool "Tenstorrent Atlantis support"
 	select CPU_TENSTORRENT_ASCALON
diff --git a/platform/generic/configs/defconfig b/platform/generic/configs/defconfig
index 52a5a432..45e27fcc 100644
--- a/platform/generic/configs/defconfig
+++ b/platform/generic/configs/defconfig
@@ -11,6 +11,7 @@ CONFIG_PLATFORM_SIFIVE_FU540=y
 CONFIG_PLATFORM_SIFIVE_FU740=y
 CONFIG_PLATFORM_SOPHGO_SG2042=y
 CONFIG_PLATFORM_STARFIVE_JH7110=y
+CONFIG_PLATFORM_STARFIVE_JHB100=y
 CONFIG_PLATFORM_TENSTORRENT_ATLANTIS=y
 CONFIG_PLATFORM_THEAD=y
 CONFIG_PLATFORM_MIPS_P8700_EYEQ7H=y
diff --git a/platform/generic/starfive/jhb100.c b/platform/generic/starfive/jhb100.c
new file mode 100644
index 00000000..da45cd12
--- /dev/null
+++ b/platform/generic/starfive/jhb100.c
@@ -0,0 +1,46 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 StarFive
+ *
+ * Authors:
+ *   Chee Hong Ang <cheehong.ang@starfivetech.com>
+ *   Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <platform_override.h>
+#include <sbi/riscv_asm.h>
+#include <sbi/sbi_bitops.h>
+
+/*
+ * misa announces the H extension, but the JHB100 does not support it. Hide
+ * it before OpenSBI looks for it, and replace the trap handler that the entry
+ * code has installed, because that one uses the CSRs of the extension.
+ */
+static int starfive_jhb100_nascent_init(void)
+{
+	extern void _trap_handler(void);
+
+	csr_write(CSR_MTVEC, (ulong)&_trap_handler);
+	csr_clear(CSR_MISA, BIT('H' - 'A'));
+
+	return generic_nascent_init();
+}
+
+static int starfive_jhb100_platform_init(const void *fdt, int nodeoff,
+					 const struct fdt_match *match)
+{
+	generic_platform_ops.nascent_init = starfive_jhb100_nascent_init;
+
+	return 0;
+}
+
+static const struct fdt_match starfive_jhb100_match[] = {
+	{ .compatible = "starfive,jhb100" },
+	{ },
+};
+
+const struct fdt_driver starfive_jhb100 = {
+	.match_table = starfive_jhb100_match,
+	.init = starfive_jhb100_platform_init,
+};
diff --git a/platform/generic/starfive/objects.mk b/platform/generic/starfive/objects.mk
index 0b900fb6..ca1942de 100644
--- a/platform/generic/starfive/objects.mk
+++ b/platform/generic/starfive/objects.mk
@@ -4,3 +4,8 @@
 
 carray-platform_override_modules-$(CONFIG_PLATFORM_STARFIVE_JH7110) += starfive_jh7110
 platform-objs-$(CONFIG_PLATFORM_STARFIVE_JH7110) += starfive/jh7110.o
+
+ifeq ($(PLATFORM_RISCV_XLEN), 64)
+carray-platform_override_modules-$(CONFIG_PLATFORM_STARFIVE_JHB100) += starfive_jhb100
+platform-objs-$(CONFIG_PLATFORM_STARFIVE_JHB100) += starfive/jhb100.o
+endif
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

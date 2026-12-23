Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6001606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VgkHkhHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pzmrGjRpb/z+zdj7eiFP85vN7DGCw/cdnLQmtNJWp3U=; b=VgkHkhHNj2JOEyzoWRKc1tLVip
	HNuPrR9juZ4wKIG4Zn/QBWrvzo3/3fQha5D+Ra4zzPNSWtH05YdqOwXGFu8ftt/8XQ5LmeS6pBYmm
	eDaZHFLSzrV8bOR/nVQ5K3p+vVtjowiiGlrI4G+5WSL8IGRM99zur0Un55GOVfs8R8q7/DiLM0xbh
	YjvfyjBRrvX1NM4iumyx/ZRq+J4NyuBroeT2CX3OvBGcfS/ifm4Ome/027HaZVy+Y07Wydn83OgMo
	18Mm6J4L1/th9HTMmIU6vKLaSp3z5bBwRMFSef2dJFuLpMAgXbvbUyPigftka7dSCskeE2TUzMOHU
	ZF6so0uQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjm-0000000CgxM-43mv;
	Wed, 23 Dec 2026 07:26:14 +0000
Received: from mail-sh0chn02on2071a.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::71a] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjj-0000000Cgu7-0NYR
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 07:26:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=gsYz+Cs8eA/Y+QU97QZmwP/IoqkI30BV+imuAYnpEHBFtL0xYh4QzZeTnvFmduDN3fnged1tRlQl9rGWK3rxs65PaRYZxNzYs0PgXi7ke9bliur4+4Somj6b3xXVW4WI2NL7ZaxIucm2WRLznE5k/XaTedAPsw3gsWlb278m9dTa6vZ2n8c18P2GeUNuuHMFPdtc2Wyud8o1pHgvaIZgbMJIIbQ+TDABBWJwNeK/Mq9Kq11lJCB84wfjv1Y9fv1Qo/IdxKNCDuCuEQdW4qtSRH87wxNL4RnNuk34c2QG5j7l3G+2IpH1O47Wgpx+2Qe/pnJvPQbuesPaL3anIIdymA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g7c3HHSXmIaeXtHMDlyTbIrCXRH/Ajq1cpnnZo8bkQo=;
 b=IPRvpRCUlQZ/yo3+TuU25Ufci6xm1K0Qd6f0WQOpZTQtQbQWyvyw41iDxa5aQoWgUEdQfjHsC7pFSd8wK/PH3A7tIGrw+Ach4qd8K2nIon59udpStzUXQVFBz4SwMuiDxtDWVCietQLZhViFTdQI2s4HWAEQfGp+DtlAYRfpN2uqGEXIoY234eEQ7VchxPByiHiJ+7i6T87qspeoao4wSKcwhGsC1YrJDNXiVQkeUiqaBiQOSoqOY4ayPnpOec9fMox+YL8/8Sh0EFO7GxhpI1pSCA6gPghg3EAmL2qO6Bqt5kfdH8Gxs8RlvWQHfkAyPoQJoMLcAdjDbILWYdJNFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0552.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 07:25:46 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 07:25:46 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	John Chew <yuinyee.chew@starfivetech.com>,
	Chee Hong Ang <cheehong.ang@starfivetech.com>,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 3/4] lib: utils/hsm: Add StarFive JHB100 HSM driver
Date: Wed, 23 Dec 2026 15:25:02 +0800
Message-ID: <20261223072503.3004847-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223072503.3004847-1-joshua.yeong@starfivetech.com>
References: <20261223072503.3004847-1-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: BJSPR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:c::29) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0552:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f685689-0214-46bb-6eb1-08df60c5f5f5
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|376014|10067099003|6133799003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|5023799004|56012099006|38350700014|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: nPGMB4vbYClvzxO17cYA5Px6pqvLjPZDCn5Utt5lFkDGLJ61aHHiPdeKQObJkOS/KcCSwOZpRsubqD6DNIXkeSPrpGBTm0rEfurIQHbTAtGOhP+4WPnGmBAMp90WAoJwafPzOHzNhnULTuCDZhkwjLP19f1nm60ChElc6DXl9Bs6x+oRK/ax3UeDrlcrkvHRADTm3LJWW0MWEEMlZmpFk2ev2STun45RgAulFthfZLXdS6ql+Syeaw6jkTNbQZ2U3YLKAK0ZQmgp3qxXzBfjLjgMF2RqjCZpj3hbmO9/iNP+0mkCLEdIThYeQRRlTJpvbhLTEX1HgQMVE8+Nkxr6ccVd9YwbZyVOi9/iBrMmida5bddnKQJlYnRgDKwJM5eMD7I8JQ1+d/EELeB8S/9j892V51OaWeLtWjim35UvOTHB8/BBkbnbqXF3TVUROujI5wInhzaLi8a2km7d/7WEiVTZn5qZ7Besy7rQbHtt5w9eHrF7ZgObZHcBnClJnb3s+q5bdd1V+QlpN5JVZOHp3DwNolNhGAtYHRINd+I3Z6DhB71T2/Kh7LtXjHwse7l4
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(376014)(10067099003)(6133799003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(5023799004)(56012099006)(38350700014)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2hHISEBkpCxFIilsIOune41nben5aXAmlbS14CjAd4Gb7vCFgJKe4NuducV5?=
 =?us-ascii?Q?LixwrREmyI61efwuyNyZVow7k29OBYJvqkCF52budqoausB8YnivHR4JMmCE?=
 =?us-ascii?Q?XNIakLoBeuVtmpGrJHYbbhdql7BXV1Ww0Eur7SqOgXMZsYl68EzPvoC+0Azp?=
 =?us-ascii?Q?+cYlKbzN9UxWbJSbGpPN8350+W+NnPUCPCBFWttT3UC39mzyz8hPOUgCoVx1?=
 =?us-ascii?Q?xerX7pkIefZIY72vrsFcB5dl/1rskCDcyAYarP5qbtuORk/sVPaxWN91wzir?=
 =?us-ascii?Q?7CCEGzMNibnGmDy5jeAtWdioG6vUHiXpK662K9HL38asFPYJY5W83klkR6in?=
 =?us-ascii?Q?u/pM3asLe9W2nU2avnPa6puFYBJTI0gMogyeqoqwFjltpRrl9Rbcijr4wG35?=
 =?us-ascii?Q?83aklfaTeNlPdfY8beox2NXRzhpafu9vBvjJKIor8SnkGjB5iZXhycZdURCt?=
 =?us-ascii?Q?06Utl+6IRgfvnq9yMwlt50wIzpPNJhOfe88vbZwfZayY6I0JY9QxEUfrUXtM?=
 =?us-ascii?Q?77AXcTqvXTpyh2dIbzZES/1vMIF9fohZDYIMFJymMZGGdjrVI+L5ZpM9Mmef?=
 =?us-ascii?Q?0dvI4OqxY5jlgYrIHhizijADrfGP+YpygmcxYTFyvgK9qYmZ9VfZilmlYQjJ?=
 =?us-ascii?Q?yfBMOKRd2bvqQm9GHDT+QqmcfrWN7O3gkL81BaWjrWRdjJtiXVt3VN+0aR/Y?=
 =?us-ascii?Q?uw5tHiacrFWbD3bMVEKI321txuZ+0dlhdJ9H81sLeE6QCb4cPFg0QdTdXnDN?=
 =?us-ascii?Q?+Wyrr8rS1bTSeR+0zbnPGxfRziyzWs7VgF5EVSGKMyqjrEJn/X7F9r/1iP3F?=
 =?us-ascii?Q?poVgsEVSXBDNjtJBW216RaSqDz5otOuQGBHKtZzPFN6xNZacCzalU/KlenyG?=
 =?us-ascii?Q?2SO3tJOSW6p78sQmh1wWRPo5QjGC6zjd2MT3GeszDT5WwRcwgD6rZv4gskVD?=
 =?us-ascii?Q?IWmj+WP8fIRQupBP0PecyLvQJhO2iEf6e7vJ6IWKBXlyCWv8VLFhPI2gYhQJ?=
 =?us-ascii?Q?F5RZa9T62t1+LUuJJIEmPrE96jbPPWpqX4z5iDPcf002SUMsmAwC+iEUSZVH?=
 =?us-ascii?Q?INFbTj0SJizUx3HnbW4IfT7QiJklZ361g+zU2Nyoh7u3vMs8dZRq+JIiYPdz?=
 =?us-ascii?Q?UbEfBtesh/U8+4yb2mRHakD4CZNQlwauF9rMduvoXrzb3eS2Tvf41bn5WdCq?=
 =?us-ascii?Q?g2mkMJEh3HfXcjzeBKmLorjJ59AeoLQMhPq2DXghJf+ytVnU55mdzjf8KGKz?=
 =?us-ascii?Q?TGGN3KA5AiEUbN9jNvYeFJLQSz0pySxNC+P1jBbsTR5yIrMIIcHD+lHiyaQ1?=
 =?us-ascii?Q?ssRyBeT66YyB5lioKTVZ6BInnw9BjWMyHDiBUPCVdkiFpoSssbrfzOJh4NUq?=
 =?us-ascii?Q?IaDje75/VBj1NGpjudUHRER912Q6qwPsv/qRToukalIdxhv+l/QYXRXj4X1I?=
 =?us-ascii?Q?Kl4gi2hZRUi9fqVn+N0c8WHQVZv3S64YHAt8Do0RXeJsZ+12WgAC8lBMEauU?=
 =?us-ascii?Q?7PfA+FWVCI02OURZvRWEDjwFyu9hUKeZ0UMH9W2bJ5uZnRdIgmUBydvSvYBc?=
 =?us-ascii?Q?2IzQ6FoEiwTB2W0GZAwgdyYjcuFNa/bZ2vTsMIsIfIM75abvn4vYoutxMJq7?=
 =?us-ascii?Q?n2YT+jsHF/6njcNoCRJQIQ4WDMIYjudzVNORd4Jklc3qywsmrcZMjDlDcF2p?=
 =?us-ascii?Q?7bd+qw2mDYpgD+I6wb1nAYkisxuqsyjKW65UAESOWihf9MYN18EE+vMTpHA6?=
 =?us-ascii?Q?ynEDbElgr76CGxijKqDzkq94MbI2LBc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f685689-0214-46bb-6eb1-08df60c5f5f5
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:25:46.4374
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zmMZaU91DLJeBcBFlpuAyP/9Poa3y0tOWyJAh9tviBUyfuwJBv6XTYXj0P0Zc0AXPeNu0/A1ZShw71zGVaMOESna6UkaTh6iX7w1avB+NAs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0552
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_232611_296295_97C3DA8D 
X-CRM114-Status: GOOD (  17.70  )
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

From: John Chew <yuinyee.chew@starfivetech.com>

The SCP of the JHB100 starts and stops harts through the RPMI HSM service
group. The generic RPMI driver is not enough here: a hart also has to set
its power control register before it can power down, and a hart that is
disabled by a strap must not be started.

Signed-off-by: John Chew <yuinyee.chew@starfivetech.com>
Signed-off-by: Chee Hong Ang <cheehong.ang@starfivetech.com>
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 docs/platform/starfive-jhb100.md        |  17 +++
 lib/utils/hsm/Kconfig                   |   5 +
 lib/utils/hsm/fdt_hsm_starfive_jhb100.c | 137 ++++++++++++++++++++++++
 lib/utils/hsm/objects.mk                |   3 +
 platform/generic/configs/defconfig      |   1 +
 5 files changed, 163 insertions(+)
 create mode 100644 lib/utils/hsm/fdt_hsm_starfive_jhb100.c

diff --git a/docs/platform/starfive-jhb100.md b/docs/platform/starfive-jhb100.md
index fb0f8922..b35c5d41 100644
--- a/docs/platform/starfive-jhb100.md
+++ b/docs/platform/starfive-jhb100.md
@@ -19,3 +19,20 @@ Building StarFive JHB100 Platform
 ```
 make PLATFORM=generic
 ```
+
+Device Tree Nodes
+-----------------
+
+OpenSBI finds the services of the SCP through the following device tree nodes.
+The phandle *rpmi* is the RPMI mailbox, a node with the compatible string
+*"riscv,rpmi-shmem-mbox"*.
+
+HART state management, with the power control registers of the HARTs:
+
+```
+	hsm@a200000 {
+		compatible = "starfive,jhb100-rpmi-hsm";
+		reg = <0x0 0x0a200000 0x0 0x4000>;
+		mboxes = <&rpmi 0x5>;
+	};
+```
diff --git a/lib/utils/hsm/Kconfig b/lib/utils/hsm/Kconfig
index 1dfb243e..0435ee7e 100644
--- a/lib/utils/hsm/Kconfig
+++ b/lib/utils/hsm/Kconfig
@@ -27,6 +27,11 @@ config FDT_HSM_SPACEMIT
 	bool "FDT SPACEMIT HSM driver"
 	default n
 
+config FDT_HSM_STARFIVE_JHB100
+	bool "FDT StarFive JHB100 HSM driver"
+	depends on FDT_MAILBOX && RPMI_MAILBOX
+	default n
+
 endif
 
 endmenu
diff --git a/lib/utils/hsm/fdt_hsm_starfive_jhb100.c b/lib/utils/hsm/fdt_hsm_starfive_jhb100.c
new file mode 100644
index 00000000..bf70b72e
--- /dev/null
+++ b/lib/utils/hsm/fdt_hsm_starfive_jhb100.c
@@ -0,0 +1,137 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 Starfive Technology International <www.starfivetech.com>
+ *
+ * Authors:
+ *   John Chew <yuinyee.chew@starfivetech.com>
+ *   Joshua Yeong <joshua.yeong@starfivetech.com>
+ */
+
+#include <sbi/riscv_asm.h>
+#include <sbi/riscv_barrier.h>
+#include <sbi/riscv_io.h>
+#include <sbi/sbi_bitops.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hsm.h>
+#include <sbi_utils/fdt/fdt_driver.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+#include <sbi_utils/mailbox/fdt_mailbox.h>
+#include <sbi_utils/mailbox/rpmi_mailbox.h>
+
+/* Power control of the calling HART, every HART sees its own registers */
+#define JHB100_PWRCTRL			0x0
+#define JHB100_PWRCTRL_POWER_DOWN	BIT(0)
+#define JHB100_PWRCTRL_RETENTION	BIT(1)
+
+/* Effective straps, with a bit for every HART that must stay off */
+#define JHB100_STRAP_STS6		0x1301a058UL
+#define JHB100_STRAP_STS6_HART_OFF(__h)	BIT(2 + (__h))
+
+static struct {
+	struct mbox_chan *chan;
+	void *pwrctrl;
+} jhb100_hsm;
+
+static int jhb100_hsm_power_down(void)
+{
+	void *reg = jhb100_hsm.pwrctrl + JHB100_PWRCTRL;
+	struct rpmi_hsm_hart_stop_resp resp;
+	struct rpmi_hsm_hart_stop_req req;
+	u32 val;
+	int rc;
+
+	val = readl(reg);
+	val &= ~(JHB100_PWRCTRL_POWER_DOWN | JHB100_PWRCTRL_RETENTION);
+	writel(val | JHB100_PWRCTRL_POWER_DOWN, reg);
+	readl(reg);
+
+	req.hartid = current_hartid();
+	rc = rpmi_normal_request_with_status(
+			jhb100_hsm.chan, RPMI_HSM_SRV_HART_STOP,
+			&req, rpmi_u32_count(req), rpmi_u32_count(req),
+			&resp, rpmi_u32_count(resp), rpmi_u32_count(resp));
+	if (rc) {
+		writel(val, reg);
+		return rc;
+	}
+
+	/* A pending interrupt would keep the HART from powering down */
+	csr_write(CSR_MIE, 0);
+	csr_write(CSR_MIP, 0);
+
+	return 0;
+}
+
+static int jhb100_hart_start(u32 hartid, ulong saddr)
+{
+	struct rpmi_hsm_hart_start_resp resp;
+	struct rpmi_hsm_hart_start_req req;
+
+	if (readl((void *)JHB100_STRAP_STS6) & JHB100_STRAP_STS6_HART_OFF(hartid))
+		return SBI_ENOTSUPP;
+
+	req.hartid = hartid;
+	req.start_addr_lo = saddr;
+	req.start_addr_hi = (u64)saddr >> 32;
+
+	return rpmi_normal_request_with_status(
+			jhb100_hsm.chan, RPMI_HSM_SRV_HART_START,
+			&req, rpmi_u32_count(req), rpmi_u32_count(req),
+			&resp, rpmi_u32_count(resp), rpmi_u32_count(resp));
+}
+
+static int jhb100_hart_stop(void)
+{
+	int rc;
+
+	rc = jhb100_hsm_power_down();
+	if (rc)
+		return rc;
+
+	/* Finish all accesses before the HART loses power */
+	mb();
+	wfi();
+
+	return SBI_EFAIL;
+}
+
+static const struct sbi_hsm_device jhb100_hsm_dev = {
+	.name		= "jhb100-rpmi-hsm",
+	.hart_start	= jhb100_hart_start,
+	.hart_stop	= jhb100_hart_stop,
+};
+
+static int jhb100_hsm_cold_init(const void *fdt, int nodeoff,
+				const struct fdt_match *match)
+{
+	u64 addr;
+	int rc;
+
+	rc = fdt_get_node_addr_size(fdt, nodeoff, 0, &addr, NULL);
+	if (rc)
+		return rc;
+
+	/*
+	 * If channel request failed then other end does not support
+	 * HSM service group so do nothing.
+	 */
+	rc = fdt_mailbox_request_chan(fdt, nodeoff, 0, &jhb100_hsm.chan);
+	if (rc)
+		return SBI_ENODEV;
+
+	jhb100_hsm.pwrctrl = (void *)(unsigned long)addr;
+	sbi_hsm_set_device(&jhb100_hsm_dev);
+
+	return 0;
+}
+
+static const struct fdt_match jhb100_hsm_match[] = {
+	{ .compatible = "starfive,jhb100-rpmi-hsm" },
+	{ },
+};
+
+const struct fdt_driver fdt_hsm_starfive_jhb100 = {
+	.match_table = jhb100_hsm_match,
+	.init = jhb100_hsm_cold_init,
+};
diff --git a/lib/utils/hsm/objects.mk b/lib/utils/hsm/objects.mk
index f76af03c..77b941b2 100644
--- a/lib/utils/hsm/objects.mk
+++ b/lib/utils/hsm/objects.mk
@@ -18,3 +18,6 @@ libsbiutils-objs-$(CONFIG_FDT_HSM_SPACEMIT) += hsm/fdt_hsm_spacemit.o
 
 carray-fdt_early_drivers-$(CONFIG_FDT_HSM_SIFIVE_TMC0) += fdt_hsm_sifive_tmc0
 libsbiutils-objs-$(CONFIG_FDT_HSM_SIFIVE_TMC0) += hsm/fdt_hsm_sifive_tmc0.o
+
+carray-fdt_early_drivers-$(CONFIG_FDT_HSM_STARFIVE_JHB100) += fdt_hsm_starfive_jhb100
+libsbiutils-objs-$(CONFIG_FDT_HSM_STARFIVE_JHB100) += hsm/fdt_hsm_starfive_jhb100.o
diff --git a/platform/generic/configs/defconfig b/platform/generic/configs/defconfig
index 45e27fcc..0093910f 100644
--- a/platform/generic/configs/defconfig
+++ b/platform/generic/configs/defconfig
@@ -33,6 +33,7 @@ CONFIG_FDT_HSM=y
 CONFIG_FDT_HSM_ANDES_ATCSMU=y
 CONFIG_FDT_HSM_RPMI=y
 CONFIG_FDT_HSM_SIFIVE_TMC0=y
+CONFIG_FDT_HSM_STARFIVE_JHB100=y
 CONFIG_FDT_I2C=y
 CONFIG_FDT_I2C_SIFIVE=y
 CONFIG_FDT_I2C_SPACEMIT=y
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

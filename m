Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029C6606A334
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cyQUoUqR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q0MzoJ0tmQ4jY1DlwL2gWTouFPzXQcQZfcE+qJsfWB4=; b=cyQUoUqRVoUtmUyGV9m9DnDc5D
	tIa2sclsHFMCOwTuABL7Z/F3KxA6YJyhA3XSF4E3EZzHEsln7y1CKz607J9JLAcHWjsv1KsBsU9h/
	uf2WfVOsIE0Gq0E1fciBKlsum33SBCH8tl/i8mfNqxvdNm9Yiht9fQlliRGyXkqww281rKQyw+lYN
	LkmK1WsdeaAYStyHbbBDiMTdjPAKMc7LurYPuxmMn3l4+V3e2XuXWRdTZBXTwfNM0qe/7+x2tlc5G
	QdIWD6rJpFd/rohv6szsaa6Fgl13aJ3T4g7GZLha8/hr7gyfvl3qGLBX032jTf7LcJ779/1wC1SJ3
	czzJ3EpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjn-0000000Cgxz-1FPk;
	Wed, 23 Dec 2026 07:26:15 +0000
Received: from mail-sh0chn02on2071a.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::71a] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjl-0000000Cgu7-1RdT
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 07:26:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VKKEcuD7wFdT709c2pis36bdktgeQfSvvWtOvgwqlU4Tm3iqhaDueVZccZ3fgmqryNzClcPTRVNm3HKFtvRyCUyskOp1THY6qivs56ixlTT98vxzXiKXfkdw3BSuFDxCw55cdYfnvuaFl1AWn8EO9fMRcF6wMgJ7vH8u+GtwS0I66beFDPwVBuTRllWaXmF7NUy+GqCdA28sXoZqNtltnE8zhmhSEghDJ/jS4DzhF4+XkI2hf1aWj8ZqkYmuUg96pmdp1BaJKT6XGeAvMFkvqWWH6eELxHnXgQmHESBZ2eF5hQA1BTvx4uFiMSHaW9RAvoiUcxvtqUXE6UfCSs51dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tq2i5h7Cw2O5e2JzBWBj7tKnK+DPkoNVjKNRfsRcAmo=;
 b=Yg/Dfc2WC6F79kCpPwTcVMQhrfACPr/T7wj7ZD6SwyKETiWfUxainnFA4428e7//mCpapkJTIC/xrHQEJUa2u31CxBgPeI/Ta1Kgz6Nzvh5m+uKrPFqjUWHOTga9DLMcOC6wvk3hWMjJBediDsiL/qdwcA8JQgGB9vROJV9quLwJH0o1ITowwzB9cCxdCxBMuFVy6r/KvYTOdE4LU1/VkaTXZo/JZ6bnvtxnnX0IVouVN0U9XIYX6q9CqYN77qskkaILGAUdFl6GKO79UAJWiX2wXLJ2frNTsZl4xmoxLdz6lIVlBDasUVDNZHV4YZWQ/wHHAtpgXd/QZBtK7Th66A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0552.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:13::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 07:25:47 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 07:25:47 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	John Chew <yuinyee.chew@starfivetech.com>,
	Chee Hong Ang <cheehong.ang@starfivetech.com>,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/4] lib: utils/reset: Add StarFive JHB100 system reset driver
Date: Wed, 23 Dec 2026 15:25:03 +0800
Message-ID: <20261223072503.3004847-5-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: 6a187cc2-0c32-4cde-7ba7-08df60c5f6bd
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|52116014|366016|1800799024|23010399003|376014|10067099003|13003099007|6133799003|261021123027099003|261028144727099003|261026140227099003|261021135927099003|261022105027099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003|5023799004|56012099006|38350700014|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: jjezgz0bq1QHbHIrzpSsptkjIzzUYSRCflxQ+xscq4XZgrFuu6lHSLiIayRAXAqi1pulLI7WYaAjwTw/xcgh5YA5GkdLRWaNXAOrVvV9/oN3GPVfuquVLL9w70XKxYv/3ZG0pZmTItUvBeWvPWd7PpnY19tJqCU54/GP1ZEfnxdTDL2sE6BEqvII8Dn0byqSkSj/1Aw+alP66gWu5nmPlBxO/LXVRxoAfPrhrxNn8g2kRAYc/fEQOf1f+jaEUFG1GRq0NmxA6XKS6093Qb1H9wtIANv0cCjjsyW2zcd/8S4JwygaPm+DxWrIQzn/6C7Z2a0wDHhpjbfCKG1UgHJTFPy9pbYzeqVsYNd9dkC/5OLVDmOAZfhRdiKP+DS6KBOISz3N6hWoxiQNj7YHosdPeI91P+K/3ZEVdqBFIOhY5aMGl40DyWBFKIY2gvybwmCHrCIyZDNLOdQ6e6tUznNlUtWosl/b8cVG8okxv5m+PfhLOUaJGVOHi4Zc/w3C30uFYN+fgfPiPkkZRPR/mD/FdBunpof9tKr6l1Y/GaYQHZvplwXFNN5SAbNaiPAe/i4Z
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(366016)(1800799024)(23010399003)(376014)(10067099003)(13003099007)(6133799003)(261021123027099003)(261028144727099003)(261026140227099003)(261021135927099003)(261022105027099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(5023799004)(56012099006)(38350700014)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eX1hrO+4VfFodu7IFbnt2FiGlbWQt3mTOvrHh661F8qMFbApFXbDjJ7+1CW3?=
 =?us-ascii?Q?6Jdjd7/2IpNAUF7K0eLsKyeXXjARTrMONXLqrO4TK+DzLSGyyURCC7BB/ZAW?=
 =?us-ascii?Q?JHPetShCaGHOpH4Scbj52PteKX7/v6hbIao/Ja/dTNHbYqcpGiDRRDIDpHGS?=
 =?us-ascii?Q?AFxIc+5w5Wlyqo+0JtWYkKMeIjylFI+5nmEFIu/+KdrlDGEFK15aCyVDFVeS?=
 =?us-ascii?Q?6yjp7eFlQVcrbBO0YmRdBzmMaTcC70eiBWFQvIfNUposp7FihIikry7/vVu5?=
 =?us-ascii?Q?Hv4iflURo4DRrP8vTSW8P2yr0+h/661FCLTJd+/9pVvGz9poti/0PejG3b+g?=
 =?us-ascii?Q?t0y3E3EKgouIyc/mbzCyRj4A9sEPWkbBBLJ0Fq8w1rTiTNPMDksSH/kUBKef?=
 =?us-ascii?Q?BdrXrg1aorEsE2M0dGpzEq4WJ3120eFaHsAdSsNgBQLF85v58Eny7Y+Xj/XS?=
 =?us-ascii?Q?jBlyekkUe1tFS6H5XbXqD8tR373IjVxfRXEGqElmfpH/ziiGpzAOO3hBwHKu?=
 =?us-ascii?Q?fsW1wsFYZGIckLMW/SjBFSVKBI0lQangnyFVCLWFmh/NRzfapU9a328ooZ3h?=
 =?us-ascii?Q?6KuiR0F3+M9+el5TpSm+F711d0uYrs+rnKIwsYQmHjDuFXXGICU+3atvdNO6?=
 =?us-ascii?Q?zHU5YjoqhwK7Id92cxApQCRUbI+6pR+9ro9FGnrBi4kKTd6zuW0ZU1xk/SQC?=
 =?us-ascii?Q?EeM+Gg63WzRfY8hJW7D8GiZ6uVQDN9soCH4UdmD0E8xYv+63bWHW6zCdGi6q?=
 =?us-ascii?Q?xEcMcsBFlfRNNw0t4JXZGmvioc1MHIJob5aza1l9LIuZRgr/Zi8DYssTaC64?=
 =?us-ascii?Q?oUSB0Pwq66rCTBsZ8C+0AdLDQtNJ/cXKhujRbF/89CNI1RhLZxnjwb2z2cKx?=
 =?us-ascii?Q?FBQbaqppJLe12OR6Mi2GME0Ty5QnOFAieKdFHyMrPeWxCZhdIqjqj9TikDLE?=
 =?us-ascii?Q?/1aWhTVCQQWiyVcTY86UzMntTy/rTNEB+OG0fl3Fn+8aB5Rj7DU7iRVlD2G5?=
 =?us-ascii?Q?R8WdChu1Df5bPtdcuaOnW5PeNLur8OSBixTHVRoygbr6Zm52ew3CbVguXJvU?=
 =?us-ascii?Q?RToYB6q1eF6K0KZAoJNRKbjQF2VQEqGgNxbVQXXfXNKBo1/HYNmr4XfAjFpk?=
 =?us-ascii?Q?iE+J28ExEBVNHlZeJnpzjX1t+/Z0Mcfn5hLPVVyZANctCgWX8rYNZjabiAf0?=
 =?us-ascii?Q?4MsKbH3SMhW+HBtAF5Bb3JziFLvqzBE9OPF3+Unea3ft+9ZzadZgwlgw18VU?=
 =?us-ascii?Q?oTH2+rz2ujIECqeXsJ72IX2EnyaFM/AVSbwIsdT4+hZ3haxstJLANb5CPfrQ?=
 =?us-ascii?Q?6xEFQJanPxRbhbnEClT2nGkZzlYLZ2e7fMh/Hu06HLUXpf00hl7rwvOCJNie?=
 =?us-ascii?Q?vVOVr+eJtNWr0ux0lTKeTBIfXfDhNTrPNpEmSFetp3g9g5JmQRTcUmPHLDgF?=
 =?us-ascii?Q?CsAWsGvipRhJKUSG3/WQwkQGutHoRW8PKW336zAWVcGTcq4fmRI/EZZM7G+l?=
 =?us-ascii?Q?OwFqSZot+KaJMfK5+5chbmaK4xdCvgM1gTgP7ucHob382PicNNK5eXEpskXL?=
 =?us-ascii?Q?JDN9w1M2FQQ0FR2plEEUDufoosBWbDBRzDFr4GCgwdgIhQytQy72y92/ZdPg?=
 =?us-ascii?Q?w7XJ7x9ApoqmHot+rrnc+ZAOg4h99PyHt8xzIX5r/jlZWrYUnn0pfXxss51s?=
 =?us-ascii?Q?KQ6eKfVVUkot3pvNQzpJV1OdqlVeKhXCXrvLdqZPFJg3grhV71k38y+E2K8t?=
 =?us-ascii?Q?Q8Y4EOstPejI/aLoRBBznWhB/CGT41o=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a187cc2-0c32-4cde-7ba7-08df60c5f6bd
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:25:47.6455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sDC58gIfQgaY8YX1xn4DmaZVboEzAI/0Ljy9jQBpvqWcbB5eKFXLQq+2g5JBtluQY2m04+kHRjXP+iIBKkSqS6kUw2Ac8CbTMKrZPQ+Wg7c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0552
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_232613_472252_5E7B085D 
X-CRM114-Status: GOOD (  23.47  )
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

The SCP of the JHB100 resets the system through the RPMI system reset
service group. Unlike with the generic RPMI driver, all harts have to be
off before that, including the one that asks for the reset.

A reset after a system failure uses a vendor reset type, so that the SCP
can tell a kernel panic from a normal reboot.

Signed-off-by: John Chew <yuinyee.chew@starfivetech.com>
Signed-off-by: Chee Hong Ang <cheehong.ang@starfivetech.com>
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 docs/platform/starfive-jhb100.md              |   9 ++
 lib/utils/hsm/fdt_hsm_starfive_jhb100.c       |  36 +++++-
 lib/utils/reset/Kconfig                       |   5 +
 lib/utils/reset/fdt_reset_starfive_jhb100.c   | 122 ++++++++++++++++++
 lib/utils/reset/objects.mk                    |   3 +
 platform/generic/configs/defconfig            |   1 +
 .../generic/include/starfive/jhb100_hsm.h     |  31 +++++
 platform/generic/starfive/jhb100.c            |   8 +-
 8 files changed, 213 insertions(+), 2 deletions(-)
 create mode 100644 lib/utils/reset/fdt_reset_starfive_jhb100.c
 create mode 100644 platform/generic/include/starfive/jhb100_hsm.h

diff --git a/docs/platform/starfive-jhb100.md b/docs/platform/starfive-jhb100.md
index b35c5d41..3d4894c4 100644
--- a/docs/platform/starfive-jhb100.md
+++ b/docs/platform/starfive-jhb100.md
@@ -36,3 +36,12 @@ HART state management, with the power control registers of the HARTs:
 		mboxes = <&rpmi 0x5>;
 	};
 ```
+
+System reset:
+
+```
+	system-reset {
+		compatible = "starfive,jhb100-rpmi-system-reset";
+		mboxes = <&rpmi 0x3>;
+	};
+```
diff --git a/lib/utils/hsm/fdt_hsm_starfive_jhb100.c b/lib/utils/hsm/fdt_hsm_starfive_jhb100.c
index bf70b72e..816868ba 100644
--- a/lib/utils/hsm/fdt_hsm_starfive_jhb100.c
+++ b/lib/utils/hsm/fdt_hsm_starfive_jhb100.c
@@ -9,15 +9,20 @@
  */
 
 #include <sbi/riscv_asm.h>
+#include <sbi/riscv_atomic.h>
 #include <sbi/riscv_barrier.h>
 #include <sbi/riscv_io.h>
 #include <sbi/sbi_bitops.h>
+#include <sbi/sbi_console.h>
 #include <sbi/sbi_error.h>
 #include <sbi/sbi_hsm.h>
+#include <sbi/sbi_scratch.h>
+#include <sbi/sbi_timer.h>
 #include <sbi_utils/fdt/fdt_driver.h>
 #include <sbi_utils/fdt/fdt_helper.h>
 #include <sbi_utils/mailbox/fdt_mailbox.h>
 #include <sbi_utils/mailbox/rpmi_mailbox.h>
+#include <starfive/jhb100_hsm.h>
 
 /* Power control of the calling HART, every HART sees its own registers */
 #define JHB100_PWRCTRL			0x0
@@ -28,12 +33,37 @@
 #define JHB100_STRAP_STS6		0x1301a058UL
 #define JHB100_STRAP_STS6_HART_OFF(__h)	BIT(2 + (__h))
 
+#define JHB100_HART_OFF_TIMEOUT_US	1000000
+
 static struct {
 	struct mbox_chan *chan;
 	void *pwrctrl;
+	/* Bitmap of the HARTs that are powered on, by HART index */
+	unsigned long powered_harts;
 } jhb100_hsm;
 
-static int jhb100_hsm_power_down(void)
+void jhb100_hsm_hart_powered_on(void)
+{
+	atomic_raw_set_bit(current_hartindex(), &jhb100_hsm.powered_harts);
+}
+
+void jhb100_hsm_wait_other_harts_off(void)
+{
+	unsigned long others = ~BIT(current_hartindex());
+	u32 timeout = JHB100_HART_OFF_TIMEOUT_US;
+
+	while (__smp_load_acquire(&jhb100_hsm.powered_harts) & others) {
+		if (!timeout--) {
+			sbi_printf("%s: HARTs still on: 0x%lx\n", __func__,
+				   jhb100_hsm.powered_harts & others);
+			break;
+		}
+
+		sbi_timer_udelay(1);
+	}
+}
+
+int jhb100_hsm_power_down(void)
 {
 	void *reg = jhb100_hsm.pwrctrl + JHB100_PWRCTRL;
 	struct rpmi_hsm_hart_stop_resp resp;
@@ -41,6 +71,9 @@ static int jhb100_hsm_power_down(void)
 	u32 val;
 	int rc;
 
+	if (!jhb100_hsm.chan)
+		return SBI_ENODEV;
+
 	val = readl(reg);
 	val &= ~(JHB100_PWRCTRL_POWER_DOWN | JHB100_PWRCTRL_RETENTION);
 	writel(val | JHB100_PWRCTRL_POWER_DOWN, reg);
@@ -89,6 +122,7 @@ static int jhb100_hart_stop(void)
 	if (rc)
 		return rc;
 
+	atomic_raw_clear_bit(current_hartindex(), &jhb100_hsm.powered_harts);
 	/* Finish all accesses before the HART loses power */
 	mb();
 	wfi();
diff --git a/lib/utils/reset/Kconfig b/lib/utils/reset/Kconfig
index 8988548c..19aa01cf 100644
--- a/lib/utils/reset/Kconfig
+++ b/lib/utils/reset/Kconfig
@@ -46,6 +46,11 @@ config FDT_RESET_SPACEMIT_P1
 	bool "SpacemiT P1 reset driver"
 	default n
 
+config FDT_RESET_STARFIVE_JHB100
+	bool "StarFive JHB100 FDT reset driver"
+	depends on FDT_HSM_STARFIVE_JHB100
+	default n
+
 config FDT_RESET_SUNXI_WDT
 	bool "Sunxi WDT FDT reset driver"
 	default n
diff --git a/lib/utils/reset/fdt_reset_starfive_jhb100.c b/lib/utils/reset/fdt_reset_starfive_jhb100.c
new file mode 100644
index 00000000..298ee15d
--- /dev/null
+++ b/lib/utils/reset/fdt_reset_starfive_jhb100.c
@@ -0,0 +1,122 @@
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
+#include <sbi/sbi_bitops.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_system.h>
+#include <sbi_utils/fdt/fdt_driver.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+#include <sbi_utils/mailbox/fdt_mailbox.h>
+#include <sbi_utils/mailbox/rpmi_mailbox.h>
+#include <starfive/jhb100_hsm.h>
+
+/* Added to the RPMI reset type when the reason is a system failure */
+#define JHB100_RESET_TYPE_SYSFAIL	0xf0000000U
+
+static struct {
+	struct mbox_chan *chan;
+	/* Bitmaps of the reset types that the SCP supports */
+	u32 types;
+	u32 sysfail_types;
+} jhb100_reset;
+
+static bool jhb100_reset_type_supported(u32 type)
+{
+	struct rpmi_sysrst_get_reset_attributes_resp resp;
+	int rc;
+
+	rc = rpmi_normal_request_with_status(
+			jhb100_reset.chan, RPMI_SYSRST_SRV_GET_ATTRIBUTES,
+			&type, rpmi_u32_count(type), rpmi_u32_count(type),
+			&resp, rpmi_u32_count(resp), rpmi_u32_count(resp));
+	if (rc)
+		return false;
+
+	return resp.flags & RPMI_SYSRST_ATTRS_FLAGS_RESETTYPE_MASK;
+}
+
+static int jhb100_system_reset_check(u32 type, u32 reason)
+{
+	if (type >= RPMI_SYSRST_TYPE_MAX)
+		return 0;
+
+	return (jhb100_reset.types & BIT(type)) ? 1 : 0;
+}
+
+/* The SBI and RPMI reset types have the same values */
+static void jhb100_system_reset(u32 type, u32 reason)
+{
+	int rc;
+
+	if (reason == SBI_SRST_RESET_REASON_SYSFAIL &&
+	    (jhb100_reset.sysfail_types & BIT(type)))
+		type |= JHB100_RESET_TYPE_SYSFAIL;
+
+	/* Stop all HARTs first, so that the SCP can start them again later */
+	jhb100_hsm_wait_other_harts_off();
+	rc = jhb100_hsm_power_down();
+	if (rc)
+		sbi_printf("%s: HART power down failed (error %d)\n",
+			   __func__, rc);
+
+	rc = rpmi_posted_request(jhb100_reset.chan,
+				 RPMI_SYSRST_SRV_SYSTEM_RESET,
+				 &type, rpmi_u32_count(type),
+				 rpmi_u32_count(type));
+	if (rc)
+		sbi_printf("%s: system reset failed (error %d)\n",
+			   __func__, rc);
+
+	sbi_hart_hang();
+}
+
+static struct sbi_system_reset_device jhb100_reset_dev = {
+	.name = "jhb100-rpmi-reset",
+	.system_reset_check = jhb100_system_reset_check,
+	.system_reset = jhb100_system_reset,
+};
+
+static int jhb100_reset_init(const void *fdt, int nodeoff,
+			     const struct fdt_match *match)
+{
+	u32 type;
+	int rc;
+
+	/*
+	 * If channel request failed then other end does not support
+	 * system reset group so do nothing.
+	 */
+	rc = fdt_mailbox_request_chan(fdt, nodeoff, 0, &jhb100_reset.chan);
+	if (rc)
+		return SBI_ENODEV;
+
+	for (type = 0; type < RPMI_SYSRST_TYPE_MAX; type++) {
+		if (jhb100_reset_type_supported(type))
+			jhb100_reset.types |= BIT(type);
+		if (jhb100_reset_type_supported(JHB100_RESET_TYPE_SYSFAIL | type))
+			jhb100_reset.sysfail_types |= BIT(type);
+	}
+
+	sbi_system_reset_add_device(&jhb100_reset_dev);
+
+	return 0;
+}
+
+static const struct fdt_match jhb100_reset_match[] = {
+	{ .compatible = "starfive,jhb100-rpmi-system-reset" },
+	{ },
+};
+
+const struct fdt_driver fdt_reset_starfive_jhb100 = {
+	.match_table = jhb100_reset_match,
+	.init = jhb100_reset_init,
+};
diff --git a/lib/utils/reset/objects.mk b/lib/utils/reset/objects.mk
index a9b6edad..c241fac4 100644
--- a/lib/utils/reset/objects.mk
+++ b/lib/utils/reset/objects.mk
@@ -29,6 +29,9 @@ libsbiutils-objs-$(CONFIG_FDT_RESET_SG2042_HWMON_MCU) += reset/fdt_reset_sg2042_
 carray-fdt_early_drivers-$(CONFIG_FDT_RESET_SPACEMIT_P1) += fdt_reset_spacemit_p1
 libsbiutils-objs-$(CONFIG_FDT_RESET_SPACEMIT_P1) += reset/fdt_reset_spacemit_p1.o
 
+carray-fdt_early_drivers-$(CONFIG_FDT_RESET_STARFIVE_JHB100) += fdt_reset_starfive_jhb100
+libsbiutils-objs-$(CONFIG_FDT_RESET_STARFIVE_JHB100) += reset/fdt_reset_starfive_jhb100.o
+
 carray-fdt_early_drivers-$(CONFIG_FDT_RESET_SUNXI_WDT) += fdt_reset_sunxi_wdt
 libsbiutils-objs-$(CONFIG_FDT_RESET_SUNXI_WDT) += reset/fdt_reset_sunxi_wdt.o
 
diff --git a/platform/generic/configs/defconfig b/platform/generic/configs/defconfig
index 0093910f..5b6c30f9 100644
--- a/platform/generic/configs/defconfig
+++ b/platform/generic/configs/defconfig
@@ -59,6 +59,7 @@ CONFIG_FDT_RESET_METANOIA=y
 CONFIG_FDT_RESET_RPMI=y
 CONFIG_FDT_RESET_SG2042_HWMON_MCU=y
 CONFIG_FDT_RESET_SPACEMIT_P1=y
+CONFIG_FDT_RESET_STARFIVE_JHB100=y
 CONFIG_FDT_RESET_SUNXI_WDT=y
 CONFIG_FDT_RESET_SYSCON=y
 CONFIG_FDT_SERIAL=y
diff --git a/platform/generic/include/starfive/jhb100_hsm.h b/platform/generic/include/starfive/jhb100_hsm.h
new file mode 100644
index 00000000..aa6e7ac6
--- /dev/null
+++ b/platform/generic/include/starfive/jhb100_hsm.h
@@ -0,0 +1,31 @@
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
+#ifndef __STARFIVE_JHB100_HSM_H__
+#define __STARFIVE_JHB100_HSM_H__
+
+#ifdef CONFIG_FDT_HSM_STARFIVE_JHB100
+
+/** Remember that the calling HART is powered on */
+void jhb100_hsm_hart_powered_on(void);
+
+/** Wait until all HARTs but the calling one are about to power down */
+void jhb100_hsm_wait_other_harts_off(void);
+
+/** Make the calling HART power down at its next wfi */
+int jhb100_hsm_power_down(void);
+
+#else
+
+static inline void jhb100_hsm_hart_powered_on(void) { }
+
+#endif
+
+#endif
diff --git a/platform/generic/starfive/jhb100.c b/platform/generic/starfive/jhb100.c
index 89a088b9..0b3c68de 100644
--- a/platform/generic/starfive/jhb100.c
+++ b/platform/generic/starfive/jhb100.c
@@ -12,6 +12,7 @@
 #include <sbi/riscv_asm.h>
 #include <sbi/sbi_bitops.h>
 #include <sbi/sbi_domain.h>
+#include <starfive/jhb100_hsm.h>
 
 /* The DRAM at 0x40000000 is visible a second time, uncached, at 0x400000000 */
 #define JHB100_DRAM_UNCACHED_OFFSET	0x3c0000000UL
@@ -60,9 +61,14 @@ static int starfive_jhb100_early_init(bool cold_boot)
 	int i, rc;
 
 	rc = generic_early_init(cold_boot);
-	if (rc || !cold_boot)
+	if (rc)
 		return rc;
 
+	jhb100_hsm_hart_powered_on();
+
+	if (!cold_boot)
+		return 0;
+
 	for (i = 0; i < array_size(jhb100_secure_mmio); i++) {
 		rc = sbi_domain_root_add_memrange(jhb100_secure_mmio[i].addr,
 						  jhb100_secure_mmio[i].size,
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

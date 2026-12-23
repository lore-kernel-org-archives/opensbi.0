Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F8B606A333
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 07:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LK6yIVRO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=faXZ5bLxAkLHmeDXZvpG2iEKaWLjbFAU65r1MdoMxEE=; b=LK6yIVRONKZcJhYlTGrZI3B5UH
	/jOH9PShlAi6/RH6KBbM+Hv1PZPy1LTpSst6WRHGE/eeYbAulkUwgf0TEl39m+bz+jH/AO5s3trk1
	ogMRA+sEHE03S++OTBGVC8dWW1SGCjnbc2OAwtSqYYFgCqhh2O5zgVBrg2/uk8MrrxtTiXPC+DTAT
	Wrh4tRhFDAruV5csrbdnx2S46Y0tGerbm0W0/8+i9J3Dm1RjK4MZ0l48bZDn4njKQvAYCs0oOiHb6
	WTN80BjChsghafjn98Rues09NmUV+tCOI8PT8eVu1XNw6G4oI0+LjZV//T/H+TZ57N8r02JuogMn1
	w1ZPk3Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjn-0000000Cgxf-0H3j;
	Wed, 23 Dec 2026 07:26:15 +0000
Received: from mail-bjschn02on2071d.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::71d] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGjj-0000000CgtG-3DL6
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 07:26:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=lGH1mRPK3nuMtSksdsObwq6M+wKG8QRvDxvOWpxXoWuF1GQ7hAOpurmV+OEa4ke53L7DqnQ8qKA1mqDUlGxvc+Gvme+RgFRIKrWYT1Db2z4vxfbEFAPtuSEJdyhT9V8TRsNuoW5tW3YE3e+51taBjABIpPnbsCws4mx3piTha2VtznsbjqocasWTTps9EGdYZo0cV/bqV+dNwPmVUfvL6DPfLHGiu3k/UnpRFq5wg2HXMtj6YSlEMERwg+2EMLk8kEghR22+rA080ttNb/mOa+QIj3+y2Wg0HohFW3O7akyal2rJdhm2qUU3tM6roUHWhl33esUkFi2vfnuIenG5kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=upd/+H2lRzZpxlhz2NcqweNeE/jrFYliXDFDE2bve58=;
 b=ShUDSOh2uhn0iHBgdGuzPmWR5fx+nqBCO4Jews6Y+MSXqlAYMNp7etZWxgWb7VyQV1XQUXgQCnoMdIXFD+4+a5GXbg1rZW68FFsC90sJMPZD9UoWJjYtLOpnEEcQtb9VQR1dxs7xeLIZZ6LFpLF0PIA9byaFTgw5il5//AI66NNdQ7Jo2zfW+7T9Z+w/QyQKJSqeJz1bvLaFTCT/TWUnIYxWMuYCSRhwMSiljWiVaMXb11SEGI+QvOgn8fDcheU/6JzRGW2/nxW2BWbrBI86agzGWAeNlTNRyo4zCtw0Nz1N3QmITQqyNnHDC6T4HNtJ4cOYyAPFSwfeWasPfycD3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 07:25:45 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 07:25:45 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Genevieve Chan <genevieve.chan@starfivetech.com>,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 2/4] platform: generic: starfive: Protect the firmware and secure registers
Date: Wed, 23 Dec 2026 15:25:01 +0800
Message-ID: <20261223072503.3004847-3-joshua.yeong@starfivetech.com>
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
X-MS-Office365-Filtering-Correlation-Id: feff30ef-c5c6-422b-d137-08df60c5f53c
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|52116014|23010399003|261009223027099003|10067099003|18002099003|22082099003|3023799007|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|56012099006|38350700014;
X-Microsoft-Antispam-Message-Info: eyo6kECSMk4DdFC/8V1F2tPmo4LEpWYn8CL70H5HFhf7A+KW2aB1B2R/DiduqVQLiBxanzz/1fZbip5YroVt4Qk+7+OEk2age5tc+Zytx5bBKCWSjr8evqtZgOb1mkuobuYf0zHa86aleKIF1xKzQjmihwsh1bhaKRIbVCD7BTIhuKDJAIEFxT7kcni45p6YDeA0daM9kjRHY+PDG15J/UuaTqGPiFXEdeX2tE5+CytIgUXG524lpP2bdN02SZ+me0sQ7yYCx29FFBjIrN6/Tj/gjqIQm4uy6P4TD0C2r06RyCndHFS7V1DnesbRJQZbna7UN4+DeGOmuz4NIZ5S8rfnA/1e74s+QyCEXpUyNkTaj8BwpbvPXJJZmwB8r0gJWGLpzxLwaS+sB/puEo0vcZBiF7qgNT9dcvQHSzcHsMltYZUMsDMGDBwLI7GLYj5NsDoPMXbOrr8nkPHsH/AOf0g1yP+l6ktPgRNVunXa9UopZFqgytZ3oGLapXOxasoNHJACndt7ly0xLE/O+YNZp8ZJUx9OLciz8O6BzP4ljghyH5tA+d37pYTGa5i15iUJ
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(52116014)(23010399003)(261009223027099003)(10067099003)(18002099003)(22082099003)(3023799007)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(56012099006)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mBbGXURCrvlKFHd0vvVc5SScN6pqNVyxeeK3gvzd0uUqNLUjvurlwDCYTHSh?=
 =?us-ascii?Q?ZQDrArAT6XsIgOj/x/vASmhCIExpbOLOPv5KnrbUYuIyzIt1dTY77p+uybtH?=
 =?us-ascii?Q?BWcciuUGPdiVYxYuVCVNtU77HWIShYzMWxrcVdYMoH2MAtFnrazSCrc52m8v?=
 =?us-ascii?Q?UpTOxehGyyZvgZ8mITyMz2f3CnywRPbzDXvWZZZk5MgBmUA6NAtYWjoKCaz9?=
 =?us-ascii?Q?AEmXzrnYvfZA6HZhKMMvvuHK3GnnJFa23i2qk7oI/CsjV7zI1XQIln8pgB+a?=
 =?us-ascii?Q?Z5GCjb/hVLT7loS3CpnUZCQtY6iVohYOOy9P3eBawxNuYjsLmPctNvJr1OkH?=
 =?us-ascii?Q?VqayMtSogDzL9PROabiz1SfbJE3OkVPpuntbQPkNjI6JxcYTZOp78ZO9GS6Z?=
 =?us-ascii?Q?xj/ThNcIKIhtlqbnzfqC+pRTVwRCJX8Ll0BGxMjK3A1GMA/M5f3btIsFOOTo?=
 =?us-ascii?Q?f+fm6e1WUfE5kvvoFTXCNGP4nmP4v8iHnGs45P4luc6iVpdPR1xwn1kNPMV5?=
 =?us-ascii?Q?4xUWzw6azX3XJGEJKYxHs3afOm0uYhPV0vitoQcXKFBCm4Wd9XTzoPFJEZC7?=
 =?us-ascii?Q?h4CAvzOjHhjGm3EMH8jFhXle6WIRKFQQUcUOk64WPd5DB5qyS540oPZzFttB?=
 =?us-ascii?Q?USnIgOjoC98nSKdOfq+yVnbT5fSjLpvfT9sWBQXEgwuIDE74zDEC7LYJMCzO?=
 =?us-ascii?Q?btMykFt6va1m0mn06iQFqMiy5HOkJIwb4lTOUrtS4+Oy67qk94PG3lR4/n3V?=
 =?us-ascii?Q?Wr1MJE8r4j1IdsZwIJPH+vsE/MNI4xBxu6SqG3OdxLY+yGfRjy78OWckiOAg?=
 =?us-ascii?Q?A52e0zwsp9NdaVRwppy6l9VNRw4aK/OisnGJJH3RTIADWLfEJc1ADH+7L6ZZ?=
 =?us-ascii?Q?uSazQhrK77p8L7w5+ashKePUVFkUeW2cM7Qzp9vWkLqMi/YfAugRfIICL0pn?=
 =?us-ascii?Q?SEmvmLMKEPMRK/YTJW7DQ78y8qosj2Ze5/tv6foWo5OiH3KaAs39TBad5qoP?=
 =?us-ascii?Q?m6q2HVg6VHRQ/hfGs6byBWQxfL2pENV8MRpal8Ivvo0YzZL5YjxzEOQRxCUg?=
 =?us-ascii?Q?OX3vAicK+cD/UrGX8ZBtoDcUyn0ULlc1E9owq2LS+niALSnuY9KTlyjRhxjC?=
 =?us-ascii?Q?yR1L0NZ7SuPtpMzqBNxMpo79GIcsvSUQ5yqigXgp/x5bkwHeTfvmax7v5X3+?=
 =?us-ascii?Q?wkZ1ZRLm/uBLpeIPknbXowFYibXlnOAfTqrEOCFm8MKXy0iPJnQa6qaeBoo5?=
 =?us-ascii?Q?CoOkdH0GH2CgVjRkU5GpzI+7wusxIKc1LIqjRg7XBMFnTYVhIc/eUc0vU/ci?=
 =?us-ascii?Q?b5qa/6bfDqTsi4Y/DZYwD6+ByT03ZshlXNwVy3D3r/hP/yHRoBBRkEJGfR0h?=
 =?us-ascii?Q?6ZZ+pwW1ppyLIdGqQmC9x1bjLbcq8m2pztQLcky1r+u/qtcTQanRzWmAL7FE?=
 =?us-ascii?Q?C4ubAXRiEDRruNdCrBzksk+RkbDfCZGkj9/EWd2RR9pXeudSc7D9DKhEoAnJ?=
 =?us-ascii?Q?LvVoOxFw/fpUq/M7l+DVqlY3dot7swQ9psa69uOnUQVpTG1YJSdWfUhrrFoU?=
 =?us-ascii?Q?4L/yAa+5S8XEwzEaRwlLHPwywd3YBRIiSoLrQevLkGINwa6QB1/PW9EZEoiz?=
 =?us-ascii?Q?Wy2irVRImKMiV5p0CM3ZfbC1Qs5QZ/X/c+quQGrr2uJgKbMPnvyohgyYGs5t?=
 =?us-ascii?Q?AIO1sVSV1XSvz2ik/YdxcSyX/flV3kyAqImJpZ2QyS26VDmoSPWzmzFhF1Wd?=
 =?us-ascii?Q?dtKHTTqgx2Dc8WMas4aqN5vAbQU0DKc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: feff30ef-c5c6-422b-d137-08df60c5f53c
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:25:45.0956
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tcefRFlv/mN80LkuFF74rMgVroHSV9xY+1W+bfiAl8cR8aRpHHbu8HOPY9LY/ZIWdgWQmfv3GPzo2qGOQPI40rTJqIsLU5OrLWKLUBz4sC4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0535
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_232611_815670_7CC1FB5F 
X-CRM114-Status: GOOD (  16.41  )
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

From: Genevieve Chan <genevieve.chan@starfivetech.com>

The JHB100 DRAM has a second, uncached address, where no PMP entry keeps
the lower privilege modes away from the firmware. Protect it there too.

Do the same for the registers that control the power of the harts, the
IOPMPs, the SPI flash filters and the resets, and for the MCTP window of
the hosts.

Signed-off-by: Genevieve Chan <genevieve.chan@starfivetech.com>
Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 platform/generic/starfive/jhb100.c | 65 ++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/platform/generic/starfive/jhb100.c b/platform/generic/starfive/jhb100.c
index da45cd12..89a088b9 100644
--- a/platform/generic/starfive/jhb100.c
+++ b/platform/generic/starfive/jhb100.c
@@ -11,6 +11,70 @@
 #include <platform_override.h>
 #include <sbi/riscv_asm.h>
 #include <sbi/sbi_bitops.h>
+#include <sbi/sbi_domain.h>
+
+/* The DRAM at 0x40000000 is visible a second time, uncached, at 0x400000000 */
+#define JHB100_DRAM_UNCACHED_OFFSET	0x3c0000000UL
+
+#define JHB100_M_ONLY			(SBI_DOMAIN_MEMREGION_M_READABLE | \
+					 SBI_DOMAIN_MEMREGION_M_WRITABLE)
+
+static const struct {
+	unsigned long addr;
+	unsigned long size;
+} jhb100_secure_mmio[] = {
+	{ 0x0a000000, 0x01000000 },	/* HART power control */
+	{ 0x14000000, 0x02000000 },	/* IOPMPs, SPI flash filters, resets */
+	{ 0x2e000000, 0x00040000 },	/* MCTP window of the hosts */
+};
+
+/* Cover the uncached address of the firmware like the cached one */
+static int jhb100_protect_uncached_firmware(void)
+{
+	const struct sbi_domain_memregion *reg;
+	unsigned long base[2], size[2];
+	int i, rc, count = 0;
+
+	/* Adding a region reorders the list, so collect them first */
+	sbi_domain_for_each_memregion(&root, reg) {
+		if (!SBI_DOMAIN_MEMREGION_IS_FIRMWARE(reg->flags) ||
+		    count == array_size(base))
+			continue;
+
+		base[count] = reg->base + JHB100_DRAM_UNCACHED_OFFSET;
+		size[count++] = BIT(reg->order);
+	}
+
+	for (i = 0; i < count; i++) {
+		rc = sbi_domain_root_add_memrange(base[i], size[i], size[i],
+						  JHB100_M_ONLY);
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
+
+static int starfive_jhb100_early_init(bool cold_boot)
+{
+	int i, rc;
+
+	rc = generic_early_init(cold_boot);
+	if (rc || !cold_boot)
+		return rc;
+
+	for (i = 0; i < array_size(jhb100_secure_mmio); i++) {
+		rc = sbi_domain_root_add_memrange(jhb100_secure_mmio[i].addr,
+						  jhb100_secure_mmio[i].size,
+						  jhb100_secure_mmio[i].size,
+						  SBI_DOMAIN_MEMREGION_MMIO |
+						  JHB100_M_ONLY);
+		if (rc)
+			return rc;
+	}
+
+	return jhb100_protect_uncached_firmware();
+}
 
 /*
  * misa announces the H extension, but the JHB100 does not support it. Hide
@@ -31,6 +95,7 @@ static int starfive_jhb100_platform_init(const void *fdt, int nodeoff,
 					 const struct fdt_match *match)
 {
 	generic_platform_ops.nascent_init = starfive_jhb100_nascent_init;
+	generic_platform_ops.early_init = starfive_jhb100_early_init;
 
 	return 0;
 }
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

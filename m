Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382C0606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swtZv8y3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=UYdHbrQa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pg9L5Wg+s+Y/OZQLliy1+MZ/zcrATkG/+SfNX1I2AIg=; b=swtZv8y3iu5SKQfi9tNtyB8A0+
	HXXRPZRECmcSsItOCHVRrmBnuPdfv99vrDq5uMJzRRumI2Nw70DiMzagbP0ckyVOJwMz5V4gVTP/S
	vT24fMFr7OJ7Sdopbyg8PIfhhQ6zvx0gA6QsGE7alooNaYRKK4kMzXon6+e1upOw/x7FCLvUzQOcI
	IWwbZu2vXPfHHIOMy7liYabGjzIsIuq0255Kzs0/s/gNuGdPzAdmssw9NEN0zmeMNBotgTZ+vYXkz
	lFDaKmMamqTfXIpWafjtM1lZkDrNL4g9+o4A7Dxpjc4gD+GqjnQz++A1g5z7S7dYus4WeFURGGbzo
	I1ShQuWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFW-000000041W8-3wV5;
	Sun, 13 Dec 2026 06:39:58 +0000
Received: from sender6-pp-o97.zoho.com ([165.173.180.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFV-000000041UE-0pfc
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:58 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143984; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=oKAynZlSNX0S3VRwFeFcQVQqtPk1xM1nt2Auqwbq4i7pG30GEtZkwq3/86SELV9939Hu+7c042uuOBgzVHUdAseqlR6UFiTbS+y28emK17Dt2WoSyOiB+QE4sOawAsTZcBQ5/+0UzsvT0iuB00pYmN2DDVVZ37Qye34yEJCU+Lk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143984; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=AO9YOYEv3IZe18CS4+5FVKYL1Kwbi0IHJXgaYltEZuY=; 
	b=LK/C3VpOLkZGivH6oQ+nsXaYse9vU9NKKTIVKjZhTsyUd2CC5uCfXRuGBO6OPlbKAxZ/cRtEj5c3/NHCZUygd3RBr1ZuhhydbLR21jVRZSfZU/+k+61StM77VL3lsPoXS6DIcZpCqxLuCOo5RGXyJZZSN17SDGkXXfKDpcSs7IM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=UYdHbrQaHptq37ujGuW9eFZetxaQxR3V5dfErgmE0P7+2MftBkkaHEElRQTS3NbEomWo9uVurOBT1/DJFV4atXD4ElHWO5zlEwMrOYpn243TjU7EgULyafAxnbghZRYXa/2cCBEkF207KpFTuyVw1v1ARkHzJJXIF82zUGj69dU=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=AO9YOYEv3IZe18CS4+5FVKYL1Kwbi0IHJXgaYltEZuY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143980547865.7089587784654;
	Sat, 12 Dec 2026 22:39:40 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Sun, 13 Dec 2026 14:39:00 +0800
Subject: [PATCH v2 5/5] platform: generic: anlogic: Add DR1V90 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-5-76fa0bb1b4b7@zohomail.com>
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu0801122706c0ba0688d56ed004db0520000069de7d1d47d73666e433596f0ba62ae91d19d0c012a77f5965:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223957_301197_8F54F22E 
X-CRM114-Status: GOOD (  13.02  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select the ACLINT clock source and limit PMP usage to eight entries.
Configure non-cacheable DMA pools, enable caches, and allow S-mode
cache maintenance.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 platform/generic/Kconfig            |  5 ++
 platform/generic/anlogic/dr1v90.c   | 97 +++++++++++++++++++++++++++++++++++++
 platform/generic/anlogic/objects.mk |  8 +++
 platform/generic/configs/defconfig  |  1 +
 4 files changed, 111 insertions(+)

diff --git a/platform/generic/Kconfig b/platform/generic/Kconfig
index 6f040034..2c2a54f3 100644
--- a/platform/generic/Kconfig
+++ b/platform/generic/Kconfig
@@ -47,6 +47,11 @@ config PLATFORM_ANDES_QILAI
 	select ANDES_SBI
 	default n
 
+config PLATFORM_ANLOGIC_DR1V90
+	bool "Anlogic DR1V90 support"
+	select NUCLEI_PMA
+	default n
+
 config PLATFORM_ESWIN_EIC770X
 	bool "ESWIN EIC770X support"
 	default n
diff --git a/platform/generic/anlogic/dr1v90.c b/platform/generic/anlogic/dr1v90.c
new file mode 100644
index 00000000..3fb00335
--- /dev/null
+++ b/platform/generic/anlogic/dr1v90.c
@@ -0,0 +1,97 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#include <nuclei/nuclei.h>
+#include <nuclei/nuclei_pma.h>
+#include <platform_override.h>
+#include <sbi/riscv_asm.h>
+#include <sbi/riscv_io.h>
+#include <sbi/sbi_domain.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+#include <sbi_utils/timer/fdt_timer.h>
+
+#define CCM_SUEN_ENABLE         (CCM_SUEN_SEN | CCM_SUEN_SINVEN |             \
+                                 CCM_SUEN_SINVLEN | CCM_SUEN_SWBALLEN)
+#define MCACHE_CTL_ENABLE       (MCACHE_CTL_IC_EN | MCACHE_CTL_IC_PF_EN |     \
+                                 MCACHE_CTL_IC_CANCEL_EN | MCACHE_CTL_DC_EN)
+
+#define DR1V90_MATTRI_COUNT     2
+
+#define TIMER_ADDR              0x68030000
+
+#define TIMER_MTIMECTL_OFFSET   0xff8
+#define TIMER_MTIMECTL_CLKSRC   BIT(2)
+
+#define TIMER_MMODE_SIZE        0xd000
+#define TIMER_MMODE_ALIGN       0x1000
+
+static int dr1v90_timer_init(void)
+{
+	void *mtimectl = (void *)(TIMER_ADDR + TIMER_MTIMECTL_OFFSET);
+	int rc;
+
+	/* Select core_aon_clk to match the DT timebase-frequency */
+	writel(readl(mtimectl) | TIMER_MTIMECTL_CLKSRC, mtimectl);
+
+	rc = fdt_timer_init();
+	if (rc)
+		return rc;
+
+	/* Merge Timer M-mode regions to save PMP entries */
+	return sbi_domain_root_add_memrange(TIMER_ADDR, TIMER_MMODE_SIZE,
+					    TIMER_MMODE_ALIGN,
+					    SBI_DOMAIN_MEMREGION_MMIO |
+					    SBI_DOMAIN_MEMREGION_M_READABLE |
+					    SBI_DOMAIN_MEMREGION_M_WRITABLE);
+}
+
+static int dr1v90_early_init(bool cold_boot)
+{
+	int rc;
+
+	rc = generic_early_init(cold_boot);
+	if (rc)
+		return rc;
+
+	if (!cold_boot)
+		return 0;
+
+	/* Configure non-cacheable DMA regions before enabling cache */
+	rc = nuclei_pma_setup_dma_from_fdt(fdt_get_address(),
+					   DR1V90_MATTRI_COUNT);
+	if (rc)
+		return rc;
+
+	csr_set(CSR_MCACHE_CTL, MCACHE_CTL_ENABLE);
+	csr_write(CSR_CCM_SUEN, CCM_SUEN_ENABLE);
+
+	return 0;
+}
+
+static bool dr1v90_single_fw_region(void)
+{
+	return true;
+}
+
+static int dr1v90_platform_init(const void *fdt, int nodeoff,
+				const struct fdt_match *match)
+{
+	generic_platform_ops.early_init = dr1v90_early_init;
+	generic_platform_ops.timer_init = dr1v90_timer_init;
+	generic_platform_ops.single_fw_region = dr1v90_single_fw_region;
+
+	return 0;
+}
+
+static const struct fdt_match anlogic_dr1v90_match[] = {
+	{ .compatible = "anlogic,dr1v90" },
+	{ /* sentinel */ },
+};
+
+const struct fdt_driver anlogic_dr1v90 = {
+	.match_table	= anlogic_dr1v90_match,
+	.init		= dr1v90_platform_init,
+};
diff --git a/platform/generic/anlogic/objects.mk b/platform/generic/anlogic/objects.mk
new file mode 100644
index 00000000..23b5da84
--- /dev/null
+++ b/platform/generic/anlogic/objects.mk
@@ -0,0 +1,8 @@
+#
+# SPDX-License-Identifier: BSD-2-Clause
+#
+# Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+#
+
+carray-platform_override_modules-$(CONFIG_PLATFORM_ANLOGIC_DR1V90) += anlogic_dr1v90
+platform-objs-$(CONFIG_PLATFORM_ANLOGIC_DR1V90) += anlogic/dr1v90.o
diff --git a/platform/generic/configs/defconfig b/platform/generic/configs/defconfig
index 750ad5a9..d6e832e9 100644
--- a/platform/generic/configs/defconfig
+++ b/platform/generic/configs/defconfig
@@ -1,6 +1,7 @@
 CONFIG_PLATFORM_ALLWINNER_D1=y
 CONFIG_PLATFORM_ANDES_AE350=y
 CONFIG_PLATFORM_ANDES_QILAI=y
+CONFIG_PLATFORM_ANLOGIC_DR1V90=y
 CONFIG_PLATFORM_ESWIN_EIC770X=y
 CONFIG_PLATFORM_METANOIA_MT2824=y
 CONFIG_PLATFORM_OPENHWGROUP_ARIANE=y

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D85606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T6NaP7FU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=c87X58Ri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M1SCemwlriyGqRP2FTm+6sjSg0ZnwBIccRPAJDPGYB0=; b=T6NaP7FUb9lhiwgpVKFpCNz/sG
	51DtB4Aujk1HFf2oq6dc5MBIluxpb+AwWdqiO/6hl68IAjjrcmjCk3iMkXpWUhOCw0qaOZsZcsLN9
	FIsF6ZrjVEgjxoM9oaxxfndxsWFuCX3OwORkRR58QcGZRNSJ6JTFNSsn97EDVfynxXg1sxPe6SeRi
	QHbnOgrfX3f7u8Fvz1zmlio9eTcW8/89NdcFvdp6YVFhJi6xIcyF3gEdLSdrLkB0jgYXJPKobJFfl
	NMI2fW0djuYqt3uNq+woFgPAv02oa8/JZxAgaGafAJ6cE5AMYNS0xbK7Cggq9YI3Y8GullC4SCqAf
	vl75AwMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFR-000000041SO-2MZX;
	Sun, 13 Dec 2026 06:39:53 +0000
Received: from sender5-pp-o97.zoho.com ([165.173.182.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFP-000000041RH-0cqj
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:52 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143979; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dXrsH4xSYKourY+RMIb+2JM97KxFi2BGCvhLKTNLy+i27MsG4JRbskGXmobnuMbp1vAzVOPUes4ROFvObCqQ3WvZtke+COkljN0xj4O5ixsjUbP6cXB4FgyYNE8Sn9JM3cusO9lS5ntE0z/L/CUg1W4H/DRQ6RQJmDhaY1uUKpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143979; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ATqf5m5qZICavAB0j0zXPP9+Y+NeNM+UELr6eXyuKnM=; 
	b=FrxfapvtE6MvS6U6BoTPeDDnaIT5dqSl1KDfGnwTBXXw4RXm38vmLIlKEGieclp9S1/VgyRymjSI45WPI0WVtWP3OMCFo24uU9D6HN6eTTr43Q+lhkEz94EnKj/xyM9/9G7NL9YJbVLTIdT8kae//EtTUyc9sI/UouCJQScLOxk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=c87X58Rino+eBMRbpqDFzLFebgRf52/DvJ953ucJYpn7CfoIgk1jf9ID9cvSpOBLC9lUyKz2aGZk3F5FydOkeHoSxQ/vM/YEWNQ5XSNywNwEcC8sR/GJL7PTLUYIdIV5uNoN+L1sHXXo3+ZbwIjtNRZ6tqYK2p3/q0yTVYNrZYc=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=ATqf5m5qZICavAB0j0zXPP9+Y+NeNM+UELr6eXyuKnM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143976961701.9287647238627;
	Sat, 12 Dec 2026 22:39:36 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Sun, 13 Dec 2026 14:38:58 +0800
Subject: [PATCH v2 3/5] platform: generic: nuclei: Add cache and PMA CSRs
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-3-76fa0bb1b4b7@zohomail.com>
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227806638aa24d5e90ec41d9e760000b7542b863a9b27afa80b79b48ff18f90af53dcd473ca35d80b:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223951_274230_34FD6DB9 
X-CRM114-Status: UNSURE (   7.72  )
X-CRM114-Notice: Please train this message.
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

Add cache-related and programmable PMA (MATTRI) CSRs definitions for
Nuclei processors, required for cache initialization and non-cacheable
DMA configuration on platforms using processors designed by Nuclei.

Link: https://www.nucleisys.com/upload/files/doc/Nuclei_RISC-V_ISA_Spec.pdf
Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 platform/generic/include/nuclei/nuclei.h | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/platform/generic/include/nuclei/nuclei.h b/platform/generic/include/nuclei/nuclei.h
new file mode 100644
index 00000000..c26540ba
--- /dev/null
+++ b/platform/generic/include/nuclei/nuclei.h
@@ -0,0 +1,53 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#ifndef __RISCV_NUCLEI_H__
+#define __RISCV_NUCLEI_H__
+
+#include <sbi/sbi_bitops.h>
+
+/* Cache control */
+#define CSR_MCACHE_CTL			0x7ca
+#define  MCACHE_CTL_DC_EN		BIT(16)
+#define  MCACHE_CTL_IC_CANCEL_EN	BIT(7)
+#define  MCACHE_CTL_IC_PF_EN		BIT(6)
+#define  MCACHE_CTL_IC_EN		BIT(0)
+
+/* Supervisor/User mode CCM Control */
+#define CSR_CCM_SUEN			0x7ce
+#define  CCM_SUEN_SWBALLEN		BIT(25)
+#define  CCM_SUEN_SINVLEN		BIT(17)
+#define  CCM_SUEN_SINVEN		BIT(9)
+#define  CCM_SUEN_SEN			BIT(1)
+
+/* Memory Attribute Tag Registers */
+#define CSR_MATTRI0_BASE		0x7f3
+#define CSR_MATTRI0_MASK		0x7f4
+#define CSR_MATTRI1_BASE		0x7f5
+#define CSR_MATTRI1_MASK		0x7f6
+#define CSR_MATTRI2_BASE		0x7f9
+#define CSR_MATTRI2_MASK		0x7fa
+#define CSR_MATTRI3_BASE		0x7fb
+#define CSR_MATTRI3_MASK		0x7fc
+#define CSR_MATTRI4_BASE		0x7fd
+#define CSR_MATTRI4_MASK		0x7fe
+#define CSR_MATTRI5_BASE		0xbe0
+#define CSR_MATTRI5_MASK		0xbe1
+#define CSR_MATTRI6_BASE		0xbe2
+#define CSR_MATTRI6_MASK		0xbe3
+#define CSR_MATTRI7_BASE		0xbe4
+#define CSR_MATTRI7_MASK		0xbe5
+
+/* Address fields shared by BASE and MASK */
+#define MATTRI_ADDR_MASK		GENMASK(BITS_PER_LONG - 1, 12)
+
+/* BASE attributes */
+#define MATTRI_BASE_SECSHARE		BIT(3)
+#define MATTRI_BASE_NOC			BIT(2)
+#define MATTRI_BASE_DEV			BIT(1)
+#define MATTRI_BASE_ENA			BIT(0)
+#define MATTRI_BASE_FLAGS_MASK		GENMASK(3, 0)
+
+#endif /* __RISCV_NUCLEI_H__ */

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12167606A31A
	for <opensbi@archiver.kernel.org>; Wed,  2 Dec 2026 14:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EZv7LMRg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=BjDBD62W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/7kPCL3+/qIVF/wzr1BrV9NNTdw+Y++zYb/yMiy6uK0=; b=EZv7LMRgldJ8WtugY+R3j4wRbC
	mCYwuSiGkSqnhfDgPyZ81mRTjkWKXNosQMmfNP6NwSbhV6bGww2XqKLjZRd3Aq+5RT6CrZmdeNxqQ
	ziLLyHUPqlJ7PMhBHfFu65ZJmGx/fv+0auN6XEwP0gGRZck2jfaQJHQox2XW7uTyJjO936qoRorBS
	VPgEqzaIXNn+nXUHj9FZG3PXSU6pXFLYXhsK4GoaZLz01S7JcjRPDQ2pDN5l5Es+SONrk6ToS0VJQ
	IfrLC/kpHDrHkWZs0H0kqH4zvURnl9utQT3739bW5YEq0li5ggPPEWB0KNIRbj1EMfIymhmtim0ii
	MnKMW1KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlOC-0000000BlQ8-1RAa;
	Wed, 02 Dec 2026 14:32:56 +0000
Received: from sender5-pp-o97.zoho.com ([165.173.182.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlO9-0000000BlOK-49hj
	for opensbi@lists.infradead.org;
	Wed, 02 Dec 2026 14:32:55 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796221970; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=m9JKA4SFlCbLPsHobw7lCcYoYKNOsdLJXk352D/RBZ+ZuGhG59FwqE/E1giEKv33Z2iaBx0tizzUdMkmTikDUXf68217MfeiTxeQDq8N8hiS1xsp1ptIH/LYTEwq3qUtDjZOSE48RxwkuFY6fHCo+ZqfTUg8/LmTjNZraoLwLzU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796221970; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=z8w36rL6xX3/DcD/Fk5NnklgNS5IZqapWpMhke5u4+E=; 
	b=eStgXUXaUyteZnPnCNhWK1kLOicOncfFP6d2r3+83O7lvdl0ypv8Iwc3hnsswXT4udsOECVsr5dy+0KimIfNXd9/8E6dcrhd+bObgXpBnQprOgwJ5vVvH3zCep5yXURLYJro04tLj6ZcJaKBLu6w7Ya0BbGjU05puF9ACnv4jNU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=BjDBD62WgBZDXEoMtcQoMTUikbH28t00QGWhm5HtBuKZtl4kfIK/juyqXV76ba1Wf6FdS0KE3xx4cfVVJ0x0fge5VKMoE7/lxy9Z4zbZQZONj8nTYZIwdU5SK8S6kdwVGo+LeO3p9OJBLHqOnrJX+MjE7XCMfipwlMsZJow+7JM=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=z8w36rL6xX3/DcD/Fk5NnklgNS5IZqapWpMhke5u4+E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796221959215189.1958267436287;
	Wed, 2 Dec 2026 06:32:39 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Wed, 02 Dec 2026 22:30:35 +0800
Subject: [PATCH 3/4] platform: generic: nuclei: Add cache and PMA CSRs
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-dr1v90-non-cacheable-wip-v1-3-f0b131e4a207@zohomail.com>
References: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
In-Reply-To: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227e74942a87af6dc93526fc05a0000d6c778909a5905625fa7e212a3f9c69a37030620151b874a95:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063254_091888_2B6D94DD 
X-CRM114-Status: UNSURE (   8.67  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 platform/generic/include/nuclei/nuclei.h | 65 ++++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/platform/generic/include/nuclei/nuclei.h b/platform/generic/include/nuclei/nuclei.h
new file mode 100644
index 00000000..db26da66
--- /dev/null
+++ b/platform/generic/include/nuclei/nuclei.h
@@ -0,0 +1,65 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#ifndef __RISCV_NUCLEI_H__
+#define __RISCV_NUCLEI_H__
+
+/* Cache Control and Maintenance CSRs */
+#define CSR_MCACHE_CTL		0x7ca
+#define CSR_CCM_MBEGINADDR	0x7cb
+#define CSR_CCM_MCOMMAND	0x7cc
+#define CSR_CCM_MDATA		0x7cd
+#define CSR_CCM_SUEN		0x7ce
+
+/* CSR_MCACHE_CTL */
+#define MCACHE_CTL_IC_EN	BIT(0)
+#define MCACHE_CTL_IC_PF_EN	BIT(6)
+#define MCACHE_CTL_IC_CANCEL_EN	BIT(7)
+#define MCACHE_CTL_DC_EN	BIT(16)
+
+/* CSR_CCM_SUEN */
+#define CCM_SUEN_UEN		BIT(0)
+#define CCM_SUEN_SEN		BIT(1)
+#define CCM_SUEN_UINVEN		BIT(8)
+#define CCM_SUEN_SINVEN		BIT(9)
+#define CCM_SUEN_UINVLEN	BIT(16)
+#define CCM_SUEN_SINVLEN	BIT(17)
+#define CCM_SUEN_UWBALLEN	BIT(24)
+#define CCM_SUEN_SWBALLEN	BIT(25)
+
+/*
+ * M-mode Programmable PMA (MATTRI) CSRs
+ * Note: 0x7f7 is CSR_MSMPCFG_INFO and 0x7f8 is reserved in Nuclei ISA.
+ */
+#define CSR_MATTRI0_BASE	0x7f3
+#define CSR_MATTRI0_MASK	0x7f4
+#define CSR_MATTRI1_BASE	0x7f5
+#define CSR_MATTRI1_MASK	0x7f6
+#define CSR_MATTRI2_BASE	0x7f9
+#define CSR_MATTRI2_MASK	0x7fa
+#define CSR_MATTRI3_BASE	0x7fb
+#define CSR_MATTRI3_MASK	0x7fc
+#define CSR_MATTRI4_BASE	0x7fd
+#define CSR_MATTRI4_MASK	0x7fe
+#define CSR_MATTRI5_BASE	0xbe0
+#define CSR_MATTRI5_MASK	0xbe1
+#define CSR_MATTRI6_BASE	0xbe2
+#define CSR_MATTRI6_MASK	0xbe3
+#define CSR_MATTRI7_BASE	0xbe4
+#define CSR_MATTRI7_MASK	0xbe5
+
+#define NUCLEI_MAX_PMA_REGIONS	8
+#define NUCLEI_PMA_GRANULARITY	BIT(12)
+#define NUCLEI_PMA_ADDR_MASK	(~(NUCLEI_PMA_GRANULARITY - 1))
+
+/* MATTRIn_BASE[3:0] */
+#define NUCLEI_PMA_ENA		BIT(0)
+#define NUCLEI_PMA_TYPE_CA	0UL
+#define NUCLEI_PMA_TYPE_DEV	BIT(1)
+#define NUCLEI_PMA_TYPE_NC	BIT(2)
+#define NUCLEI_PMA_TYPE_SECSHARE BIT(3)
+#define NUCLEI_PMA_FLAGS_MASK	0xfUL
+
+#endif /* __RISCV_NUCLEI_H__ */

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

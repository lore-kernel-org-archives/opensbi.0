Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F52606A322
	for <opensbi@archiver.kernel.org>; Thu,  3 Dec 2026 14:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jJI06wa2;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=P71mNXyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:From:Subject:
	Message-Id:Date:Mime-Version:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XNJTUB9xOQXd0GDxVBpln/ReFCOAiL0hnX/aI1KPXYY=; b=jJI06wa2XXeTSdcLgvyFekV8P9
	jT0yMDligmWt958AyDo73w4bgzFUKcfavXCAVo3d0un/zebaBjjPoA75V3KgadBDnK2J1TvSZ2+w3
	zM06kTSm8Rexgp556PXkADAb09N3n6knZyUdV/E88r9wqUW24dqr8VYwt3HbcTDbULcJmRBRC8uLH
	+PoQwO1yZsDMYXWpxvGi39CBGwIc26w6kpVUKI596ascqFLH2ZA1OEiWtkMjoH2x9Bdl7xemj4sOf
	D2Hy9Cx3SXhToI3mDhp9i+zlqNmr4eHBLE0rsprPya9EmhRLUtwv2KcyscfgbALFoJYlDPE6CYAgq
	wqzInf6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Au-0000000F1Ju-3rbn;
	Thu, 03 Dec 2026 14:52:44 +0000
Received: from sender6-op-o15.zoho.com ([165.173.180.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Aq-0000000F1II-2w5Y
	for opensbi@lists.infradead.org;
	Thu, 03 Dec 2026 14:52:44 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796309547; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=U6ZiZ40QIfj7sgfBK1M7V0GhDbAkRgzPO5gdl21cqF0WoRpkEi8qxkK4pAx5wiyoOP4IA+fPeLqSBEcNI2fpsjtZ7yH5EhoUMDBL8F9u1BLVoCjHokmZDGspgXeoH5XkKU7f6EoNKIXDzVqQyLq4y7X5XpmomZ62wN22DJts5hc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796309547; h=Content-Type:Content-Transfer-Encoding:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=h+m04cUIDyXYbfN34QN+FQvxUIFazv1l0cbf0vvj6Yk=; 
	b=l8pcXjeEx5TxXX71dM0tfxe7+FvsIGVsGEGwwMlcCDvYpCUGep2gSXa5xVtniWwsu6p5gMCf+/dI7DfIgST3WHx2m98Nx6fa1w7fAaIMB3jll2f8UsE0PpaWaZ9JIIuLbhp994WjQfDHDuf3xZHdwpiJ+RxoZuWMVWgHT1FETjQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=pigmoral.tech;
	spf=pass  smtp.mailfrom=junhui.liu@pigmoral.tech;
	dmarc=pass header.from=<junhui.liu@pigmoral.tech>
DKIM-Signature: a=rsa-sha256; b=P71mNXybHqiexxTU+9p1JZbpghtP6XjTXNPpTNStYk/mdneD/FvBk0qXctyLYdF29aw9D3rtZCCRsPNVvB0eMEWfObUHidivNiHX8A+QOM7Hf89cqHwOPutO0xSCA18Ke6JYYzGEEy45g8bahiJKr0N3YVlLfsDDBnr8y2aRPnM=; c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1; bh=h+m04cUIDyXYbfN34QN+FQvxUIFazv1l0cbf0vvj6Yk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796309543084507.2477263607136;
	Thu, 3 Dec 2026 06:52:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Thu, 03 Dec 2026 22:52:05 +0800
Message-Id: <DNB6KZZZYGQ1.HZOIK4ZZ38GT@pigmoral.tech>
Subject: Re: [PATCH 3/4] platform: generic: nuclei: Add cache and PMA CSRs
 definitions
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Zhuxu Ran" <zhuxu_ran@zohomail.com>, <opensbi@lists.infradead.org>
X-Mailer: aerc 0.22.0
References: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com> <20261202-dr1v90-non-cacheable-wip-v1-3-f0b131e4a207@zohomail.com>
In-Reply-To: <20261202-dr1v90-non-cacheable-wip-v1-3-f0b131e4a207@zohomail.com>
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065242_054241_F149AF43 
X-CRM114-Status: GOOD (  15.02  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zhuxu,

On Wed Dec 2, 2026 at 10:30 PM CST, Zhuxu Ran wrote:
> Add cache-related and programmable PMA (MATTRI) CSRs definitions for
> Nuclei processors, required for cache initialization and non-cacheable
> DMA configuration on platforms using processors designed by Nuclei.
>
> Link: https://www.nucleisys.com/upload/files/doc/Nuclei_RISC-V_ISA_Spec.pdf
>
> Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>

Please remove the blank line between tags.

> ---
>  platform/generic/include/nuclei/nuclei.h | 65 ++++++++++++++++++++++++++++++++
>  1 file changed, 65 insertions(+)
>
> diff --git a/platform/generic/include/nuclei/nuclei.h b/platform/generic/include/nuclei/nuclei.h
> new file mode 100644
> index 00000000..db26da66
> --- /dev/null
> +++ b/platform/generic/include/nuclei/nuclei.h
> @@ -0,0 +1,65 @@
> +/* SPDX-License-Identifier: BSD-2-Clause */
> +/*
> + * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
> + */
> +
> +#ifndef __RISCV_NUCLEI_H__
> +#define __RISCV_NUCLEI_H__
> +
> +/* Cache Control and Maintenance CSRs */
> +#define CSR_MCACHE_CTL		0x7ca

> +#define CSR_CCM_MBEGINADDR	0x7cb
> +#define CSR_CCM_MCOMMAND	0x7cc
> +#define CSR_CCM_MDATA		0x7cd

These three CSR definitions appear to be unused in this series. Could you
drop them unless they are needed?

> +#define CSR_CCM_SUEN		0x7ce
> +
> +/* CSR_MCACHE_CTL */
> +#define MCACHE_CTL_IC_EN	BIT(0)
> +#define MCACHE_CTL_IC_PF_EN	BIT(6)
> +#define MCACHE_CTL_IC_CANCEL_EN	BIT(7)
> +#define MCACHE_CTL_DC_EN	BIT(16)

I'd suggest placing the bit definitions immediately after their
corresponding CSR definitions to keep each CSR and its fields together.

Please also order the fields from high to low bits to match the manual
for easier reference.

For example:

/* Cache Control */
#define CSR_MCACHE_CTL			0x7ca
#define  MCACHE_CTL_DC_EN		BIT(16)
#define  MCACHE_CTL_IC_CANCEL_EN	BIT(7)
#define  MCACHE_CTL_IC_PF_EN		BIT(6)
#define  MCACHE_CTL_IC_EN		BIT(0)

...

> +
> +/* CSR_CCM_SUEN */
> +#define CCM_SUEN_UEN		BIT(0)
> +#define CCM_SUEN_SEN		BIT(1)
> +#define CCM_SUEN_UINVEN		BIT(8)
> +#define CCM_SUEN_SINVEN		BIT(9)
> +#define CCM_SUEN_UINVLEN	BIT(16)
> +#define CCM_SUEN_SINVLEN	BIT(17)
> +#define CCM_SUEN_UWBALLEN	BIT(24)
> +#define CCM_SUEN_SWBALLEN	BIT(25)
> +
> +/*
> + * M-mode Programmable PMA (MATTRI) CSRs

According to the Nuclei ISA manual, MATTRI stands for "Memory Attribute Tag
Registers". Could you use that name here?

> + * Note: 0x7f7 is CSR_MSMPCFG_INFO and 0x7f8 is reserved in Nuclei ISA.
> + */
> +#define CSR_MATTRI0_BASE	0x7f3
> +#define CSR_MATTRI0_MASK	0x7f4
> +#define CSR_MATTRI1_BASE	0x7f5
> +#define CSR_MATTRI1_MASK	0x7f6
> +#define CSR_MATTRI2_BASE	0x7f9
> +#define CSR_MATTRI2_MASK	0x7fa
> +#define CSR_MATTRI3_BASE	0x7fb
> +#define CSR_MATTRI3_MASK	0x7fc
> +#define CSR_MATTRI4_BASE	0x7fd
> +#define CSR_MATTRI4_MASK	0x7fe
> +#define CSR_MATTRI5_BASE	0xbe0
> +#define CSR_MATTRI5_MASK	0xbe1
> +#define CSR_MATTRI6_BASE	0xbe2
> +#define CSR_MATTRI6_MASK	0xbe3
> +#define CSR_MATTRI7_BASE	0xbe4
> +#define CSR_MATTRI7_MASK	0xbe5
> +
> +#define NUCLEI_MAX_PMA_REGIONS	8
> +#define NUCLEI_PMA_GRANULARITY	BIT(12)
> +#define NUCLEI_PMA_ADDR_MASK	(~(NUCLEI_PMA_GRANULARITY - 1))
> +
> +/* MATTRIn_BASE[3:0] */
> +#define NUCLEI_PMA_ENA		BIT(0)

Could we name the MATTRI field definitions consistently with the CSR names,
e.g. MATTRI_BASE_ENA?

> +#define NUCLEI_PMA_TYPE_CA	0UL
> +#define NUCLEI_PMA_TYPE_DEV	BIT(1)
> +#define NUCLEI_PMA_TYPE_NC	BIT(2)
> +#define NUCLEI_PMA_TYPE_SECSHARE BIT(3)

SecShare seems to be an independent attribute rather than a memory type, so
perhaps MATTRI_BASE_SECSHARE would be a clearer name.

> +#define NUCLEI_PMA_FLAGS_MASK	0xfUL
> +
> +#endif /* __RISCV_NUCLEI_H__ */

-- 
Best regards,
Junhui Liu


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

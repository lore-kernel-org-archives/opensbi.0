Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 518BC606A320
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J3GFlqDN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=hbM6KRlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ahYDak8kmBPM2DLCTfN1zKSj7wiYblqiZfjg2VVewD0=; b=J3GFlqDNYVMbs6svlLx1Iu3iEn
	Z3o1vBN20Hnvrs5CAdm0xL30SCtxiwkdwEJqBf3F7WzNdiRUUP9tV2OVdah9Ac/0g6Q2ROS2uDeqz
	wf5vz+OhA3C/cap+ZgBlHiXTspAZrrf4IsT5ndZmnwCGAdyLIBnq1F03sLNIOW6sOm7IXn7n2de9g
	jsfHVZUYEb5FTlnbnGt6VHgD3a7ebeTeLBps1qi59U8sybmhOFsZGXJ5OCvzGxrjWykW97UqC1avx
	w0eps2uifrW+Dp8YRvlhOIiMjeEu3g3d2kbq73W9lR8E50h73FHsaGdZTOcEveIa52y907+9eXL4F
	eNrdfDTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMl-000000044by-3yhS;
	Mon, 30 Nov 2026 10:12:11 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMh-000000044Ys-2HcX
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:10 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f04bea9a93so89802555ad.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033527; x=1796638327; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFSdAUyUSEvWrm/LsLE+6TeyYsBv/D27JgzJSa66fdE=;
        b=hbM6KRlUBfQK4fm0dLFx3CAaSWXjo/tePwwp1WyVHvHiWsBtm8xHMvXY4sBFeJueHX
         tMeYsDw/oZ38EFxxI92IsH7SG4l1KtQlD+53+Ziz2wujLUWr2GEsxJw2WyW5M3qmHYQ5
         Hd6HvaSKvLjswo7YXe3teBG41ZgsUGdArNRlVu+/uMomEb2ITPqg9rOwuUzh9Kg5Daw8
         clHnsXq0hT4KVgajnxMaJyWsNnt9nWky5x1OUOCy5Tl9rg9gQpA7L4Gbl/nNrXGKEAef
         3ml0s1FwxC0CKj1Ar36hgM0w+Her6lv8UJu8rtIY1aJroAUB0Yu2LGyDR5q7fJC5gzby
         aZDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033527; x=1796638327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KFSdAUyUSEvWrm/LsLE+6TeyYsBv/D27JgzJSa66fdE=;
        b=vCrJwnN8xrwoivL+liReP/WaFyoZpzMzYKpB8QR4kI1O1qj+6NKZjS0QwbnsjihMfE
         x1h9JafsuNWbw6sqhPVv3/HXL+sdvCtaelfiAZmgVukRoul+U3GXNvHKCHH2P24W2Vot
         p00Xsvjnc9Onvvf5EQfO65X9fk/ztmQ+T2zWmndtePYIM4Ff3JJS3FLoj0pZPGGak26b
         hlblDfhEMwnmPFjDaVs4qyXL+n+kgcVoXF4pxppJy396oQMwbuyDoeWxIm7eTVf4p2JT
         ibctOlX7ajXF4ZD1LOpc+h+D1Vdtaf9kUVVuX/3IubBsZyPcWCs5M1LyCGxVNYZcFQOp
         6ziA==
X-Gm-Message-State: APuU4Z+Ag7MUNZj/MxESuZmit5FO648DLqtGltPCW/GXCuHiqsLEIdoD
	n003ghToeshNEsVGTYyXJQwE/konH/WxBTraipqOgUMSp38D8SL1pbk5h9sy49a2Rp+epgQncdQ
	977+hKsxUGvqUcZpIpkf48cmDdJ10MdF2/4b9YI6ZrSzXzLzbkyFd8oPaAsPiyn7kKlA6aUqvrT
	Uel4eBLDXWTfHhdE6GlrzDI1gY+AMM+Y3izDoA/h3qB6z3UP58kruSzQ==
X-Gm-Gg: AZFdTZeB7KCIjmFNslrYubAkRknKJJSzWW8yUNeMtQx/nHPrwIzFD6uUsXQPDkenWNC
	bRCbXxf3uLh5ZyLZmiU1mROBHRqvmYIYjly+ARJiPvGd3V7lr18+uwxlM+jrXBKibZBR+ZjeQH/
	+E18mWGKeuKollthQ0iOB9sBla5NPQ3yyWeH8VowJW6CAdtgo1B6oKqMCQrnyGEfcTCflmI3E3/
	PxnXbTgvYJ8YyBm7uLkv/Cij0pbeKZ8xZy+7IamXbv2wdA7OB31t6L2p3LZg5zqGQ9JuOY6cAMw
	IjD0488Cfo9EnV05XWPFWPtoZMKVfO4D4do0M9j5BdtyJEabyTpEUVDcwQoJ2QZKYUnio4MYCBh
	q51O+j2Bt9Jysv/tcJvbG0KFLpwYYKeTO0iHfYZ1hZYFBWcakc5PJXVwb8RH50LlpIlHdlH5DTt
	Lv849Xdq4VUE0CzWzyLUbOo/wlTh8KxeHqN3AjYnveOs3LLiGY+3QZGUvCmJ83jrBApygAqnZeo
	nJoFyx+wU4dWzFe+7dA1ITavPvUkSkSAgKbhRpKZNlKCiJu12cj750y3+CQ2deqeTvun+qJyd5p
	J+8/8KBSORD6OPn5bt2RMDbzCVw=
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr356553755ad.12.1796033526690;
        Mon, 30 Nov 2026 02:12:06 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f070a12491sm139236135ad.8.2026.11.30.02.12.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:06 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 05/23] lib: sbi: hart_pmp: use sbi_hart_pmp_addr_mask()
Date: Mon, 30 Nov 2026 18:11:29 +0800
Message-Id: <20261130101147.3270879-6-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021207_586741_F923FA3A 
X-CRM114-Status: UNSURE (   9.99  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use sbi_hart_pmp_addr_mask() for address-limit checks in regular and
Smepmp configuration rather than duplicating the mask calculation.

The shared helper avoids invalid shifts for a reported address width
of zero or at least BITS_PER_LONG.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_hart_pmp.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index bda641c5..26864fd8 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -243,15 +243,14 @@ int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 			      struct sbi_domain *dom, unsigned int start)
 {
 	struct sbi_domain_memregion *reg;
-	unsigned int pmp_log2gran, pmp_bits;
+	unsigned int pmp_log2gran;
 	unsigned int pmp_idx, pmp_count;
 	unsigned long pmp_addr_max;
 	unsigned int pmp_flags;
 
 	pmp_count = sbi_hart_pmp_count(scratch);
 	pmp_log2gran = sbi_hart_pmp_log2gran(scratch);
-	pmp_bits = sbi_hart_pmp_addrbits(scratch) - 1;
-	pmp_addr_max = (1UL << pmp_bits) | ((1UL << pmp_bits) - 1);
+	pmp_addr_max = sbi_hart_pmp_addr_mask(scratch);
 
 	/*
 	 * Set the RLB so that, we can write to PMP entries without
@@ -386,14 +385,13 @@ int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 {
 	struct sbi_domain_memregion *reg;
 	unsigned long pmp_addr, pmp_addr_max;
-	unsigned int pmp_log2gran, pmp_bits;
+	unsigned int pmp_log2gran;
 	unsigned int pmp_idx, pmp_count;
 	unsigned int pmp_flags;
 
 	pmp_count = sbi_hart_pmp_count(scratch);
 	pmp_log2gran = sbi_hart_pmp_log2gran(scratch);
-	pmp_bits = sbi_hart_pmp_addrbits(scratch) - 1;
-	pmp_addr_max = (1UL << pmp_bits) | ((1UL << pmp_bits) - 1);
+	pmp_addr_max = sbi_hart_pmp_addr_mask(scratch);
 
 	pmp_idx = start;
 	sbi_domain_for_each_memregion(dom, reg) {
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3667B606A31D
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 08:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5iOc9Co;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ZQbRWVK6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LBdD2dQ53ROWtxsAaw102jEVL2KtjbAwsMWhfma9EOk=; b=k5iOc9CojI1Nl6sif8RWog+MOm
	p2occoG+wwdFy5yCNq6NAw0MZvLjVRBq3tP/tLR7G9pWu9FL/2wnOX0ui9cl5nhBXA1Fl44v50oXN
	iJf+Zpbo41TQVp81PxItcNUHLGuGaTR3tRgIHTgJZh5maNlcBP5CQpcKRoz5WzdAeZgqVNfz2kPvv
	oX9fy5Xns7FeWXS0nOh2t8LrqSIWgukIkTcuFtHrPbFWPf1e7tT9dn8e4bgPyO/5qnuKwRvNNFcn9
	2ngG6FsLG3e9EoEroQ2Q7tZxzXR/sFbDsCTKxirv16v8vWhhsEtiAnw6gbpHJFBlMHrCBjNgp/f0X
	9xg4yFSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZAh-0000000E67q-3I1K;
	Thu, 10 Dec 2026 08:06:35 +0000
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZAf-0000000E67N-0O0z
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 08:06:34 +0000
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f07a960666so16305715ad.1
        for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 00:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796889992; x=1797494792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pV4I69MkaFid81uGNYQCFe9sPDXgdNng9gusPN6CMuo=;
        b=ZQbRWVK6mI1aky+76kmH5zhbL5CqlD677kewm7zERlFbyHLBsbpdXGqZI8RAVQ9s69
         tzAaNoxhXHOYAIcYOZ2EW9JUKD0xgrp3QD81xQ8WcFTaffp8t9VVan5sznAWTHDG6GvR
         WWU8izkG9ErSOUfBBN0ifiH0PhjvhMPRY/38fKY1XhfdyiaAFVaG4IOPb0o6xp1HRViU
         GPSHgtCVBzYcBnEHUARcFo+V5LOSB4BK2rRACxcSbsnWfC8G+27p53kwA/TkRUtA/auP
         JPtBZm537C9RkyfE4Q+d3OG/UcpTpBFAHMBH3ZBQ3NaeuuHsklyGOIGielIPJQLbovhg
         dHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889992; x=1797494792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pV4I69MkaFid81uGNYQCFe9sPDXgdNng9gusPN6CMuo=;
        b=PYkRXf1oQtWAaz4Dw65kyFd7+nVI5ZdUj3DPnZa3ZePhfNhUUPmMcqE1sKxGDKZ2Tj
         NP9lBFJiiRcIXHxYRB/Spy7LJbZcQwIuy+8q8y8gtYAmDjaxDxj1u7t/PuYJYU2Krt51
         Q7wNsdfVZ3X6Pzn6c5WIRYPRVo0yCf7s1rli54Snr2OH883NB3so5OgtGZ+/pX0tHOIb
         uYsfNVtj2yKzBJv3xTboI5gzn6U3tZZpTOJYkjTKLpCClnpE8clsoyTDIl6U/E92Utmb
         vVpJ7VmkH3WK54jv+mwqOlvXi/cAdZZswGMp/ZEFAVKJGnW+/VoYlnKVAyXOIFYbjDal
         0ZHw==
X-Gm-Message-State: AB4q+uHltnl50rwaZ0a+dShsms+tkg7Q6MxZlR2lJCAQRMy1uEDlsR54
	0HmxxOVtF337/jd/9xusJu0P5I9Spax2S3DDR87rX5GZ3PyoQBDaNh9CIUhJpoA1S5f9c4pRcrf
	3ovxiZWIPxj/uTGW3vzhlHriozUOHmEw0UFDtZoBUbTkzLw2E6/0Fe4yjiwHg2tQBdttZMY+co8
	mSJzPXgEYpR4a7XkV0vxP9AiWlnSVqAdItjTYr8oRFMrM42hmrKZw=
X-Gm-Gg: AZFdTZcShT3y5n9L7jaSMfSwom7CdBT1nwFm1Vko4MIYga6+EYvT2AdLGLQ9P4/EfOr
	LpiJ4UKLu3Vn6U96mkFBRC2NQizuhTXLDiyyI8FvCalmCxltH4o164v1hWTriN4BDCH+UYa5uRA
	82dzJChwgp/O+nuaDuFdIQZNHr6XEbYzuNBC2M1amEaYVi8z8lk/QV57fsk8OvH2LN0JdBP9Vjs
	ai34dcGCSQAOezwGx0eui+hmfSD46zKE8Cbr64FKRU0oZISaNq2/tVc7kY2f8H+EP2en7aUQGGV
	RmLFs8/hikzz0CAVSMCKpcp39kstEneEmvauxz2umOaQXP1FMTbViX+dAYv2W4w3AQL7yRHf8B3
	G5O79NCDBtNkM/g7/BjsjqXnkBjQDsXpgvrZrGYzREOozo0ZSkvZm4FinudnRPoLnhv6yW5QW3A
	q5QOP5bfSURZlUkoSr8ydm8eV1NFecfbxLoLrm6//aE8taNfExASPLCyvkSm7ybQ6eRsiuTot29
	mKMArrGU2TGaPE9tZIQ3nTi6CIZw46G1peDsv/tcOF7slTbFFfb6R9uxM51W8Rl3N8q5j6bSoVZ
	Zdu1KLrD/4/FqGPUYxfBJS81NtQ=
X-Received: by 2002:a17:903:3c2e:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f42c3ebd72mr54294655ad.16.1796889991707;
        Thu, 10 Dec 2026 00:06:31 -0800 (PST)
Received: from localhost ([136.226.240.181])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4683eb31esm4625375ad.65.2026.12.10.00.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:06:31 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org
Cc: Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [PATCH] lib: sbi_domain: check target domain in add_memregion()
Date: Thu, 10 Dec 2026 16:06:23 +0800
Message-Id: <20261210080623.3570938-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_000633_487416_0FE19957 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

add_memregion() takes a target domain, but the duplicate check still
iterates over the root domain's regions. This is a leftover from when
the function only operated on root. Check the target domain instead.

No functional change for root callers, since
sbi_domain_root_add_memrange() passes &root as the target domain.

Fixes: c4f098bfa316 ("lib: sbi_domain: Allow adding memrange to a particular domain from drivers")
Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_domain.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_domain.c b/lib/sbi/sbi_domain.c
index f92ebc2f..a234affa 100644
--- a/lib/sbi/sbi_domain.c
+++ b/lib/sbi/sbi_domain.c
@@ -833,12 +833,12 @@ static int add_memregion(struct sbi_domain *dom, const struct sbi_domain_memregi
 		return SBI_EINVAL;
 
 	/* Check whether compatible region exists for the new one */
-	sbi_domain_for_each_memregion(&root, nreg) {
+	sbi_domain_for_each_memregion(dom, nreg) {
 		if (is_region_compatible(reg, nreg))
 			return 0;
 	}
 
-	/* Append the memregion to root memregions */
+	/* Append the memregion to domain memregions */
 	nreg = &dom->regions[memregs_count];
 	sbi_memcpy(nreg, reg, sizeof(*reg));
 	memregs_count++;
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

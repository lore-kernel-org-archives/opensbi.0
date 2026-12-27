Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAE5606A31F
	for <opensbi@archiver.kernel.org>; Sun, 27 Dec 2026 22:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=niKVKgy2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=UlEeVcf0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2iQiQlbKzoT/3S32zknh01CwF6YSoio5neLHcbkf3M=; b=niKVKgy2YfaWb/GBLFOBV/XlmS
	0nkXxNGafBeqrq7gpKIE8qhOYECMUrukcllW7XF3iwRPee00+gNUZ27PIVDZOHe+bAB4TLy3gLIet
	Hh/0mDciMEL2DojcNcZEw0rySDEZkKMphTn0LG1pwaQTHzsldk9yxaDVdIke60iUQ2yP+rjouTBms
	/JRD8Bsu8QF7rNqugACgPBagXVY8EQjJnDjPzD6tGlmh784Bp+6ETnUyb5/gVIPr+SMiBbhPYEGHU
	kpfDoyxE52c41KtXkw9RSRpJNCY3ObrwI/PXxsI8UoGf0Td/aJp03AmHfso/2j+EvL8jgs3FggBGq
	K/AhrgDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhwqp-00000001Lp9-0N71;
	Sun, 27 Dec 2026 22:36:27 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhwqm-00000001Loq-0htE
	for opensbi@lists.infradead.org;
	Sun, 27 Dec 2026 22:36:25 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38adaf3b69aso5036129eec.0
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 14:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798410983; x=1799015783; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MrK506vz+ohjbv5iQDhEcK4sUPbybjQ04UuGcd+hcA8=;
        b=UlEeVcf0CYqumtnTs2/Eo2aTyRifl8irWnCWYC5FUZ4OdcaTaQyuCFQtMm1iv2Py0x
         KN8oQ/gv2M0uyc7anoKfYyFnkjMQNjLKjbis0NMig16dAhrO3/m5kZuNXNuA9uF7n3Fq
         nJB7fHWCe3GAv8ldJc73IOjOnZFaHWz4INNAjoohk85xQiCq5mSzMiSea9LeWX8Oq7kI
         0HrtkFAElGeqyZc0A4nN8eobCoG84oS/pkiQ8MLUhll00DLcChBaSZvby9MTV1itm4jU
         8rQK8KhCy2G34gXtZfG+8nLwoExlUZbauchieIT7b+5QVssFNyWM5GcHl4c1mACH/pv4
         5+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410983; x=1799015783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MrK506vz+ohjbv5iQDhEcK4sUPbybjQ04UuGcd+hcA8=;
        b=ZC2WmatyFFqSlKCURPa8miABcyoIbNbqJjPgxnCF/VbGiR5CfCBrjzWQVFULfmORWY
         87Yq7LB3hoJ7PcGCAgUK8ipCTdj5w8/quF+4VC/XKmUiwRbtYJaNtZn5SmMLIPPdB+H4
         fzGeY99KBmDw48Xu7k4jljEz1XisTBsvootexdipZhqZiE1xb36HbRAO9v3d8mebrAgI
         WSBay/DrYvbEZqpH7CR3UAqr/lVQl8mtpV+vPU9cAwkIOZRBWFBvdibVAk9/6eAjcEla
         EYnN91ear0CMBEDT1+bR1clkKy878fCMVkMKGxOjVei95Y45vdM27Q+h/ZPXh6n845PF
         Wk2w==
X-Gm-Message-State: AB4q+uESutQRx1gEQ/McYCAqIuIoMbVSFC8Kc4Tw6+RnmDTOZh6VEMmn
	KockKODqHyqRM6qTFFS+HES5GwxPEtwDXTcxNjuOYyu9cCzjkRKk6CalNjHK5/07uYYAoSho+kA
	wv3cE1oe5fMFb23Cqmrm25DB8QOMjCZ1U0IKWF1ajJFLpBZyWTjD1RIE/HQy1ed9NSiCfznZfdW
	gYvxbr9KBqEjSlplixhp4JKato1Fy0PdI+SVcB8W0Hbl5xMnxwn+6JVDI=
X-Gm-Gg: AZFdTZesFpTQPsu/kpFt9tsy++8k4uwHzw7JW2S2unz6ddDO7mvzG38pHPC3Fqt0FDi
	FigRr5SOazKYhhNfSnoKuPiFYKf2Rn6yDCp0R7rPCvmSXtjslI/qwFDeSM8qZprfXWKUqhFMiDi
	C07by0k9fS1CTkLY2VTb68V3DtPiSYgzxbAdlBHktsnpSXInec8ys2TmVQKOgE72ZJgfgikUWkx
	y8WJA1/Tc5jWzkSCDEob6+w0jVkxlasbhuAOzJWpJl3+TdLJuLWqdts8U4ZNFfw1p3Go1owzF2n
	Zz42szo8p9nrSdtq5YcWQKen9NtmKaudk2+304BOGuGiZfN/C5JN8Jl0zt4U50EZfsI0QKAbwI6
	rsoq342yElusbgNuYKMAl25MmvnXEGvzTONO5vlKvuFgU4KstIqTxFrD19sZnkO+S9G8AwL5a0L
	Jsgxw5cAsn7uCmDdDr1MylKxI2CUnYZwwJ42ew2cvBhgWj/WX0wP1+6bgCgb1MyxfpMYixdAjoB
	EnTzVxVl8IH4W+LNc5BwcoNUB3Kkz4IKOvq+FGeh/7xw6qD1HppXsv5xUfT9G8tI3t6WSfHUhnO
	Q3PD/DQbuD9joUoIYEhR9gfuvwmygt2HuHTjt0zfE3wQ66xcvPT7uhy98oiksTpHT8Mh44y0meL
	OojWYf5MzaRz+YaeYTuk=
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr27483322eec.13.1798410982673;
        Sun, 27 Dec 2026 14:36:22 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm46938913eec.28.2026.12.27.14.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:36:22 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] lib: sbi_hart: Enforce transition to lower privilege mode
Date: Sun, 27 Dec 2026 14:36:02 -0800
Message-ID: <20261227223621.441890-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_143624_220032_566BAC77 
X-CRM114-Status: UNSURE (   6.50  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A next_mode of PRV_M is never valid, and sanitize_domain() already
checks it for each domain, so the switch case should never be reached.
Defensively hang here if the next_mode argument is erroneously PRV_M.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/sbi/sbi_hart.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/sbi/sbi_hart.c b/lib/sbi/sbi_hart.c
index ae24720e..c1723df1 100644
--- a/lib/sbi/sbi_hart.c
+++ b/lib/sbi/sbi_hart.c
@@ -814,8 +814,6 @@ sbi_hart_switch_mode(unsigned long arg0, unsigned long arg1,
 	unsigned long tvec;
 
 	switch (next_mode) {
-	case PRV_M:
-		break;
 	case PRV_S:
 		if (!misa_extension('S'))
 			sbi_hart_hang();
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/fix-switch-mode

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA090606A31F
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 00:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sus4XRdM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ioRRwxZJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tAPcQC/KV3ICTso+9SNUYJ8AhfIKQx/T/g6QQm5vOMY=; b=Sus4XRdM7E1IKhkAEgtI59Rp2b
	KSifo25b1JMJ0/w4GeVHCpZjghiCSqTVZ6Jav+jbFYORyHytdNZkRlHhqrdik3M1m8RdPu3TIH7Gc
	MDq0Y8vFxoVNUP3OOdYFGYpSzxlA7QwYl1qtElNFp70uS751POGQELpzCD/B69FChm121C8HswMiM
	M2ryaHiihwCq24+xOgzKrWUPdhJH5055KinzbhYWCx39Ud9lBA1RCQB5YzhceEAtdzhQ6kND8RmDa
	glx7Fg0rxaOwIkzsoU71vssZ92cCaUbqWcQmWi3MtZBBKxZelEVIsMMSse4hzCSmMrb1JGMQONbqp
	1fyJL8Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhyM1-00000001NsA-0332;
	Mon, 28 Dec 2026 00:12:45 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhyLx-00000001Nrl-3Xnz
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 00:12:43 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38ab58f2d41so11589464eec.0
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 16:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798416761; x=1799021561; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HCymmMOTwbStCx6rn1cg16liMhZ1VDqskQoeW3KAEt8=;
        b=ioRRwxZJ8n909PKNVXruWweGXgfzkKmhI6Cd4vHFjEP4kcGSxpv8P0Qbw+ZvwfBlht
         /aYuk80SshDWQ+0DMQD2ErkFGtpv3kFcPfJKKDAx3aEGAi9JNNLC9h6atjtzTOvBlmoE
         nSXs/lhAAj0DVia/FGhHo1KTPGZb0G2nK8kUBrBmzD9iLLJ2pFu3mcS9EnXLXPujK+iU
         M4PepFKg/4HbM7O8tQyGd0uSN9dvYrwLNdFNsO4tyuSjwIvbJVHipAUnpUQS2xjeThML
         Zfe5AJN5c2Vfmcmmy1X3/otlsE5ZihFmchtVw2SfZs+FCMRSMbd9RjgxzgH71NrV0kiC
         CNJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416761; x=1799021561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HCymmMOTwbStCx6rn1cg16liMhZ1VDqskQoeW3KAEt8=;
        b=cAV3MU8i+mJRiN+Uq80akWkOuQJFF/2FJMZROHOHsZvW11ANcxDvoGFnb1aJNVk6mm
         med63UKhpcqEBep676PTaoRddvQEf6HuzKwFGZyYKBLBMJkOHhiJ+JfnKQhtjNoi3q6O
         uLxoYpDqMn5H7X6Jt5Un8KGaq/tC1KRA/mr8whbkBBmFG1nJ/QqVD/n3OIggSC3Asnjs
         IRY2QHGgPb2GMgfSnHrpqg8pFZ56XRa8gt/lUJ1BVVFSHzeXqjtfuClZx+QppMSNAbzG
         CfeMdi9Gz1pdivu6L7M/mHaBBe/aXM03bIc6S04+a66q3HXCwLtdcsVX/5n2L5kA0R/c
         TdVg==
X-Gm-Message-State: AB4q+uEHeiCjFKEhUtref4oeHdhA20PzBFIxrUls0QccORVh1OvwbKj4
	4S5JUgNA/U2aBYe6xp1vi2PkPGu/WrMZgChlSW+x0E0uTUEBcc5xP5YjQ5uOhWTTeSpanIRQzyw
	i5ih0kadBH0SzaPn7/TyiJinwYbK3o0cc9xNCLNwOcqWDoKR9MaTxzMHRLl0MDHJJM9kEt7K2//
	ZcBmY9yTBzDd8+Yq4nYcmGBPpgvusQEPskel/j8qkarL6zlPeec6NQ2UI=
X-Gm-Gg: AZFdTZeymo+bBAA07OH52N4a/EEcYadtaLNnOgmAE1pWwD76vG334hMPRUTkcv/WP+n
	l+MPjL4eAVbvH90S0mZAml29CpfjiQsp43x2K2qNix0GLFZ+JvspD5dPQaJOObJZHQarxx3T1Ay
	ReSE9DrYMizChkbzpakijktz2D1u7JcgWKyNRNl6ki+yC9AHH67pSs3KjTB+Gy1UjKsc1oH13/S
	EtCBV6wkUEl6P6sZqlS/Z2R+6NC6lA72O0v6z0V8MbOlR57rC61R6UQ97pyRC52U30qZFlcjw2R
	ludc01cpe4D0PlIqClPK+p2GiROe/n7koBcVk9Dlo150uw9HpHJHXjbTMTECniQg8ETFJjMAxun
	gXTm6arH8YaaRgB+gPxD1NXqShnLAgXsaEaNZXUzVoPORDJGf0zY+rTrQwSlUHBkKz+2UQNWeR7
	KXNDdE44Zy5n81dvEjyt0/XO0VFV7myDVmbjynPW06blj9brvZW+vocrOUEpKl+KLsVSRmF6c+s
	WmxRy63jfEPsycH69t4zf1+joAzzX0bG9uNndZgb2dDkDABbV/H8GzOIz/7ZnV4csPnH8hgDHUO
	QFPB1gyxG0goV7KCS8rIXMCqOnmFeiJ0iX3o7LKRtaHNSUYS7oD3+M1X5BUvyN13jKX3rpFf
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr25973380eec.11.1798416760337;
        Sun, 27 Dec 2026 16:12:40 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm17352355eec.17.2026.12.27.16.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:12:39 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] lib: utils/serial: Update BL808 UART compatible string
Date: Sun, 27 Dec 2026 16:12:17 -0800
Message-ID: <20261228001239.517397-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_161241_919323_C75F21FD 
X-CRM114-Status: GOOD (  10.43  )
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

While the BL808 UART binding is still in process of being upstreamed,
there is consensus that the vendor prefix should be "bouffalolab"[1][2],
so update the compatible string in the driver to use that prefix.

Link: https://lore.kernel.org/linux-riscv/20230607195027.GA3894404-robh@kernel.org/ [1]
Link: https://lore.kernel.org/linux-riscv/auQxfw7NgnfnVi2G@debian/ [2]
Fixes: c75767c82fd7 ("lib: utils/serial: Add Bouffalo Lab BL808 UART driver")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/utils/serial/fdt_serial_bl808.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/utils/serial/fdt_serial_bl808.c b/lib/utils/serial/fdt_serial_bl808.c
index 99e19bae..54f0843b 100644
--- a/lib/utils/serial/fdt_serial_bl808.c
+++ b/lib/utils/serial/fdt_serial_bl808.c
@@ -34,7 +34,7 @@ static int serial_bl808_init(const void *fdt, int nodeoff,
 }
 
 static const struct fdt_match serial_bl808_match[] = {
-	{ .compatible = "bflb,bl808-uart" },
+	{ .compatible = "bouffalolab,bl808-uart" },
 	{ },
 };
 
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/fix-bflb-uart

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

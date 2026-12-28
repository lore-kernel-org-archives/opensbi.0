Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB67606A32A
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 00:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sGzAtuEO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=H7GBl7ZX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=etYu4r85a2iyrUKWY4ATjwRcs3tZNbefhhzEajGO7QY=; b=sGzAtuEOuDKFiiyHoBD3XTZNfG
	PGu24Gt/reEVbm4/laWZevBkmAQCjo3ELv7qPEsmoHxEcN2wPeIUG8OLvTHGm6gauxIDSKEPAVedp
	aBF+dAbCGfxAMIcjX4le/bQ0ufaUTIhyKeNyHDqTw6AGlaCj2ENwHfVZm/YzUJ3mf5uaRL+QYiXJf
	MAPAQxcgw1fXiaM7JrV0yLOahzUtR3yLSm51eI1bnpbJ3crIcsQd4MWl0srzI68BoPavB3iYSw+Mx
	+raQzL6pWaNQ5wQ5rzD/pZrwcOYrVhBSjH+4zO0XsO6e+ZEfQsWoTfIMBce/p31AqvvnMB8nvOA30
	59GmD09g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhyke-00000001OSb-4BOs;
	Mon, 28 Dec 2026 00:38:12 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhykc-00000001ORq-1NWv
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 00:38:11 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1d854b2c2bbso169687c88.1
        for <opensbi@lists.infradead.org>; Sun, 27 Dec 2026 16:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798418289; x=1799023089; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rXEiwMcqAXApTZaETSLi9VGHZjylKHBBoUhiWZMCRN4=;
        b=H7GBl7ZXrYTxWfzKtfmSbMoFurvEK+p39Kbk/+MYBxMD/8Pjp88dddwIqBLaNP2CPa
         Lhvm0YwV7pECGDDnyMpwmAZHjdqIJHGZa2Z8ePEfkce9MAxHk2vHXldVgcpYZ5sJZLwM
         /71xMNhF8t5x4LF9OZG4grTrRqB2fXEnCtz7+mXbseFRp3iv5b6F0bNYQVDq7Hyh9bhI
         nZS7vxALMQFLrre5p+7MgJZg3CcVxtSF+dXZfNICIfamG58Bwcpyhw62JAE7lDoVg6Dp
         TWbdEL51vvaEElLjMIGTp2JkAQix1cDAKgheN6hMQ3ema2Oj5TOLf0pGqWcfoNesPGjw
         xBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798418289; x=1799023089;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rXEiwMcqAXApTZaETSLi9VGHZjylKHBBoUhiWZMCRN4=;
        b=PlomhVQD5LKhFhi5r9yjFjMCFjfq6bs+mU4Y5MIeY5FGxi3N7oB3DUa0XXprZUHlhL
         41krg/aN1Tc9uJfs9ArREfSWXQQXdxSCAjLFsHSS6qO7o5BZoh6SimV+9xlhFxSd3HBu
         1eXNXgqLYTXyePgypsnJFX850k+P2slgbALF9w0x4/npf7kdK+BIIbOJKGloCQ+8tsuL
         jwArzRTOsg6AHdo+8e/iMeAU0Jx+2o/LjUbCG4EfH4Bku+a9+ZHQz9SQHdjFtLS7DxFX
         QKHdzmvvXY6zVT7GEiOzumLdUorMekvDrlz6T6E41Il1+cr1MvBqf5NdTUAvl+6ICcRO
         mP9Q==
X-Gm-Message-State: AB4q+uHQmTa2HX8ZAiLee5r0XR2zB5RwF7yh45j8Sv/FHaaEqicKFc9G
	4EnSfxiqR+pyJT87RC+3aaJsyequIAsN2nK7GK86tyuD6SMFfh9tboj1Dh4cC+DtSDCRdxhc2V+
	758DmW8YLkpD4eLca39Rh2klL4ki+MKtCHQfJsFoll2u1n5+vYO8CfzMGSIPGPkP/WyRAcuC71d
	XmBCSFp/QrL6Euv7XFXoY7g3DC/TV/BpFfs7JJhRLoqBw8BxrIVDYZqXk=
X-Gm-Gg: AZFdTZfgwoL+1kxrxT4UTfApcpPg43iQDq5xy31mp5dN8ubWUKSGksam69DR6FoSJTp
	RFfwqmlF0k+rZ9SbLLKXURMVXqIQpcGy4C4GhbDDdB220XnhVfmiRTFB/0xU77VPvIDySfS5b0U
	iDdCqZUutcLk+rLUW2dHg0VPLhlgy8py6/DEKj7Uk/61EIiP+ZD0Tgs5Y+XbFwq1/YFpFALdmXM
	JFO6Hp7uTQQBgN70eFyYbfEEwSjJM2/InDScHGIVvMAZLigd0HOrgZAJVUCeakNUzlHdssLmnGX
	7OKzgadLFjwGk2ON9orEG/VZ5SsTqHfMTXuzy4uVdB9n6p3/IlAKAM9d56/QNnDGuBEVoqTQ570
	zO1arY28c6nOdGFeIzyNx7wHma+sDBJ3NfhPDWc5ciWo2OCJyVFKd/G8g89fOwApP15o/eVl2zt
	N38DCEoSazO0um6+B6qjBm0b+BneL3z1HUoXY49iYTjob1s33hZjtPQsxpZ7OnxGUHsmS9FVwqO
	wsHD82lfDVykc7S3i3j7zwpz/2AxY7R06E8EsikE7mOa6S0WPCSKpsdob5foDAMbSFXPDTuoxpk
	lIO/8ROP9naY8H7/HUVsTnsYqoviOUZ5mDkEVvjXQXEIL9cpDD86p0EB9iubU+7S3AGLGeJY
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr29638915eec.15.1798418289116;
        Sun, 27 Dec 2026 16:38:09 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm48722453eec.29.2026.12.27.16.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:38:08 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: =?UTF-8?q?Manuel=20Hern=C3=A1ndez=20M=C3=A9ndez?= <manuel.hernandez@openchip.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] platform: generic: Drop duplicate final_init implementations
Date: Sun, 27 Dec 2026 16:37:58 -0800
Message-ID: <20261228003808.528889-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_163810_391773_EDEF5DDC 
X-CRM114-Status: UNSURE (   7.79  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ariane_final_init() and openpiton_final_init() are strict subsets of
generic_final_init(), and the additional actions performed by the
generic function should be fine to perform on these platforms, so there
is no need to override it.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 platform/generic/openhwgroup/ariane.c    | 17 -----------------
 platform/generic/openhwgroup/openpiton.c | 17 -----------------
 2 files changed, 34 deletions(-)

diff --git a/platform/generic/openhwgroup/ariane.c b/platform/generic/openhwgroup/ariane.c
index d0ef2ac9..7aca95b6 100644
--- a/platform/generic/openhwgroup/ariane.c
+++ b/platform/generic/openhwgroup/ariane.c
@@ -97,22 +97,6 @@ static int ariane_early_init(bool cold_boot)
 	return aclint_mswi_cold_init(&mswi);
 }
 
-/*
- * Ariane platform final initialization.
- */
-static int ariane_final_init(bool cold_boot)
-{
-	void *fdt;
-
-	if (!cold_boot)
-		return 0;
-
-	fdt = fdt_get_address_rw();
-	fdt_fixups(fdt);
-
-	return 0;
-}
-
 /*
  * Initialize the ariane interrupt controller during cold boot.
  */
@@ -134,7 +118,6 @@ static int openhwgroup_ariane_platform_init(const void *fdt, int nodeoff, const
 	generic_platform_ops.early_init = ariane_early_init;
 	generic_platform_ops.timer_init = ariane_timer_init;
 	generic_platform_ops.irqchip_init = ariane_irqchip_init;
-	generic_platform_ops.final_init = ariane_final_init;
 
 	return 0;
 }
diff --git a/platform/generic/openhwgroup/openpiton.c b/platform/generic/openhwgroup/openpiton.c
index 21bdb076..2c665dcd 100644
--- a/platform/generic/openhwgroup/openpiton.c
+++ b/platform/generic/openhwgroup/openpiton.c
@@ -98,22 +98,6 @@ static int openpiton_early_init(bool cold_boot)
 	return aclint_mswi_cold_init(&mswi);
 }
 
-/*
- * OpenPiton platform final initialization.
- */
-static int openpiton_final_init(bool cold_boot)
-{
-	void *fdt;
-
-	if (!cold_boot)
-		return 0;
-
-	fdt = fdt_get_address_rw();
-	fdt_fixups(fdt);
-
-	return 0;
-}
-
 /*
  * Initialize the openpiton interrupt controller during cold boot.
  */
@@ -135,7 +119,6 @@ static int openhwgroup_openpiton_platform_init(const void *fdt, int nodeoff, con
 	generic_platform_ops.early_init = openpiton_early_init;
 	generic_platform_ops.timer_init = openpiton_timer_init;
 	generic_platform_ops.irqchip_init = openpiton_irqchip_init;
-	generic_platform_ops.final_init = openpiton_final_init;
 
 	return 0;
 }
-- 
2.56.1

base-commit: a5b651fa4a100a3c4504668d69a671d447b41e80
branch: up/generic-final-init

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

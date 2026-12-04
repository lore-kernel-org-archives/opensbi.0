Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6866606A32F
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WOAwicOs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=B5LF8B2e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Z6AfOC7g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T4XS/7vehfxrKWhRumSCpyFbxhkXxEwkYqxO4YwJUuI=; b=WOAwicOs9AVEfsoWiZEi5hGb+p
	sQAlR6dyrx+XsKDpmtE6X43ZgH/ZvEJzmdZkHCEYu5ntNZLWn4WYn4trIWvgxevKa5QYKD0R5Jm0e
	+mhWJagkLNm5PrkOgCuikX5ykjkvSKhE3jwhAT2qG+PFRoji0ta8jHGAxBRFH5xNRnd/hVNur9RwD
	x/29aa9GgXDLrCRabPsUQpIzhx9o0jXddZroLB22xPOWp9BgwusOMSVJsnNXO/UVP4JPqoPiXBXCD
	G493G4TDb+EjjUtLA/7M1aYYy8QM7EStVEcknKk+gQlACeBYDwslxNg9+S+/ht4JBGu16eh4rh0VH
	b4d00ohw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1I-0000000Gdd8-0p4B;
	Fri, 04 Dec 2026 04:35:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL10-0000000GdY1-0nMe
	for opensbi@bombadil.infradead.org;
	Fri, 04 Dec 2026 04:35:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=aoxMWoWdhrVTAOefPN/yhwM+6OSFM6XLWfn13rnxVAc=; b=B5LF8B2eYztrxcJWulWjYhlBBU
	pCIvQKNeyeizRFpszw0CIBABYc1ffhzac6dkFIATvrbcSa/4bEBmyZcx5zgjivhcwy8XVvtuH/MmR
	aAnXh7eFwpHBgQ+ccekw52xTlyMrDpRf3jVvm3EtaLXiBkhQvMbsgoQUPGCksZNfnZJYcJt/mUJsN
	mkELY/qbLQm/YW9wvNb0cMGHxi0yBYA2kgyTGm6e5qCRcZCVBS95Tt/Qn2Wz18KGy9hMdpdcg6ijZ
	q475FTjuopgHgaIGv6L3OgN+f36C9z5xfz7muGLVrnuIhQ14o+h4irb/ZfnidbEFpqcNT7hcOjKOy
	yXuz2sJQ==;
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0s-0000000DyK7-2RjS
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:16 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-38692f62b22so1072303eec.0
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358910; x=1796963710; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aoxMWoWdhrVTAOefPN/yhwM+6OSFM6XLWfn13rnxVAc=;
        b=Z6AfOC7gW13D67M18ud1V844/kxhrUJiePrOFwLxCuzkyucRfuKaVNnDYRpv+K5Inp
         Cs6baC/FZsct9JtS2gRkMrf6HaOSWM9pUHz4kW9XH5z9+YukC52JcihHFrXKvkJFx+Rb
         OhHVIwoUG/B8HH1vibh5G+Jjev7Xc7JfQe6/dPF3fESUF1ZqOI+mZzBgVlyfcKErLyeF
         mlOvOKwKYWMvrCCfhj8DXHivkhl9FUHeojQRmj11gMS+GaClgw5c8qn7yjViojqnKtku
         fD9FEe1kkNObTQTHMRa9ISee9GTT3GRIM4gh2z3+Y0ZCXAwBDf/fRC8oRU+2F3jBu/sP
         BpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358910; x=1796963710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aoxMWoWdhrVTAOefPN/yhwM+6OSFM6XLWfn13rnxVAc=;
        b=ngAb6E0QaRQbNZOTh9Z4zUOQLLHOwrARZe9sJfeEklobwQcOUeTOt2X47IVJdI7vFk
         n8F05ACMmvIkksImJQlVm2AYuIwhsihWBUM8Iy1ARhhmsp4aOFfr9Fx5oY9ZnipbXVgE
         jSxZm/KV4M55RdoIoP9RwPwsfuD9zXMpsSnYq05yAIZkRCdriK7SPbL4L/5tUXTwUNzk
         ZZ5QqFQi7fYx+85nQjZ0Bas/VRsKXbR2Fcd8OrcAAlTRUI3EgC0aXwpAlS1ptn+xrg/Z
         Nf5L/4JhgHGTGf0iABerKCtmxj6LY85vnT/tZKrbDFZ+9mQV6Y4COdN7rLDEKsYTZ+ud
         J71A==
X-Gm-Message-State: APuU4Z8RED9X7gOkaje4WmNwMA4hJHL2PSLaRr7rK05EIAkikKdw6k4T
	1WnYSPgOavtSFiKZr1WKPVoPzGjAt9/+6DyLx3R1VUwK2jFvYQA/qY1jtls0wlpaW03xDoUserc
	NUDq8uHpxYNITUeGBxDqIaizzsFbfr++m60N1Cmy5fwmHzRVfB83p282UKQalJSy4wlCp1VQJa/
	rAXgD2fS0IPo0VxI7+8bLWn/7ra0f9X8tCI1pPWwnuM37Sx0q+bWhRE84=
X-Gm-Gg: AZFdTZeHrbGsAHCNlG203bDBPctiCk6tBYi4JmK96aYQ99lIpasNrIgZEjbnYX6BovN
	hr2Qn6r0kXREj5zo0jbZqNAH/EqD6v3lcBm4Yt+PcdD5AqrmVqfUauDx/T8gXpnrUhnmhNAoes0
	XzrzRTnR+gCfKovZ45505hCYfkrejLvOc+XNZ7PvYm12ovnRAjlZYut8TThkKhof8cjNuzAmO2P
	lLCPane0iJLwpxFYpXjfitl1ji+7oOij0gAtGmVEbazlhy6KkaLhUY1o5J02NhAUgQEjPgdiy8o
	VIBePnW9tvDURE2UjfR7rkk6lovF/cexGUMaohL/EMmewCHnJXFIL44FuwEAhyZCtC7WWUMH6kt
	9v5mFStdzCuJW10RIU9vTvqXfEzkDavI2+sj1OoeyWutQXf6Ao5L2PPdqGsFQ9HJsRw0YJBX21i
	fysbVodByegBVbGnaTdX2hwR/qa6ST3TT2rfubwqm2lIKqtBRawG88bePwtCcYwkLv1CezRgyqJ
	GQ6lE4DfJeJh4YS3bAiGiXuPjCWQtM5po00VnDsGPjRc22uitGbWteEONbdXBgeeJrzoxQn4Rhz
	NG7nedVUwCE+AbnyFvAs1+J4KNT8supdMt7+DK7HW6V36qtXmZ4aTuC8e2zbiCyiKMbVfJPy
X-Received: by 2002:a05:693c:2e85:b0:381:a037:b060 with SMTP id 5a478bee46e88-38752169154mr965296eec.9.1796358910288;
        Thu, 03 Dec 2026 20:35:10 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:09 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 3/8] firmware: Avoid GOT/PLT indirection for .Lstack_corrupt_msg
Date: Thu,  3 Dec 2026 20:34:48 -0800
Message-ID: <20261204043505.2947233-4-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043514_764502_DB39DD19 
X-CRM114-Status: GOOD (  10.89  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since OpenSBI does not perform dynamic linking and all symbols are
local, symbol addresses should always be loaded with the `lla` pseudo-
instruction. See commit 86c01a73ff9d ("lib: sbi: Avoid GOT indirection
for global symbol references"). Fix the one instance of `la` added since
that change.

Fixes: edfbc1285dd9 ("firmware: Initial compiler built-in stack protector support")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/firmware/fw_base.S b/firmware/fw_base.S
index d2c08a5a..3bc313c7 100644
--- a/firmware/fw_base.S
+++ b/firmware/fw_base.S
@@ -976,7 +976,7 @@ _reset_regs:
 	.globl __stack_chk_fail
 	.type __stack_chk_fail, %function
 __stack_chk_fail:
-	la	a0, .Lstack_corrupt_msg
+	lla	a0, .Lstack_corrupt_msg
 	call	sbi_panic
 
 #ifdef FW_FDT_PATH
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

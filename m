Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A690606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GJw+K8en;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=BtNEiwl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VNS1RXBi2RNfd9IkmzTvDdt6+/JMLgIUKQ4bYfPlWwE=; b=GJw+K8enSrfva3SaQDU3qLFcX/
	g/EVUeJsy+u0sAJOsmSHGpYG6Wv5waSFO2hvpdNavBwDuSEpaAzONmlJLGicRe8lK2PRTe2lGwSqr
	y+Q78M4bbZ9m5Bn8c+PtCtlgWbwjve45s+fNd8CjPFKk15+BTOXLoLRUw/IXoNqJdAJQMrtbqh/w8
	B37i7kwRHtwNh0893b9jLN/ic3/P6SXj1jZM+VboUX+Lxy6pX2or7hrfUSUqCDWegBel9YmHhqOdV
	9qBbqY6LT4B4vZpHW7e6xD1NXJQwDYAgWQWmMe6kGFdUNVZ5BS5zMhUE6oBnlUPbU4XGbPyPQO618
	BJCFTF8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyN0-000000044p7-2Go3;
	Mon, 30 Nov 2026 10:12:26 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMs-000000044j9-0jDS
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:22 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f037bc348dso80518405ad.0
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033537; x=1796638337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEVqe+AaZIS5Jnvg5ko5hRMwJPDY2WrqPnfyTtMJAmw=;
        b=BtNEiwl4SDDPBWCRMWjcZfgUUSVK+DpHNayNKdOlrIHsLCqJLRhIrmWqAcBxgnyzIP
         DupJzDrDJ+BP8vwaBEl+eeo1zbI1uLtx46fQoGz5sRgFiLcE4HENbKQaieoFUkFdT0nn
         zY6XVG1/7/WbNS62CAqoIrvwVYqmKH1XufNEj/AUjzNQuMbE5kjsF6v05UmQA9FK5fim
         foJOfg0Gk0X/+4KAauYbsLZD/RPtJHm+Q3zQYPEcRGHFDtOBMvSFBR6ZxKZrfhdDpvSe
         sHTLeA/91rD6i615VCOhx4gFYK7aSAq653uV0Zp89kPs4U3bFIEuDmCDNhsRUP7xjbct
         kjyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033537; x=1796638337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEVqe+AaZIS5Jnvg5ko5hRMwJPDY2WrqPnfyTtMJAmw=;
        b=XDtTTC0iMXPFumLtvyGES12trbUsEoZyMNH6WQ5GmSCoNkOZo1jrtryNr7HRR3UsMO
         SfcASY3xxnjYWQkngjEZoZLor+DMaDLunwU+8UhEg9XtM5UA2J04XOmD7+Rx4/ND4bGp
         mqwo8X4TDVIiwLJw7tP6bVbXb4cdg1XgQiVOnpW6XIfNWOREnHdV2J8entyzdVGYveyG
         w2MmrcleuXucGnsF8PoY0EWHcWrRE4q7lzJ/m94mI3KxWLsSHhSlPTdxH/D/j4104m3p
         ABfgFJebqzCGRVG56kLupRchIMTILqAdZl+N6beTIhHaCOLXhCqn3ZgGky25Se9tHYFu
         GoVw==
X-Gm-Message-State: APuU4Z8ela7Ig5fm7ffN97D9XyOg40i4zLQq+3pakfOLTnPr/Hy/mQW5
	ISePHsftG484QzlJO5PLtg/mTdoVJGe0nfodcq/6I37SQ+XQ1CFPVY8JZSbbOCsR5xyIHfXfSKV
	wJBeo6s7XHwksQ2D2+j2bT0hxBWE3Fx0sT9fW4d9Tche2YTlEsv1TlGCKSA8HClH1Ym1jTxjsge
	gSHRHwtJiqgaa/ETUig7ycYRF8Dgda/lvpDimzMfwm3+oQwortL90bKw==
X-Gm-Gg: AZFdTZfv5aAg+J+6MbfK8kWqAhXqkzsT+BuVCWl26VloYqaYtohCEVNjaIg5KDbRwXo
	TCBsRzz5u0OuL5sNxXGYO8ptMS3/GrbbWzLh5UEisW8KCpOX38ESwSILAWjdTbyxYeex9NLy7LJ
	dOsul0mjQ/zFc3OEFYNdNJdSFlsL6UsGlKcmgfY/R+QURDhyZHfShWD8v8f5BbVp0vmFaYyctwW
	LKk9vO0H6Z/l6CCmSY53Ivty0PA8pBMAtr1v8xNLOPdvfUaKGDMAHqaIa/ifBH7Vi6cVk5F7HWb
	+mjDbS3/PCV1Bn0THBsM04pMX70z74C8CoyqU2Y4fyxRexh+X6PFhrTfKKkvebQ4T7Pgm/hFw47
	f6eksEtKG0WBlQ7c3gISiV4h1uZ4/es2hTgIc9RBUDWmqDt0E3O0OYSrDayzXk+UIqcGgB/YF7a
	oMjaSvMGVY/Q+2KE5qs2pWtFf1yQ3pMXTq8AMKnuLZObM9ELHSCvR5L3vxeZTAnSdkboJ1cHKpQ
	0QSN8jeG7HTB8vHY6zY66PUtvXXX6rTNlF8rV3GgnZu3SjuVgFkm0NT0XGExOXZzWj1AlYD8j3y
	7eXL7jkSCCyibCp33QNieh72tQM=
X-Received: by 2002:a17:903:19cb:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f03f1cfac2mr348874755ad.17.1796033537296;
        Mon, 30 Nov 2026 02:12:17 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b8a43768sm104784545ad.31.2026.11.30.02.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:16 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 09/23] lib: sbi: hart_pmp: verify and propagate regular PMP configure errors
Date: Mon, 30 Nov 2026 18:11:33 +0800
Message-Id: <20261130101147.3270879-10-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021218_231661_9C12C744 
X-CRM114-Status: GOOD (  10.18  )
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

Use verified PMP operations in sbi_hart_oldpmp_configure() when
programming domain regions and disabling unused entries. Return the
first programming or verification error so callers can reject a
partially programmed domain map.

Regions that fail the granularity or address-range check are still
logged and skipped without an error, as before.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_hart_pmp.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 30524a97..27894bae 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -466,6 +466,7 @@ int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 	unsigned int pmp_log2gran;
 	unsigned int pmp_idx, pmp_count;
 	unsigned int pmp_flags;
+	int rc;
 
 	pmp_count = sbi_hart_pmp_count(scratch);
 	pmp_log2gran = sbi_hart_pmp_log2gran(scratch);
@@ -482,7 +483,11 @@ int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 			sbi_platform_pmp_set(sbi_platform_ptr(scratch),
 					     pmp_idx, reg->flags, pmp_flags,
 					     reg->base, reg->order);
-			sbi_hart_pmp_set(pmp_idx++, pmp_flags, reg->base, reg->order);
+			rc = sbi_hart_pmp_set_verified(pmp_idx, pmp_flags,
+						       reg->base, reg->order);
+			if (rc)
+				return rc;
+			pmp_idx++;
 		} else {
 			sbi_printf("Can not configure pmp for domain %s because"
 				   " memory region address 0x%lx or size 0x%lx "
@@ -491,8 +496,12 @@ int sbi_hart_oldpmp_configure(struct sbi_scratch *scratch,
 		}
 	}
 	/* Disable remaining PMP entries */
-	for(; pmp_idx < pmp_count; pmp_idx++)
-		sbi_hart_pmp_disable(pmp_idx);
+	for (; pmp_idx < pmp_count; pmp_idx++) {
+		int rc = sbi_hart_pmp_disable_verified(pmp_idx);
+
+		if (rc)
+			return rc;
+	}
 
 	sbi_hart_pmp_fence();
 	return 0;
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FE2606A320
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bAXudvLE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HEcTUPnt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZoaEltMPec1YQdqeur/0Pb7WYKomK/0euOlFYB1l5xA=; b=bAXudvLEXllkeNYzJeW3aIdmqn
	N5GY0O3ZtqBC5yAluZkPlDvfsQu9Ikdz+ouwHOStpuLppvmKZm+3RbxY2ozjl7OMVFOMFuwxwfsBA
	WKCKxzkG1PtSQ0f+FxCR5Ji9JuppoppVQHl6k/2CQWlhnJgmo42s4XYnXnSV3RayQru9MROH5cx5Y
	mYWmmpc5w0PVjz/hS5tZSbyCOP0tVvugpP65HcpxjoMrNZJdsUmjzaCWA3LEOFSgF+PP9bdw3pXUX
	grUwBcbH0geCd8tqQSf94gjx7eRqWetbDXbqlEpkfi4TU1Lxc1x/fHwsmyuYI56vY7kvMhihgvBNH
	uLrmaQZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNG-0000000459m-222L;
	Mon, 30 Nov 2026 10:12:42 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNB-0000000451z-3CPt
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:41 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso3825020b3a.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033557; x=1796638357; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1E+P5a2UQBPVz13mD+vFBcn9w/abC6vWkWg0XAIATI=;
        b=HEcTUPntHGprR6+VX6VB07CWWovUReCnsIPnQhDXeFrn9xE/MU6qOLp7LXed68Msge
         5HaQm3j+jsOgIftPD/5ikdLqndO9AuobHwCzjOP+1XrMCtyRmb8FKrQt23k5a76pEVl+
         58dHqvidxJeP3wS5VpaIkMx7p0v799mmrWXhAy1I655v3E98e/KUiFsb3UG7kaqf40gf
         lWg6Dcvo0hr9zAT/HuNzRMMrdXdHC4M9L/58AMABjahctSQWlKwYYzFiX+ZuCSCab+M1
         J6K58O3tnixOpvTD0UDGiZEstGP2ZHkjlushrH1vv7VAimJCmK8uhHlLv3rZRFWj8zia
         mAgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033557; x=1796638357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1E+P5a2UQBPVz13mD+vFBcn9w/abC6vWkWg0XAIATI=;
        b=0oZrEw6ntqfi7tuwWL2fadkXQOm3yiKDNKcOQBuc9E5wSxr4lq5qDoLZCZCEtaVW31
         uYthGA0HOUxLdxGpFzorQSKZIxY8GOIJTqrA71pvNKSboTVCUD5KaQdr1KWCfvNrUAEd
         Am3widzS3WYhGVGQN7CfpAsgtrv2B9Fs0NFJBXmTetU9pn2PmMPQDqcjaC1c3dGKxY3P
         FkXtTI22raC+Mj0I3wVr39tG3QEiOVqAMiNrHYp37Ie6HQeimh7s9APuYNxlc0ZbjdmC
         p0ppZ87Aim1ef3DftlL+5cvnQuH+5z8T2OoM/1496v5kJ1BF9MaaHDxTyOoYjYI0wjE2
         Blaw==
X-Gm-Message-State: APuU4Z88f/wkWQrOADSuLFw0W+c+lJS5G2N+ctSgarqk6ub++bs6fqj1
	7uL0RQRj9v7lKj5W3iPGDk6Y0HvFdmbcYMiHGoyYPQN5vrE4SzcFcJOpf3OoJt8hCLQ3FbIEQP+
	NiIxufT2vWZRMXzl/En6kQudWJG5m1lMRZrGsvq8e28FjwC1AfpwEW+09c871peDlFgJd3qCM9f
	km7bfEhrlHj1BG1+P1gIR9XSZkinJEw3EGgkIYbdTwn9xXNwBhLxhUJw==
X-Gm-Gg: AZFdTZfZsFgclt6bgNAVOpSRDqZF7H/KXWfe+agJtjc5MLK0XFv4D2frnnDlCBWascR
	UBi2LpxMYwJGZwSZ4TiNv9TiSWxlgZ4NxvoMwg6PqgMAKgzFLk8IJvZs6jQ5yjTCiDM5sXcqvYQ
	xH1KD4BFESL2jK/h6U20bi2XdDW/uLw1cNOgTxQ/hQxGiNRKco3YvDAS/4pHuRNL39N3FIGyl1m
	QEl+8K5Z+2TixcqX7O8di7CoFxZUQYlSyaziOf7OVR6VQ4XzLh1oxV8KO6JbP3s9gcBm9MrJVUL
	atzrf5u/4S6C9XGi8kbBRj5V5Pj1qqv3qzvSLKLpX+lsAaE8YzkBE2YdGM/elI6oy1V+MrNciAX
	7gUMvYL8qCp437nDs6sEepX2bdatcdwBxz3VNXiRN1Ip3jbv0PX64nez2ZdoYidzaRBLz7I4yPQ
	bUzAu4KxX9X/ZtcahA9n3Cgbu81s3LbgqUjRpIgEtmr9hcc/pPozv8cqds4vGeMFpPK6v1YJDL7
	Pe+GJX0h+uXLWRqfABQ2AdWnkBcRdKzhJCTmk9Is3rcZasN/CIMzvUEM0p4OSHM/fqiFuX+l44u
	JxQl3PasJ7c7GebxMIWqKQdIOFeH1aqwtHap4PetqGjHggOH
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr31768996b3a.14.1796033556565;
        Mon, 30 Nov 2026 02:12:36 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm17534174b3a.33.2026.11.30.02.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:36 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 16/23] platform: generic: eswin: verify PMP programming in final_init
Date: Mon, 30 Nov 2026 18:11:40 +0800
Message-Id: <20261130101147.3270879-17-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021237_868373_642A67E8 
X-CRM114-Status: UNSURE (   9.93  )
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

Check Eswin PMP programming in final_init and report failures rather
than silently accepting an incomplete map.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 platform/generic/eswin/eic770x.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/platform/generic/eswin/eic770x.c b/platform/generic/eswin/eic770x.c
index c71198a8..e69ead38 100644
--- a/platform/generic/eswin/eic770x.c
+++ b/platform/generic/eswin/eic770x.c
@@ -353,21 +353,32 @@ static int eswin_eic7700_final_init(bool cold_boot)
 				   __func__);
 			return SBI_EFAIL;
 		}
-		sbi_hart_pmp_set(pmp_idx++, sbi_domain_get_oldpmp_flags(reg),
-				 reg->base, reg->order);
+		rc = sbi_hart_pmp_set_verified(pmp_idx++,
+					       sbi_domain_get_oldpmp_flags(reg),
+					       reg->base, reg->order);
+		if (rc)
+			return rc;
 	}
 
-	sbi_hart_pmp_set(PMP_RESERVED_A, PMP_L, EIC770X_L3_ZERO_REMOTE,
-			 log2roundup(EIC770X_L3_ZERO_SIZE));
+	rc = sbi_hart_pmp_set_verified(PMP_RESERVED_A, PMP_L,
+				       EIC770X_L3_ZERO_REMOTE,
+				       log2roundup(EIC770X_L3_ZERO_SIZE));
+	if (rc)
+		return rc;
 	/**
 	 * Enable P550 internal + System Port, so OpenSBI can access
 	 * CLINT/PLIC/UART. Might be overwritten in pmp_configure.
 	 */
-	sbi_hart_pmp_set(PMP_FREE_A_START + PMP_FREE_A_COUNT - 1, 0, 0,
-			 log2roundup(EIC770X_MEMPORT_BASE));
+	rc = sbi_hart_pmp_set_verified(PMP_FREE_A_START + PMP_FREE_A_COUNT - 1,
+				       0, 0, log2roundup(EIC770X_MEMPORT_BASE));
+	if (rc)
+		return rc;
+
+	rc = sbi_hart_pmp_set_verified(PMP_RESERVED_B, PMP_L, 0,
+				       log2roundup(EIC770X_MEMPORT_LIMIT));
+	if (rc)
+		return rc;
 
-	sbi_hart_pmp_set(PMP_RESERVED_B, PMP_L, 0,
-			 log2roundup(EIC770X_MEMPORT_LIMIT));
 	/**
 	 * These must come after the setup of PMP, as we are about to
 	 * enable speculation and HW prefetcher bits
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

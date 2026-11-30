Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FE6606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zDUU9zD2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HFkQm352
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/vA+v+9Q1DBYVmDC1C1SilA+IzvbsFlgKlOTXfWdWc=; b=zDUU9zD2RxmsKK0Uj5W+2C4OZf
	VaPmPIka8dNiZF16bW8qJrmWXpfjUN0tUW+kgh8j3w5LNydMPfUUOvwFRl2d3u8JeO8nljIHPaF5K
	4sQ1MY6kQJIXHpHEDkcDCmLe5TZSLL2LT2JJYLtbPQ7NOc7cCDEko3ZLK4aQO/MO67Q7Aa2YiheaQ
	lunkLqllANNzIikm5u01OQD9/BoYYmGTywmYg4kHFfhw/WKj2AGNjugDMQZ/+Uz3v7LfcoeEae5Lo
	vVK2PtC4ZIx7cbRs7ZYSw+uhx6wo0NGsWYs1JZ232ylhswKbPIPOWpHDHr8crIpcP6Yw5HVgsGi0g
	hKGyGRHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMs-000000044jT-17WW;
	Mon, 30 Nov 2026 10:12:18 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMp-000000044fO-19qN
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:16 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so6530493b3a.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033534; x=1796638334; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2MR1sa433OM5QayTyE96YpIHFG7Xr9vuqd/LBYA83lY=;
        b=HFkQm352haPz0Uz7ur37UeE/4pj5hzfKaAgV2ckLJngZmRX/gBuzGQcRLXCXACqmnQ
         QqWAYJcq5no1CvbMr7qq5Uwz3KE/eBqenGjGy1pqS1za4KybYUR+wRgKnJKhnrMhOBkS
         /K3XkK+H1GDYXIm2gk0VTcBXTRrikrfZuGygBAywRusjwNpAmRAae0SNMjftMTX2clRL
         gqqg37z7LHXGU0qGBACl8ZcuxN/Pv3S2WnmufNWakAIGAKrFriImnXWNpz0zyo8pYFPS
         7uvfkLvJe880hIgQQxK3t8up1wARh3iiC7JL27tkcsfr2fhrlAbqr9hD00xTOioIpyM4
         k7Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033534; x=1796638334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MR1sa433OM5QayTyE96YpIHFG7Xr9vuqd/LBYA83lY=;
        b=XcHC4F4AUfuMA4WTPtEneCGSqqy6oI/e+FeCbwuTy4c3/PKQF2U9igmdCdmIJMQNjN
         NMr4dV3Ey1cR4Y/xBUTRi2HF4Hv2+xaB7tGMmi4rwkWrfWIs+J60izWbY2QUFfc2w0Uv
         AtgeS4hoiIILFYVSl+yQ4nUjiItF68oPhM+73+EIWvFumRB2bz3Agi9mNQpnKvFPgP3f
         jOzW7zitPo/AizDdrHmCrT8w2rcRb6V+jZFu8/R8vAe9gykdwznOITBMVcPlHfBkUlDb
         nOFH9qBPnDD1LpAj5EW+6qnY/Kwtr9jAHHuBFKT3c0/VbvUq/a7hCKYlE5RoAJSe8kXL
         uF7g==
X-Gm-Message-State: APuU4Z95Pom8U2Guz1+qE7VVWUBRgm3KwLmM7IC0hEibdMMt8WKc4KLY
	Z4WEUlbyeE2LaKCpv35FMN0vLVgKotKYWhGm1noxSwzXVlSV4+JYkc5ce70UXdQ52cpI5NrCM2D
	RR3abZ1K1OApJS+3OLmwijGWmJlZQs0lPIxJm5u50ZtPSBq9wAw9ilxCxvtd7brVXl5VoaDolT+
	8fiZrYa1APSvwUCaYc4I7Z7qzs3ar/jKgQnQldYkyx5EG1Q5bE4u6kqw==
X-Gm-Gg: AZFdTZdjBbD2zMoKa/6IqJ1WvpzdXG19nDDvoHl40alOoEim4YuxepcUJc5DLLWipuH
	R06toOi1s8Tiv2URP29OSk7j+kQS3sG5C4gqeENxC4uapHkFiC00EnGJ9KZQqUbrzQ2pyjOAz6Z
	HCcd1FOMOsXZaZYmFS/jXtmjLQar4omnBSkFk56qKJTn4v9loh7F8320J+fVbh6HlPMUZW7UZq8
	CYGq0S42S7QL0BXEdVoz4/3v+lVhwrEKMNRhtD7mArqn3OIcmRbplDxydFxrcBYQIGVV9ZU+EDo
	4jiz317o0wziZIkzy2KvQH6DAZEpazl7dPMXDnDmZDeK6CfToWYdMTlX1lQYJPVQX7T0A+EdPQ6
	50SzwASybM6fHvS96JCZ21wyg8TioJuvAJG1jsHh4bN+yUtbjEN+t5x7pyBZARu5yr06HbVvQBY
	ojlVEeRF8UXO+swHCkFg5vavD4Kvp1m2TObIvLXEODr9A+9tVTv0/dXMLR3oaPBMzXZ+Rq1G0bM
	Pdug+kyO/3zgC6C8J7QQ4fp3CbDeWPeGE9rfGaFA94UngrRnAM/+WdPhlPtFMi70nxeJHrGf1XF
	3+yL0QKUxPe3Xrvn2WY++Y4JERw=
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id d2e1a72fcca58-8c87c8602cemr31797942b3a.42.1796033534303;
        Mon, 30 Nov 2026 02:12:14 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344058bsm17162733b3a.41.2026.11.30.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:13 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 08/23] lib: sbi: hart_pmp: verify and propagate Smepmp configure errors
Date: Mon, 30 Nov 2026 18:11:32 +0800
Message-Id: <20261130101147.3270879-9-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021215_331252_9B87B139 
X-CRM114-Status: GOOD (  12.99  )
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

Use verified PMP operations in sbi_hart_smepmp_configure() when
disabling the temporary entry, programming domain regions, and
disabling unused entries. Make sbi_hart_smepmp_set() return programming
errors and propagate them through configure().

This lets callers reject hardware programming failures. Existing range
filtering still logs and skips unsupported regions without an error;
mseccfg.RLB and mseccfg.MML writes remain unchecked.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 lib/sbi/sbi_hart_pmp.c | 48 +++++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 0e737820..30524a97 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -271,13 +271,13 @@ void sbi_hart_pmp_fence(void)
 	}
 }
 
-static void sbi_hart_smepmp_set(struct sbi_scratch *scratch,
-				struct sbi_domain *dom,
-				struct sbi_domain_memregion *reg,
-				unsigned int pmp_idx,
-				unsigned int pmp_flags,
-				unsigned int pmp_log2gran,
-				unsigned long pmp_addr_max)
+static int sbi_hart_smepmp_set(struct sbi_scratch *scratch,
+			       struct sbi_domain *dom,
+			       struct sbi_domain_memregion *reg,
+			       unsigned int pmp_idx,
+			       unsigned int pmp_flags,
+			       unsigned int pmp_log2gran,
+			       unsigned long pmp_addr_max)
 {
 	unsigned long pmp_addr = reg->base >> PMP_SHIFT;
 
@@ -285,13 +285,16 @@ static void sbi_hart_smepmp_set(struct sbi_scratch *scratch,
 		sbi_platform_pmp_set(sbi_platform_ptr(scratch),
 				     pmp_idx, reg->flags, pmp_flags,
 				     reg->base, reg->order);
-		sbi_hart_pmp_set(pmp_idx, pmp_flags, reg->base, reg->order);
+		return sbi_hart_pmp_set_verified(pmp_idx, pmp_flags, reg->base,
+						 reg->order);
 	} else {
 		sbi_printf("Can not configure pmp for domain %s because"
 			   " memory region address 0x%lx or size 0x%lx "
 			   "is not in range.\n", dom->name, reg->base,
 			   reg->order);
 	}
+
+	return SBI_OK;
 }
 
 static bool is_valid_pmp_idx(unsigned int pmp_count, unsigned int pmp_idx)
@@ -311,6 +314,7 @@ int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 	unsigned int pmp_idx, pmp_count;
 	unsigned long pmp_addr_max;
 	unsigned int pmp_flags;
+	int rc;
 
 	pmp_count = sbi_hart_pmp_count(scratch);
 	pmp_log2gran = sbi_hart_pmp_log2gran(scratch);
@@ -326,7 +330,9 @@ int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 		return SBI_EFAIL;
 
 	/* Disable the reserved entry */
-	sbi_hart_pmp_disable(start);
+	rc = sbi_hart_pmp_disable_verified(start);
+	if (rc)
+		return rc;
 
 	/* Program M-only regions when MML is not set. */
 	pmp_idx = start + 1;
@@ -358,9 +364,11 @@ int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 		}
 
 		pmp_flags = sbi_domain_get_smepmp_flags(reg);
-
-		sbi_hart_smepmp_set(scratch, dom, reg, pmp_idx++, pmp_flags,
-				    pmp_log2gran, pmp_addr_max);
+		rc = sbi_hart_smepmp_set(scratch, dom, reg, pmp_idx, pmp_flags,
+					 pmp_log2gran, pmp_addr_max);
+		if (rc)
+			return rc;
+		pmp_idx++;
 	}
 
 	fw_smepmp_ids_inited = true;
@@ -381,13 +389,19 @@ int sbi_hart_smepmp_configure(struct sbi_scratch *scratch,
 		}
 
 		pmp_flags = sbi_domain_get_smepmp_flags(reg);
-
-		sbi_hart_smepmp_set(scratch, dom, reg, pmp_idx++, pmp_flags,
-				    pmp_log2gran, pmp_addr_max);
+		rc = sbi_hart_smepmp_set(scratch, dom, reg, pmp_idx, pmp_flags,
+					 pmp_log2gran, pmp_addr_max);
+		if (rc)
+			return rc;
+		pmp_idx++;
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
 
 	/*
 	 * All entries are programmed.
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

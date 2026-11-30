Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AC0606A32C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AqTuGbx9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=g+gGcROD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nlxpfnGEYsD9pIY3SK+iYgDv1AbQBW4qYw2o3bOGbrA=; b=AqTuGbx9nkvh1aF45XVLOfWOPv
	FmDJidszOe2HI75vI6q7zEVhH4AdlQevGHs7ZmV9iuw7d9o252btx4RMN+Y90HNeOkobBGpy94HH7
	CHqDpJ9GrSko6TeDg82v3hKcHieg9l8XGzsYC+00MQmomNZYHDrSJe8mk8ZkUT+janetOYwkzq47F
	DDMZ9TztQgX1oQaiBgEALEEl4GOAQjrRf64Dgd1Fgj3H3j1YTr282Wfk/C91UHAjgEqbw17H9/I9W
	szn8JfUmCm3trgi0ZuczfHfpdITtTpch8g06QjsVNJZ/DsmoK25Sv386SNsJV8Hlo3GS0IlfqjaNP
	KuWw48Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMp-000000044fx-0kVk;
	Mon, 30 Nov 2026 10:12:15 +0000
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMm-000000044cM-2FPD
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:13 +0000
Received: by mail-pg1-x52f.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso4406547a12.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033532; x=1796638332; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXTBQp/iE95kccjE09IRtFLR4IZPH/PCG90MPmLXsN0=;
        b=g+gGcROD405pJDpf4jhKzsHpg+T3ZZPWBs0B8cCzv+C/8WzYbQOqnoYmLI/0kL2VAb
         2ENapq1/zq1KQFzifgd8TV4D3ZY87g8M/5IPA6+xyEAJ1DZJtD7ls58FVPeBoSdoVqNf
         VtDaiRyVfdP3aeUhFXUPvjIAtaxX2jUxnYsVg5F7mKSFrCNskW7ZOVdse/XVxEaqEgMC
         KnQGui3LQs4C1QQZbQW2ZRquwMrqw7CAs1NBlQiEdBPktzb0MakoHNLRWbli85tj03h2
         GKyW1rSBMxuiP6bXJA3mymcpqcn7v2HWkkh+QzhDH6r18RT6AWIp+vL4Ss0mVBUr4rnr
         KyrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033532; x=1796638332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXTBQp/iE95kccjE09IRtFLR4IZPH/PCG90MPmLXsN0=;
        b=ptwISJfEbiWdX7TksfiV8Y3AA0tD1VxSwT9BRxSwm/+U2wZ0cNfmHhnTs6UdhqQMKg
         zZTQCW00FPefjLJrNT1Z2gZ5zJWD0bGkRN+T4gPojVFqR7YeMpblWk7WBZFjsBDPhlLF
         f17v1F6v/kn6nwPxhU+Z0DYRsY2rjxbWHxZbFj0czkZIpWcC/hx1aJ7xbeWrPrn4qDOp
         kftwS1qH7VI4TgiEhTuHYChmzKA12xDiwaHBU212kPR/hLFy8HK9GPEwk8diqSloNwX2
         5XxJPLxqz8r3GAQXSUnwraqTt8WTWUxtb+aLs8MYLyYBDXNUD3pSEBU+j8ReMxExXZKR
         WNkQ==
X-Gm-Message-State: APuU4Z+QWU8i5IWGkmZDYuFV49KBrY3dN2aZnWVJeLc4leNddWn1QaUY
	zI0fe04+88DFCstxGpfH0ko82yiokATcu9ZurORlDR1e3YZS/Vawr2p8lC+tmZsDyU03Mxiyjuv
	I9yRgqxmj78O+xuV5Bh8J5Al8aqtlEXOZnR9yn1VY6+12U/a1rd9nEg8OECGQP04stGEWOagaJq
	QTcB8lAVcmwDzVJZb1Gu8BekYDB6U9EEDo7QPMzvvBMYQPSwWcKsRkeg==
X-Gm-Gg: AZFdTZdmRjX0Scc4DortiI5sZCpTnyA+9SuQ3aRITT0Cb8pCBIeBPVMu9cwUZWkxfTj
	zxZ4n5itG9p+CSPhg4GKsljszZJGboLRB366sPS850aLvhTgQFroHNSF2xoFeBAANi96MMwitmp
	4lvNkNqtYpA3/ujCWhD6fkszUajMZA1KOUC6JyAc0bBp/EXOHmZ7NOksHP5NUv83b8LDHoe08Xu
	J51+eBghMUeTMTDKZZjoeJU6gS9b3TZNCJPJQnEpo7QZrlQ0tIu+zielF8l8aixpd5ef+1ljPf+
	+uwl+koV0RDwm5IK7hu1Vo+8+i5WsjZT9DqubGEgAeGMMqdkR2jL+0n8PkCumNk84KazV3BneLw
	O3qZ7RNQ2fhwLx07YVuwwAMdiuXFTaQLaJ16AmLtucHvVD0I7m4uGAlX6PWl6CwuKps4sjW7UVa
	XUvbigLvo3n9nXf8QIC8W1QHd5ExEmwaGe4woRNRJsPKAIzTitIOPu5rda59B/jlO1zje/cjJGU
	q2KedWRx2LA591KieDo/O3srKWiU14Hmv4SwqIpxP8N4S+kk/xV1iwvsVqSsX/znPpbX6K01Phe
	5egCgMNcetKsUq1CNCjKbg6BjGM=
X-Received: by 2002:a17:90b:288e:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b41c9cf219mr29680705a91.26.1796033531563;
        Mon, 30 Nov 2026 02:12:11 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm54508944a91.17.2026.11.30.02.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:11 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 07/23] lib: sbi: hart_pmp: add verified set and disable helpers
Date: Mon, 30 Nov 2026 18:11:31 +0800
Message-Id: <20261130101147.3270879-8-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021212_575027_C9FBEE23 
X-CRM114-Status: GOOD (  10.46  )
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

Export sbi_hart_pmp_set_verified() to encode a range, perform a verified
write, and check that the readback entry matches the requested range.
Export sbi_hart_pmp_disable_verified() to disable an entry and verify
that its configuration byte is zero.

Propagate encoding and register-access errors, and return SBI_EFAIL
when verification fails. These helpers let callers detect rejected
range programming and entry removal.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_hart_pmp.h |  3 +++
 lib/sbi/sbi_hart_pmp.c     | 42 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/include/sbi/sbi_hart_pmp.h b/include/sbi/sbi_hart_pmp.h
index 53a51048..bf91072d 100644
--- a/include/sbi/sbi_hart_pmp.h
+++ b/include/sbi/sbi_hart_pmp.h
@@ -12,6 +12,9 @@
 
 /* Verified PMP writes, masked by the implemented address width */
 int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp);
+int sbi_hart_pmp_set_verified(unsigned int n, unsigned long prot,
+			      unsigned long addr, unsigned long log2len);
+int sbi_hart_pmp_disable_verified(unsigned int n);
 
 /* Disable pmp entry at a given index */
 int sbi_hart_pmp_disable(unsigned int n);
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 49d9c77f..0e737820 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -113,6 +113,48 @@ int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp)
 	return SBI_OK;
 }
 
+int sbi_hart_pmp_set_verified(unsigned int n, unsigned long prot,
+			      unsigned long addr, unsigned long log2len)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	pmp_t pmp;
+	int rc;
+
+	rc = sbi_pmp_encode(&pmp, prot, addr, log2len);
+	if (rc)
+		return rc;
+
+	rc = sbi_hart_pmp_write_verified(n, &pmp);
+	if (rc)
+		return rc;
+
+	rc = hart_pmp_read(&pmp, n);
+	if (rc)
+		return rc;
+
+	if (!sbi_pmp_range_matches(&pmp, sbi_hart_pmp_addr_mask(scratch), addr,
+				   log2len))
+		return SBI_EFAIL;
+
+	return SBI_OK;
+}
+
+int sbi_hart_pmp_disable_verified(unsigned int n)
+{
+	pmp_t pmp;
+	int rc;
+
+	rc = sbi_hart_pmp_disable(n);
+	if (rc)
+		return rc;
+
+	rc = hart_pmp_read(&pmp, n);
+	if (rc)
+		return rc;
+
+	return pmp.cfg ? SBI_EFAIL : SBI_OK;
+}
+
 bool sbi_hart_is_pmp_enabled(unsigned int n)
 {
 	pmp_t pmp;
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

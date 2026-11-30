Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2484606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xnV15CiR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=k60GMptC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=YXEMBIqj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7yUSjh8iC7pX5S4D+Qmd3Ba7HdXLW5qjtV4DY6FLpFI=; b=xnV15CiRxaAwjXgZJcozdLFgkb
	KmxkyTvMQhu46WSMh+FsJmoSRNAV4nvA+89duJbW0917s327ao/9/8v1g0Mv+NZYNwI18NB7Pgjfh
	rczR+D6ZfR3RA+rNSVViqKNnq11UxqXUdrtiu268xoyVD/xgWmqbypgGv82qPFJWzcgV7+lJa7Xm+
	SioBjvZgvZ3nqQJ2c1GXsV6yDHlmiQ77DVUw+9sdY0xVVjQeauhojq9pueT3b05Cw62rdFqQ3m5YB
	Fk6DiCnWSMrHbm7zWsn5KCHA51ayEG54iZQ9sSjfcIulhIB3KQB1EjemKH+VdFh7fwyfhY9PVzmrv
	iTmow7SQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNT-000000045Mn-3m5u;
	Mon, 30 Nov 2026 10:12:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNO-000000045Hl-3WEe
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:12:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=AHroCGz+3M/GWq6AvkcgOgFThXHdesUn7tPiA/ZiTv4=; b=k60GMptC4S931BUZ6fazUqiATz
	iSf7tInxELZOg6ZZtd+MuSk9nv6WmLUQH2hFoII5B6zWofkyH07hmPlXB2lA8KSLbRWDOrswsozFI
	dHYcucm4YRpPO4xoMST0B7+BaqmmtyQBloLpxrLgOq6fOuxDJ3N8QtTS5XdyB1taEtQrC7BU6YfTL
	CDaxzIZEj3IaUPEO+YWr7o7e9BWYooQ/Yr0CJTI/Q5+WgyIMrLWmCIA/2XK2PhH3ajvaoKJQpsEyw
	4zzh+iJg/U9kFryf9vfTLVrM2/t0lKnTwakGPCCRa2VpGwQ+wXD2HONGHe73vZM8WeyTB6bn8/taT
	h4QKhLbA==;
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNL-00000009kx1-1ZCJ
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:49 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-cdab938dc83so4022148a12.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033565; x=1796638365; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHroCGz+3M/GWq6AvkcgOgFThXHdesUn7tPiA/ZiTv4=;
        b=YXEMBIqj8KXcR2YGVAXMXGGSYTQUuKOaf49ztzZP6PjOlKBFwZ6sPy0M03QjUPrJyD
         l0w/FS0WhS6fD0zIZt0mYcgJBc5b/sg0YAg3MYBQLCwd6dmZo7OMZsnmVZIaBM4/B4Yx
         EGT2gz/vGjaJEvV/qCWAHnt3eWiWkXqy+AHQr/JHipSbZxpt6D0UUi3qzk/ODSuUmQKE
         o21yQHNJCKAnQf6gvh3fPO1/gH4Qd+bdHFetiZCKvAY6J6gn71XBKMBM6TFXjpwALmmZ
         UjbJRrY5dyUhb9/42rCoQPpQpmoyUoJuPUnQr4rKTOeRwne08JAZwCQDnQvjCdnJFM30
         9feQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033565; x=1796638365;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHroCGz+3M/GWq6AvkcgOgFThXHdesUn7tPiA/ZiTv4=;
        b=iahx20V6rjTTtwFlG7WJ7anaaoqhKd0bQr3X9NVrxA0icURF0ltt4KfJiW+KyCq66D
         MRTqBCa05UGYc/6vaS1VgPMU3FxqKqg1QJQK3rNL96LHF4Yt4l7fFVBcCAE6iar/fxi5
         /h+uDW37bxXaqWs8vvatDrZLZ1jwSCHuOqZGhCEq01OgQdXD79zN1P5/n5icsAcId5Ru
         cfDVDP2VtGwhj1b6vq28YCth71AtdWim24Dq6GK6Y2bKrqbWAj2H6EJc4B/w4B4n79L/
         XF09b8WTOGHIAjb3o8V0qhFFgiN1R0H+JwSqII+/aLS6H3O/or1HuMEj+YJyJhAVkukk
         /q2Q==
X-Gm-Message-State: APuU4Z/P1f2QewNCDSfvI7Y0GUL5aphG9F4UjZf3g1wfOWNE/1bddkZ+
	VAJrfAVQ+E4NcYhIVvxNG6o3ML7jvJDZqfW5X3N9AzzsQWYAc8ypnQhWNNTYnWhnvZ4exIY7MdI
	kVF9Q078cRq/9gpAlyVUnjQOj1c8Vz+aZWW2cex57UkdRtEKJ1Wowj1TTeZK+J4FlBBIWuai6XD
	f1U56gPRFV061qeH93OAtyBjen82vgro+HMQEJ36k/8IBs3obny0t+eQ==
X-Gm-Gg: AZFdTZezTbEm5vXzJTNFuwHIArdP7xfP3VEVf8JXehn6haPmxGiY3h4Uhx/hIY267Ng
	UIRW3ec20nup7lRF8UlKiZJEI/sKUvaoydpkAoEncweTFYlN3nmmdCfkaBWCpAEIkG6K6tjip7S
	Gd/2TBCCzdg6yQeLBQr4O+cup8rEO09sP562nRP2kbJ1hzTXMHOXOWO67g4INeVqHFRfpNO13AE
	0dovPbC4SAnviC7NPMFR4ufN9Gc8BqmTV0wtPq8dVkf4CHUbEC/IxzG2gvFc+TWlsKV7UO7nW3T
	/tn2ZABhWEOLynanaKfLuGZgG9hFLRrT95227Ez/2fIUD/sCIJ1FxidW9u1+eaXefwsfoc+vy89
	XIG3rEI9O/5lgroh3qhMWJST+fmHtOLFcnE9Dnm22Pcjz5N4TLwzFwARAXkOn8PvSOBy+8kHGSx
	u+F0qpS5xHYVEXXSjr+56vkTTek5fFMsED+Hd9FOzKSNC1LQ/3B6Qy0TVMYvBDebIFhSG5F9Sof
	XtwgmqrlG760VKgG8m97+cpX3VSfF0sqDiOwLUQlfbaUaudt1HoPi1A8dPaRfrLYpfdklNbtuY6
	euhW2f6tQdq3rsJ8x+/31FIw4EI=
X-Received: by 2002:a17:90b:1802:b0:3b1:64d3:f308 with SMTP id 98e67ed59e1d1-3b41c955a0bmr32016329a91.43.1796033564851;
        Mon, 30 Nov 2026 02:12:44 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde84cd5ed8sm14228241a12.10.2026.11.30.02.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:44 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 19/23] lib: sbi: hart_pmp: export sbi_hart_pmp_read()
Date: Mon, 30 Nov 2026 18:11:43 +0800
Message-Id: <20261130101147.3270879-20-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101247_634192_C94D1422 
X-CRM114-Status: GOOD (  11.64  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rename static hart_pmp_read() to sbi_hart_pmp_read() and declare it
in sbi_hart_pmp.h because the SiFive PMP provider needs to read back
locked entries to detect conflicts. Register-access behavior is
unchanged.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_hart_pmp.h |  3 +++
 lib/sbi/sbi_hart_pmp.c     | 14 +++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/include/sbi/sbi_hart_pmp.h b/include/sbi/sbi_hart_pmp.h
index bf91072d..13281450 100644
--- a/include/sbi/sbi_hart_pmp.h
+++ b/include/sbi/sbi_hart_pmp.h
@@ -10,6 +10,9 @@
 #include <sbi/sbi_types.h>
 #include <sbi/sbi_pmp.h>
 
+/* Raw PMP config and address register access */
+int sbi_hart_pmp_read(pmp_t *pmp, unsigned int n);
+
 /* Verified PMP writes, masked by the implemented address width */
 int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp);
 int sbi_hart_pmp_set_verified(unsigned int n, unsigned long prot,
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 1e88be73..d14c575c 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -18,7 +18,7 @@
 #include <sbi/sbi_tlb.h>
 #include <sbi/riscv_asm.h>
 
-static int hart_pmp_read(pmp_t *pmp, unsigned int n)
+int sbi_hart_pmp_read(pmp_t *pmp, unsigned int n)
 {
 	int pmpcfg_csr, pmpcfg_shift, pmpaddr_csr;
 	unsigned long cfgmask;
@@ -82,7 +82,7 @@ int sbi_hart_pmp_disable(unsigned int n)
 	pmp_t pmp;
 	int rc;
 
-	rc = hart_pmp_read(&pmp, n);
+	rc = sbi_hart_pmp_read(&pmp, n);
 	if (rc)
 		return rc;
 
@@ -102,7 +102,7 @@ int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp)
 	if (rc)
 		return rc;
 
-	rc = hart_pmp_read(&actual, n);
+	rc = sbi_hart_pmp_read(&actual, n);
 	if (rc)
 		return rc;
 
@@ -128,7 +128,7 @@ int sbi_hart_pmp_set_verified(unsigned int n, unsigned long prot,
 	if (rc)
 		return rc;
 
-	rc = hart_pmp_read(&pmp, n);
+	rc = sbi_hart_pmp_read(&pmp, n);
 	if (rc)
 		return rc;
 
@@ -148,7 +148,7 @@ int sbi_hart_pmp_disable_verified(unsigned int n)
 	if (rc)
 		return rc;
 
-	rc = hart_pmp_read(&pmp, n);
+	rc = sbi_hart_pmp_read(&pmp, n);
 	if (rc)
 		return rc;
 
@@ -159,7 +159,7 @@ bool sbi_hart_is_pmp_enabled(unsigned int n)
 {
 	pmp_t pmp;
 
-	if (hart_pmp_read(&pmp, n) != SBI_OK)
+	if (sbi_hart_pmp_read(&pmp, n) != SBI_OK)
 		return false;
 
 	return sbi_pmp_is_enabled(&pmp);
@@ -184,7 +184,7 @@ int sbi_hart_pmp_get(unsigned int n, unsigned long *prot_out, unsigned long *add
 	pmp_t pmp;
 	int rc;
 
-	rc = hart_pmp_read(&pmp, n);
+	rc = sbi_hart_pmp_read(&pmp, n);
 	if (rc)
 		return rc;
 
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

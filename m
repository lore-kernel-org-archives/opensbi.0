Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25450606A325
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xbU3ZSB9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=X1hSbYBp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZTyxWQ2/OvPgP8asLIecpeam4ajUemNizTcShhuoxtc=; b=xbU3ZSB9JsB9EZfc23tbqOEMd4
	SHAPZxSaTsNZ5W/hhW9rZsLV5GxoyWB1cTl81VzwTalu2ftsUDk4cjNciBd/MI2ye/+iSs89Rr3WN
	J5aHFHxDqYIsxMKowmJdRITdBFXQrUHgIJ0LlLht5yHRnBR/nRzBhdCBl/y1yR2lgPGuk1VeT9Iqo
	trYbeifOB6ycx8WI2/Gt0HBrYCnkoF0UsUH69/ePE+QJdd74LseG177UjXgZHZ5S/HnZWquHeo9da
	QPjpB38aM7GaQvjbiQ5uI+8D0Q4Mr2vLEPW9sLVVAtm9shk2kiMJvlK7njZuUeJ53288Ru/lXZEvh
	fEleHGfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMf-000000044XN-2UcI;
	Mon, 30 Nov 2026 10:12:05 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMb-000000044V1-3wqQ
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:03 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso4182755a12.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033521; x=1796638321; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9N5nToTxKWbkIYc3v/H0JbnpHW8L/ato8X6NJcwAaoE=;
        b=X1hSbYBphJ0GiqSPiexlEJtfUR0NVOj9Ft1q0MnSZOf1hBYwtUE3zy9R9ssBxOmxOT
         o8Mtok6yEBNT/zwj5RriMrm7niXE8FBoUEQHYCfkGcFYIbvT4fydLAGBDJ7ft8YQtPg9
         PAzu0r7lVyk3Ge7HuJjbqUxzyhgdny0KlxgzPf8pMx7TkS+cDTwYuzFbZF0x3EF9xQix
         xdxC1jI8qKOsf4/jc9EbEf485hrz6kyW0p1ZtgiLlLl0mLAt5hr8FyU51tYZKxCVNcxo
         pSUR3pd3o4B/i5adBkf8XE5OdytC1RCiLaG0j8+0qQD5FG1lB5HSR8w2OJcis24YsDYv
         MEOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033521; x=1796638321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9N5nToTxKWbkIYc3v/H0JbnpHW8L/ato8X6NJcwAaoE=;
        b=L0q1zgw4ro823b+LOrTlfR3hkXaAT3wL3i9jf/HmNRQRurLsrFVCjk+MBhS0Qtblap
         BIa5r9sKn6AxDAEAQFjSVar7zBvIyrAit94/a4i9OBiwotSkTfCmqjtlKI04yftsHPBH
         ZiTkZOiGTY+0DC3Q0KPrADzPGdvvbXN4zfPF5v3pYbr+F6xUZ8sNUn3dUMWsyNXpg0u/
         HpTozG8xH+bkcyBNXclQnIBnhVf7s9OglHGNfTZoPurKjw0U+P/6vr5SB+yL1dVrjanC
         5pqKxB7q1+EbzE/XSr14XBxiHabRc2XdkCimpdCvV5KLqlf9tldzJutrYbeuCjE5pjJ0
         CRSA==
X-Gm-Message-State: APuU4Z825rBh8cgq7LE5RjO60+DXu4rlBVpPalmIyPA8Qo/640017MC2
	8BEfs5t/jwNuJHxx/o+1lsvrn3K+Xkn9WSOeJIUPy4ShwTnz2QAtc73NV/Jbe+oums1XX2ru3xh
	OQFW/XetsHMinfhiN9mkLwN2Rlah0nlt+yo1nUhb5TTZWXc9Ihduoizv3PBMmjyAMMa8woZvSkS
	32VAm8XPD2s69gEb4zSYcs1+ry4bqyNTVxzLndQvgJK9jaC5rmtRGb3A==
X-Gm-Gg: AZFdTZfrkgLuwHBvq246f7Q/3uxywSLkqkt1njrTgxOYDEeIOui/ovlErkPq6tfxHx8
	hXV6vfiIGmVJlypeYHnaD9zfSHaYZrAKky2ENBcJsKJO/gYsgZkTK3zc2gqJM+AKhUJSe9l3Ler
	OXPnup83FrYKlF7up5GvxbRS3PTJhhS4hSfOYUzMt8p/X6Rb4Pgso6wDZLqXhlEDrbZsDUBOB/w
	KRmqDUPLs7kg9rk6d7/MusKtGYXbR4vHvXdRXczGKYyvXMwCUmy9sHFzgjHwNXsljw94pHkPU0L
	Rig2bq7loRhxkW4EHrI0NYfJkz/gq2565JeNkQU6bAFJX//ugvc82PQklJ6+tF/8ol5pAjn1yRK
	Vothesqdqf6poxdYDm/pqEgJqftaImu/xuUudLW0heqwU2qVywYFmpNt9bZ5TAe0ZuuZwxvpxur
	BGHMmmhvY6xTtMTuRmcdCQWY7DbhVxbVDb4KqZoLpndBSufR8m4wZrjztXHhxre5C2as+XsSIUa
	AerNw14POQWu2agoz/K+L5d7nUgqNt7K64OG5NEVLeaa+MmcKzClVaZj7ghP/+dPCR4ztDg38h2
	IBpU2GFQuo1Tp/lCuusnujMlAl/s
X-Received: by 2002:a17:90b:3f0f:b0:3b3:ba43:54bf with SMTP id 98e67ed59e1d1-3b41c925a7amr41027653a91.27.1796033520958;
        Mon, 30 Nov 2026 02:12:00 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm54685274a91.15.2026.11.30.02.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:00 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 03/23] lib: sbi: pmp: add helpers to verify PMP encodings
Date: Mon, 30 Nov 2026 18:11:27 +0800
Message-Id: <20261130101147.3270879-4-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021201_988672_8B26BF3D 
X-CRM114-Status: GOOD (  11.64  )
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

Add sbi_pmp_addr_fits(), sbi_pmp_addr_matches(), and
sbi_pmp_range_matches() to check address representability, compare
implemented address bits, and match an encoded entry to a range.

Treat an all-ones encoded address as fitting any address mask. For a
zero-based NAPOT request spanning the XLEN address space, accept a
masked address with every implemented bit set and a decoded base of
zero. This handles whole-space encodings on narrower PMP hardware.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_pmp.h | 35 +++++++++++++++++++++++++++++++++++
 lib/sbi/sbi_pmp.c     | 26 ++++++++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/include/sbi/sbi_pmp.h b/include/sbi/sbi_pmp.h
index ce00ec0c..6354b4c0 100644
--- a/include/sbi/sbi_pmp.h
+++ b/include/sbi/sbi_pmp.h
@@ -15,6 +15,41 @@ struct pmp {
 typedef struct pmp pmp_t;
 
 bool sbi_pmp_is_enabled(pmp_t *pmp);
+
+/**
+ * Check whether a PMP address fits in the implemented address bits.
+ *
+ * An all-ones address denotes the whole address space and always fits.
+ *
+ * @param addr PMP address to check
+ * @param addr_mask mask of implemented PMP address bits
+ * @return true if the address fits
+ */
+bool sbi_pmp_addr_fits(unsigned long addr, unsigned long addr_mask);
+
+/**
+ * Compare PMP addresses while ignoring unimplemented address bits.
+ *
+ * @param actual Address value read from PMP
+ * @param expected Requested PMP address value
+ * @param addr_mask mask of implemented PMP address bits
+ * @return true if the addresses match in implemented bits
+ */
+bool sbi_pmp_addr_matches(unsigned long actual, unsigned long expected,
+			  unsigned long addr_mask);
+
+/**
+ * Check whether a PMP entry encodes the requested address range.
+ *
+ * @param pmp PMP entry to check
+ * @param addr_mask mask of implemented PMP address bits
+ * @param base requested range base address
+ * @param log2len log2 of the requested range length
+ * @return true if the PMP entry matches the requested range
+ */
+bool sbi_pmp_range_matches(const pmp_t *pmp, unsigned long addr_mask,
+			   unsigned long base, unsigned long log2len);
+
 int sbi_pmp_encode(pmp_t *pmp, unsigned long prot, unsigned long addr,
 		    unsigned long log2len);
 int sbi_pmp_decode(pmp_t *pmp, unsigned long *prot, unsigned long *addr,
diff --git a/lib/sbi/sbi_pmp.c b/lib/sbi/sbi_pmp.c
index fd1a0fd0..ea703c1d 100644
--- a/lib/sbi/sbi_pmp.c
+++ b/lib/sbi/sbi_pmp.c
@@ -37,6 +37,32 @@ bool sbi_pmp_is_enabled(pmp_t *pmp)
 	return false;
 }
 
+bool sbi_pmp_addr_fits(unsigned long addr, unsigned long addr_mask)
+{
+	return addr == -1UL || !(addr & ~addr_mask);
+}
+
+bool sbi_pmp_addr_matches(unsigned long actual, unsigned long expected,
+			  unsigned long addr_mask)
+{
+	return (actual & addr_mask) == (expected & addr_mask);
+}
+
+bool sbi_pmp_range_matches(const pmp_t *pmp, unsigned long addr_mask,
+			   unsigned long base, unsigned long log2len)
+{
+	pmp_t effective = { .cfg = pmp->cfg, .addr = pmp->addr & addr_mask };
+	unsigned long prot, actual_base, actual_log2len;
+
+	if (sbi_pmp_decode(&effective, &prot, &actual_base, &actual_log2len))
+		return false;
+	if ((pmp->cfg & PMP_A) == PMP_A_NAPOT && !base &&
+	    log2len == __riscv_xlen)
+		return actual_base == 0 && effective.addr == addr_mask;
+
+	return actual_base == base && actual_log2len == log2len;
+}
+
 int sbi_pmp_encode(pmp_t *pmp, unsigned long prot, unsigned long addr,
 		    unsigned long log2len)
 {
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D03606A320
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYCO0NYH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=QKRYMK9N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EKeKGeoH9iAEQrFF7CecL/q8vcKxRQ5OEYq9OC6X1o4=; b=sYCO0NYHK3DfNyvMQnZJSKiZLP
	V4gvH8dd5ULOX834C41+MhWN8wy4eRpiy+usZGisDfrcvVW0Mg40gR9LQbLjVgy3PoOLEbdZOThS2
	ZGOsbBDc1o/tNPOA9xqx1NgP5Ww0mXQvDAD621W67AXddjqdaDDgoe1VApj+iFHKPUOREPA3E0dox
	UvmlqFIZ5YTAncFTly+Yeh0rMSoyCLOd2QErg1BClLUpyHAgo/xS20XPptkKSh9b6J6vmllz1kRZ1
	hl2d1+IPqvQElHvT6EMu9LwUKv7fpEYNoYLgPZ00f/KzMSTD/h+jwHlbPVx+k5D6RwBJhkqlQbYCQ
	+bH2BvXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMn-000000044d3-04ye;
	Mon, 30 Nov 2026 10:12:13 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMk-000000044Zr-1JKl
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:11 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8b67f25e6e1so5014443b3a.0
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033529; x=1796638329; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JTzUkm2xqcMQ0qGwSwk8b8M6r8d6mCfeMIkdwJpBbNA=;
        b=QKRYMK9N2ci+07xMDMuCGpN8Qw1wFRbFLTpmVimGi/gGuQkw0nLKjc6XfTqOOEH1Mx
         UJxM5AdZf72x1CkQ7RomRlRlc4xvNlKpNGM43zTxq2bIOqIJDPrQlKMkLsyjFT5RpIQL
         nmsCALf/DX0KTadnyQU6pq+6Yip1kjfxq/MCD0yUkITpDe32y0KSZxT0SL5nZ/pWIubS
         nW3bywmXgXamgEjDgPj9U+4xPWPzatuU+foZT6b+5wLj+JYSx4sSb1sYOlmnmFpUiyit
         XVjZMXGl+8GDZpP6quZ9WD4N6Lumu/laVzLQ/eCWDDPZZe+j+wLwoXuzXUJ+2QLrS7mr
         y21A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033529; x=1796638329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JTzUkm2xqcMQ0qGwSwk8b8M6r8d6mCfeMIkdwJpBbNA=;
        b=YaKqBzXZWyCgXdMgb65+cJCTePsv4jBAsT9u5DRz/5g8ALJFsZzBKKnRUVhj0w2z0d
         hoCX8VBa8h/c315aZHtHn1tP9yxe1sd06XPWHLMvz8NpVyFOuDQkMhEG6m5lMA3dFMjL
         Iql07e+fEGTodx6g3+e0nOwRmoAo8OD2yRGyQMcjEp4rcdALUUIOThGyl5/wzTy+hP9+
         q/MiMtQrl4rK9GNrz/fErdQkwAKaudna7iJ7d1t3JkVgu0giE564wVU6zqslh/B6yhQR
         4NAPfzTlJN3IMRbFgyS7g4drmxHcMkwC3nEr/jEvu8iUce6vF1DWZOvO9KDKHSDJ5IsU
         RCoQ==
X-Gm-Message-State: APuU4Z8d3nETfW+A5CEzrf/f/LIFtNITeB/PnXBauBxBSOCRJiU6Ll49
	naALEgnD2Vu/Rkg4f0pvv63E3AgrMWO0Us+7+cdzGWd2KAR1MWQ2sB4jnhpO6cJtIwi3y/ulrVC
	92QYjUtbVO+T6LG3umv9V2YX2PQXyRGPmt2mKVZ8d2tQdpmt1b1+qwRpyo34t+NahsyGe/oM4lD
	1YsK239BLwoV0xKAnOtzZ/10+5iNpYuGctbVnHJ2h8YGq9BSZD7icbBg==
X-Gm-Gg: AZFdTZeSa5O4os7N1U6WiKSrcPEEKXCdVjn4hJrQuYVvgN9nzZS7I2q1Cp/85NzjGH9
	xFqmK8ka5z2U9cjamOPzrLCU8EGPE4U/8keIZskzVixJSB3AVNDE7oNzILFln3smTC92Cu63VeA
	dHSCMEcEJtbDSJWOsA5eTtGaBMnxzN6Grm4Wr7ZU/Vmei27C7sqpXSV1ZwpsnZJhhOw3uEhxBzI
	fMhF7wK/oqR+kUUvGi+h+L7NI/JwS4S2OJZCwcQxwwtChoR7aV6bS+xwq56D5ktYQtz/Uz5gdXE
	9Gwrlqk6T0TyJEg4EToEbFykhEu3S766hnv/EGsXI5vCQooe2XHPVS+BFmtmIw1XljNs/8uYM1E
	J01DhoK1vRwWWjHO71x+3NPTlW9ZgHOJ4MyJQEnBAt0K06JcZgIhizsJ4dM8Fha4cn8UWxyi1dw
	pjHjhm5X41VbNpR1J3Z5R5Gt+CHtoy4qxxS8LdCra7az26/bRmvpFY6MsyEbEtWJttDbJTdzTvU
	sAbl4WYa/osao/S+NWmsD4lIWdRHc2IgRIkxVct1BPs73bLDYswUZ8AEYZUvSyh027MnW00InMe
	8pFjiyVJW3FJZq9afai+36mmBDY=
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr35534412637.74.1796033529340;
        Mon, 30 Nov 2026 02:12:09 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cded0e3cf3bsm6150361a12.7.2026.11.30.02.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:08 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 06/23] lib: sbi: hart_pmp: add verified PMP write helper
Date: Mon, 30 Nov 2026 18:11:30 +0800
Message-Id: <20261130101147.3270879-7-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021210_396337_E42B5C03 
X-CRM114-Status: GOOD (  10.31  )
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

Export sbi_hart_pmp_write_verified() to write a raw PMP entry and read
it back. Require an exact configuration match and compare addresses
only in the hart's implemented PMP address bits.

Propagate register-access errors and return SBI_EFAIL on a readback
mismatch so callers can detect writes that hardware did not accept.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_hart_pmp.h |  4 ++++
 lib/sbi/sbi_hart_pmp.c     | 22 ++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/sbi/sbi_hart_pmp.h b/include/sbi/sbi_hart_pmp.h
index ae4320c9..53a51048 100644
--- a/include/sbi/sbi_hart_pmp.h
+++ b/include/sbi/sbi_hart_pmp.h
@@ -8,6 +8,10 @@
 #define __SBI_HART_PMP_H__
 
 #include <sbi/sbi_types.h>
+#include <sbi/sbi_pmp.h>
+
+/* Verified PMP writes, masked by the implemented address width */
+int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp);
 
 /* Disable pmp entry at a given index */
 int sbi_hart_pmp_disable(unsigned int n);
diff --git a/lib/sbi/sbi_hart_pmp.c b/lib/sbi/sbi_hart_pmp.c
index 26864fd8..49d9c77f 100644
--- a/lib/sbi/sbi_hart_pmp.c
+++ b/lib/sbi/sbi_hart_pmp.c
@@ -91,6 +91,28 @@ int sbi_hart_pmp_disable(unsigned int n)
 	return hart_pmp_write(&pmp, n);
 }
 
+int sbi_hart_pmp_write_verified(unsigned int n, const pmp_t *pmp)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	pmp_t expected = *pmp, actual;
+	unsigned long addr_mask = sbi_hart_pmp_addr_mask(scratch);
+	int rc;
+
+	rc = hart_pmp_write(&expected, n);
+	if (rc)
+		return rc;
+
+	rc = hart_pmp_read(&actual, n);
+	if (rc)
+		return rc;
+
+	if (actual.cfg != pmp->cfg ||
+	    !sbi_pmp_addr_matches(actual.addr, pmp->addr, addr_mask))
+		return SBI_EFAIL;
+
+	return SBI_OK;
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

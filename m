Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D0D606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0jyjmcPb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=BDofluDg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WjRCJAJD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jcq65ClZ7fhw2MikzFJ+odaYRIG13e0HxBcqt9vLw9E=; b=0jyjmcPbybdCEz9wWRTjDZUTOF
	K+3QutBkezuIdu3wGdRDy3SwTFHth/I6oAYv06DJoZE4H/b0DtTaejp0btB0/8k/Mgu/828vT5zwS
	Uj/WTidM3WYWwshozNhDMMT/NWetDPEpx2O9pC9blwOZeHdycGtvOczbwTlkBF0w+1drkC12s/fcA
	3OK9JyGxwPL1q0fQxr3W4T5wTxwBS/mB0QzbfMFdGHY9upfmn1yU4YHQb9dWj5i4u31AqILSl2zZO
	yOQO0KQJqmyS56GqyaZnyLJ3Tn7RS9vcIsw/eWVlzJ4DPC1Rh2OmS0iprGiQt30DIDd1NQmpRBCHC
	da4XdRLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNb-000000045Ye-1CgW;
	Mon, 30 Nov 2026 10:13:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNZ-000000045VM-1bs5
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:13:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=xtgqI7zumG+N4NHj9V7SgldVp220tAJWQllUMY4Ndxo=; b=BDofluDg8O03X+3AacwbDJKlqH
	SJ5sscg19ijduUYNAx9vqTTSTVeYp2sfBKReoGWbkm6clQ4pW5SCsMlGZi81uUHJ2IOuHQr4ozM25
	syQbpTSWsOOlnOeT9oBDcs50EI5O51lZw/gORJfbp6e4hVFII7MVeyoSedO6HnCnda9uGOxbTCmi7
	gdhiNd9F9woslTFi2OoXMeeF/H87RM5oNw73lXNZ2LvjkumcDWDcYHd4s6KGTdyZBfWoUH88yrKC2
	/OXv4Elmr+el820FiuwJhmOE722pduSpXK97e8sOmmhyl6aYRXR1/HvLZqu4MqxCTcxVcpQa4U1av
	oiyglgJw==;
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNW-00000009l12-1QkM
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:59 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f0464dd6b6so61863345ad.1
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033576; x=1796638376; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xtgqI7zumG+N4NHj9V7SgldVp220tAJWQllUMY4Ndxo=;
        b=WjRCJAJD3MNAABFBxDw4eXcPOCbWjqdgvdT/TdPTZ0N1BTaaUijVW4D07FJPWOE9oy
         3Vr9G2+AyJi471x4s9ZzsZu1EbpBUvnbPzv8IEMmLjSCuyRWa3HsC9Ny3lQEers2O/oD
         qiKzryAeuce//0JCf7q+ywYTWXiYpH8zq9WXfBxfKmupJ/9m8i2sp3LnMfz+lV17Q9gY
         jryutHVVeQi7TuDlYndKjJmr7ciBXeEUlhWhfEeT810qDi/wY3qKRiH16bIGv50dAz2z
         +eeBDotog4RB47nKdHdySedBP/3oGAdJrQ5KX6QabsF/DQVmPMfpmq5jb0npSi8DcnW0
         ernA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033576; x=1796638376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xtgqI7zumG+N4NHj9V7SgldVp220tAJWQllUMY4Ndxo=;
        b=atOXTv+8FWG0b4abcEpDcTI+3i4jqnSh/vt2nycPebjCTmWvfr+YIjGnIhpAayiRtu
         z43V2EeEHOg+ay1P6negO79UYvY6n5WRRdEHAbk6Z3ax1GMRGx8dPyVGpL+6iSLZJth4
         NG6G21uUfNSHDzFAlYjasgZeVCOeSZn8hnORHNk7h8+XlY/urT+ao19cX65ydOB1RfhV
         oCCibG1wzMniorXCp8mwnMIWHviTFHc04SSAeVJnz4TMA7xy1VPeJ5mP+3PcUyAwOhDT
         qHTevlu/OJ7iGYJWgOkMR8lYDldgUHWiNLvJt+LLrc0HSJM8xpefk+1CBB30XeTjrTYG
         qgnw==
X-Gm-Message-State: APuU4Z845KHnEHZD0o0bHGQPo3V5UjfUCozzPGBV2a5Bvp5+d4sSliZ6
	b7sA3DjdYpUxnHzWmqv9tBbe9bMgd2NQkBjlr9wMAAekE1qkTRkstukJD+uXKhXh0wbHqUu0RdV
	OcchyHa5jkEqCTuwHTJ+In5AgqqEiKgc/0FP+jKNkuSOVOoRwRncLchUHp1FaK0xxUM9c82vmYU
	h8D1DBeSAqPn4XYjdDsCvzCDs4alllzZPawDF2QuPwVv0bLr8FOtGeEw==
X-Gm-Gg: AZFdTZdWkdk2S39s/yn87c2Ix97dZ+kZmzu0ow38OPfvUB66tbQor2IJoSYYgsvBc/H
	lihlB4cnhvgbkPRabvhZZLZLqT7edYmeoeGoSpAM00yWVM71DWBKCsWGX2ZpET/77gHbYm1d8/t
	L4FwUOR2tf/AnRM9esIKzZGLLtNrgkJ5It3JJv9BvAx5kB4wtfJ7jAheygaQF6i+LtWo3nRs0mz
	8hBQKfXVbhoeYOJvSHMHrlAllM4j2s/fa4KQVs7JysA9YMEF7d70YjftKDX4d2glaURw808x/iN
	5Cp+GXtT/sUnR3sa/0KrwAC5//eL1aRAhObKcE+epEz42Dcu45Q9roxG9Bq39pLZUewKxES9ga2
	KHy0Ol6ETeA8dYjPD4SraNZ9Q2rzGjW0a+gu8vhSwIntqbxuW4AcWRCcp/0DBtHKrBPidScUo+H
	3Avx8ooK+nP0c4qfidKJ0fqAY9CMBcbFzPmhoN8oVqXy5yuyiy3eozPRWrevtSBM3Gen0LND7N/
	RhZJlkyuxyN9vhKzb3fN6B+4mPlW7lON/bE5lmy+88OSJ7RlshURa9lFezWrmUgYsXN3pvFK0aP
	gSmhMsgEMivQTZdo3OWhAyunm/M=
X-Received: by 2002:a17:903:4b28:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f0460d40d7mr331295015ad.51.1796033575732;
        Mon, 30 Nov 2026 02:12:55 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f146b84sm161683885ad.71.2026.11.30.02.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:55 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 23/23] lib: sbi: pmp: document NA4/NAPOT-only helpers
Date: Mon, 30 Nov 2026 18:11:47 +0800
Message-Id: <20261130101147.3270879-24-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101258_323570_6284179F 
X-CRM114-Status: GOOD (  10.12  )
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

sbi_pmp_range_matches(), sbi_pmp_encode() and sbi_pmp_decode()
handle only NA4 and NAPOT entries, not TOR. Document this
limitation.

Also document parameter and return value descriptions for
sbi_pmp_encode() and sbi_pmp_decode().

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 include/sbi/sbi_pmp.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/include/sbi/sbi_pmp.h b/include/sbi/sbi_pmp.h
index 6354b4c0..b5703cd1 100644
--- a/include/sbi/sbi_pmp.h
+++ b/include/sbi/sbi_pmp.h
@@ -41,6 +41,8 @@ bool sbi_pmp_addr_matches(unsigned long actual, unsigned long expected,
 /**
  * Check whether a PMP entry encodes the requested address range.
  *
+ * Only NA4 and NAPOT entries are supported; TOR is not.
+ *
  * @param pmp PMP entry to check
  * @param addr_mask mask of implemented PMP address bits
  * @param base requested range base address
@@ -50,8 +52,31 @@ bool sbi_pmp_addr_matches(unsigned long actual, unsigned long expected,
 bool sbi_pmp_range_matches(const pmp_t *pmp, unsigned long addr_mask,
 			   unsigned long base, unsigned long log2len);
 
+/**
+ * Encode a PMP entry for the given protection, address and log2 length.
+ *
+ * Only NA4 and NAPOT entries are supported; TOR is not.
+ *
+ * @param pmp PMP entry to encode
+ * @param prot protection to encode
+ * @param addr base address to encode
+ * @param log2len log2 of the range length
+ * @return SBI_OK on success, SBI_EINVAL on invalid parameters
+ */
 int sbi_pmp_encode(pmp_t *pmp, unsigned long prot, unsigned long addr,
 		    unsigned long log2len);
+
+/**
+ * Decode a PMP entry into protection, base address and log2 length.
+ *
+ * Only NA4 and NAPOT entries are supported; TOR is not.
+ *
+ * @param pmp PMP entry to decode
+ * @param prot pointer to decoded protection
+ * @param addr pointer to decoded base address
+ * @param log2len pointer to decoded log2 length
+ * @return SBI_OK on success, SBI_EINVAL on invalid parameters
+ */
 int sbi_pmp_decode(pmp_t *pmp, unsigned long *prot, unsigned long *addr,
 		    unsigned long *log2len);
 
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

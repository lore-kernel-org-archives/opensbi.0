Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F94606A325
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSSUzLJf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DtkfE4Kj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fy8yQRAk0eVHl0mneCaCMjyNGy8UnozM6Nfa5WvKt9c=; b=KSSUzLJfMDTWb7e6xxXaMVbUge
	di1ACs96qCZuRxfv15PrkQatZSeNIOwDlMqmTZHVLsHPOUH8UcUlQrBewOpeGoMjjeQSPfLYvUZWH
	jKEP2CzMgr3pqDpUNgPg62itO2k2QFbo6ztNgfJ6QJLHC2glMvFdyEq4Yt1l+Xi5DrNXbnmyTQHhL
	kG6oskitEtxZhmVr0ccVLWgA+wv9BZEris3jl0T3hQ4zvQsatiV7uISUqGzaSyDmVXgrSK1EVn+UD
	3Zgb4h0aUMV4flfqwyOthmVYUrm2pYrs+eXUeXNcwiTApo6IWTY//nn5V6+ojVHWWkmPqC3Vr6dJq
	k5jHeADg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdP-00000002Svz-0QXa;
	Sat, 12 Dec 2026 04:22:59 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdL-00000002SuI-2NGU
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:22:57 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33fb4680717so3787627eec.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049375; x=1797654175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oeGxgwAHq19c0Mzi5yK33pkqy75X9H9J280N0cd0aZI=;
        b=DtkfE4KjzG10mRs0ajFXn8pTJf9Sfo70OvqoZsRWd1F+OsNJXtZ8chduNj4lJQVSFu
         vLBIQpd00XIl/iFNwffj3XXMkxVNrWiabvtSJBIgHWsiaooPsbqF0wD7EVXjmTKXxePE
         PgD9y/mu8hqkr2AmkdSPaeu1ylY/zvLTiACrk34cxESL4/lR2OdwrJTehWfALNT6uY6Z
         isxSB+wfwkD3uDiPmYJvwHtRbrIqb8y9VI4rIQfvid+6iYcvU0cCD1lduHDS2f+PS+Mf
         ng50cYa8tLvIENqEMzyl5yGF/FQlbPo3BwbG13gfhmRI5kZh2E4Vq+lDy/1nxQw17b7o
         OAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049375; x=1797654175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oeGxgwAHq19c0Mzi5yK33pkqy75X9H9J280N0cd0aZI=;
        b=2t0LnRIHdS+WmO1VP8VWmMppCKcYzTrR9gYDW6xEUIuMwjenV24/qqnoycT7mn8QT9
         Y7hsEHEA/XyO7U1ObOTKl7RHBDDPeyLMbfz7VK9Q2fYOjiYJpvObCLZJBc3iJEpF4NcH
         d1oD+w5+PLeT/jpHSCBJNsDUhrS86GrdTmfbtFD4u7SetEB2T7hxt6qtS84V+f+cEooB
         +4T4PXpoW2wPL3HPCVZ3zntHhBfp7auMqvTiX42vAtadMM0kVVY89rVm0cV3zYrq3R5+
         HVNQE0Vd8L2I2EnXK2A+OXanLZ6i6bxK5UzVm104dRcOKzBSuOzFT0uAisJH+iiP60a3
         ZK4w==
X-Gm-Message-State: AB4q+uGqWhhKCGj66GweDam6cII3hfPZVYRR36dvmAvz5wx25IICKAwz
	Dnc9hr4rblo9TjtJbGUyMb9q2dvhuLFxT4AluccY1a/We8ZWO8j2EN4GENEHFKA6Pb41+AbFnS7
	Ub/TMpsBGR/fNtciRMsPD8+/Y7YMeZ/f74vrge13H+84CHufD89GI3Psr30HCP2DD4q6gTL+FKI
	XJuSyB4mP7eTBG1H6HjdsZ2U1vTterKM7GoCfbP5uOEYnpQBw3tqLaXeE=
X-Gm-Gg: AZFdTZc1pLLyfPeaPGeIWeKmzLw64rT2exs/+sk8FWPcsHIKrzikP2vL66GuCg9Tq2i
	7oonpyBX9WnjRbg/gzuAEmDq7U4hLUMurWnjgBz8Hr0cW4bDE10S6w39+zxU8NQQbNI+lwp/RqV
	t8XTA15yOmk190UBZP2wSu7iOgw6VdqPgB7QXAusP2jmcq9EFbK6yX2qFqhcgLHL+WUOVV27mhP
	/F2ABJSNi+qzdcg1MWJ2mjxeXk7sdTzpVHSlTxzfYr8JLdp6PL6slSID5i/uOeB96htRIrxLASt
	Jkp/3DSpz/69MzkPed2OAXwS1ST54vtuwQtdz2jL53qgEBGRqJz4G2Eye0yVRJgmJk1Msv83a86
	GrVh2XP2GNtNrphbGYKklaPTtQn2nB7hChu09FsAZObhx2shmdxZ/+CEzeY+LSiqkYyisYg8a5E
	HKrEePK0lnoUp7xfbG8Dy7efCvEoEV8bpYSpUOM0Br7btTBT40UudOkhssqDtzIBf0HbR0dYE7I
	+IHusTIdBZkdxbUDY/sZSZSfU8MQ1mBdxv1GXy7yQbOBg6c1PqTOtZ1iPnFATFVQF+ZjM4sVpTO
	aMxTPyRJpgi6tuzXWm7Jpoe9z4dJ1Z0Xkze6TLX+7ypkFmxMRf7eItNeawLMo/N9cu5GPkey
X-Received: by 2002:a05:7300:cd9a:b0:389:cbb7:257f with SMTP id 5a478bee46e88-389e362075amr4233061eec.26.1797049374324;
        Fri, 11 Dec 2026 20:22:54 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:53 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 1/5] lib: sbi_csr_detect: Simplify assembly and constraints
Date: Fri, 11 Dec 2026 20:22:37 -0800
Message-ID: <20261212042252.1492778-2-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212042252.1492778-1-samuel.holland@sifive.com>
References: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202255_655191_A12CACA8 
X-CRM114-Status: GOOD (  10.03  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The exception handler clobbers a4, but nothing cares about the previous
register value, so it only needs to be listed as a clobber. It does not
need to be cleared by the inline assembly. The handler expects the
sbi_trap_info pointer to be in a3, but does not clobber the register,
so `tinfo` should be listed as an input only.

This change reduces code size by about 1.6 KiB.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 include/sbi/sbi_csr_detect.h | 27 +++++++++++----------------
 1 file changed, 11 insertions(+), 16 deletions(-)

diff --git a/include/sbi/sbi_csr_detect.h b/include/sbi/sbi_csr_detect.h
index 31e50db9..8a10dde4 100644
--- a/include/sbi/sbi_csr_detect.h
+++ b/include/sbi/sbi_csr_detect.h
@@ -17,37 +17,32 @@
 #define csr_read_allowed(csr_num, trap)					\
 	({								\
 	register ulong mtvec = sbi_hart_expected_trap_addr();		\
-	register ulong tinfo asm("a3") = (ulong)trap;			\
-	register ulong ttmp asm("a4");					\
+	register struct sbi_trap_info *tinfo asm("a3") = (trap);	\
 	register ulong ret = 0;						\
-	((struct sbi_trap_info *)(trap))->cause = 0;			\
+	tinfo->cause = 0;						\
 	asm volatile(							\
-		"add %[ttmp], %[tinfo], zero\n"				\
 		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
 		"csrr %[ret], %[csr]\n"					\
 		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec), [tinfo] "+&r"(tinfo),		\
-	      [ttmp] "+&r"(ttmp), [ret] "=&r" (ret)			\
-	    : [csr] "i" (csr_num)					\
-	    : "memory");						\
+	    : [mtvec] "+&r"(mtvec), [ret] "=&r" (ret)			\
+	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num)			\
+	    : "a4", "memory");						\
 	ret;								\
 	})								\
 
 #define csr_write_allowed(csr_num, trap, value)				\
 	({								\
 	register ulong mtvec = sbi_hart_expected_trap_addr();		\
-	register ulong tinfo asm("a3") = (ulong)trap;			\
-	register ulong ttmp asm("a4");					\
-	((struct sbi_trap_info *)(trap))->cause = 0;			\
+	register struct sbi_trap_info *tinfo asm("a3") = (trap);	\
+	tinfo->cause = 0;						\
 	asm volatile(							\
-		"add %[ttmp], %[tinfo], zero\n"				\
 		"csrrw %[mtvec], " STR(CSR_MTVEC) ", %[mtvec]\n"	\
 		"csrw %[csr], %[val]\n"					\
 		"csrw " STR(CSR_MTVEC) ", %[mtvec]"			\
-	    : [mtvec] "+&r"(mtvec),					\
-	      [tinfo] "+&r"(tinfo), [ttmp] "+&r"(ttmp)			\
-	    : [csr] "i" (csr_num), [val] "r" (value)			\
-	    : "memory");						\
+	    : [mtvec] "+&r"(mtvec)					\
+	    : [tinfo] "r" (tinfo), [csr] "i" (csr_num),			\
+	      [val] "r" (value)						\
+	    : "a4", "memory");						\
 	})								\
 
 #endif
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

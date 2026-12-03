Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6B7606A32C
	for <opensbi@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYcjm9kd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RJU2s9HJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=63LkDuesnpJB6zoMNpFIhVo2MOrDuR6/nNFwxS8mysE=; b=tYcjm9kdkq1ws9B8Aye8f7Mw0C
	2HJKlYXEpk5gNG9Zo2flnyiHF7bKG01XZmu4RDaLdJHI8BLbXGAc1V5swtW8g3mCTd884zHLHnjHM
	6JFE8JJDs3npYtH2RIbPaHniCC2tg3sXtK47xEuIMZgQMCgIr2pV1bAeTvs3dfnyQDLnbC11QWyGX
	fYIBzk9dXwPiQg+TMU8vIMyiOmIl134Pfa7cZ6E0BeUGabEooH7SKzLp71b3y6uoxt13jIAa88978
	CfwRIfJnDLXDsuRVIVdlTNBF/3NcK/FVp08xaVTnz6dzCbzMuOh+286ovlxD9JXozh/lRyrWv+t5S
	UNfwt0IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEhL-0000000G2Y4-1I8q;
	Thu, 03 Dec 2026 21:50:39 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEhI-0000000G2XB-2KuW
	for opensbi@lists.infradead.org;
	Thu, 03 Dec 2026 21:50:37 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so280686c88.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 13:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796334635; x=1796939435; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QrJXlJ4L1bqnbIri2nwOOhIQ1gcKsxlzXYzO+yvdr8w=;
        b=RJU2s9HJTp0I90QRPXHtguQL3lNty23w2s9jc5BCJQcTO65YhgSRVB9f6DSjL/1vJJ
         yoyUo2sRchCL03jhH4A0f9oRWc3UbJuxjxBhdDC9wrs1dXdIHIMF8Lv89k8MmBcFKMLb
         Ge/cvRjp3052rq+250RNOwkcWa0qpZnRJNBAWWxStndoRwOshKnIN9TBjiS69SD/4dGO
         7N9XDF08FtT2zX8iurZkMlNjGQKyGN5pV+Q+ner22FvMa5XgFKhg7vYJATOleMW7yzAa
         DtYpv446DrZbo/UeaH7k+Pzz/HIAbvngepyO9U0Te5EEwWDyWRko7mvRg+udQLvImd1b
         KazA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334635; x=1796939435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrJXlJ4L1bqnbIri2nwOOhIQ1gcKsxlzXYzO+yvdr8w=;
        b=tNzs2TSSHgEOeM7eeNJ8CFRWG/asxJsW4AmHgGcmHfDzpfJSnGjD2zye4bxyDEDGEz
         AS1VwGwCjvY4XAZHvUtM6feWYOJ1BH9LP1jQppRI4HpVyon/GLDLXyP2AzTrDdyxhAuw
         GqNS/bHa0gxZpkaw3q+U5Dh1y8EKluqntZcuqO3ivqUbRXEfqi8vNXXK3YZA+OG+tQp+
         GSBqgONMutdB9IV50zDWVuZ5x7dYaxVPJwkeFqeHbsUbCrhmEnn+sgrIWENA0X0fG4Dp
         8UYx2pHK9pJDzvgWL+taWdcnd716QEp4ozApeVut7pmJHbmTb7+b5791KVPa2H+9wuRZ
         ZWaQ==
X-Gm-Message-State: APuU4Z84QOjaqKGjcQt++0keCe5DsWXM25fs0r/NkhC8dVXoalyHnq1L
	OjzVwE7KJrSe9KqJnPziN9/XFrGrrXerGdomtyFiB8Cw190bObEULQ1cXJLn5QC0Ku9RepqLw4b
	Z3Pp+6AW64s0rnzxMxU0911wwTB9JU0M5z5bMvjwiDBADdc4sIgDvzoov+h5MugdnMpOA2TRD1Q
	vgYInYA1zfMhZCgbWzV7YEfQ26+8sz81FmBPs4ReiAaU+XjeImZaKnUD4=
X-Gm-Gg: AZFdTZf8I9RcY9tImMngoszZBud4emAibALJSNfR/IjsXlzBhcoNkiNdtH3jR4NAE0L
	8AVbKSIBdJKTUn9mJzvCC3INhkWh4oatQtjKulT0SFeVwFtEH7LlailjZxLv9ilzvq2k2Krwd4J
	vg3sMxT/7NiVLz8SAqJWeO/txex9py1Ur3WTdW8bpZbHUVyL3NtfjHMaqLbO2GOWA+hwubr77Jk
	jtL9lC6tr3wjsyt9Xw023V9+42A3n9D2M+TsDPRJJNEZfzWgIfI8zVHsZ4TndFme39HJ75IT/Fu
	MvszBKEpdRqjqv8sR7LBTk5bNDMSRlOGmaekaduQOZXf4v2WQu2Bc9zKWFxmCKvOmQCrpCUAqGN
	3cV+NAvo4tndpUy/oO2gJywuYZMxHcQSlA/NJd/aBti8Sa2Rxlqg1tbJPR1hL1Kki12yr3MwVQ/
	DF43ckYZ57Ao5PnrZo7ssaRIoIDOdCUU1c7oKiYCHgkkP7Dyd4CrtwzIfkunup/U9B2zPn/z7If
	b2wLWGN3lHvD0rfmCLlXdAvmwJ+PSwm4xCqzh6e0YBTX7OPDtD7BhcxpmAczS1j2QsI0AHRLLbb
	eLsQyq2c7ARVcw6fLbJ0SfisyO8HIpT8LA629EMWsNoRIe0dznU=
X-Received: by 2002:a05:7023:e49:10b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5d70ccb48mr172012c88.8.1796334634969;
        Thu, 03 Dec 2026 13:50:34 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm1203761c88.0.2026.12.03.13.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:50:34 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH] lib: utils/mpxy: Fix clang build
Date: Thu,  3 Dec 2026 13:50:22 -0800
Message-ID: <20261203215033.2830209-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_135036_625220_8BC313E7 
X-CRM114-Status: UNSURE (   9.34  )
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

clang 21 reports:

lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c:160:4: error: label followed by a declaration is a C23 extension
      [-Werror,-Wc23-extensions]
  160 |                         struct rpmi_mm_get_attributes_rsp *attr_rsp;
      |                         ^

Fix this by moving the declaration.

Fixes: 37bde95c8c38 ("sbi_utils: mpxy:: Add MPXY RPMI bridge MM driver")
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
index 55b31872..43de887a 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
@@ -146,6 +146,7 @@ static int mpxy_rpmi_copy_payload(struct mpxy_bridge_src_ctx *src,
 static int mpxy_rpmi_mm_complete(struct mpxy_bridge_src_ctx *src,
 				  void *msgbuf, u32 msg_len)
 {
+	struct rpmi_mm_get_attributes_rsp *attr_rsp;
 	const u8 *payload;
 	u32 payload_len;
 	int ret;
@@ -157,7 +158,6 @@ static int mpxy_rpmi_mm_complete(struct mpxy_bridge_src_ctx *src,
 
 	switch (src->header.service_id) {
 		case RPMI_MM_SRV_GET_ATTRIBUTES:
-			struct rpmi_mm_get_attributes_rsp *attr_rsp;
 			attr_rsp = 	(struct rpmi_mm_get_attributes_rsp *)payload;
 
 			mm_shmem.addr = ((u64)le32_to_cpu(attr_rsp->mma.shmem_addr_hi) << 32) |
-- 
2.56.1

base-commit: d0139edf3168bb63df9b2a499e9031a1a8edd65e
branch: up/clang-build-fix

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

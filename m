Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16C5606A31D
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 04:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=34Nf9KaL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WDklKNvp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZoMCCmmtj71hhWeNm5rDL7b9WG9t3PikgZd9ax5dvaY=; b=34Nf9KaLc+voCSJd/+5RRwB7F4
	Q8/gVJlhJdkVx0fZGQkgqBTEgoQk4vSI8kjfcVA7ep5V1u3qVA0kAbHFxIdNMofP/Vk7PLXMW7RHh
	l2MF0HKnUEgr8YhWjKoqvILfiM68JCry6oXRS7bcTU2WzcYUKBKFTA0EShNzNZdCWhmTT0Mj1DbIf
	0ktKEcKVKb2l3lhB0fWTzdt9zofW3CzZtowLjCIKhMeJNmyvAG9DFbQhg3DjDH87UnY1fNIXdG2MP
	UoA9kxMoGO0jaXfyo95X9IwRMv4gtg1Y/DddEYCCOiEkjeDtuohJ0ld1GkqfvNU2+gA/pk3ZqPgL+
	IWIA+7bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdN-00000002SvI-45tf;
	Sat, 12 Dec 2026 04:22:57 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEdK-00000002Stw-2kU5
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 04:22:56 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38431138772so2073158eec.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 20:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797049373; x=1797654173; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+JRS03XYzeieiMHmZET4dOPGypVEBmKmX6nC6FNPQE=;
        b=WDklKNvpNb6jHhOwzGmOkdpdCmyAeXXt72ldR4il2MAgxq4vYKNqugRa/p+CkQ6eEi
         8U57gZ7Gr9jZF2ixGzB7U0K7HPlDo6IneQRI1U5bF7lwlfmUJdaX8/3KDxifYi5g1ixR
         6IZe/MDAc5hSRqOq3G0eruIbYFMCrOZT6C90GDk8K1Vgfav9tChJmz0pcUMBJ8zAkKc3
         X5y6PScX+QKixTCz+Ri82U64jjldETexecHvTmwSCuduXyvOrkKsiuK/VMmJWmgi7qHS
         7KGyfattEQLq39RwsUg6b6ePlJJ9kPpMsCj4QRxhzIp12XBeeJPujTZqGsDgmZ8DlzwW
         4bPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049373; x=1797654173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+JRS03XYzeieiMHmZET4dOPGypVEBmKmX6nC6FNPQE=;
        b=XoBbmpp3w18QvXode/1o8skDPVS8Ghy07DbS2V/t5XdcfJXWzmgTKkuLjcY61FFOJu
         aY76A5JQweT9oz4pdVPCPPlxrl/sSTRvoLoHQGExfsbNMmOBMdjsFZepSjFdVDYl/dlj
         hS28DHfDw2tvZash+VQxVvtpdMIEhJlfOEJSQC7RZrXR1/oDeLcFvr1mX4ccwOUk4iWc
         FjcWDQWPTJMtSjDDTm1MkaWW69vPTkCQuNIg5zF/8e4CgeBEEn5kzdgWphvmecg0WaGn
         Iom0Uxw9K77/wAyNoW71xqRAZsXxwYEwc9PasGBnIVNXdL2fqRUE/xlPvqE9w2lrPBSU
         UntQ==
X-Gm-Message-State: AB4q+uEqpoSzB9jCR+fQOrumfDWVLqHDXy/lfk3yX/gbjRXl/lOlSdN6
	1inXtOvVfK+28cTvfTi/bFBragfoys/e2sPKE8p+PFVuECNy9sSrMVhacgqbwmlKFkNW4msjeW+
	/M99vJu4gImPQ1cxDxsTzBlS4eE1rWlFXo/sGsSvR1hesiKgIVWVeQdl4hqpiByhWE+9OarTxhn
	9X/NcJTBiGwXurMi5qYDo+s5jWhYMV92FmIHOq47Dvci/7719dI+hwovA=
X-Gm-Gg: AZFdTZfrpSFVSb6y5s9uGyuO12CVCyxWk/QIBo/vmZJsJw4xIJl37dkhCjDKDajsDRL
	O70UOLJ6r+4KO7v3j7hUy1f4LK5BfFE1TV+2r3sbS563IWj8T3g2lJYY+iIUOoYsjy/U1YzR1XA
	1UfuGR4UpUfxXjHZyerCOzuLlcJDbopIcnW5lD/melqaJexuXzBxB5wEJXVGoMBKvsHbE8dMfvH
	MQDVTdpPpRkn2pdvQpibbdr1C7I3Ofm9M36zC/tIrsDLgza/DhrgJKVJvPDdr6G6VVa7OioLf1d
	4JwHnr5yXd9P+JRXffRVnUxpIK/xkMAqdUJGOQp+hFPdi9An766iNPalWLXbzotn7nXwvRo8zDf
	f6OJhpdp0Y5VxoO6ygXIzg+zjb2/7LqpeOjWiD5cPx556VquRWNOZ8wgbM1fKJU2B+N/X4RmTAr
	a3P9KEEDSA2OYja3yRxjjV5GqFMEZpqxIrnBdsZp2+Er33FasJaiPYNP+HaXU5stKZw25rleyg+
	cPPyeO2IRnVams4eACAT5+gkJ5rjDY/idvBmSS8SxghHecICKwXu9vLQyOaIKWH2gWL55S33QAh
	cAJvf6hMJV/dFoF2jTmWJ6CWZLp16oGV8nBXvA3v76PeSljz1Go=
X-Received: by 2002:a05:7300:6115:b0:387:5245:6943 with SMTP id 5a478bee46e88-389f643ed54mr790037eec.39.1797049373264;
        Fri, 11 Dec 2026 20:22:53 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm4813162eec.14.2026.12.11.20.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:22:52 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 0/5] Shrink hart_detect_features() by 16100 bytes
Date: Fri, 11 Dec 2026 20:22:36 -0800
Message-ID: <20261212042252.1492778-1-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_202254_707361_05F3B1CC 
X-CRM114-Status: UNSURE (   8.85  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When evaluating what cold boot functions could be eligible for reclaim,
I noticed that hart_detect_features() is by far the largest function in
OpenSBI, due to the unrolled CSR detection loops. This series takes a
few steps to shrink that code down, for a total net gain of 15.6 KiB.

Patch 4 is probably the most controversial, because it adds a lot of
extra code to the exception path. An alternative to that approach could
be to write a dedicated exception handler that skips the faulting
instruction for illegal instruction exceptions, but forwards to the
normal exception handler for everything else. Then it should be safe
enough to use that as mtvec inside csr_swap_num_allowed(). In any case,
the earlier patches can be applied on their own.


Samuel Holland (5):
  lib: sbi_csr_detect: Simplify assembly and constraints
  lib: sbi_csr_detect: Improve the API
  lib: sbi_csr_detect: Always use the non-H exception handler
  lib: sbi_csr_detect: Use the normal exception handler
  lib: sbi: Extend csr_write_num() to detect CSRs

 include/sbi/riscv_asm.h                |  11 +-
 include/sbi/sbi_csr_detect.h           |  60 +++++------
 include/sbi/sbi_scratch.h              |   7 +-
 lib/sbi/riscv_asm.c                    |  28 ++++-
 lib/sbi/sbi_dbtr.c                     |  30 ++----
 lib/sbi/sbi_hart.c                     | 143 +++++--------------------
 lib/sbi/sbi_illegal_insn.c             |   7 ++
 lib/utils/irqchip/imsic.c              |   5 +-
 platform/generic/tenstorrent/ascalon.c |  10 +-
 9 files changed, 121 insertions(+), 180 deletions(-)

-- 
2.56.1

base-commit: e5b92d32a4c27ffa608353134e29a30291128218
branch: up/csr-num-allowed

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

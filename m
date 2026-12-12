Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDE6606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SsRqqKMf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KqhLhyMeOD3HkunV5rYxvypYsQQvyoVJymakgMxCbH0=; b=SsRqqKMf6eMw/7wx8Fjt+rM0L1
	cOwvCFyins2u2pEhKXI/pKzWeHf+5lEajR6qJ7UPSfzJNNJvpCT2ngdzN42DJmHXNaj9uTSymXcwR
	t9XQwl+RkteCgWsTvoMFXg6sTwZmu2ztBoZbyl8UmUP/ruf9xwRnUXreHa7sneqxXmYAk4iCyaHwm
	s5v4ko53kFKDL3KfHp0zH0Jh9Y+1FFFy3x3sCDyJIsvSFBZ9APvDh0lN532iUxgWMb7SZxgaFmrIe
	YPYH+vkJ/2OsWhG26AW7SMz0dH9KJJsTa1BjoctL2VvRPQu3cPY6mDEDbbDpYHcOzapDrHNlqRBvQ
	bN/O8DCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcU-00000002z7B-3rP1;
	Sat, 12 Dec 2026 11:50:30 +0000
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcP-00000002z4e-1eFT
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:29 +0000
X-QQ-mid: zesmtpgz3t1797076191t26b1aa07
X-QQ-Originating-IP: dGxE5IUirTJpBDzN7wH8ZUFuSPctvdFiGEPL8DaCHIE=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:49:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9806446447930243798
EX-QQ-RecipientCnt: 12
From: Zhouqi Jiang <luojia@rustsbi.com>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Guodong Xu <docularxu@msn.com>,
	Chao Liu <chao.liu@processmission.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	NanamiKite <nanami@yosoro.hk>,
	Yujie Zhu <libriunc@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Bo Gan <ganboing@gmail.com>,
	Yu-Chien Peter Lin <peter.lin@sifive.com>,
	contact@rustsbi.com
Subject: [RFC PATCH 1/6] Makefile: Recreate libplatsbi.a when rebuilding it
Date: Sat, 12 Dec 2026 19:49:37 +0800
Message-ID: <D844D50F4B1C97E1+20261212114943.586-2-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MAN6sKHDZ5xSVRERuuvDX7gLF/sO44aG9Icl778Tn0Tzi4uNvDvMP+2T
	PiM02m4Fh5ARV+pWKkgOkyxedd48UQE2z6IQpP1UCwCWMMtDIDG6AYsKKGbIFJy753+8f4f
	IWFLImmrqSU4ZSzAXJ7Shtlcjtkr3XIVi5jHOpm+UmsnkZsQAMgNLmawn5pkfYpGDJMrx6R
	rho0TXF5QCEjdf1/BDWLE+HU3eflEZKuutZuiy1yv27kgchh9WL9xxwaWx7tF+gMPVnS+iY
	WqYZ0hN/m0ut7RBL+cV1aZ7UXyu7LljuzE1aunI/6mmgxAzvWzW4z03T+c3ETGOAbR1ZcK/
	2ryRCW8TDNxEyBP18lOj3uf52j9otVlQoW6llW1fL2JLsXvBNWF1Yad/pDvDNzzEeOfZe3j
	ezygSSJ+H6NHrSiMlG/ML040YLzrvTFnXBFXYlRu1rjeb1D9jotYTdh1BnG4DqTaJjLHzI/
	vacjYF0BtxIKq7EGUR4YSXLLOgmC0xlLLxhniulhdlYXvM+3+wuVLzhNz0x7ymP9LWymE/D
	xiqStc7z1YM4pov1Li6+x6AWbsuDxJTXPNPMFPcWUQJ1Sn34wU15gc2tR2GRDC4J3/gEWtD
	fKHnsuiaia5bslva6KcQZICCyoLdv/W9k4WG/NutrSH5vyQmiV+6ACXJ/CcvuBvNTvfM/Hu
	ZVE8ex35NqltFkglRYXKjzd6RQHFCxRFfJH8bld7bIFE4ovVjkPAQWKUgk5vpQP8lCLAU7P
	b3C0St4t7g0GNDvpGNCE4l8TkN/QEqc68lXDIUDd6xvHY1xBW+6OMrNfp8lZ5Kn+K7KKW87
	E7qd2Il8hOTBv2b5DGjQCR/OJ3JDJWLPUkjFoId1cy66w5kgSsQ0i3BQhXrEGa3iR0+ULTY
	GZliF7bc102CZnENqv2uUHCjW9zQsANYI2oMpDw3QLd91Br/hL5/84YEu9yvaRGAjLx0Utw
	flosu6l5HWtMigdLbC3X4HJWH1ORUNtQ1PJUKRDLDui88wBb6inMbkT4lM5eqyWUNExM=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035025_920610_E80BD2F6 
X-CRM114-Status: UNSURE (   7.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Updating libplatsbi.a with ar rcs replaces existing members and adds
new ones, but leaves objects that are no longer selected by Kconfig
in the archive. When switching between two drivers that export the
same symbols, the linker can still pick the old implementation.

Remove the old archive before rebuilding it so that only objects
selected by the current configuration are included.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Makefile b/Makefile
index 2c5a6f3c..ec29697a 100644
--- a/Makefile
+++ b/Makefile
@@ -592,6 +592,7 @@ $(build_dir)/lib/libsbi.a: $(libsbi-objs-path-y)
 	$(call compile_ar,$@,$^)
 
 $(platform_build_dir)/lib/libplatsbi.a: $(libsbi-objs-path-y) $(libsbiutils-objs-path-y) $(platform-objs-path-y)
+	$(CMD_PREFIX)rm -f $@
 	$(call compile_ar,$@,$^)
 
 $(build_dir)/%.dep: $(src_dir)/%.carray $(KCONFIG_AUTOHEADER)
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

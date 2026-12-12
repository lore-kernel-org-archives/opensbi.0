Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA68606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1SrjAGN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RIcClZ80ifDID7YAUNBd7cEAhVtaepJZsco2KQJR6DY=; b=k1SrjAGNGP3xN4mSCAM+cupEe+
	G99fD87ZXqjJJxO5+v1krE7+DXA7lMDn9RUMPuIwC6CphPPLYtbpX7hUKLgliCK5BBq++9FypAyk2
	JVTIinWu5/9rcNziDuDCXogakljtViv4jvjicr18sVgo2htcsVIVGbV9k2jC+8sp+Z+DOmr7VyaS+
	woEh8Sb6etRXDe5m4I/zsKeyON5n9Bx1yQdPHLoGjusB/KQZZY3GK0agvmGQI+vZUW/zqVVB3bgnR
	1jxTjkIe54jT2cakDryUPvPuZ0jr47GO6n6HPoEZnpcusCkYrnnBIhzbzJQ3I8+selMyAgR2naEI/
	PGBVXceg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLd3-00000002zL1-27Q9;
	Sat, 12 Dec 2026 11:51:05 +0000
Received: from smtpbgjp3.qq.com ([54.92.39.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcs-00000002zBM-18T8
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:51:03 +0000
X-QQ-mid: zesmtpgz3t1797076205t3df6db27
X-QQ-Originating-IP: oHO21XAAE3NVTnZP51yO3i1YWXyFOjpGu48hEEpG63s=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:50:03 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15543178296869442303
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
Subject: [RFC PATCH 6/6] README: Document how to build OpenSBI with Rust
Date: Sat, 12 Dec 2026 19:49:42 +0800
Message-ID: <2F6F62146538ADF1+20261212114943.586-7-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nsc111jkgKDBK7Jb2Rese1VPvehD4Jv/It4r1tg3Hptd2OQ9kjhXI0k9
	XlAzjAKq/A5t0M/1uYbfk2EOfhyr30BBESOW7UFBGGfoewWbxPIvHMf/UtNirBmvUl6AQ0p
	HNRqdqI2ABn92XMu5ekxOeKmzX4F3o4wfh28DQQfDpct0kUsNAxOqldrWpppoCOwDVpQVSz
	mc+7HX50/0QxRR6IC6nawoQGt3tttLMIcvvifHqLJvtPydFutOkI2ZjrcM3AvI8Ov4M41KH
	hPLheQJ8dFxUcoXYHy2pfEFIK84HVu4BEDikjMcnmdsoRsB+acWYdP0Uw6qdpiGf8VZDgCO
	x+H4/lgUZPPDdycNb9eebB2h1hZmmu2wzQuf+eUT9/IC+tHIR+zUn5y6PD9QIdf4VrHxeVd
	xIMp7glmBePieyxF415upKHkY97uaNXHDdTWc84dUnx9TIuLo7eNjbCxZwyPrksqNohjnC5
	thEi25AzMO4cKpSYBP6909zjwdB9hksxqRP/RbtT25CkrmGYa8qyVxtMWo62yhbS2ZR8kpG
	EddA0X1gn4mj9AK3Pl5s4nag/LK1YwInzeGUpnZ5paiT3qABmMyeUZeuGc99xLs+Ay9L0O6
	++J6aa7jO/4QEswLoSEMUUfn/WA1QO/r/MBoCMEwQEMRCAsxZQ0JuvtAOyoxzA9Uv4chs+e
	yNAS9UWA+3iNAG+A6uWCxBp0UhSoR/PttKigXREVbeUfuyODKxQL0TzMAWNi32JCTR848q0
	bkbWgFXg49XsdfGrVsv4z7f83rbuRWY/+PAL7wji8tk2AcRrZi3dgcGEVjR0gcsCWvOHKYT
	1AW3CK304SkQGA/wD+yZI33/2e7044wgdH6fGuacpppU4Zh+9ZMqTo5SewwNFkwyIrbv2nu
	U0opxgf38zIO9LMIdAf9ruzyM+Uw62bvn1WIyQVG9EOFuUn32Cf2L5xlRTMtyktkcN+ODpL
	5LRO/QZw9P8Sr1m8TnSWMHExbIYKSP28A7CynpWHJ2OCco6UgwLOYeqi8s5m7HCSvPRHNGO
	+/I3bqBHXyjs/du2zKjsjbdhNmdJ77Cq/Y2aUUbRycMD8VX20a1XAZAUoNdekdc+gT06Ogp
	6Gb1WSOKiSO
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035054_647806_0B4927A8 
X-CRM114-Status: UNSURE (   6.25  )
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

Explain how to enable Rust support in menuconfig and list the rustc
targets for RV32 and RV64.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 README.md | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/README.md b/README.md
index c19bfdde..3fe53410 100644
--- a/README.md
+++ b/README.md
@@ -286,6 +286,14 @@ NOTE: Using Clang with a `riscv*-linux-gnu` GNU binutils linker has been seen
 to produce broken binaries with missing relocations; it is therefore currently
 recommended that this combination be avoided.
 
+Building with Rust
+------------------
+
+Enable *Experimental Rust support* under *Generic SBI Support* in
+menuconfig. This requires `rustc` with the
+`riscv64imac-unknown-none-elf` target for RV64 (lp64) or
+`riscv32imac-unknown-none-elf` for RV32 (ilp32).
+
 Building with timestamp and compiler info
 -----------------------------------------
 
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFFB606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c8d39FhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=By6NtGK5hVY4rgEIm+kfDQuVGaaa0upjs4RsR/oDuEE=; b=c8d39FhCYRNyYBD/icp7oYqJnV
	71JeItwD88J7MocntDKrlziAjbcHZf730++NHyzGioCvGBSW6j9DjTsmWQ7rkxfFLDSdOohdh2i09
	CLxhD1a+BTmPKmbHup8eBW2lRWhobJOjTbe3PX6q0GFwlZKXN4f2tGlvkvq5aWP2plqYhHJrOM63h
	Ucix5R817O8Otf7zCIYYMoenvrcGefCwCbIJsJRtgnOHPAXASHw8k43vc3ZiflY+wUXcCc3jsDSYW
	ACtXbb5CArc/utkr+zqr7Bs8g8XHrtPKDlMt0G/yKgfKAc2Rmnx8ogsoQFbQRuPHZim2QyRUYOcTG
	SEZ755QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcb-00000002z88-11x2;
	Sat, 12 Dec 2026 11:50:37 +0000
Received: from smtpbgsg1.qq.com ([54.254.200.92])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcU-00000002z4o-2T9X
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:35 +0000
X-QQ-mid: zesmtpgz3t1797076188t578be44d
X-QQ-Originating-IP: 9lRUKiGHDKBPRLi0zQ9q7f2xFu2ew2fQDzvtshOueVo=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:49:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4353933306050526480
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
Subject: [RFC PATCH 0/6] Add experimental Rust support to OpenSBI
Date: Sat, 12 Dec 2026 19:49:36 +0800
Message-ID: <52AAA61D1F6267DD+20261212114943.586-1-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NFNrK8KlcSCRa/R7NbpZoTOrr9nJ8twy1ajrPJA387V8FoQCNPNPqrQ6
	5tTbWsjDTSTz5u0GaNrfHnbbzjSzW20Alning4je0kfScDuPhXsSx9O5QXvB8GVjEUqK9zO
	SeCjv+j++xQ8BUmrgiYW/tiEma9zxWROshRnV8hrWqyFtJ5jKI+bdbAexIsLTshLGbsxZpy
	JRi5HXDEqFc8L6ZQVn7rKuto6ghkO3H20oRIN7P4qtp+9Hiz8GfRtYiUpvrK8gCmmNebB9G
	RI00ar/PcZC4IjKQtF5iCwIAr8zKUdVaE4crrKGPnAQD29B0bkvQHFbs+BmK/4y+3RD+Fcv
	MCYh+RpVJixlRIjUEqEWrEiL8fpxQL2N4hy3SYYYrLPVxqIzMcE9zqCS1NdPxeI/q9rp6KQ
	ZtXLcJvs37iKcankyxymsdrtnC5IhIrv7WrSD4zFSI/4Gl2vq4+4uPB2WRrM/kyh8tGDelZ
	cPxaWZbW1Y7G0/3bgKmOcwn/O+abP06FQaGhG5ccRcEx1lIQSw1T0qGKRpnS1qrUfAfCcsp
	OCtK/aIaCoyGLqxx3zK1B7bFGSO/w2XeCwT94nGHD4scgZjpMLxDxUgpowKIYy8uc2DS/h1
	qC4S+I69DWgaSDhIIDYaFIRXlxTiZo1xYscjCQT0seWncJb/UHfONr8hg0QAkKcWtG1tIej
	ehWMKIPy6RC+tqs6w82Il9x1unUlmpH5xkUYGruBTTeNiPvOwNXA6bxfaf8afYId53tIoM0
	qVwvZXknDj0A/6hziFUzyiUvBU6Lp205poNxuqTfI2VRqp+BVZdITyWTfCfyTF6FTtmLxsr
	z2voqE8UdmApgJ0fEeLXhHRGtGdKjl5qlTS5qxIy8KyL1IG71vfPBb+06rIji/MXFMxmEcL
	uqMstWwaSeb42k4Y/OVUcrM6UoAyC7gCGgtUzzZM0bSf14Md/eEcPCqGnFIalaLh7/XN2px
	VRs2eAxc0SBWL+1cDyYsBQ3vMoojdpwe2bj96EUUxqeJlEkRPBvGdAWiEnPnYUg68AdvogT
	NuXbyj9OLCDQCITuzuHwjRwyVB+WA=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035031_025160_7B57FEF0 
X-CRM114-Status: GOOD (  11.11  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

This RFC adds optional Rust support to OpenSBI. For users, the
potential benefits include:

  - Bounds checks in safe Rust can stop an out-of-bounds write
    from corrupting OS memory.
  - Rust's ownership checks catch use-after-free errors at compile
    time, before they can cause system crashes.

No OS or application changes are required.

Following Rust for Linux, we aim to wrap low-level operations in safe
Rust APIs. CONFIG_RUST enables no_std builds with rustc and is off by
default, so existing builds need no Rust toolchain.

The 8250 UART driver shows how to use the existing C interfaces from
Rust. It validates the register layout before configuring the console.
The C driver remains the default.

The Rust and C drivers had comparable DBCN write latency on QEMU [1].
Median paired latency differences (Rust relative to C) ranged from
-5.4% to -4.8% for 16-byte writes and from -2.3% to -1.8% for
write_byte. Nonblocking read latency differed by less than 1%.

I would welcome feedback on the build integration and the boundary
between Rust drivers and the C interfaces.

Thanks,
Zhouqi

[1] I ran rustsbi/mbench 0.1.0 [2] (1332c46) on QEMU 11.1.3 virt (TCG)
    with 1, 2, 4, 8 and 16 harts, using one caller and 20 paired runs
    per hart count. Both RV64 generic builds used CONFIG_RUST=y,
    GCC 13.3.0 (-O2) and rustc 1.99.0 (-C opt-level=s). Only the driver
    differed.

[2] https://github.com/rustsbi/mbench

Zhouqi Jiang (6):
  Makefile: Recreate libplatsbi.a when rebuilding it
  Makefile: Add experimental Rust build support
  Makefile: Allow platform libraries to include Rust drivers
  rust: Add console, domain and error interfaces
  lib: utils/serial: Add a Rust implementation of the 8250 UART driver
  README: Document how to build OpenSBI with Rust

 Makefile                     |  32 +++
 README.md                    |   8 +
 lib/sbi/Kconfig              |  10 +
 lib/utils/serial/Kconfig     |  10 +
 lib/utils/serial/objects.mk  |   4 +
 lib/utils/serial/uart8250.rs | 366 +++++++++++++++++++++++++++++++++++
 rust/objects.mk              |   3 +
 rust/opensbi/console.rs      |  58 ++++++
 rust/opensbi/domain.rs       |  41 ++++
 rust/opensbi/error.rs        |   8 +
 rust/opensbi/lib.rs          |  10 +
 11 files changed, 550 insertions(+)
 create mode 100644 lib/utils/serial/uart8250.rs
 create mode 100644 rust/objects.mk
 create mode 100644 rust/opensbi/console.rs
 create mode 100644 rust/opensbi/domain.rs
 create mode 100644 rust/opensbi/error.rs
 create mode 100644 rust/opensbi/lib.rs


base-commit: e5b92d32a4c27ffa608353134e29a30291128218
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

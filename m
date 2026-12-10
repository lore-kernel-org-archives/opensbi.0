Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1857606A32D
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vyEqnzft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UgDgc0Er;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+5nEcp5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0rbhyzvUz6UJvmSjA5BkI1tcGqpisErQK+dX3vphoLY=; b=vyEqnzftFJX4ScExz4wou+mTwK
	7Zw5hXaWqfr50WJSNufaIDn1lgcKE3YG0AiXL9R06YCul3jVc9zwzGao/YIUG/FL681H7vGYbdzOf
	08kLEmE9ECD4SSro6/3E46qmRp9SC3E4bONcONlmlWSacLDDEkI8MKEXktcnxwRzSJWtZ/pmmmEsq
	484uUXQbZHuPOwV7cr2Qp5e75/iXQEH6rd8HQzOJG9XXku7JBs6x032Ilw82a+uE4rm5XAa8LFdfV
	ndOuoLPVC2hiOFdlPBSdgWny3Gg652VD8kaVTxQybTd31mBxhQnElAGnhaVTNEqzGJxdTHfWBt4Sv
	QzwftyTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOW-0000000GC9a-2Zeo;
	Thu, 10 Dec 2026 17:57:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOT-0000000GC9A-2fex
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 17:57:27 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADWIEQ3177979
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=c1X8v4v8UDvgK2j96wklHehjsfFdjyLP+tB
	3GQI8Qcw=; b=UgDgc0EruNqgt5IxcMbY8UCZSca5k0uiPrHBaEei5yFc5KIqd6G
	2cc5/H0klVcBX310sOUntGjGPT5upAKruqyoG2V8AA6UWbSeX59SjLmIo4MCEsjl
	GTnL2b4QUe8jzSXvEjTwsRBJ3dl8/M/ELHpyfXzu95EkOEH0YKYo8ue50gPCgfMS
	QDI8MCn+nyN0ASKRhcj9zfZVASCqIB2Fj6EFG+V33z2Z0JBkhT1J13etHzwLoM2U
	bhgCSgWEeARlR916wgadPfCUgSySyWMg94GmyL0mkItssOAbQBw29uzddNbextC1
	rPIno3tOOaH0825jfL4SMWuVlbTLGEDVJ+A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8jte0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:24 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d6036854so245632c88.1
        for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 09:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925444; x=1797530244; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c1X8v4v8UDvgK2j96wklHehjsfFdjyLP+tB3GQI8Qcw=;
        b=A+5nEcp5TEKbsYHYSHaBgLPutH5F6RgPZtR8nc4vDhyy/xJTECRhbr270hAbXrCGO9
         EH/1rOD6w2e9/Lffyu3w+dzs/DOo9r65ksM/iA9VOS8ayz1p/XgsmQIje/y2FJpGyOoo
         3Vf3dLkpiXPhIkqi6Zb1+6/0olUoBbHEtXuDmPK71UaVZLsJjL3+P3rr3WtL++VY9SIM
         gEDk1fFblLPgsPzfNwVZTiTsVcWl5hj+apX9pJM43VH/zFANz3LTdWIm+vff8THA4I22
         cYul4w2vYxvim0xfiTcagRK+1Ab2BVfDS2tjWQl+Tu8BD6GzIrXFqpFA0QLdTxe5xzVp
         XJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925444; x=1797530244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c1X8v4v8UDvgK2j96wklHehjsfFdjyLP+tB3GQI8Qcw=;
        b=0Z0uUigqlO6aVBRbnclTQvIcam1cDIkWiOGQT3HEd6FTgI35lU7yqCJt4egVKqjZ7G
         fKdqDLd0DsTha863B5aMOs1zyJ4GHTMdV8y5hPfZBcjdKi82LHmcBmO6R2/ht/7ay4mD
         v6eWQp8iHtnxx/LuYtO5HwZ+1Zqv71lw99IYgSsW38HlhTtteqb8LJCUay7R7usceJvr
         exLzhnobLUf8K3UOQ+GSmsvXDKAMmif4qUgDGnr5UOO7XD2+mTz1aCb8eCF8KfkMUMwD
         krGJHsGUVY6brl/0gKn4Fl/yS0b7GRD3t58jk65NVk1YClgL9QgpBBha0VWezjTM7SME
         vxzQ==
X-Gm-Message-State: APuU4Z8U955KZ2meLjLGx2EmeHRZFJqHadFbmh46z3pcAL6thtOWwhkP
	6rceUzaGZYbpbCp3xc+8nvaE/oiUbaM3/nNQO+k0cRN/6GQ117tstBsUgIckGm11vD+igUE9Xu0
	3TfGXFxnAK9GhgRAqxU301HNEyLYL9Ni6JD9qjPJULj5U8lKjBuM5z4QD/7ZLsReIuQ==
X-Gm-Gg: AZFdTZdAf2/xLznBNOiX1m9WgoHjjORCMpsVlsItMVrUu1VHp7XJal8phVHhdE/a/fA
	w9ar7lmVx4u+oPvy4XUzk8jZKldcbZXjkw9KeJw4qOn5Hix7F+dsGw79is71Ms8DxPPeA4Rseqs
	21/jhKAzdkDoM+MDqvtK7tIPLJ31KuksK7kewjspwNPKjp+GU57AnWuZgtxuFV+cBtbQF/YdmX6
	PmAft9u/qpSolMJPjr9hTnOV54pKBgvbeF+KZ+Qg0u3J9Y9YAg2dsLxM0IWlkCjgdbqzTEKSPMT
	ZSKSQdiMYUXjT9C4rFcIrj/uPbCz5/LluoDSsdJqIYVkyJaAMWA6L+ZP4PnYuwE8IGOr+oxOEro
	qRYD8EZoVbhhRjDdkfKlxnIppg71n0SH74o/3Y6zerxWxIsaIBrKKQN3U1T44YtUxwZ0DsxVgyT
	IFRohDz7ZKKlwxa5h72yGYnNyq3HZEK0aMnnXJYauzmcwsLUORPrUUUyM5XKRC
X-Received: by 2002:a05:7022:281:20b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b614db77b9mr312039c88.26.1796925443834;
        Thu, 10 Dec 2026 09:57:23 -0800 (PST)
X-Received: by 2002:a05:7022:281:20b0:1b5:b713:5e09 with SMTP id a92af1059eb24-1b614db77b9mr312007c88.26.1796925443111;
        Thu, 10 Dec 2026 09:57:23 -0800 (PST)
Received: from hu-prajn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm101588c88.7.2026.12.10.09.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:57:22 -0800 (PST)
From: Prajwal N <prajwal.n@oss.qualcomm.com>
To: anup@brainfault.org
Cc: opensbi@lists.infradead.org, prajwal.n.oss@gmail.com,
        anup.patel@oss.qualcomm.com, Prajwal N <prajwal.n@oss.qualcomm.com>
Subject: [PATCH v2 0/4] RISC-V SBI watchdog support
Date: Thu, 10 Dec 2026 23:27:09 +0530
Message-ID: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ae804 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=IkoL91tfUJDkvj8LWJAA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: ZYMrhJIaAkeyetBognh_VN4m72hqMcCo
X-Proofpoint-ORIG-GUID: ZYMrhJIaAkeyetBognh_VN4m72hqMcCo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6MdWt3mut6R1
 As7WTBk8r1pXGuQxz1bKTREYffu6z+tUGe0L1omM7jjTKws/GpYXFsBs7/a4m0Qw6O+ai1vNCGb
 MoPCcpgTrZ5ziptWSWhdhJX3p+nrlZVAvSkkESSnHfWNGDxXVzvESoFyL/5urarkhqjKS4+cEEy
 vuaNuMQDsuCKQ18+d1QCDcjNiU0V49rgb2EA+E4N0OxgPe3CxCihDFBk5Ya+zhY8U5QdQsGIEVT
 JOhVjuLAiCHHr0QiFQ38gt33tj7bA5rG9X7c8usXjAh6uxiWDT0PGLmRmCWqshZw6Cczl13Xo9+
 2h1VYUu+oJrmhY6Ps/qWDeeWMZhC+CZ7NZk1TVINv5G+eESL3d+EJJM9JXllEQph9Oura2Ow4nF
 hXwt+yF/yn7WxhOKIJfZpOBRpvBpFTVV113VUfP7ddC6yd9xty2juMyGvNmh/7kufq4VViwXvff
 kpYHgGqLZ+LKtGijROg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1JnIKp8ohWvc
 zB0sAQa9st/CvuubAX/bkTGgoKUoC2/+rnXn8Atjw4I1Byj0ZE6c2iIM//aJU9X+WmWXEkBFATR
 qvcI+FS4ADeJQ3eyUVPfBpDqldVPizo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095725_700232_610DB869 
X-CRM114-Status: GOOD (  15.41  )
X-Spam-Score: -2.8 (--)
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

This series introduces support for the RISC-V SBI watchdog extension,
which provides the watchdog functionality for the Supervisor software.

The SBI watchdog extension exposes watchdog functionality including
start, stop, pat, read and write attributes to the S-mode software via
SBI calls. The extension manages the watchdog timer in M-mode using the
system timer.

The S-mode software can also optionally subscribe for
watchdog pretimeout notification which is delivered as a Message
Signaled Interrupt (MSI) before the current watch period expires.
On watchdog expiry, a platform system reset is triggered.

The series consists of the following changes:

- Patch 1 adds helper function to convert timer tick delta to a
  specified time unit and a wrapper to convert the time tick to
  microsecond.

- Patch 2 adds the SBI watchdog extension ID and function IDs
  for supported operations, including start, stop, pat, and
  atrribute read and write.

- Patch 3 implements the SBI watchdog functionality including
  start, stop, pat, read and write attributes, pretimeout and
  timeout handlers.

- Patch 4 implements ecall handler functionality to delegate
  the ecall to SBI watchdog framework

Changes in v2:
- Fix review comments related to locks, array unbound access,
  and typos.
- Add check for the new SBI_WDT_PERIOD attribute should be <=
  wdt_notif_time before writing to avoid underflow.

Link to v1:
https://lore.kernel.org/opensbi/20261002083040.2533097-1-prajwal.n@oss.qualcomm.com/

Prajwal N (4):
  lib: sbi: Add timer tick to time conversion helper
  include: sbi: Add SBI watchdog extension definitions
  lib: sbi: Add SBI watchdog framework
  lib: sbi: Add ecall handler for SBI watchdog

 include/sbi/sbi_ecall_interface.h |  33 +++
 include/sbi/sbi_timer.h           |  12 +
 include/sbi/sbi_wdt.h             |  72 +++++
 lib/sbi/Kconfig                   |   4 +
 lib/sbi/objects.mk                |   4 +
 lib/sbi/sbi_ecall_wdt.c           |  79 ++++++
 lib/sbi/sbi_init.c                |   8 +
 lib/sbi/sbi_timer.c               |   5 +
 lib/sbi/sbi_wdt.c                 | 448 ++++++++++++++++++++++++++++++
 9 files changed, 665 insertions(+)
 create mode 100644 include/sbi/sbi_wdt.h
 create mode 100644 lib/sbi/sbi_ecall_wdt.c
 create mode 100644 lib/sbi/sbi_wdt.c

-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

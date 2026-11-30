Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21B5606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p0SPn2Y2;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=any/ONP0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Wj6uyrSUrtpMFdnv6mlI2XphCdgEGdh08HaW7CHT8kA=; b=p0SPn2Y2N73z3vXNv4zpu5mvcE
	98GkoNkwRtPieK8YaC2CkocMABY6tFYYYaVAW/t3j7X29xD3RZU2AXf7VtCJvQpJj3V/GmPx/Pubs
	SjonvFWK/ApBPf+bx1KkJFvc+qgMvoEGeauXXj9AiOT1JVqvb+mhtFfbmE6wtV4Tl/H2LBtyw+cbg
	fgbJxW93X7ddyiggcX23PhSOvVr7zGAmdlGTr/A+ObuEjN9MSazrD44nwHbkOeWVUOSre/j3rIhNt
	2DKfNrPY3prMXHHpUXHwyjE9E+NycgTpuK2QwctXVFRhjTqUNaBUBNrblTGyvoRXVNSB96AG5rAIz
	9tVJ+Rlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMZ-000000044UJ-2VH8;
	Mon, 30 Nov 2026 10:11:59 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMU-000000044SX-45hY
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:11:58 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f03920c4a0so62303345ad.3
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033514; x=1796638314; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=krvQ0BLGd+TxTy4qnREXssALa6bGWGCJRX9GmMu6o5E=;
        b=any/ONP021/ts+G6vH+EDBVNYc2wefE0Bx1QqJj9geVUmxN3h73cwtmyQ2+lQu/V5k
         RcwoBx0OWJOLbKxknmFF2NxcmgTUCdvIlyBZlNE/RDrGSdhabF6vsS6iB4l0c12E32sl
         CarzMMuVvieys/H5EmeTv9fuQorVQ/vSG3OITTObcWRUFSRdsaE3ACTLr5dohKam6x/M
         a/YTMy4W8IMsofSfnMjdl4Oe43Onuh9kccK04e+uGArhQltDpNuflfsN2HC39TK/0dsO
         IxNRkAtwPqvKqvPs6WxijCpfd34Rci64aVRWxGpuJHI4fbHBMLJmmaEL1yCzjF8LV9ba
         WH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033514; x=1796638314;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krvQ0BLGd+TxTy4qnREXssALa6bGWGCJRX9GmMu6o5E=;
        b=cjoVfRLkxBOkB1farbwKHufj0CR6OCZ/frpPGnuW6ipGWXFo3eRupBp6pYEDVGdhMj
         KpEJYGV7DzfDIueXwVqqvioiEDS4qpTZguDk+6pSNMCE6bq0pqrFAXBX1D7aXXwrVbxC
         6xekY/76UFObFU4Y7zRgd3ZEX5Py1kgbHqzplobEQfmhpSo3NiQBXYY7Q5OsFbA/xHz+
         KI0P2RyL0cuadO0j8L/KrUUWWAdQmoqF2aWHa8NZfCcIk7G+UZgFcM+aayAI3ERRkXSW
         djOPqDeshkwTuohkBHCh6/9cSBH/nFJreQ+5tWO+t0rokR9z2Z5osDPXWtHv3z8Bo+7D
         11FQ==
X-Gm-Message-State: APuU4Z/wBjTPmDcg6mFuUAAP27U0GEydXeCQaPEHXoQDo2qj6mpxntqi
	+omrtFkEKHzw+gS/g7uTQ2ldYbJR1UR1b6Xb4PcMq2P3qAHSeqoQWlGv93DC6FFDAkHOOCjCXCC
	Ef1hX1XEkTpxgaLsDzhrAr8RPOf/kRr/nQtT3/1mGB6ElU2SGNiBPNrFo/M+Cpd7ADQR+8t3c5K
	8Vd0eKH1GDAgC1foW4rPkhD8sjAIFs4U2fHvwxO9YXrtZs/lYa1+1sYQ==
X-Gm-Gg: AZFdTZfK7QMkPU6J4/r/CH3UV8aStTBjwlKzxIUxOf1kJv2d2m2kdUUVJz4SSvqEV6S
	Dzx9JEDZThtATMfjunl/dnA/26yIkAXc8fkIg3gHA/7yct57io4URQHoWhc0hopllh19JMlep4y
	bDYKRRgNNGn3hgeO4lC9YkoCsic/jg8uMo88tOw9xb50OQcQuzYj8CCH4RiJVtZQz/+bqr2HQII
	+TdiJWToFhl8LoFj7JCHRcvZ2ozjzbgHTCwsqwYkcKPcTqrJz/g/W+8JRjgt4dWPTEZbSSooiCN
	0NftAkr8UunwMt+AKw8RSOWRK0pgIZjvsy2U+kTnfqag2socEtleZCrWRhcGHPX+MbR4/i2k+lt
	TCdW7LeUqMp7AOFcWldKZMOcXdldUppEds5aR6kJ5imFkZCsx1H6UTXA6vvXk0PioOpLTqYQmmV
	eOPNl47VqF45TalF14lt1qsHBQ71Q6jME+ufnleyG9MF981TAoq4GYGCc5E8fATWzsaXu0Z1lal
	b2E9e5xMAuaUn+yD2ZQKlk8r9eWhNIq4QbetX/BPSvT8cQZ1ezUUyx9Z7DcVRZfukqgDLtsXyTK
	Jjx/SgIlN/NJcGnadZicoRZIKvjXUg4yTdaY3RTl/sj/Btas
X-Received: by 2002:a17:903:2b0f:b0:2ef:d8e2:8274 with SMTP id d9443c01a7336-2f03f1ae083mr340823065ad.32.1796033513430;
        Mon, 30 Nov 2026 02:11:53 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm160355705ad.59.2026.11.30.02.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:11:52 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 00/23] Protect SiFive PMA_UNSAFE holes with static PMP
Date: Mon, 30 Nov 2026 18:11:24 +0800
Message-Id: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_021155_118910_1508AC08 
X-CRM114-Status: GOOD (  14.79  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series protects PMA_UNSAFE memory holes on SiFive platforms with
static, locked PMP entries, and makes PMP programming safer by
verifying every PMP CSR write with a read back.

This is a rework of the "Extend the reserved PMP entries" series [1].
The generic reserved PMP allocator is dropped. The hole protection now
lives in SiFive specific files only, and the generic code only gains
start-aware PMP operations and verified PMP helpers.

Why static PMP?
---------------

The SiFive SoC reports its physical memory attributes in the root
riscv,physical-memory-regions property [2]. Below is an example (the
last cell of each entry is the flags, BIT(15) = PMA_UNSAFE):

  riscv,physical-memory-regions =
	< 0x0        0x0  0x40 0x80000000    0x0 0x0>,
	< 0x0 0x20000000 0x0 0x20000000     0x107 0x0>,
	< 0x0 0x40000000 0x0 0x20000000     0xe07 0x0>,
	< 0x0 0x7f000000 0x40  0x1000000   0x3eb7 0x0>,
	< 0x0 0x7f002000 0x0   0xdfe000    0x8000 0x0>, // hole#1 (non-napot)
	< 0x0 0x7ff00000 0x0   0x100000    0x8000 0x0>, // hole#2 (napot)
	< 0x4 0x80000000 0x7b 0x80000000   0x8000 0x0>; // hole#3 (non-napot)

A PMA_UNSAFE hole is a range where an access, including a speculative
one, may have unsafe side effects. Two properties make domain managed
PMP entries unsuitable for protecting it:

- SiFive memory holes cannot always be covered exactly by a NAPOT.

  [EXAMPLE] hole#1 is 0x7f002000-0x7fe00000 (size 0xdfe000) and hole#3
  is 0x480000000-0x8000000000 (size 0x7b80000000). Neither size is a
  power of two and neither base is aligned to its size, so one NAPOT
  entry cannot match them exactly. A covering NAPOT entry would also
  overlap the neighbouring safe range (e.g. 0x7f000000-0x7f002000, which
  is device region), while an exact NAPOT decomposition needs many
  entries. A TOR pair (lower bound entry with A=OFF plus upper bound
  entry) covers each of them exactly with two entries. Only hole#2
  (0x7ff00000, size 0x100000) is naturally aligned and fits one NAPOT
  entry.

- A PMA_UNSAFE hole cannot be revoked, and must be locked for regular
  PMP to apply permission on M-mode.

  The hole is a property of the hardware, so it must be denied for the
  whole lifetime of the hart, not per domain. Without Smepmp, regular
  PMP entries apply to M-mode only if they are locked (L=1), and
  domain entries are rewritten on every domain context switch.
  Therefore the holes are programmed once as locked entries without
  R/W/X at the lowest (highest priority) PMP indices. Domain and
  temporary mappings are placed after them, so the static entries always
  win and no domain can open a hole.

PMP allocation
--------------

Lower index means higher priority. With n + 1 static entries (n = 4 for
the example above), the provider keeps PMP[0..n] for the holes and hands
the remaining entries to the generic code via the start argument:

  Regular PMP                    Smepmp
  +------------------------+     +------------------------+
  | PMP[0]                 |     | PMP[0]                 |
  |  ...   static, L=1     |     |  ...   static, L=1     |
  | PMP[n]   no R/W/X      |     | PMP[n]   no R/W/X      |
  +------------------------+     +------------------------+
  | PMP[n+1]               |     | PMP[n+1]  temp map     |
  |  ...   domain-managed  |     +------------------------+
  | PMP[end]               |     | PMP[n+2]               |
  +------------------------+     |  ...   domain-managed  |
                                 | PMP[end]               |
                                 +------------------------+

  start = n + 1: entries below start are never touched by domain
  configure/unconfigure or temporary map/unmap.

Summary
-------

Verified PMP operations (patches 1-18):

- Add a start argument to configure/unconfigure/temp_map so a platform
  provider can reserve a prefix of PMP entries, and export the
  start-aware operations (1-2).
- Add helpers to check encoding representability and read back matches,
  and a mask of the implemented PMP address bits (3-5).
- Add sbi_hart_pmp_write_verified(), sbi_hart_pmp_set_verified() and
  sbi_hart_pmp_disable_verified(). A write is accepted only when the
  read back configuration and implemented address bits match (6-7).
- Use the verified operations in the Smepmp and regular PMP configure
  paths and in the temporary Smepmp map/unmap, and propagate errors (9-11).
- Fail closed on a domain context switch when the protection provider
  cannot be reconfigured (8), and make the temporary map/unmap users
  (dbtr, dbcn, mpxy, pmu, sse) never touch S-mode memory without a valid
  mapping and report failed unmap (12-16).
- Use the verified operations in the Eswin EIC770x platform (17-18).

SiFive static PMP (patches 19-23, SiFive specific files only):

- Parse PMA_UNSAFE ranges from riscv,physical-memory-regions, reject
  malformed or overflowing ranges, then sort and merge them (19).
- Export sbi_hart_pmp_read() so existing locked entries can be checked
  for conflicts (20).
- Program the merged ranges into the lowest entries as locked, no-RWX
  NAPOT or TOR entries, on cold and warm boot, and register a sifive_pmp
  hart protection provider that preserves this prefix (21). With Smepmp,
  mseccfg.RLB is set so later dynamic PMP updates still work.
- Move the Smepmp MMIO region setup into sifive_pmp_init() (22).
- Dump the enforced entries at boot from the PMP CSR read back (23).
  For the example above (5 entries):

  PMP[0]: 0x000000007f002000-.................. L:1 A:0 R:0 W:0 X:0
  PMP[1]: ..................-0x000000007fe00000 L:1 A:1 R:0 W:0 X:0
  PMP[2]: 0x000000007ff00000-0x0000000080000000 L:1 A:3 R:0 W:0 X:0
  PMP[3]: 0x0000000480000000-.................. L:1 A:0 R:0 W:0 X:0
  PMP[4]: ..................-0x0000008000000000 L:1 A:1 R:0 W:0 X:0

Document that the sbi_pmp NA4/NAPOT helpers do not handle TOR (24).

[1] https://lore.kernel.org/opensbi/20251130111643.1291462-1-peter.lin@sifive.com/
[2] https://lore.kernel.org/linux-riscv/20251113014656.2605447-20-samuel.holland@sifive.com/

Yu-Chien Peter Lin (23):
  lib: sbi: hart_pmp: add start entry to configure/unconfigure/temp_map
  lib: sbi: hart_pmp: export start-aware PMP operations
  lib: sbi: pmp: add helpers to verify PMP encodings
  lib: sbi: hart_pmp: add sbi_hart_pmp_addr_mask()
  lib: sbi: hart_pmp: use sbi_hart_pmp_addr_mask()
  lib: sbi: hart_pmp: add verified PMP write helper
  lib: sbi: hart_pmp: add verified set and disable helpers
  lib: sbi: hart_pmp: verify and propagate Smepmp configure errors
  lib: sbi: hart_pmp: verify and propagate regular PMP configure errors
  lib: sbi: hart_pmp: verify temporary Smepmp map and unmap operations
  lib: sbi: dbtr: handle temporary shmem map and unmap errors
  lib: sbi: dbcn: handle temporary buffer map and unmap errors
  lib: sbi: mpxy: handle temporary shmem map and unmap errors
  lib: sbi: pmu: handle temporary shmem map and unmap errors
  lib: sbi: sse: handle temporary attribute buffer map/unmap errors
  platform: generic: eswin: verify PMP programming in final_init
  platform: generic: eswin: verify PMP configure/unconfigure
  platform: generic: sifive: parse static PMP regions from DT
  lib: sbi: hart_pmp: export sbi_hart_pmp_read()
  platform: generic: sifive: enforce static PMP regions
  platform: generic: sifive: add Smepmp MMIO regions in sifive_pmp_init
  platform: generic: sifive: dump static PMP entries at boot
  lib: sbi: pmp: document NA4/NAPOT-only helpers

 include/sbi/sbi_hart_pmp.h                    |  30 +
 include/sbi/sbi_pmp.h                         |  60 ++
 lib/sbi/sbi_dbtr.c                            |  28 +-
 lib/sbi/sbi_ecall_dbcn.c                      |   6 +-
 lib/sbi/sbi_hart_pmp.c                        | 276 +++++++---
 lib/sbi/sbi_mpxy.c                            |  61 ++-
 lib/sbi/sbi_pmp.c                             |  26 +
 lib/sbi/sbi_pmu.c                             |   7 +-
 lib/sbi/sbi_sse.c                             |  29 +-
 platform/generic/eswin/eic770x.c              |  80 ++-
 platform/generic/sifive/objects.mk            |   1 +
 platform/generic/sifive/sifive_dev_platform.c |  45 +-
 platform/generic/sifive/sifive_pmp.c          | 518 ++++++++++++++++++
 13 files changed, 1002 insertions(+), 165 deletions(-)
 create mode 100644 platform/generic/sifive/sifive_pmp.c

-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

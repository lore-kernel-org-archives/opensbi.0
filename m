Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFF6606A333
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z0jZcWsk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFu+0W7C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D920AXIKgQ8oqdRv4ISHDccHX1dITr5n5NCGtnXRB/Q=; b=Z0jZcWsktgkBcqvibJvZCj2FQI
	+aZ9GMHq+i7S/XjE3nfGndWNJ+XemBi77npXub9BcT564W2m8b+P2BpML4dRS/kP72v/dz/UjkKgG
	LwUecItByvJjZjNcGoisXOCgYUbPFno1ZxHUlfCay3TdHOgs4rgwPm83kH861a8T1X+wXcAcvjYnz
	seQKQPFMEdLc10yJMkxYT2PHPq9+o6EF67NmSTyk795xJDFh/H4E0oWCHQjjJzdziRmoVjW02R21O
	doVeWhnZxqpPwaixM1SU9/3VII49J1i+CgDOY1++cootHvab/vtsa7NmtfmrIv7HOHUKeGrZe+URw
	g0OFDgmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4ul-0000000BJi4-0dam;
	Tue, 22 Dec 2026 18:48:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4ui-0000000BJh8-1CIR
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:48:46 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIO26P1252861;
	Tue, 22 Dec 2026 18:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XcpbHgUQhu1pj+kgWsqnNaztIvT3j5hb2aR
	ZmSNvSO8=; b=FFu+0W7Cmn6tenap2w2zdCcccjwWd4wxoyym9fkjU1MAH+xIYPY
	EfBK2XbHD98keMYgQeP0mBjZGxSJZrK2ylsYliIrSEU1K9KsRVSWoRwMz+NfnOwJ
	aA05V5zQwdUEcEqEWiSIzMLvCilj+GxKvcW8DKUe5huKwhY0JcSJTQssddVLSiXf
	96pVpHiOqonzB/888YXN7GMlSl4dxGCGfZk/mVCLjqZnj4IF+YFAv8GRQVlau46W
	wcz8fQ6l3Y5B5cpRBinq0fduFY+46z4pXiRX/9I9+pXh2YSVs4l7btW/zw8/xsaT
	x51mbQWduwhZzadRiO48gWIfdEG3Tgm2d8Q==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0dskec-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:43 +0000 (GMT)
Received: from pps.filterd (nalasppmta03.qualcomm.com [127.0.0.1])
	by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMImgMH074830;
	Tue, 22 Dec 2026 18:48:42 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-poza-lv.qualcomm.com [10.81.92.230])
	by NALASPPMTA03.qualcomm.com (PPS) with ESMTPS id 6BMImg9I074811
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:42 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 467151)
	id 3617724CD9; Tue, 22 Dec 2026 10:48:42 -0800 (PST)
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
To: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Cc: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
Subject: [PATCH v2 1/3] lib: sbi: Add atomic_raw_add_return() helper
Date: Tue, 22 Dec 2026 10:48:38 -0800
Message-ID: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: Mozd2AupVOuN3mmYNAGJJ6j-ZT0vOmZ8
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2ac60b cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=0ZFL-VoptW-4Nyy_oPUA:9
X-Proofpoint-ORIG-GUID: Mozd2AupVOuN3mmYNAGJJ6j-ZT0vOmZ8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfXwPnZmcRohOTl
 2rOsTno7wMa/KCQ2kgX9La/sGTliVztHd+zs9EtybRAZ66Q9nMhQNeRop5mPDGh+q5sLei8GPTK
 yrkxbxVvFeUeXlzigWPj3NmUKYqUZsM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfX8PZ0Sgh5nynS
 p4wD6j+BSBuX/GVQ7nAZ+MQs7hn6CGzZFoZVZm//Gkc53UGTVBMYis/W8/phVWWflsYnNaJi3Jb
 0QHAEf60HVJhFx6DUajsKpjs1rWtc8wLzcnVNVMl5hr9lEcUwvdIH3W+W5R04CyAhkZogEXGSVD
 N9NDGj1/dGwhw7faOVF2pTC/RvYHIVO0DTH661jJjTLX03SagQnf8610StKAZ77TY9m+2xnLoTE
 to4KZrGwD6TBdpgZt7ucLC+QX2rkYE//s3Pa6GBm3gVEwm/QPr78msSKRqqPRpNQn628lmmBZ9u
 pyf3810u5xYLK73SzYpJ+tUWDEKKb+zuNjYtUqmiMqOJzF1ltD5Ol21ZZiPcgwTkjmfDWzy2r1Z
 EKhrxZNIqJ7YnXyqnmGQvF7SrjjOYnj447Ol5VtugASyLLOGLUnhbfwiMvOi5fXRdKyJe5dJKnl
 S1oWLh7awkaoxmeAaMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_104844_330530_9FB75CDC 
X-CRM114-Status: GOOD (  10.53  )
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>

Add atomic_raw_add_return(), which atomically adds a value to a 32-bit
unsigned variable and returns the new value. It is built on
__atomic_add_fetch() with relaxed ordering, which compiles to a single
amoadd.w on RISC-V.

Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
---
 include/sbi/riscv_atomic.h | 8 ++++++++
 lib/sbi/riscv_atomic.c     | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/include/sbi/riscv_atomic.h b/include/sbi/riscv_atomic.h
index c5aa05e4..30933847 100644
--- a/include/sbi/riscv_atomic.h
+++ b/include/sbi/riscv_atomic.h
@@ -67,4 +67,12 @@ int atomic_raw_set_bit(int nr, volatile unsigned long *addr);
  */
 int atomic_raw_clear_bit(int nr, volatile unsigned long *addr);
 
+/**
+ * Atomically add to a 32-bit unsigned value and return the new value.
+ * @ptr: address of the value to modify
+ * @inc: value to add
+ */
+unsigned int atomic_raw_add_return(volatile unsigned int *ptr,
+				   unsigned int inc);
+
 #endif
diff --git a/lib/sbi/riscv_atomic.c b/lib/sbi/riscv_atomic.c
index d9abe343..2c9f87f7 100644
--- a/lib/sbi/riscv_atomic.c
+++ b/lib/sbi/riscv_atomic.c
@@ -189,3 +189,9 @@ int atomic_clear_bit(int nr, atomic_t *atom)
 {
 	return atomic_raw_clear_bit(nr, (unsigned long *)&atom->counter);
 }
+
+unsigned int atomic_raw_add_return(volatile unsigned int *ptr,
+				   unsigned int inc)
+{
+	return __atomic_add_fetch(ptr, inc, __ATOMIC_RELAXED);
+}
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

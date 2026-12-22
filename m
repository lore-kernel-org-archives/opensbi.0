Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B85606A333
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 00:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k5S5fvJP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ny5uS5bE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E4dBTgsmaKIQzL0JqX6kqs15lmutZc2Ny9qjgd5RWuc=; b=k5S5fvJPW+2+mDpR58DOSM1Yis
	WR0EEJWGT9z/KMePyiY0YtXm+tbm7ILkxBlXlauIJAceoE25g3QmnJ0ahKpsPTITlW9/gTsl5p3GY
	KQF7smpfHAEgcDlTBZmBDm/ruA0dOD9pcpventPKgCpiwow3eirZ6AUZmv9gzWl1IQZKEfAP41yiB
	AGPKhZTl9MPjbPIC/HhL6C0gVNOyz0K2baxMRD6M8pVXGNIdqU7+UXOJGfcXkr5/9LW/UPb1ev15b
	beEgPoUQ0bd7ZAR2wAxiqOC236Kit41fBIKafDJ9+iId/TRAisw3oZyfAZaX7WLz3eCiYJ+gdsbd5
	ZQACcAcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnUU-00000009NAc-3Ydn;
	Tue, 22 Dec 2026 00:12:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnUS-00000009N9q-24At
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 00:12:29 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLLFThd425109;
	Tue, 22 Dec 2026 00:12:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LN4qz0ohReegOsLNT6MMqg2y6lZlVOuolK3
	gEH7O2iA=; b=ny5uS5bElIVY/A8QZF/SoDk3YGbYJIw85eVBBkRZyGBMYR1BP4m
	Prf+LniYyaD5tnUtb/t8YR9+YB3M5rQGGQfYiJ3tGbGQ5I+2zY+bhXnGUM/KWbPW
	uZNAp1BqiHhPhc1DvZQjZAcQtFtAv4CZ1jmXGh/QiOTcV1gbXXhdU33G91BOTwdL
	cYH1oJJhZJyVRdJHYu6goW1FhOn3fMaO1BqFmOjXQ7XG2fPmCVR2AvHAzGx/b/6S
	34wNP3BqvZLlCdKWK/hIsaB50+KVTsqJfi7YZy0anFVRNysqLp+2zAIuj9UqzeNy
	2IKeSdX4db+Fislm/LkssUwUgIfCeZB3eUw==
Received: from nalasppmta02.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvarcp6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:12:26 +0000 (GMT)
Received: from pps.filterd (nalasppmta02.qualcomm.com [127.0.0.1])
	by NALASPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0C7K8237004;
	Tue, 22 Dec 2026 00:12:25 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-poza-lv.qualcomm.com [10.81.92.230])
	by NALASPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BM0CPlO238094
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:12:25 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 467151)
	id 2BF3724C9D; Mon, 21 Dec 2026 16:12:25 -0800 (PST)
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
To: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Cc: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
Subject: [PATCH 1/2] lib: utils/mpxy: Make RPMI bridge message token increment atomic
Date: Mon, 21 Dec 2026 16:12:21 -0800
Message-ID: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b29c06a cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=MXtCGqbFxZfqKmsPxT8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMCBTYWx0ZWRfXy4vkeydHydaJ
 0DATo/hbmKxXHUyjyIYFRHNReDmpFc6/d3sCNKKJOef15S5+7oxjkXLq8Jk3luvwQi43RZSp7ZW
 +0BLCexuSnxdqJx+gdfEevLpJHm2YWDfac2ca8RZ3m1VEd9EA5XE7aK+OJmE9yjDXWgBE6RhdpT
 guA5xL4SGZz7bHtvcu2QXEIK6GAe76f1j9Ur4IzGugahaYpQv+vr+UaDZqchIOEOlG1WOh6be70
 rvq+WKZ4z7+/m89KwZboUHpbzn3sJla0HfazhP82i+TavnSX/clEHXGtVCggcwXWzh61sQ/kbHh
 +U0oHy5I7f+NhVXvnDmhbQkoAiCfQxJbGyFGD1Xo3Qqn+Eg7ejRGDIqlHH2g2Fz1fap6nulPoge
 OZE0G+6vA4h+OKivwSOi0a1rZmUstu6nzj6TsqD2MEwAexxAr1+fgZOK8NKP4wKseu7FTLpgaIX
 +D8lFd1yGNPbvN2w2mQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMCBTYWx0ZWRfX/SJFejwKBxXP
 OR76OiTpJh81S+o8sNvGzagpz/eZGaJGoQdPlSY9F3gpywNtrwlk4oN/12sf7QdDGL7pEgXAi+j
 7lvd4J3HPLuNgoLa3CuDwmp5P5yCzqY=
X-Proofpoint-GUID: VY5NmWyv4_EqQDy36ExEOuX2QHjv74Xv
X-Proofpoint-ORIG-GUID: VY5NmWyv4_EqQDy36ExEOuX2QHjv74Xv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_161228_644584_C93682A4 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>

The MPXY RPMI bridge assigns a token to every message a source sends,
using a file-scope counter that is incremented with "++token". The
bridge can be entered from several harts at the same time, and "++token"
is a plain load/add/store. Two harts can read the same value, so two
messages can get the same token and one increment is lost.

Use __atomic_add_fetch() so each caller gets a unique value from the
increment. Relaxed ordering is enough because only uniqueness is needed,
not ordering against other memory accesses.

Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
---
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
index 717bc082..836d858a 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
@@ -29,7 +29,7 @@
 #define SBI_MPXY_BRIDGE_PROP_CHAN "riscv,sbi-mpxy-channel-id"
 
 extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
-static uint16_t token = 0;
+static uint32_t token = 0;
 
 struct mpxy_bridge_hart_slot {
 	int                        active_source;
@@ -364,7 +364,8 @@ static int bridge_send_message_with_response(struct sbi_mpxy_channel *channel,
 					src->header.datalen =
 						cpu_to_le16(sizeof(src->header)) +
 						msg_len;
-					src->header.token = cpu_to_le16(++token);
+					src->header.token = cpu_to_le16((uint16_t)
+							(__atomic_add_fetch(&token, 1, __ATOMIC_RELAXED)));
 
 					bridge_src_ctx_set(src, msgbuf, msg_len,
 							   respbuf, resp_bufsize,
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4313606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uidwkT9B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tgofi1rq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b+/sz4IP78uRWnGPvPu9hTVImaAtf5xkMmXNQlX4Gqc=; b=uidwkT9BD1/GFjvVRqmOKFkb1+
	8FETRIxTnSuCJvhnIitT5KGGQtWDHLXemRbYsbeThJuceRkXYq/rwTHe7t5A/nwt5CUSEw2lA4I7w
	qkL4SD8QGalMmH8qtnm2pmkUBsgNr0scEwK/PVT93gRDfB6q/4NnU9ZZBF03/NCjzSH0PxcgGxBbB
	zJYt88KRk94PY/vm9o1sv5k4Z2C0AL44aRvmPQqIf0UKgPO88bxFZmVL7cOR3G97YGUbLaHPl3gej
	RUeICxtVZQSfdLgOHugT6WpAb1EzxEgaIxMFJhZ9k37bwdy6KZBfjWVBclZI/BsJZEcfhQDkR5Re6
	SZbYPWQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4ul-0000000BJiC-0uZt;
	Tue, 22 Dec 2026 18:48:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4ui-0000000BJhN-48Yr
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:48:46 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIN90j3422819;
	Tue, 22 Dec 2026 18:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZU/+iyCHMmy
	BnNaPwuisiv0vhM1u/w4eDTUsEtD8O0A=; b=Tgofi1rqBbXtj2tQ7Xs6rSR175e
	j0IUgTmxaHA+qkYgLnMseeHo7RO2XOKn2pCN66dASni+DMUKwUx/ZhYaSx9aaY1g
	CsUS6dFHiXyWj6w+Hgv4Tzk1RTh83ca+3pxEfY8QAesOaW+ZexWV5ANsM3hjKiND
	mSoCzTXbH5mc2Z9SusdVZqYSF6IFvnrVplw9UgXE6VZRJCL3mkJxTYGGKG8lEwBJ
	QZ1mq+8TBEfwPn26a0wmdGLjm6O+p9EMM3HoNyWOa/oWWapa7jzqTaquTl3pydw8
	JOauhkS/HulwEF8KBjURcFXVkMH+PkLXxFQbo6k9htd+jvAWKA31xrE59Tg==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc41wda-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:43 +0000 (GMT)
Received: from pps.filterd (nalasppmta03.qualcomm.com [127.0.0.1])
	by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMImgcZ074831;
	Tue, 22 Dec 2026 18:48:42 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-poza-lv.qualcomm.com [10.81.92.230])
	by NALASPPMTA03.qualcomm.com (PPS) with ESMTPS id 6BMImgqx074812
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:42 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 467151)
	id 3874720EB9; Tue, 22 Dec 2026 10:48:42 -0800 (PST)
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
To: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Cc: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH v2 2/3] lib: utils/mpxy: Make RPMI bridge message token increment atomic
Date: Tue, 22 Dec 2026 10:48:39 -0800
Message-ID: <20261222184840.1398032-2-pawandeep.oza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
References: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: ZX-uO0KNixf7sSX8PnvlQJd7wHolHxj2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfXzrS6y/noJu82
 lwproIp9BKGAJVQCMge7EONZkz4wL4qi+kfH3uG7cYO7oKNh6vuenJODTsKoJxv6aU/sLDNksf5
 TzmUaovXo5KRVXvgWFS2WpQQRBNeql+w8z17MsBst+3pilmcKnMQ3MEqV8Hgu8bTT4tAPXS3LaU
 0NqdlPZHcJb5M++zLGTUK5FLF0lgmm2ueliTLnrLxDmI/uOwmergI2JKYnBkBrEGjTXbv6Jywqd
 U2SEH0LU1iNGQ3lxm+mMlMEh+FXqSdYZs2kFVaKzvebKRkDw7AZlHLok8AuAFBgAtrVeecc+EKf
 boK4fylW5Dw6td8vMfBha9RbPYxwxn1q0IVfmI9ojsEldJuSvQuacd8MFq2zIZLvnjprLrh8kr7
 0w/W5ydEjjQf9bCj2uLihejnt1o1OWlQuxfOzQBzBjh+jFifU/sIUgJN5hY6bD8I/sfuaWuic+R
 TVNnlz+SyRChh1ozDqg==
X-Proofpoint-ORIG-GUID: ZX-uO0KNixf7sSX8PnvlQJd7wHolHxj2
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2ac60b cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=U3FwBeGTaBbrjqUHlF8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfX/dkl5FYtmrBH
 sv2oMQ61zVOriOOFHemF0IczB157nzABnGqAjMCrA9XEDdkPBqdpNYgyDj794s5MGEuV/Zx1MaV
 Yaz+3TzDcSPYr8if2YU/P2+T6UnDuCk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_104845_137871_3EABAC76 
X-CRM114-Status: GOOD (  13.80  )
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

The MPXY RPMI bridge assigns a token to every message a source sends,
using a file-scope counter that is incremented with "++token". The
bridge can be entered from several harts at the same time, and "++token"
is a plain load/add/store. Two harts can read the same value, so two
messages can get the same token and one increment is lost.

Use atomic_raw_add_return so each caller gets a unique value from the
increment.

Fixes: af4321733279 ("sbi_utils: mpxy: Add FDT-based MPXY RPMI bridge driver")
Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
---
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
index 717bc082..ada1800a 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
@@ -29,7 +29,7 @@
 #define SBI_MPXY_BRIDGE_PROP_CHAN "riscv,sbi-mpxy-channel-id"
 
 extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
-static uint16_t token = 0;
+static uint32_t token = 0;
 
 struct mpxy_bridge_hart_slot {
 	int                        active_source;
@@ -364,7 +364,7 @@ static int bridge_send_message_with_response(struct sbi_mpxy_channel *channel,
 					src->header.datalen =
 						cpu_to_le16(sizeof(src->header)) +
 						msg_len;
-					src->header.token = cpu_to_le16(++token);
+					src->header.token = cpu_to_le16((uint16_t)atomic_raw_add_return(&token, 1));
 
 					bridge_src_ctx_set(src, msgbuf, msg_len,
 							   respbuf, resp_bufsize,
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

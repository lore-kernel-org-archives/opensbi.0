Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15CC606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 18:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LB932qfi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AcZovlLY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AkqViN0jVd+WOh46H2OgEMd1AMaMISj8SQj3BN0fYno=; b=LB932qfih6ixumTSj4OIdYZ5+b
	xm1NsQ4ARI7AjP6/6DoArGFja4FIcdpvTP11Flg8gtVKIG6LBkFMqXw0aQfmrZWXYhkkYjXggpu+X
	CNPz20PN0GMnxKFGek276ogG1dgWZ4tXUMFAl0tiC1mj3LwJ5+PurW9gIW1f35VdOcHQwB+kUQkn7
	l0HickpacG3l+tnm4ZiC9viso7mmTzFrMoxipMRcjgOwgIhBKuMqb3+qwHOIqeQL/VQQauFypFTZ/
	48ceJ6JOEgeF2TCxB2/qwyR99jLbdK0weYcMqvsQicM4nV0ADXpW+es/PzxPTZRinUu7xzxP9e6+r
	G8cWZAWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4uo-0000000BJj0-1JrA;
	Tue, 22 Dec 2026 18:48:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg4uj-0000000BJhP-07xi
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 18:48:47 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMINQWl4030725;
	Tue, 22 Dec 2026 18:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9bsCEGYUI05
	z3CmrrMfnzd+vGnjkzIyXJPKmAucw/vc=; b=AcZovlLYnyNOZr9YSEl1wVfJsHd
	08cn6O9Ot83GX/Z3RNZXKGvpYziXHS01MCaW9ZufxfbUT7zlAKZeW2Zm/Zx71/OM
	me5DbJBGO9hreKMZ5gC+6MDFj1CZWzTVxIb6h02HQfLlI9cL7dP+RfToAmbUdSQO
	JGuvD9q/goURPaucWhlx7gK09b48moDChtpc8QmLKupoD3pdDHbnDwFHkaEmlIWT
	LKDhKaJ8xKzrnZb17eE6Ir5PjqM0tAdPwD/V5MDo9NXA78Q6S2R1lmOcNhtDrDfX
	DD0cnNx//cobeLiwJcHV1Wv3Khp6hRjYW37Lz53eJlhr5KMHiH62UDMKwWg==
Received: from nalasppmta03.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb0su0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:43 +0000 (GMT)
Received: from pps.filterd (nalasppmta03.qualcomm.com [127.0.0.1])
	by NALASPPMTA03.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMImgN8074832;
	Tue, 22 Dec 2026 18:48:42 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-poza-lv.qualcomm.com [10.81.92.230])
	by NALASPPMTA03.qualcomm.com (PPS) with ESMTPS id 6BMImgBq074813
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 18:48:42 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 467151)
	id 3C84724D17; Tue, 22 Dec 2026 10:48:42 -0800 (PST)
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
To: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Cc: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Subject: [PATCH v2 3/3] lib: utils/mpxy: Remove unused domain field and tidy RPMI bridge code
Date: Tue, 22 Dec 2026 10:48:40 -0800
Message-ID: <20261222184840.1398032-3-pawandeep.oza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
References: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-GUID: boR-VdaE45SktO5ydPeREDdnIu0LnS32
X-Proofpoint-ORIG-GUID: boR-VdaE45SktO5ydPeREDdnIu0LnS32
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfX9sjwspXAPSuV
 4aK6hPJAPKVL0zcFc1oo+LTdLpg29LYs8ZYZGJhg/fdq8ctmL+Z8mskUcAGuO3oFT0kFAftgXzS
 Uc1CoZoX6W+7vw21pBvIi6NnIT2OM8A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1OCBTYWx0ZWRfX93WZLPAVCrjE
 y4uyI0vCoY5YRzWrxozXkemCAXO1Bz+a51akQfltjyaYTFwf5BtpCriC4HeYam0NYQ7Rh4SZ9jI
 tMiXYyljIgkB3iJ4nmqNffNlHar9AQZh8N3bQUe1qPuz+Uve3f54ocPebSLQ5RBrGOYCtcGu5Ar
 BsX7qjfHgL/eqZIvGQqljF4prDkM+VE9EoSYQZ7l70cdo14HvOnz9J+sC1sWhchaqGRirp50804
 /MMycQLrhjqKwflgHHIcvatQTL5eoIG6AJvfIgD/2XpBsM1yJ5SX4MXElKPAHTOS5I2O3w6tgmE
 LXDYfiVeoC2ZMHDIUgfHlvVJmZnXR+DUC6pa2HnZpEo7bA14fBnlocHm5zq6RjrVoF6YGmb1S1W
 YBXziSp4G+UrkIz0P4cy0ZQ0Np9PalyOoVh7Il3vU54tJEDBiUzEDXb2AqojO226uKej5+fWXWu
 J8Qe9HanPbg9/WDuDow==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2ac60b cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=zn18VIOqQQmu3a1h_WkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_104845_183733_B16F242A 
X-CRM114-Status: GOOD (  14.77  )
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

Clean up the MPXY RPMI bridge with no functional change.

Remove the "domain" member of struct bridge_rpmi_endpoint. It was only
written in bridge_rpmi_setup_group() and never read, because the owning
domain is already tracked in the source/destination endpoint
(ep.dom). Drop the store and the now-unneeded "(void)chan" statement
in bridge_rpmi_setup_group().

Also fix cosmetic issues: remove a stray extra semicolon after the
header member in struct mpxy_bridge_src_ctx, and normalize the
alignment of active_source in struct mpxy_bridge_hart_slot.

Fixes: af4321733279 ("sbi_utils: mpxy: Add FDT-based MPXY RPMI bridge driver")
Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
---
 include/sbi_utils/mpxy/fdt_mpxy_bridge.h | 2 +-
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c    | 8 +-------
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
index c86fb6ae..91cb3045 100644
--- a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
+++ b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
@@ -28,7 +28,7 @@ struct mpxy_bridge_dst_ctx {
 };
 
 struct mpxy_bridge_src_ctx {
-	struct rpmi_message_header header;;
+	struct rpmi_message_header header;
 	bool occupied;
 	bool retrieved;
 	bool completed;
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
index ada1800a..5e3136fd 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
@@ -32,7 +32,7 @@ extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
 static uint32_t token = 0;
 
 struct mpxy_bridge_hart_slot {
-	int                        active_source;
+	int active_source;
 	struct mpxy_bridge_src_ctx *src_ctx;
 	struct mpxy_bridge_dst_ctx  dst_resp;
 };
@@ -45,7 +45,6 @@ struct mpxy_bridge_slot_store {
 struct bridge_rpmi_endpoint {
 	struct mpxy_rpmi_data rpmi_data;
 	struct mpxy_bridge *bridge;
-	struct sbi_domain *domain;
 	struct sbi_mpxy_channel *channel;
 };
 
@@ -467,14 +466,10 @@ static int bridge_rpmi_setup_group(void **context,
 	struct bridge_rpmi_endpoint *ep;
 	int ret = SBI_OK;
 
-	(void)chan;
-
 	if (!context || !dom || !data)
 		return SBI_EINVAL;
 
 	ep = container_of(data, struct bridge_rpmi_endpoint, rpmi_data);
-
-	ep->domain = dom;
 	*context = ep;
 	return ret;
 }
@@ -530,7 +525,6 @@ static int bridge_register_destination(struct mpxy_bridge *br,
 	ep             = &br->dst.ep.rpmi_endpoint;
 	ep->rpmi_data  = bridge_dst_rpmi_data_template;
 	ep->bridge     = br;
-	ep->domain     = dom;
 
 	bridge_init_internal_channel(&br->dst.ep.ch, dom,
 				     br->dst.ep.channel_id);
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

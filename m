Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F652606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 00:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l6sJBvfQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fi3l24ez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dL7s0q68IwcG7EQOb0QLY6fMuBLSH9SiTH6gJf907yQ=; b=l6sJBvfQY7f5bz5goIxZhSScIO
	FAw8KPgwyU21NWCXtbcbvjiNom4MzwgzQvYRBwQFccJL0cKtQtfSEYliqQY1Y01sHTUkRkoJSZt7S
	vlIzpn1OsCFONic6J/R75rYx7b3mDK0pqTNydIRLQxr/7BQCpVvi4/qRSKu+IplmV3NwcgwsvCL49
	6sa5wUSew29W+qdMBZ4KcjY4rAJHfkOTloQOvhni6tvz+SgXWWkEbVeyU7RWnOC8ox8uEqRzJ13CT
	7qNwMbleZPw/voBKnAApCZ2GXT3t9kxfKSkBK062y5EZBiwdLEspJjXcXOBnEgEeT7LJcWbfEje/h
	+Wtd1o0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnUU-00000009NAV-3HMO;
	Tue, 22 Dec 2026 00:12:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfnUS-00000009N9p-2C0f
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 00:12:29 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJcxvS158218;
	Tue, 22 Dec 2026 00:12:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h2pZXdf3/Ze
	ZtEraQfhhWKBWJ0fn/zKQJ0doimlhDCE=; b=fi3l24eziXfWgTm9s8pqlC0jxrC
	/x1DU1d8SKH1JLrEChqDKRpKzldpkdTXjX356dsB77Og0MIsTr9l9Q9jMbKkH9+0
	OkpkQ6ifgPRHUDEKKF/WusY6fKIRMM2C5s1GT3JrYKNH0Eqdbiva6UAjkVAU8UbK
	cRk9RBVUfnKjX0rNDCEVLeSI+DLIdLY1lX5rdM+zliFAmXzP2MQ6J0f8XYkKfOHr
	fFQsRcA4zQl4TvmWkt6loZum38r8vjSLW8OrR5HdBudqk9QLM5ysD8n7b5Tq9g5g
	u2+LikJjbjEg38P8Ek70SoYDpDXkIO+vHAPGeR+zp+Mt1Ps+f0ezWu2UDkg==
Received: from nalasppmta05.qualcomm.com (Global_NAT1.qualcomm.com [129.46.96.20])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s1yv7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:12:26 +0000 (GMT)
Received: from pps.filterd (nalasppmta05.qualcomm.com [127.0.0.1])
	by NALASPPMTA05.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0COOK182204;
	Tue, 22 Dec 2026 00:12:25 GMT
Received: from hu-devc-lv-u24-a.qualcomm.com (hu-poza-lv.qualcomm.com [10.81.92.230])
	by NALASPPMTA05.qualcomm.com (PPS) with ESMTPS id 6BM0CPL6182449
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 00:12:25 +0000 (GMT)
Received: by hu-devc-lv-u24-a.qualcomm.com (Postfix, from userid 467151)
	id 2FCCE20B6C; Mon, 21 Dec 2026 16:12:25 -0800 (PST)
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
To: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Cc: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
Subject: [PATCH 2/2] lib: utils/mpxy: Remove unused domain field and tidy RPMI bridge code
Date: Mon, 21 Dec 2026 16:12:22 -0800
Message-ID: <20261222001222.466434-2-pawandeep.oza@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
References: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwMCBTYWx0ZWRfX+ckcYxmLaAEZ
 QnotXu2epnH9oJFs5bi75ebhw8y6FGeaKegvhppy0XbVNv1YFY8YjI+FqBdJKb1jWs7UBT2UgWc
 62hF3uLDXXwOsfE9JFZ27Li5YcSGocxYjcgo9zDFiSfUlmaDrEZRsmeQ/963W7cmiBi4EknDPxb
 w3lXzrK8FICNXupbZW/OOTOTXIHRqhuKRIbww4oBC3M0nj3rfMnjDRr0hEB07aVn6fu1zLmn/K/
 hYuPueXQsj2KQYyytXhdD2U0MBPEzbjZ6Kw1xAG5wX3O9q9OBeWCXyKITeOAO4IMbDF0HMDible
 04E1QiSQYASQb4MvVr4L/xDWqDNC4dkw5L7Gv9dt6dVsJYgfyacAr2qc3Xg2Uqtcm5FjxogZEVE
 +0m+66Z0AmHI+cgrYwFQAyoJ6KgEbUpionCocbfRFx9fE0iPmkmUHWDglJUIYV0vMRchRtoojsb
 n1GBOmuHW+lcGQur7lQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwMCBTYWx0ZWRfXxgNEBHPg6Uru
 qc9/SRuf/+Ur7rHoxnVimko72r7R+L+uDy0UZukZcANzd1peQMKixMd6d0Bvt4mh8k8F36NpoRa
 m6i85jNaS8LDhdksOTzr6fQa+CApbJ4=
X-Proofpoint-ORIG-GUID: _b_LdZX-Yq1JUeOuxxanmYrYVOm7kF7h
X-Proofpoint-GUID: _b_LdZX-Yq1JUeOuxxanmYrYVOm7kF7h
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b29c06a cx=c_pps
 a=ouPCqIW2jiPt+lZRy3xVPw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=zn18VIOqQQmu3a1h_WkA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_161228_562510_7D1367A0 
X-CRM114-Status: GOOD (  14.01  )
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

Clean up the MPXY RPMI bridge with no functional change.

Remove the "domain" member of struct bridge_rpmi_endpoint. It was only
written in bridge_rpmi_setup_group() and never read, because the owning
domain is already tracked in the source/destination endpoint
(ep.dom). Drop the store and the now-unneeded "(void)chan" statement
in bridge_rpmi_setup_group().

Also fix cosmetic issues: remove a stray extra semicolon after the
header member in struct mpxy_bridge_src_ctx, and normalize the
alignment of active_source in struct mpxy_bridge_hart_slot.

Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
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
index 836d858a..377a81a8 100644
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
 
@@ -468,14 +467,10 @@ static int bridge_rpmi_setup_group(void **context,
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
@@ -531,7 +526,6 @@ static int bridge_register_destination(struct mpxy_bridge *br,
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

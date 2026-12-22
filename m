Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AABD606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 05:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E92ymmMo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X7/OJKju;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=haQjD5uh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iwrhFcrnwtb74vlL/JCBlUF/s1X9Izo1YEVU02ZuUH0=; b=E92ymmMoB1b+lfrCWfpPBIqpCf
	WIH3I1bDoxN2s5WZ9WkwaryHy/t+Vxh9SzwUuPejio/JoECokHJcqbBjUtf2TzisRZ2iS4zSaOGXi
	TFXbPPMFDN/5Mwhj9ZzwKjwXgJajUS/duz0loe1myBnT1V9NJE0EFjq7ZNGd9vORJbAlkU98MTfEh
	bkQu32pUko1i6QpeHlMBkj2roX66HSC6cJx+hdnOc9mRS3XN61XtaJGiORlp7Nh+9bbY48M2YXuew
	L98693iOgKuzUOrXU55QUa5elv2pnOV8quHeg+dyWdanUX8ypE45mVscw8GT8kkwgAlGiTaBi0IQd
	zzn0gg3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs2B-00000009iGN-3igY;
	Tue, 22 Dec 2026 05:03:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs29-00000009iFh-38Gm
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 05:03:35 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kGUs2122994
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:03:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Ql8QxqnPDdk9NZMQ1op2DuAX
	XILezbMmqZ11HstHzV0=; b=X7/OJKju3Qyv5GWl0OsqvJ0wjQtFs2jpujvJ1ClQ
	ywkbf0sA9PBM4cEs0Ii6Qu02rOveGJGSmtUgQcanlBB7eLsxtt9IiX/emyLjOnDA
	QDnfYpeVjmJa+kzHNHarqKHyEI3wwr+jm1PHUxcffkqpK/NtkA+tBuw1iAvBkG+Y
	bZ027GNW3yndOXppcdo8fO4sKuOhxmA8zSurOF/OnUc0iBN2+Pw81NIY0/ttWJY6
	Izko87Pe1xfIO8znEOiwK0eZEA/U2muXOReX1sbVF4KbHPLU86UVwOqikp0UjTwW
	kKLeezqs3o+o7ZSnAYkkO3jESbfhD2I8EUxSOF0hrCtwow==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug974h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:03:33 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so1154384c88.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 21:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797915812; x=1798520612; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql8QxqnPDdk9NZMQ1op2DuAXXILezbMmqZ11HstHzV0=;
        b=haQjD5uhIDosJzRlt+/ZRr2D5Uk0INECdjKvGDqPh0DCzFAq0lQ5iDVeoPVROShg3Z
         qHZdwiPhIZX8+QNKRDnZwtsHSEb36CR3bITn1r2xATXaZj9QZYryZ5MOXHbMrx0ULM/s
         EiUlv+B1IxPfnPgBz3Nz0rnXOoArvSalRhAUaC85na2soujkxRI4sSzahrqB8Tp6JWRM
         wIDoqkQy7siAVhI6G2+3owYhLFCNGgVNBMM43pDhAMjXPFrVpojL8PUaBvIibW1gb+8t
         z80NekMevFErMWBTLKbQWWfEKNWfHc6P4TKiuEPFjBwJKmhS0CPIi4MlSh4rCzlnClQj
         ey7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915812; x=1798520612;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql8QxqnPDdk9NZMQ1op2DuAXXILezbMmqZ11HstHzV0=;
        b=Z3OqpE7iDE9fKvqehVf7vIV9wWCOSVpl0QGdW2xJVyujp9huuBkTHPFAV8+he1qA29
         WQpHOl3Pupg1o5iWH+oQ4bznEPwBfDqSN8KxAt6uPnZzimSEy/VKzMrUEJpbZDhstHyr
         64P3Kiq/MHBpQiQbxhD7CWxkehOcliPYKCCrw5mdsJHulftoheV2yjodzslMJppPoCWA
         jWMEOtLOyk40WeXJTGDreFaPl2Ng0hm2UmqYczRSXfSaCN9+dD22ISzDqnLjFrJZgvke
         mzfc8c5vcSn/pFV+61zv6tixA+pOXNPZWtj/TuHUszjbyoR3meLE3y6C+q9KXbZlmor2
         tZIg==
X-Gm-Message-State: AB4q+uFa5ItjcTFHGkwtNUhitQ+JDT3JbFgMBAA8ws57bqnVL0s2zNKC
	NjiJ2dkNlKeFar3OhOSaGU8JG8vAaoWtHm6QfcTivuh2/wVX21y0M6/NT0fqxK6dwT0QRPTBajv
	0slkr6p5jZEeVAimZNmECiXuiZPwWHFm2RC89tR6fsRv1hZ1wXnpNRh6X3kF2RIS8qg==
X-Gm-Gg: AZFdTZc6rC4deqjy22PZvX4yn65phEcVERn8fLKQSHcyad41WQ5b2W088pQp1hEMj0p
	B+6XPZYefDkqqjF7Tw9iFkc7n68vEaV94KRIpp5H8kA8PGhh7jmBTgud+hXJQ7ZIFtpkUXJa2pn
	uRgw4PPuNE2GlUU7kKI42bVIVySV3qDpHzpGu236RfwYrCTzjesX/lHgbttaOR+dCTrUO3gtT8+
	W1LQxpCni6+PnYa0TsUNHwfUqQdv+B/UK76ZpL7oxbH8Cp7YhFJ7pGuIQBMim7D1sYi8uxzGC3C
	5vXN+iaLqa2RYYimsf4SF0W/6o5zpMaYI47xnACUJ2P3sM6l+gQR/DuNisjW34qEA9GgMfAD1Ho
	mjZvne1sI3zcB68fuVfTXujjQwH+eVISsFZExOzhcaJi/H4rEIYFVkfKYBVg/wCMmVFq4YigEVd
	BhAVUdzfnTGGRCIy2dp7N1fxd04IO6dUsPCgCJqdpsdoa7LLhUVahy8gex00Knp7L0vTIxoRGPu
	Xb6Jyc7Leye
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr848397c88.9.1797915812347;
        Mon, 21 Dec 2026 21:03:32 -0800 (PST)
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr848379c88.9.1797915811813;
        Mon, 21 Dec 2026 21:03:31 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm28767819c88.9.2026.12.21.21.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:03:31 -0800 (PST)
Date: Tue, 22 Dec 2026 10:33:27 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Subject: Re: [PATCH 2/2] lib: utils/mpxy: Remove unused domain field and tidy
 RPMI bridge code
Message-ID: <ayoEn0NN1Rib7212@hu-himchau-blr.qualcomm.com>
References: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
 <20261222001222.466434-2-pawandeep.oza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222001222.466434-2-pawandeep.oza@oss.qualcomm.com>
X-Proofpoint-GUID: EkAEx61xVLG05zptWJStVbYT94esyk7e
X-Proofpoint-ORIG-GUID: EkAEx61xVLG05zptWJStVbYT94esyk7e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX9BAYNidbbpgc
 Sa+Bv7DyVikfR5NLzv8rUZS419C6d6It70WWAPRj8zcx3zeNLN7JL6SZn1+6MGYTmCmgZyp0cmO
 5/DTis3bgvl7C0CTAkqUZ9ZN2I2kiBo=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b2a04a5 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=JfrnYn6hAAAA:8 a=EUspDBNiAAAA:8 a=NqBaRVdXwU4aOqTL4VIA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX2D/yTF4r5Bow
 zlOtocceCleuFzZ+GQoeB5DxEaRnIjGRiEMeg2t1hk48CT4cZ9pzlmUbcg6DcS4uJ6IrzUcasy6
 h/Wgd7wGqT6RkfVjmZxEvR3ggylXlkbKaMeJWFELaitwJBotqSU9rN7mWOc8zneBYGhkNSFgC0c
 r6Sfsf8dlC7mP+7oZuvYSfkZdFfMa/H4rFcdJVpwngABch/0cey7MqjDWu8x0Qhaz2QWthGiRP9
 4YN0C3OcGVH9vjRM6ZBYnkiNQX0elrOUR1+ICBHz68Sp/47Bnj73w94uOoOuwp5D4rbp2NxdByi
 vOF24eEDdIrNzM7tzqMVo9jfov+EQOM9iAbkZ96R9rAOuvQgkABe2D8EJ94o7IwtEN/Z9EU5V6f
 xO8uU4qcYSgvgtlKaVUhkdGaRFypRGRshlAILU271FLFuqDvLwLwGlzhXktPCol1PS4AwB31mZ7
 b+0NbkYW36iPOSeApxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210333_808417_446009DE 
X-CRM114-Status: GOOD (  23.93  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 04:12:22PM -0800, Pawandeep Oza wrote:
> From: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
> 
> Clean up the MPXY RPMI bridge with no functional change.
> 
> Remove the "domain" member of struct bridge_rpmi_endpoint. It was only
> written in bridge_rpmi_setup_group() and never read, because the owning
> domain is already tracked in the source/destination endpoint
> (ep.dom). Drop the store and the now-unneeded "(void)chan" statement
> in bridge_rpmi_setup_group().
> 
> Also fix cosmetic issues: remove a stray extra semicolon after the
> header member in struct mpxy_bridge_src_ctx, and normalize the
> alignment of active_source in struct mpxy_bridge_hart_slot.
> 
> Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
> ---
>  include/sbi_utils/mpxy/fdt_mpxy_bridge.h | 2 +-
>  lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c    | 8 +-------
>  2 files changed, 2 insertions(+), 8 deletions(-)
> 
> diff --git a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
> index c86fb6ae..91cb3045 100644
> --- a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
> +++ b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
> @@ -28,7 +28,7 @@ struct mpxy_bridge_dst_ctx {
>  };
>  
>  struct mpxy_bridge_src_ctx {
> -	struct rpmi_message_header header;;
> +	struct rpmi_message_header header;
>  	bool occupied;
>  	bool retrieved;
>  	bool completed;
> diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> index 836d858a..377a81a8 100644
> --- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> +++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> @@ -32,7 +32,7 @@ extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
>  static uint32_t token = 0;
>  
>  struct mpxy_bridge_hart_slot {
> -	int                        active_source;
> +	int active_source;
>  	struct mpxy_bridge_src_ctx *src_ctx;
>  	struct mpxy_bridge_dst_ctx  dst_resp;
>  };
> @@ -45,7 +45,6 @@ struct mpxy_bridge_slot_store {
>  struct bridge_rpmi_endpoint {
>  	struct mpxy_rpmi_data rpmi_data;
>  	struct mpxy_bridge *bridge;
> -	struct sbi_domain *domain;
>  	struct sbi_mpxy_channel *channel;
>  };
>  
> @@ -468,14 +467,10 @@ static int bridge_rpmi_setup_group(void **context,
>  	struct bridge_rpmi_endpoint *ep;
>  	int ret = SBI_OK;
>  
> -	(void)chan;
> -
>  	if (!context || !dom || !data)
>  		return SBI_EINVAL;
>  
>  	ep = container_of(data, struct bridge_rpmi_endpoint, rpmi_data);
> -
> -	ep->domain = dom;
>  	*context = ep;
>  	return ret;
>  }
> @@ -531,7 +526,6 @@ static int bridge_register_destination(struct mpxy_bridge *br,
>  	ep             = &br->dst.ep.rpmi_endpoint;
>  	ep->rpmi_data  = bridge_dst_rpmi_data_template;
>  	ep->bridge     = br;
> -	ep->domain     = dom;
>  
>  	bridge_init_internal_channel(&br->dst.ep.ch, dom,
>  				     br->dst.ep.channel_id);
Looks good.

Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>

> -- 
> 2.43.0
> 
> 
> -- 
> opensbi mailing list
> opensbi@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/opensbi

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

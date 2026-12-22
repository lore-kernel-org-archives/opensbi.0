Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA479606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 05:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rMrUNFA8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRhThkZX;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PrCXS9cR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rLDJcvdzvuBdItaAFcRbIyFDiGZWqlEAcdm+EeMpiqo=; b=rMrUNFA8LgSv9NBMVt2y+wACok
	1VGPt8T3tRPM287TPLV1zAFG6hqvdlWabkjaCHO7rTmLOQKY4t4F+LUZVHr3QQz8UuDRv9oIf/BHR
	6tONNI3M/VT79X+CXvWoXe7hlhiw41qWpQsQodSdx2d4YC+H+NIRANymAUCO7wxhiOQyXkqJwht5q
	iTHZ3Ylkc1csfjcOAD379uEvHagbXukTFEICVjod42kx9tHC5qu5vpX2tY2AftSXNpxTpnW1eenXh
	fk6hM/kMLRzScamx5qcwpRIv0DYTeDuY/hqJMoApsTTC6LUFQFxxdmCW8Msw7oDDteWJsmCgyYu43
	X+lZBz4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs1d-00000009iAx-2yaj;
	Tue, 22 Dec 2026 05:03:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs1a-00000009iAb-3bPa
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 05:03:00 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kdLN881991
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=6PXF0P4K7bj7JTo7lFK6sC1d
	aD3EugS/miZjiv46YY8=; b=HRhThkZXGon7NoWpsdZJiPWV603Fr9peycGj+7k+
	yJJ+vWsro3nW0BWCROSb0Dvqjk6ol79Fy+6AqgQ/7uZij993bk7Op2Nmd3noUoL0
	5gtf54+iduBFHe4YOTvqrgFohFP4T2GkrJ7R7SisbWkMJkf2lGjGo7GRER+Wx2gx
	hB1CxvEoYiaXaywJkauSWytdh/jerakDFe8jufzOjE0NQ06o0hqm4Nha7feZ5TaJ
	wFbHNRRypPYLVCvUgibT0FsOLJZh+oUq6nOxGvWCR1spw2YhKnFTRVv6Qrar58Ju
	bWGtkeUKPi0quHKmBl0ccsSSb1qt60ZN2uSAlNz0JaigBg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvas71g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 05:02:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso800255eec.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 21:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797915777; x=1798520577; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6PXF0P4K7bj7JTo7lFK6sC1daD3EugS/miZjiv46YY8=;
        b=PrCXS9cR+FXxKw4xIzA+u8mt3ymv8qeW2O6eh7oAKVR1jkuD0B9sBSGuIm7m0F7A9H
         Mf5h/q5sU3sDqeVc1KYHn7ecHzbUPJq7YHmj05dZzzRfd4Jb4Ulq/8Z1JcgsgDje2weD
         2I/jbOXhjAwRjYkq3AkdhiK8z9EH9BS7rCbMulLu0fcz6hEo6m2mspf2If+hq+0hnrOT
         a/Gqmlg4A166MsEKiygMwDDT+FPJSx7ugc40atjrVC0V1oDl/KWa/PS06OKXB0uGTt/T
         yY0JMmZzKTed/c6bAnTIufPBbvNITf9CfpNT7yUF2GRSyw7rMJqQpU4tEYgrJvPIZOe0
         ffNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915777; x=1798520577;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6PXF0P4K7bj7JTo7lFK6sC1daD3EugS/miZjiv46YY8=;
        b=O58J6sh5UjDe1IvUcmZAeXY1UpBDj/7L6v4CNyFiDc/6ggXGth4mz/nP9V1cUuyOj9
         C/ak0tuM+ZGhAwFCtvIPLkfWhIlDpIzbE3hqRoTcdtdYaEAjlj3EcFQK2eJm3tYKuh+q
         ZWZmzczYe1gA8vWDHzE5hDbKeV9Jrx/2ALTHgaWa+eBtgMudE0hyZsGb8zaMAQdxh5X0
         yjwfEiKljR53zkADjv7I8EgG4IBz4BE7ginqsGOddbkHLNdlOFMK4cXzukNZwUKUwJkL
         S9PVsgPyciUefXCr767XYj0DouyX4cS+Q3BeVX/6YD/5LnQ0S/kkdLeZVyMKnnkxATF/
         h1UQ==
X-Gm-Message-State: AB4q+uHo+jzngt09YyfLn/N7Z6XBKa7caOkKw6qWJKBmTw12wSHAKzYr
	UjrF4z+BVKnp5Gnrt2nlxOaQM9w0+AOqxNVNr7JMlQVT1LFPTJEJVGUtl+JDkDYC9Yo00P+u7RU
	n9hdU24iznSxfZUmyFU/Vi9WAoen5FL9ic1GqYUxVEaAvQOl7rN+cAZgHWXN30eNuiQ==
X-Gm-Gg: AZFdTZe4XpFZWwm9Fxd5tNPgh0r2h0tNlbnO6Pt1mKA3LSv0xdvoVT9KhAICj64VNwU
	AkuLUOZIHqiqgo/fhuSTPYvmH2vlxE7ceGuD1i/YaGls7Z31l156iNHQHnFi1zHL81tQR26kKUv
	DjphWwsJ0kkZgyGF3nUfqlEtXgkNA9w3nPxwfb7mvI9/0peqksMnGCh0PxFzxgapFPVteaDzsEQ
	14VQYafeDchLrmvporO+osSsUZBY6MxqvATgH10LlseJmFqUa8JhwFzCbBf5olsvItF1I20o+ec
	CEYuU7edwot3IvltUEByjWhXvSk7y/tLAYQiQEjDSK02gqUbFejeQvDdZYN4U5WVbhK9+ulIjiO
	RT/Pbsm/M6dW3zj2TguCMPBOOs/gz1jaCQB6dLPQi9cZY5y778ALGHuzry0z+YOZ7qNvqodCJ6R
	yrgYSheZ9wnY4KdfNortChj4JyViLVv+yY8tkNf1x2dSrVVI91eZOJjw330B7s2n0OF3sA00+zw
	GL30JEpwjs=
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr1266506eec.25.1797915776694;
        Mon, 21 Dec 2026 21:02:56 -0800 (PST)
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr1266479eec.25.1797915776134;
        Mon, 21 Dec 2026 21:02:56 -0800 (PST)
Received: from hu-himchau-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm31936019eec.7.2026.12.21.21.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:02:55 -0800 (PST)
Date: Tue, 22 Dec 2026 10:32:51 +0530
From: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
Subject: Re: [PATCH 1/2] lib: utils/mpxy: Make RPMI bridge message token
 increment atomic
Message-ID: <ayoEe6PO-mPZ5Dla@hu-himchau-blr.qualcomm.com>
References: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a0481 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=JfrnYn6hAAAA:8 a=EUspDBNiAAAA:8 a=Tvd3GlW6z3_vvh5jRh0A:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX+CPs0+ueVuD9
 xb1G2NDydUB9AJByV+5wNRnc12wQD6LlMUNFSCPPOJrPr5Mzzh/vWtu4qDwoLBgaUbEYb3Np+v0
 R2t4sgupvJ++pBTRPU7BNCEEPVDNfrDKe9TQpn2vvPszH178a3Yj44OP4RVAe6aqo+ZaLBSVgSs
 RPmtFnb1re54izrLw6MIPkSMVd9K3Aif/3r1Mqrco0d0JG0n7ohB+Ua5Wkc02G8GpwUWBC8TGWd
 UrqYDxXItF2QaWwF8rM2JIf8Hvgkc2m6SYXm6YTgUx2j0R7bk5am2qojivnBvLkdDelGu22qR1D
 EOAQp2nYL/tENYXc3L0H8aiQFBcAYT3xqIVK4oT0U18Ti2xzX7afGEy0VjWPf+ZUkyseI2SNUNy
 TcihCRlCXqLj4y2vfSIBZU7q/x8Jx/uF6CYdgFgvic5T22I6TZJuCEFvcqUH0KU8nuoDUL5Nbsy
 Uj1UeN13K1Gyy2WRB9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNCBTYWx0ZWRfX7+mj7O+OXeTr
 9M1jRJnJOSjTu7Bv7cAESf4n1aWq8Zetg6ZTlbGdk7Pp+8d2j/No9PFKxYjQDPexf+ZUyUDytKl
 2Ww6448ej7FuttfK6G85uFWQMEa3fZs=
X-Proofpoint-GUID: NoC8QJHSz0FjRn2FnM_2ecPh-cHPqzwS
X-Proofpoint-ORIG-GUID: NoC8QJHSz0FjRn2FnM_2ecPh-cHPqzwS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210259_026481_D7A3BA30 
X-CRM114-Status: GOOD (  23.41  )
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

On Mon, Dec 21, 2026 at 04:12:21PM -0800, Pawandeep Oza wrote:
> From: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
> 
> The MPXY RPMI bridge assigns a token to every message a source sends,
> using a file-scope counter that is incremented with "++token". The
> bridge can be entered from several harts at the same time, and "++token"
> is a plain load/add/store. Two harts can read the same value, so two
> messages can get the same token and one increment is lost.
> 
> Use __atomic_add_fetch() so each caller gets a unique value from the
> increment. Relaxed ordering is enough because only uniqueness is needed,
> not ordering against other memory accesses.
> 
> Signed-off-by: Oza Pawandeep <pawandeep.oza@oss.qualcomm.com>
> ---
>  lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> index 717bc082..836d858a 100644
> --- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> +++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
> @@ -29,7 +29,7 @@
>  #define SBI_MPXY_BRIDGE_PROP_CHAN "riscv,sbi-mpxy-channel-id"
>  
>  extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
> -static uint16_t token = 0;
> +static uint32_t token = 0;
>  
>  struct mpxy_bridge_hart_slot {
>  	int                        active_source;
> @@ -364,7 +364,8 @@ static int bridge_send_message_with_response(struct sbi_mpxy_channel *channel,
>  					src->header.datalen =
>  						cpu_to_le16(sizeof(src->header)) +
>  						msg_len;
> -					src->header.token = cpu_to_le16(++token);
> +					src->header.token = cpu_to_le16((uint16_t)
> +							(__atomic_add_fetch(&token, 1, __ATOMIC_RELAXED)));
Looks good.
Reviewed-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>

P.S: IMO, We should have macros for the atomics.
>  
>  					bridge_src_ctx_set(src, msgbuf, msg_len,
>  							   respbuf, resp_bufsize,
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

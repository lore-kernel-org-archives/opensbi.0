Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7321606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 11:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FMELfIsl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsnC00QS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgnD0CIr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8SYSG3NT3S6IQlW9fUM2VHqBo9oxlTSavG0WzVWTwiU=; b=FMELfIslnKDseR6cHQnLkznB7w
	uWD59Bi2/W97c6MQSbmfPPdM+3rWAlx9gvPaj6lrwwWlEZJXlCo3I4M0gMj7IaYCy4c8Nk9OBSuSn
	poWsoMLhGdh2HdrmwHSZUW04NwSEyfcJTB2jaIM3cFXTV2Y1xCI4PSS+PBOjLSzCvXRvJ13y8JxJo
	rwN8bhUb6D3JkTrb+HoGQzasFPJRzZhMCr7scItVk4jGxpRoauO7MMR4DwhXhl8gDJdKTrIPktlPd
	vdhU8c0g2RPLtbs5DoFTveCurU5+N2QgzkCfjb8c5gF+SalQ7Othcue4Yd1qWtgO55tWOIF6vWZH0
	8/20v08w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz9j-00000000bjk-1pGK;
	Fri, 11 Dec 2026 11:51:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbz9g-00000000bjK-3mRL
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 11:51:18 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p68G130765
	for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 11:51:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+VtaffDYbUK+HUW3b3DjZe5iVkr+EWV1tkXGYueg5lE=; b=nsnC00QSJOPXzLm5
	mI2naNo1UTJE55qDbNG3yUrUfXzT4wnQhQollKfoMUbZbsVr/8seNZEvhuBitsLN
	8X6Mr7NCow1x1QvuF9sO+LusdsPmemmLBCOO/n3lN9r9J/P9OB1PxvbgifcoMo/F
	nthQ2pBgbLAK1G6P7l4iDlVwPsereQShKLbLMlQxqBMEoj2C0CxI8YRNgS7FT5ls
	i/TWwk5Mxago45QaomA9+Gszd5Sx37XrIx0IzoApNECkrWfp+PdH0OkOFgw9vKdF
	wqIa3X0ULxXshLd8MRNMBWL4TYjQ9JEU0qmE7SL7646B4SLrT0ETirS90SLi/snY
	qMoCYQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h4ra-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 11:51:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so609976eec.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 03:51:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989865; cv=none;
        d=google.com; s=arc-20260327;
        b=mRU3nifypw7TwgJxGUw02h/zwburYpLYhtO5uGDe2IQuFOAOfpfasb5UUMbNB4Rrar
         M9bil5r/8P4MM/oTGK9MghLmVRDaXIsaMIO9x4uRAK+z08HjHJE91X3mPQdeP+yfk49q
         /aLc6c9MJ+knVjqSBBsmQtrQs+MqPEiMA6qUVLW9OnzBwmTq8yRcj3ppL/HE2vlSEq4h
         xrfK1h+qS9+gu7+7I+4qHhY/SV3GQ0KFg76bcoQBAxHZW592ZJdZtfLJnzfbk2Dx0yI5
         RHutuhobuK8TGBSdz9uWjQ7qxcSKQtF32oXVsc6vRECwSJsoSLxpJqyH5dRJtjDpF/48
         YqpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+VtaffDYbUK+HUW3b3DjZe5iVkr+EWV1tkXGYueg5lE=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=BmJ/OGlGRZBl4ve8CA4cVO6vaAvQJYdPlxW8FqW73LAqL/4W9I81dAMgtYlTGprUPO
         q9QR9DoqNJKSwwOxf4n+HCbNuP+3SUO74+bG2WMWvu1gPvU0EVIBXk0n0uN4mmgKnjjC
         aL2UEphZoVJZgatq10Fp+zdZKqHp2DS4EMwTagu39SDyZnl/vlJ7zYurnmDOoOR/29sH
         MFMYlsCmI0dILfRJwrjqhBM8R2aMGyuRzDCEJGtJD6ueu8HtRF3eO4y+rp0DsBXxUEyH
         u8T+HqZNJ/NLSnOVFgxcGaNQ8D+ANm68JC9Tka/SqHyfc4MARDiy776xNDD5L0SiArCd
         aSQg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989865; x=1797594665; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+VtaffDYbUK+HUW3b3DjZe5iVkr+EWV1tkXGYueg5lE=;
        b=ZgnD0CIr21+OTLSxK8WK3mJPqL+bT+IwVHoPWpn4R2gItC29pzhy7zDI9Tc6+hulZV
         BVJ4qX0wi0fWxBjCctsGS8W1Zb7MrM6ZtthhjHB1zb7stCfoJljYKSbfErCMNDeQ/vbO
         5UaMcKphLIKg8T6H/XrV/mwRJG7N+P1NcByJhIqT1IOpaBERka6elVIHjVB/87lY0Chb
         CLbAw7gfE+sQCcJ5WLUt0or/3U+UI43gfj1A8jrm0mBYz6FxzYIT/rgfJLNqFEOBLKpK
         aRmaowT4G3U6zsEsTrNhO7cvFAPYXUy+bS1dO4S5bap78DICPIM0CIlWCYjmwdJiwwyF
         SjfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989865; x=1797594665;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+VtaffDYbUK+HUW3b3DjZe5iVkr+EWV1tkXGYueg5lE=;
        b=0gUOTujlnH13EiHtH4YxYjYeOre2iPf1f/kIxLNGY4boiSmgUv2KmSi/BNMyJzKHBu
         6qTYUrwkaJnwU7LipmDHxq6K+LQLiSrglacMj/PtedaaOJOoIfc8pNda2vN3ZbD9Sefe
         +rLmh5hMUhn0jQSLw3Xq/fJZss8g+hfp3A8wMfSOIpjlDAOBiITULHZ1mQE2d0Df6yw7
         c0dziGZQDxVw/GE/h4Z0uScyJJeC6VA2AGQ/C9kF/doXR1llhdQPF6Ds9MWz5obFdk9m
         XP2CdhOa//lg787zcMzn337pLIueuiF1PRL+N0RfNVpL0RePKFEOB7ANNlS1EB4kCXxJ
         B+ng==
X-Gm-Message-State: AB4q+uFuuh8zbQD4ak81Riy+4uFrhChJ+HUEknaPwv/sJl6U9xI7VB9N
	xi6gfDeO6Pe6kPY3PG34sW3WvyWVk53vygQrnrFHnzvrCtSLV+w+jvp9vWY42RlG1yrg6Q1elKB
	O8WiiBCTAQ5DfVBCaqiQKkTuHM/uN1BfVnviRWJuByyX48RjazavKgky5VuoKH8zGZissvsJD9n
	q0+CCbK53DZZPNdfq0arwFsdtHG/hIY7SSz4h29uaV
X-Gm-Gg: AZFdTZcEFOlieLUZZgOOniEr9zgGNWJQ6ikcHPH38gDksgOmirV0BtW5jV6REbX/byF
	2O4oK/sypE46ghPiywLJjY3gzo8nNxDZ5D939itD7oEtcXb/R5gM7RsNKOy2Om1TwvpOL53gy+8
	hupg9QsZX5uuwGWcdTOy6Q/XZYyJVTxPZW76QsNgJnl3v2Qq80QDsf+Bu2uQ==
X-Received: by 2002:a05:7301:7bcb:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389e7e3c9f8mr1718129eec.11.1796989864804;
        Fri, 11 Dec 2026 03:51:04 -0800 (PST)
X-Received: by 2002:a05:7301:7bcb:b0:36d:be15:2dd6 with SMTP id
 5a478bee46e88-389e7e3c9f8mr1718065eec.11.1796989864228; Fri, 11 Dec 2026
 03:51:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261025100923.4011235-1-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261025100923.4011235-1-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup.patel@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:20:52 +0530
X-Gm-Features: Aa3M54oDipF66I4FzZYNcheJqpCPNVdhRuN2vnLYvyVrjLAqtguyuGk4Svcu27w
Message-ID: <CABBgwmvUc_Ce6KSmNB62LExoqEc3_x94UQhbP6K-MWE04eOefw@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mailbox: Allow service group version lower
 than RPMI spec version
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-Proofpoint-GUID: WmZjnZWg2n4ih7POWxHSjs5yRxKP9WHW
X-Proofpoint-ORIG-GUID: WmZjnZWg2n4ih7POWxHSjs5yRxKP9WHW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfXxu69mQj31zl1
 SxSc6Lr0jBy2PJbCCQwOCJgxB68ymVe0uYHz+X1y3jBkzK8NXD/cGGgE7rRdNgX+kMBs5XG/uuT
 9CThz8jC6NhwKDPC2rlMITVVcmPEXiHmjoJBfb5DRnSfdB3QknBbKST4NmyIlWEc9vxr7mTRZom
 PFsM0tGfyafO8pAfu6A6oZibIp7WLbEj78HG8ak2dUhbgsFnlPXeC2A5eNoSaqnuBtGEHd7fBzk
 dKrHIZPvrTBaQerICt/7pcljCy5BLCW0uTvWe1YH6TIm6mQXRzZ+RGTZO8NiB/iKkTubAkrFbVW
 48nQ+H7iqvfDVVd159NTuntOgSHZ1Da8POCNOVw8UOWtXa4w+prGdZiG7OD64axKbVCYBE7wbKc
 5p6MNU+sEX129iwc51QT+1ZfRyLd+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX30Zz8u6tO+9k
 e43nL6hsUpodbwiW4NMxNHetEuodI8XB2Vw/Si98i8cEoGboYDYlFvuvvXodOgyt7OQGFyVtUWN
 iZZP5xgrrBf+mS4q8uZR04ZiZke02wI=
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1be3a9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=JfrnYn6hAAAA:8 a=EUspDBNiAAAA:8 a=W-_n0kkjAAAA:8
 a=mCteuB3vrU87C2MG3BcA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=1CNFftbPRP8L7MoqJWF3:22 a=qeNa2pbTr82C0GpJEZFS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0 spamscore=0
 malwarescore=0 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110047
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_035116_946214_BF1DD469 
X-CRM114-Status: GOOD (  22.71  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBPY3QgMjUsIDIwMjYgYXQgMzozOeKAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gUlBNSSBzcGVjZmljYXRpb24gZGVmaW5l
cyB0aGUgdmVyc2lvbiBvZiB0aGUKPiBzZXJ2aWNlIGdyb3VwIGFzIHRoZSBzcGVjaWZpY2F0aW9u
IHZlcnNpb24gdGhhdAo+IHNlcnZpY2UgZ3JvdXAgY29tcGxpZXMgd2l0aC4KPgo+IEl0cyBwb3Nz
aWJsZSB0aGF0IGdyb3VwIHZlcnNpb24gbWF5IG5vdCBjaGFuZ2VkCj4gYnV0IHNwZWMgdmVyc2lv
biBoYXMgZHVlIHRvIG90aGVyIGNoYW5nZXMuCj4KPiBBbGxvdyBSUE1JIG1haWxib3ggZHJpdmVy
IHRvIGNoZWNrIGZvciBldmVyeSBzZXJ2aWNlCj4gZ3JvdXAgdmVyc2lvbiBpbmNsdWRpbmcgYmFz
ZSB0byBub3QgYmUgZ3JlYXRlciB0aGFuCj4gdGhlIHJlcG9ydGVkIFJQTUkgc3BlYyB2ZXJzaW9u
Lgo+Cj4gU2lnbmVkLW9mZi1ieTogUmFodWwgUGF0aGFrIDxyYWh1bC5wYXRoYWtAb3NzLnF1YWxj
b21tLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0
Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhh
bmtzLApBbnVwCgo+IC0tLQo+ICBsaWIvdXRpbHMvbWFpbGJveC9mZHRfbWFpbGJveF9ycG1pX3No
bWVtLmMgfCAxNiArKysrKysrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRp
b25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9tYWlsYm94
L2ZkdF9tYWlsYm94X3JwbWlfc2htZW0uYyBiL2xpYi91dGlscy9tYWlsYm94L2ZkdF9tYWlsYm94
X3JwbWlfc2htZW0uYwo+IGluZGV4IDIxMzMwYzRiLi43ZWRlZDJmZCAxMDA2NDQKPiAtLS0gYS9s
aWIvdXRpbHMvbWFpbGJveC9mZHRfbWFpbGJveF9ycG1pX3NobWVtLmMKPiArKysgYi9saWIvdXRp
bHMvbWFpbGJveC9mZHRfbWFpbGJveF9ycG1pX3NobWVtLmMKPiBAQCAtNTYyLDggKzU2MiwxNCBA
QCBzdGF0aWMgc3RydWN0IG1ib3hfY2hhbiAqcnBtaV9zaG1lbV9tYm94X3JlcXVlc3RfY2hhbigK
PiAgICAgICAgICAgICAgICAgcmV0ID0gc21xX2Jhc2VfZ2V0X3R3b191MzIobWN0bCwKPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgUlBNSV9CQVNFX1NSVl9QUk9C
RV9TRVJWSUNFX0dST1VQLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBjaGFuX2FyZ3MsIHR2YWwpOwo+IC0gICAgICAgICAgICAgICBpZiAocmV0IHx8ICF0dmFs
WzFdKQo+ICsgICAgICAgICAgICAgICAvKgo+ICsgICAgICAgICAgICAgICAgKiBUaGUgc2Vydmlj
ZSBncm91cCB2ZXJzaW9uIG11c3Qgbm90IGJlIGdyZWF0ZXIgdGhhbiB0aGUKPiArICAgICAgICAg
ICAgICAgICogUlBNSSBzcGVjaWZpY2F0aW9uIHZlcnNpb24gaW1wbGVtZW50ZWQgYnkgdGhlIHBs
YXRmb3JtCj4gKyAgICAgICAgICAgICAgICAqIG1pY3JvY29udHJvbGxlci4KPiArICAgICAgICAg
ICAgICAgICovCj4gKyAgICAgICAgICAgICAgIGlmIChyZXQgfHwgIXR2YWxbMV0gfHwgdHZhbFsx
XSA+IG1jdGwtPnNwZWNfdmVyc2lvbikKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4g
TlVMTDsKPiArCj4gICAgICAgICB9Cj4KPiAgICAgICAgIHNydmdycF9jaGFuID0gc2JpX3phbGxv
YyhzaXplb2YoKnNydmdycF9jaGFuKSk7Cj4gQEAgLTc3Myw4ICs3NzksMTQgQEAgc3RhdGljIGlu
dCBycG1pX3NobWVtX21ib3hfaW5pdChjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLAo+ICAg
ICAgICAgaWYgKHJldCkKPiAgICAgICAgICAgICAgICAgZ290byBmYWlsX2ZyZWVfY2hhbjsKPiAg
ICAgICAgIG1jdGwtPnNwZWNfdmVyc2lvbiA9IHR2YWxbMV07Cj4gKwo+ICsgICAgICAgLyoKPiAr
ICAgICAgICAqIFNwZWMgdmVyc2lvbiBtdXN0IG5vdCBiZSBsb3dlciB0aGFuIHRoZSBCYXNlIHNl
cnZpY2UgZ3JvdXAKPiArICAgICAgICAqIHZlcnNpb24uIFNwZWMgYWxsb3dzIHRoZSBncm91cCB2
ZXJzaW9uIGxvd2VyIHRoZW4gdGhlIHNwZWMKPiArICAgICAgICAqIHZlcnNpb24gd2hpY2ggaXMg
aW1wbGVtZW50ZWQgYnkgdGhlIHBsYXRmb3JtIG1pY3JvY29udHJvbGxlci4KPiArICAgICAgICAq
Lwo+ICAgICAgICAgaWYgKG1jdGwtPnNwZWNfdmVyc2lvbiA8IFJQTUlfQkFTRV9WRVJTSU9OX01J
TiB8fAo+IC0gICAgICAgICAgIG1jdGwtPnNwZWNfdmVyc2lvbiAhPSBiYXNlX3NydmdycC0+c2Vy
dmljZWdyb3VwX3ZlcnNpb24pIHsKPiArICAgICAgICAgICBiYXNlX3NydmdycC0+c2VydmljZWdy
b3VwX3ZlcnNpb24gPiBtY3RsLT5zcGVjX3ZlcnNpb24pIHsKPiAgICAgICAgICAgICAgICAgcmV0
ID0gU0JJX0VJTlZBTDsKPiAgICAgICAgICAgICAgICAgZ290byBmYWlsX2ZyZWVfY2hhbjsKPiAg
ICAgICAgIH0KPiAtLQo+IDIuNDMuMAo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4g
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA67060A5BC1
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 22:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X7z4WEmU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UOrYjd+j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfqbanp/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rY5iY53fddtSSsY8HGjk7Wj3KDL3IcodgXWZwZRtC4g=; b=X7z4WEmUWzi6cWJxH+4GuZdLaC
	K/lBuIR5FkTYE/dKnlGuyAHtWWg2gpSp9SVM4TxyppZB31F5/i5xVqtgvEPXleCIbEhLORctroCra
	qQ2FnJPsSNe8VZ02JzBT4xzU66opphaO5WtvdjOpaqz0u2cpU2rYafsgoG16zwckpIz8Now7cvxxD
	WaSqoq0T+J6K/orb8zulkD/GB4bBdK+Uv/UgrjVkPLlsCD2GO+rTVjJuEpt9OqoIMUL9ewgaRvO0j
	nRW0uDy+eMKc073+2RSoEjJjRlZul/UGzGA+KaFEXx01GQ1pPfsOeNu12RcDxuzw0YSl988Lr9F0r
	OKSjEsRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxSg-0000000FHzs-0sZj;
	Wed, 16 Dec 2026 22:27:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxSd-0000000FHzX-2htz
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 22:27:00 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6eV9461349
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 22:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qVnpz1nKA15Rtj5vxKdQLPzXbVB+BsR8VL64QwNffFc=; b=UOrYjd+jQgtJZ8oW
	OMyjSobBlvlHCJXr/v5NbvPMS8iu86BGlOf9rJOrtDGHv347ssSlkTD9T4dc3Wi6
	qLo4IvTzBTwVbwtSXYO0NEvK2UK4+CKCSNWE68HhhY8AkSssS7EUUXLm8kxc7ZJf
	1Umh4AkuPddxrFdHEcM2m6GQbbfDTnIx5XJjkDAAQGBDcOq4dCHVT2bXLZAyDIoW
	mROc1cr1OD4cnDtjseBfigRUzoWlStqCCSbQzOPfDFlCiOlzgMCYNOvqBUxumkFQ
	XAv0ZWht+U255GOM9eYUpAjPJ17DEcoDgNyFwvIqezEH2jM1dwPVE3I/Oj0NE4NR
	HCJXSg==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbh8eh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 22:26:58 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b270fa756so211400eaf.1
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 14:26:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460018; cv=none;
        d=google.com; s=arc-20260327;
        b=JbQkXG2FbKnexF75cWyX9L3+XVs7jaH3Nxo3CfMrfq8YweYGb0YsOe6dCixHeo0ign
         Nk0EMBD9C10H6GvGG92wL4g+kw/d9x9bTOLtfbL+4M030iVM7/MUbiAYtEOAJ6Reel61
         PLMBn20kx+QYi7RMc7s9CGGk2TUOjQPb5rBo3ExpJ0eO7+D3DgBpWGXhgMcESuATKyDo
         JsxKH8rZy8+SYV7/U19rjmmB3U0/DWl5xuJ8Nq/jROqdDFCELk2vuhUJPc3RwzCQ7Bes
         B2Ml7fTCGiS1xWgv8q48xo1jdjSIGxJ3rKElJU12KUIVlI5DtRscaschprpshFxD2It8
         BvEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qVnpz1nKA15Rtj5vxKdQLPzXbVB+BsR8VL64QwNffFc=;
        fh=HAdGGVKnHARgIk37T8Q2pnxTS3sMk5kAREptPczSe40=;
        b=psuNXa3fURcmrT+3UBD19ZuvW/JgVJFxih1trXlj9ZlpQslM6pfw9YrGoHvH+nrVme
         RcgE1Uax4vU1XyNrMExcSdlGnJkS0jlmMt8SaR/K7hUt6mYINQ14aKSNU4G4AfA03xdz
         8cPmJdICQ39eF+yJH8Vcs1F1P6dQXOea+O7U2gpwr4QSCy2N9SBpUco34Dldauf4JawW
         5iUI+7S6oMB7nLvszOfz0mHCODZaa7LdwntgwF+3k5fdcPr+xVy+3bFOnck/AdlQVJS4
         eHkyB98twLFXpKUo0ZJMtXDjPxnrVsAJK7c1Hc+F6SS3654GljmyJWGpiRDMgB3v8hxy
         l74g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797460018; x=1798064818; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qVnpz1nKA15Rtj5vxKdQLPzXbVB+BsR8VL64QwNffFc=;
        b=Yfqbanp//pxNXr4WLVQ+Xk/cEiPsI94Q8mCEMkBXALJwTvk++OxdxzKFj1hbhB9zEB
         O9i8vnuPzYiNSbb0mTi2KMy5xAT+/ZU2YPioG1UinTHX5U3+vRglaDqxHqycl/fxiiIu
         vJ6AuTH7NHAm1j27RQh9j4YR3u2UKWgOCQRQKQVV6qEmFuZHnPPykwMvXpJ+7zYM/bFw
         XOWbP2lhXcwzY5E20peYvqzZ5mJjR9/XjcHgKarQmBv/r1daRAh4CUACHhV83Z4FWVlD
         mSwkkqzyGvdIwIqc2soZHrE798ct1MdSlb1rwukRM/t68q2Z4hOKoXPkJrSnnYkZrfoN
         hodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460018; x=1798064818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVnpz1nKA15Rtj5vxKdQLPzXbVB+BsR8VL64QwNffFc=;
        b=hig/xWCPe6xYkjm23f04MTHJfVaBj2h5N9eEZFE9eg9qczuf9vSvU2rqzmIaTEKL7c
         ZRukVNpOrmoP6z0zk1EzQ6PC2NBDeWeALrn3qwyAV+4s6KDGMyPN2R1Vh40naAMwr+ip
         H/CMXts7SYm0ShPorIWsG2LYZuVxpKFWVyzzHKofEKCy7/bIiTp6APfLISfg7lw/YNsx
         4jBQshmJntHr56k6n7l4IMt+0W124N+mk/6no6bj1lYfm/JR7OykJb4RP5xkHyCa00pb
         jkMlh3g0udGLBkXKn9thHwzPmKtnysPk0NPVtJRx/G9VliT9KG3bIoEm337YtozByVtF
         JVBA==
X-Gm-Message-State: AB4q+uEdPp2Xd1CaHnNjTXfDB8ZYfz1HJI2F1jFB0XQhStpVxcrOIVsp
	G+TZ4e0IEHsCtz5PjOeJAPXxyuqqkXZXM41lUYif0MhIg9ixtVYZ0Xh9716A3U0Y/N/3LzincNG
	jz8hTXkdJBzVZRweAEWY0+udjp4YA7q7OmjswbwOAFX+a9W/fjoZaF4ZsaxKXt3Ozh49bs1cK8q
	DPiZsrFkElWc4uZYKcSRur3Ax7Sq9VbO5LIT7dGLUw
X-Gm-Gg: AZFdTZdst7sknUIV5c7pLNUCz8bIRvxfj9C72YDjKGOyzXRV0gkiNWwlpp+2kolQNJ6
	AhlIM86G96Mws68yrVLVihcowA5grpnhWfilDBc+73PHDC5IlQmV+33D3qv9F0FjF+V4QAyXHaK
	40Uo15Y58dJ7XA4wlyf4wMYWopE4MV7798ghpcY1w9smpqFtGr6Uhh0UkrQPhr+rB96XsE
X-Received: by 2002:a05:6820:4ea1:b0:71c:50b2:1d2a with SMTP id 006d021491bc7-71f6d37e56dmr2582663eaf.60.1797460017540;
        Wed, 16 Dec 2026 14:26:57 -0800 (PST)
X-Received: by 2002:a05:6820:4ea1:b0:71c:50b2:1d2a with SMTP id
 006d021491bc7-71f6d37e56dmr2582654eaf.60.1797460017014; Wed, 16 Dec 2026
 14:26:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215005833.33421-1-liuruibb0811@gmail.com>
 <CAAVgOkJR3yYRN_Bqo2jaQAAATQBEQxBbQL3YHY6nUaDV56abUQ@mail.gmail.com> <20261216100414.170208-1-liuruibb0811@gmail.com>
In-Reply-To: <20261216100414.170208-1-liuruibb0811@gmail.com>
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:26:46 -0800
X-Gm-Features: Aa3M54o5yozGNI493vrY1JWRHn0DDf6_OxBem41CApc1ePV8q2yqqiYc2sNlIQk
Message-ID: <CAAVgOkJradO7Dd0sMn0OZDKDRNn_y1mc5sp-pKhDRmLGsuz-Tg@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mpxy: Fix RPMI bridge source driver matching
To: Rui Liu <liuruibb0811@gmail.com>
Cc: opensbi@lists.infradead.org
X-Proofpoint-GUID: mYZMI7yaZYsvFa8cJR5H4SHNQiOHVUvN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OSBTYWx0ZWRfX6A2jdgKoRGYz
 eopH/SDJTijX8N+4WgWo07qZ+1WpRdKK2At2NonyvJYHkmrlxPSLbL6MOPgl99Ptewyy4lAEUzq
 nkZ0fvqXBQV6Q39voDnLhtJrD6UwU2o=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b231032 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8 a=Fi9g1pB0Dt9r6rIzjYIA:9
 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: mYZMI7yaZYsvFa8cJR5H4SHNQiOHVUvN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OSBTYWx0ZWRfX4WESGKbrVj86
 tVS6cFNC4FsoR4jKWYAZEl4qtk+0EpO/unxOUOk3nYBQSGgAjeQAad6mKW7l0B6Rwyaf4tcF06N
 P+LzCwXVHvocLQU+X8OIQcuU5G4095dYw4O1BIgMWx8iVvaKJ1ZHTOluFqslOfRgko1kKVkU3kT
 3pi4RMxRP2yp3H5mfP3Hsht8Run9JRpLdp9O8bEsvDLT0sMNRMiCgRZ4YVLssTPL+0J2/+D9T8u
 c59YwMdaqJKcQW4BSEZucUCWSq3XqjGyYM5pKvs1EOKlNMPRPYRjeFnslvct8+R+dSfIxRZ/ODX
 oqz1W6KNe/oxeuYOUOfJiYDLjYo2kPRO8QOjMjVe/6G7WHx6pKYcr7NorgNLU6068e/K2zx0Ftm
 af3Ntl48qzJ277uI4pYxOUumfaxFowT4P0rb2txwaYyYPSiaJv5UTuqt+5MpydePrvIOvdHNNzN
 4XTj5SFU9NP+eluXcUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160089
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_142659_813731_4074079C 
X-CRM114-Status: GOOD (  23.80  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMTYsIDIwMjYgYXQgMjowNOKAr0FNIFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBn
bWFpbC5jb20+IHdyb3RlOgo+Cj4gSGkgT3phLAo+Cj4gVGhhbmtzIGZvciB0aGUgZmVlZGJhY2su
IEkgYWdyZWUgdGhhdCBvbmx5IHRoZSBicmlkZ2Ugc2hvdWxkCj4gcHJvYmUgaXRzIHNvdXJjZXMu
Cj4KPiBJIGFwcGxpZWQgdjYgYW5kIHY3IG9mIHRoZSBvcmlnaW5hbCAiTVBYWSBpbnRlcmRvbWFp
biBicmlkZ2UKPiBkcml2ZXIiIHNlcmllcyBzZXBhcmF0ZWx5IG9uIHRvcCBvZiBmNmFiZGFmMiwg
dXNpbmcgdGhlIHNhbWUKPiBEVEIgb24gUUVNVSBzaWZpdmVfdSAoUlY2NCksIHdpdGggdHdvIGRv
bWFpbnMgc2hhcmluZyBoYXJ0IDEuCj4KPiBXaXRoIHY2LCBtcHh5X3JwbWlfbW1fcHJvYmUoKSB3
YXMgY2FsbGVkLiBXaXRoIHY3LCBJIGdvdDoKPgo+ICAgICBicmlkZ2VfZmluZF9zb3VyY2VfZHJp
dmVyOiBubyBzb3VyY2UgZHJpdmVyIG1hdGNoZWQgbm9kZSAnc291cmNlMCcKPgo+IEluIHY3LCB0
aGUgZ2VuZXJhdGVkIGNhcnJheSB1c2VzIHN0cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjLAo+IHdo
aWxlIHRoZSBNTSBkcml2ZXIgc3RpbGwgdXNlcyBzdHJ1Y3QgbXB4eV9icmlkZ2Vfc291cmNlX2Ry
aXZlci4KPiBUaGUgYnJpZGdlIHRoZXJlZm9yZSBpbnRlcnByZXRzIHRoZSBtYXRjaCB0YWJsZSBw
b2ludGVyIGFzCj4gYSBjb21wYXRpYmxlIHN0cmluZywgbGVhdmluZyB0aGUgTU0gc291cmNlIGNo
YW5uZWwgdW5yZWdpc3RlcmVkLgo+Cj4gSSByZXByb2R1Y2VkIHRoaXMgb24gMTU3YjJhNDI5ODEx
IG9uIGJvdGggUlYzMiBhbmQgUlY2NCB3aXRoCj4gdGhlIGdlbmVyaWMgZGVmY29uZmlnLiBCb3Ro
IGJyaWRnZSBvcHRpb25zIHdlcmUgZW5hYmxlZCBhbmQKPiB0aGUgTU0gZHJpdmVyIHdhcyBwcmVz
ZW50IGluIHRoZSBnZW5lcmF0ZWQgYXJyYXkuCj4KPiBXaXRoIHRoZSBwb3N0ZWQgcGF0Y2gsIHRo
ZSBzb3VyY2UgY2hhbm5lbCBiZWNhbWUgdmlzaWJsZSBhbmQKPiB0d28gY29uc2VjdXRpdmUgTU0g
Q09NTVVOSUNBVEUgcmVxdWVzdHMgc3VjY2VlZGVkIG9uIGJvdGgKPiBSVjMyIGFuZCBSVjY0IG9u
IFFFTVUgdmlydC4KPgo+IFRoZSBwb3N0ZWQgcGF0Y2ggc3RpbGwgbGVhdmVzIHByb2JpbmcgdW5k
ZXIgdGhlIGNvbnRyb2wgb2YKPiB0aGUgYnJpZGdlLiBJIGFsc28gdHJpZWQgY2hhbmdpbmcgb25s
eSB0aGUgTU0gZHJpdmVyIHRvIHVzZQo+IHN0cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjIHdpdGgg
YSB0d28tYXJndW1lbnQgcHJvYmUuIFRoaXMKPiByZXN0b3JlZCBNTSBwcm9iaW5nIG9uIHNpZml2
ZV91IG9uIGJvdGggYXJjaGl0ZWN0dXJlcyB3aXRob3V0Cj4gY2hhbmdpbmcgdGhlIGJyaWRnZSBv
ciBpdHMgY2FycmF5Lgo+Cj4gSSdtIGhhcHB5IHRvIHRha2UgdGhpcyBzbWFsbGVyIGFwcHJvYWNo
IGluIHRoZSBuZXh0IHJldmlzaW9uCj4gb2YgbXkgcGF0Y2guCj4KPiBDb3VsZCB5b3Ugc2hhcmUg
d2hpY2ggcmV2aXNpb24geW91IHRlc3RlZCBhbmQgd2hldGhlciB5b3VyCj4gc2V0dXAgZGlmZmVy
ZWQgZnJvbSB0aGUgZ2VuZXJpYyBkZWZjb25maWcgb3IgdGhlIERUIGV4YW1wbGUKPiBpbiB5b3Vy
IHY3IGNvdmVyIGxldHRlcj8KPgo+IFJlZ2FyZHMsCj4gUnVpCgpzbyB0aGUgQnJpZGdlIHNlcmll
cyBpcyBtZXJnZWQgYWxyZWFkeSBpbiBtYWlubGluZSBhbmQgeW91IG1heSBqdXN0CnNlZSBpZiB0
aGF0IHdvcmtzIHN0cmFpZ2h0IGF3YXkuIHlvdSB3aWxsIG5lZWQgdG8gZW5hYmxlIHRob3NlIGNv
bmZpZ3MKYW5kIHJlYnVpbGQgbWF5IGJlLgpidXQgb25jZSB0aG9zZSBhcmUgZW5hYmxlZCwgTU0g
c2hvdWxkIGJlIHByb2JlZC4KCi8qCiAgICAgICAgICAgICogVW50cnVzdGVkLXRvLXRydXN0ZWQg
TVBYWSBicmlkZ2UuCiAgICAgICAgICAgICovCiAgICAgICAgICAgIGJyaWRnZTA6IHVudHJ1c3Rl
ZC10by10cnVzdGVkLWJyaWRnZSB7CiAgICAgICAgICAgICAgICBjb21wYXRpYmxlID0gIm9wZW5z
YmkscnBtaS1tcHh5LXJlcWZ3ZC1icmlkZ2UiOwoKICAgICAgICAgICAgICAgIC8qCiAgICAgICAg
ICAgICAgICAqIFRhcmdldCB0cnVzdGVkIGRvbWFpbi4KICAgICAgICAgICAgICAgICovCiAgICAg
ICAgICAgICAgICByaXNjdixkb21haW4gPSA8JnRkb21haW4+OwoKICAgICAgICAgICAgICAgIC8q
CiAgICAgICAgICAgICAgICAqIFRhcmdldCBNUFhZIGNoYW5uZWwgSUQuCiAgICAgICAgICAgICAg
ICAqLwogICAgICAgICAgICAgICAgcmlzY3Ysc2JpLW1weHktY2hhbm5lbC1pZCA9IDwweDI+OwoK
ICAgICAgICAgICAgICAgIHNvdXJjZTAgewogICAgICAgICAgICAgICAgICAgIGNvbXBhdGlibGUg
PQogICAgICAgICAgICAgICAgICAgICAgICAib3BlbnNiaSxycG1pLW1weHktcmVxZndkLW1tIjsK
CiAgICAgICAgICAgICAgICAgICAgLyoKICAgICAgICAgICAgICAgICAgICAqIFNvdXJjZSB1bnRy
dXN0ZWQgZG9tYWluLgogICAgICAgICAgICAgICAgICAgICovCiAgICAgICAgICAgICAgICAgICAg
cmlzY3YsZG9tYWluID0gPCZ1ZG9tYWluPjsKCiAgICAgICAgICAgICAgICAgICAgLyoKICAgICAg
ICAgICAgICAgICAgICAqIFNvdXJjZSBNUFhZIGNoYW5uZWwgSUQuCiAgICAgICAgICAgICAgICAg
ICAgKi8KICAgICAgICAgICAgICAgICAgICByaXNjdixzYmktbXB4eS1jaGFubmVsLWlkID0gPDB4
MT47CiAgICAgICAgICAgICAgICB9Owpzb3VyY2UxIHsKICAgICAgICAgICAgICAgICAgICBjb21w
YXRpYmxlID0KICAgICAgICAgICAgICAgICAgICAgICAgIm9wZW5zYmkscnBtaS1tcHh5LXJlcWZ3
ZC10ZWUiOwoKICAgICAgICAgICAgICAgICAgICAvKgogICAgICAgICAgICAgICAgICAgICogU291
cmNlIHVudHJ1c3RlZCBkb21haW4uCiAgICAgICAgICAgICAgICAgICAgKi8KICAgICAgICAgICAg
ICAgICAgICByaXNjdixkb21haW4gPSA8JnVkb21haW4+OwoKICAgICAgICAgICAgICAgICAgICAv
KgogICAgICAgICAgICAgICAgICAgICogU291cmNlIE1QWFkgY2hhbm5lbCBJRC4KICAgICAgICAg
ICAgICAgICAgICAqLwogICAgICAgICAgICAgICAgICAgIHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwt
aWQgPSA8MHgzPjsKICAgICAgICAgICAgICAgIH07CiAgICAgICAgICAgIH07CiAgICAgICAgfTsK
ICAgIH07CgoKYWJvdmUgaXMgdGhlIERUIG5vZGUgaSB1c2VkIG9mIGNvdXJzZSB5b3UgbmVlZCB0
byBoYXZlIG11bHRpcGxlCmRvbWFpbnMgYXMgd2VsbCwgYW5kIGluIGJvdGggdGhlIGRvbWFpbiB5
b3UgbmVlZCB0byBoYXZlIHJlbGV2YW50CmFwcGxpY2F0aW9ucyBydW5uaW5nLgoKLS0gCm9wZW5z
YmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK

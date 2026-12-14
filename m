Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E58606A31D
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 08:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K4LTgHxT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=tqAQFWOe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pj5GaDrEiZGoc1ocEdmIKO1oU36ry7HxOvH2Ot6jT1U=; b=K4LTgHxT8cFawsJIrqY6i5cR5Y
	0Y9FYHqpLKRK6GNwTBogSqeAf1aLEa/62q8mahkGMInll5FCMNr1MpR8kbJ5K1d4I3hiHROt4YtJl
	boCLJBOcUTWR742PDhYsvFu2bw0xVvBh1OtEvgEyTEnuM0U+OXfNjtfR7aLbQFaFy1wMkE6BOTxHq
	r0GduzXzUpyCiHKAPaPr2CZ8Bccq3TD38Ix3X7LUlL1Y+Y3Bjc46QqSyuaUGtxuc9nuIdlSdMfOPR
	VLkn2gmVWxXsqoGPR6fmmR7aNgm6RMQfkLUAy79SA939cqoNxQmggS5Pw50oAIES7JUSj+aKsKjja
	l8bRMGgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Bw-00000006djp-2fhQ;
	Mon, 14 Dec 2026 08:13:52 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Bu-00000006dih-0Yls
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 08:13:51 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc36889656so12125495e9.0
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 00:13:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236028; cv=none;
        d=google.com; s=arc-20260327;
        b=CtHos2VqVa37k8ujAS7TsYXhE+dWOPmWqnokUswWHDYjZeWv4jvzB54hdowU0IkLnb
         eskDi2fGOYfbjoJ1/2j3lTeZ97QQhUQWlK+3TYLRtJENji7+g0VBUuvsiVWO1E/80wq4
         DHOBvKH+YG017WJZAtzLTI9Fqk3W/YesDxKp2NnTQP+CfiOtTTuqv+bKkvqvcjbF7UZ6
         j7+F5C5AHFiR41p1WAf+7MkSJfc4RRkgbUiVaiwR9Bzu0Fh5/uSJ0sfoe2HwfTujHoKw
         DbP2wUa2d6EMN9AvuDtKqmAIj9jYU6Z9RW8P6QgG3Tn7FLfx3cQsTwzRfbtGzB78yCqQ
         OG/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=730ndnJK1s06Q5AIZA5QCSdtXKy+ps8w5oaNFFERvEc=;
        fh=FEROX9agJQ5AUw5PVpEo6vbnebjjh996My1l4X+q9Ls=;
        b=N+ni4D92lKEzjO9THrjPe8ENPW+Qb8bP2J6VFrnqyvICaXHOqqicTTGJanay/Q0Xq/
         ekROQe048wRavPhjrPOqZmkG0tTtjLvw8v7hs/60MuQ/yaW9iuF4VSK52Imx2m3oT6Uv
         6foo2i1Go/UJW/r4D/XPOYXyI/7hGLKgYYbuzrvJpYQcCnx1ofyilUCgHxRbBhDRdaxX
         wMx6ENTUxTRFT/HGKfT6Hzs/u+PjDytWrQp2Q+Q6YwSZZdB9nkRIuBVt0EYNfMOPNYjU
         jJYN4sc1thh+m0JWCQ0O6eUz4fX76gBmT72PCsGTzr0q0tCr3VvQYoP5G01OWLk52krK
         WdiQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797236028; x=1797840828; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=730ndnJK1s06Q5AIZA5QCSdtXKy+ps8w5oaNFFERvEc=;
        b=tqAQFWOeXrFGrGYDAM65TEkdhEOCFgTKaENTjqkRs3tkbL0Xk356wA6yT0xBKo6gMk
         0y0F62C588iaT0sEKLiDAeYH6nwHzA8HWOt4Ke/Uu5E96QPkszq1AnvZGGMH32wxFskk
         pUd2hUqn3DPoK4NrD6UcR2tjodjjNKTdDmJtPA01Oyz4Nsqho6qcFkWdneZuChR2VY+g
         Y8qtpihuvZMj/L7O6iJ3vVSB7PcKHaB2mk69v4CEEbBUqgGesQcX+xqZ/J5JB2xmu8vD
         3l+sH+gGpVinhnHnK9NCm/+cLIBGCzYPkiCPV8yFEC/bMm4MRw2yhj0LZtPqRrBWgGsV
         maIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236028; x=1797840828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=730ndnJK1s06Q5AIZA5QCSdtXKy+ps8w5oaNFFERvEc=;
        b=xgaGLWZYz345GNF7BSCIA6RBwdOD9+MPm6cvoBl52ShLmrbvPK3cJ3E/87KqaItIU0
         qBfgxfr1TB8uig4ybKRxGcmudysRXiI1itDfzPK06YQtULCndiu69Wr6OGOFVLXSscmV
         9Tce/F8n2LRJb70/Xzg30wLvUKtCZXcKcaayNRlcoQmTJzo4J6GYu6as16jcBfjiUWXk
         CtaLHXMNAgM4BWPQ8OTmr+pnffyboKbKR68TMILc/KtH0CoueDdgGNtkexw0K3bY1EAG
         RvWrkJ4U8HOWKuGxojJP+/ZlscLuLr7ntI+TBIBOqy1BhR35zzPWAhubc8ThVvswR/Fz
         XRGQ==
X-Gm-Message-State: APuU4Z8+pqABqy/sAboBhevhlR8+S4FYQwwW1HkG0T/xPAcKynCpM8RW
	caJb6gEAIefecyuXwCCPUmbCj2qq2pCR+bpbq0iDB22r7ujhn3nTxRRtVJq039w0vmAhwhmPidV
	ciEXSDhB1CHNLjPjfJScJrkvDPUNU64CGriJ+8Zj1fksGW5IETPt4ou4=
X-Gm-Gg: AZFdTZebK+x42xwjY84pMnPSgCYk5prkZy26n0LFVzf+/0oeOjq7s9l5soGArOPNQz5
	3yJK+ltCXaXX6533pidBdQKk4hwr5kFBMcaTEhPTPgNxhER8nAGKPdE4OvUPeA/A6q5f3BsauLy
	yW5yi0eAfBj8i4v9JDzOFVuo/7YCeQ/SBbZU+2fUOYcDQG2is/LuS77qCszvUZftzjL6ExWCJkX
	H/sX/4G+9mM8G//S0PIZqYqd4th6B2N4KdVMXxHScS768HWAagGRKAdohcWyqAkvl5WQuVhONt3
	7ULkORjEZTZLZNlYi4Xbd7uR1Hr6+2aN2SHK/QF3GwsvUqcq2jxJAYcoBePwIC5vxyX4kHbIUAY
	SBNFsLdMZOU2/PqM0NVn2AutFz1MwMSM/Crix0BFFoaNtE8J5YXr1UrQsDk3J00UqCAAEFx/+em
	gwNveRi71ACcymZaJr5Xzn3+WHACkqOt6W6U0YIZ/oEwSar7+kNbumrW3q
X-Received: by 2002:a05:600c:4ecd:b0:4bc:32f0:8102 with SMTP id
 5b1f17b1804b1-4bc368b27bbmr84887295e9.17.1797236027492; Mon, 14 Dec 2026
 00:13:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261104160937.54613-1-ahmedfardi93@gmail.com>
In-Reply-To: <20261104160937.54613-1-ahmedfardi93@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 14 Dec 2026 13:43:33 +0530
X-Gm-Features: Aa3M54qNmuICheClizB5Cm8oQu2fjlUVecxrNIksjpdxk1q7xXUvA9JUYJi3Bbs
Message-ID: <CAAhSdy01iLXaBLOSt7DYpPPVCev1mLxJbm-QqgRUN7Kt4gUztg@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/hsm: spacemit: wait for the PMU to take a
 wakeup request
To: Ahmed Fardi <ahmedfardi93@gmail.com>
Cc: opensbi@lists.infradead.org, Xianbin Zhu <xianbin.zhu@linux.spacemit.com>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001350_198192_E4FF05EC 
X-CRM114-Status: GOOD (  21.23  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBOb3YgNCwgMjAyNiBhdCA5OjM54oCvUE0gQWhtZWQgRmFyZGkgPGFobWVkZmFyZGk5
M0BnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIFBNVSBjbGVhcnMgYSBoYXJ0J3Mgd2FrZXVwIGJp
dCBhYm91dCAxNyB1cyBhZnRlciBpdCBpcyB3cml0dGVuLiBBCj4gc2Vjb25kIHdyaXRlIGJlZm9y
ZSB0aGF0IHJlcGxhY2VzIHRoZSBwZW5kaW5nIHJlcXVlc3QsIHNvIGhhcnRzIHN0YXJ0ZWQKPiBi
YWNrIHRvIGJhY2sgbWF5IG5ldmVyIHdha2UgdXAgKG9uIGEgQlBJLUYzLCBoYXJ0cyA0LTYgc3Rh
eWVkIG9mZikuCj4KPiBQb2xsIGZvciB0aGUgYml0IHRvIGNsZWFyLCB3aXRoIGEgMSBtcyB0aW1l
b3V0Lgo+Cj4gU2lnbmVkLW9mZi1ieTogQWhtZWQgRmFyZGkgPGFobWVkZmFyZGk5M0BnbWFpbC5j
b20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+
CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywK
QW51cAoKCj4gLS0tCj4gVGVzdGVkIG9uIGEgQmFuYW5hIFBpIEJQSS1GMyAoSzEpIHdpdGggT1At
VEVFIHN0YXJ0aW5nIGhhcnRzIDEtNyBiYWNrIHRvCj4gYmFjazogNSBvZiA4IGhhcnRzIGNhbWUg
dXAgYmVmb3JlLCA4IG9mIDggd2l0aCB0aGlzIGNoYW5nZS4gVGhhdCB0ZXN0IHJhbgo+IG9uIE9w
ZW5TQkkgMS44OyB0aGlzIHBhdGNoIGlzIHRoZSBzYW1lIGNoYW5nZSBhcHBsaWVkIHRvIGN1cnJl
bnQgbWFzdGVyLgo+Cj4gIGxpYi91dGlscy9oc20vZmR0X2hzbV9zcGFjZW1pdC5jIHwgMTggKysr
KysrKysrKysrKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRpb25zKCspLCAzIGRl
bGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9oc20vZmR0X2hzbV9zcGFjZW1p
dC5jIGIvbGliL3V0aWxzL2hzbS9mZHRfaHNtX3NwYWNlbWl0LmMKPiBpbmRleCA0Zjc2Yjk5ZS4u
M2NjYjE3ZGIgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL2hzbS9mZHRfaHNtX3NwYWNlbWl0LmMK
PiArKysgYi9saWIvdXRpbHMvaHNtL2ZkdF9oc21fc3BhY2VtaXQuYwo+IEBAIC0xMSw2ICsxMSw3
IEBACj4gICNpbmNsdWRlIDxzYmkvcmlzY3ZfaW8uaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfZXJy
b3IuaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfaHNtLmg+Cj4gKyNpbmNsdWRlIDxzYmkvc2JpX3Rp
bWVyLmg+Cj4gICNpbmNsdWRlIDxzcGFjZW1pdC9jb21tb24uaD4KPiAgI2luY2x1ZGUgPHNwYWNl
bWl0L2sxLmg+Cj4gICNpbmNsdWRlIDxzcGFjZW1pdC9rMy5oPgo+IEBAIC01MywxNSArNTQsMjcg
QEAgc3RhdGljIGlubGluZSB2b2lkIHNwYWNlbWl0X2sxX3NldF9jcHVfcG93ZXIodTMyIGhhcnRp
ZCwgYm9vbCBlbmFibGUpCj4gICAgICAgICB3cml0ZWwodmFsdWUsIGNwdV9pZGxlX2Jhc2UpOwo+
ICB9Cj4KPiAtc3RhdGljIHZvaWQgc3BhY2VtaXRfazFfd2FrZXVwX2NwdSh1MzIgbXBpZHIpCj4g
KyNkZWZpbmUgU1BBQ0VNSVRfSzFfV0FLRVVQX1RJTUVPVVRfVVMgIDEwMDAKPiArCj4gK3N0YXRp
YyBpbnQgc3BhY2VtaXRfazFfd2FrZXVwX2NwdSh1MzIgbXBpZHIpCj4gIHsKPiAgICAgICAgIHVu
c2lnbmVkIGludCAqY3B1X3Jlc2V0X2Jhc2U7Cj4gICAgICAgICB1bnNpZ25lZCBpbnQgY3VyX2hh
cnRpZCA9IGN1cnJlbnRfaGFydGlkKCk7Cj4gKyAgICAgICB1bnNpZ25lZCBpbnQgdXM7Cj4KPiAg
ICAgICAgIGNwdV9yZXNldF9iYXNlID0KPiAgICAgICAgICAgICAgICAgKHVuc2lnbmVkIGludCAq
KSh1bnNpZ25lZCBsb25nKWsxX2NwdV93YWtldXBfcmVnW2N1cl9oYXJ0aWRdOwo+Cj4gICAgICAg
ICB3cml0ZWwoMSA8PCBtcGlkciwgY3B1X3Jlc2V0X2Jhc2UpOwo+ICsKPiArICAgICAgIC8qIFdh
aXQgZm9yIHRoZSBQTVUgdG8gdGFrZSB0aGUgcmVxdWVzdDogYSBuZXcgd3JpdGUgd291bGQgcmVw
bGFjZSBpdCAqLwo+ICsgICAgICAgZm9yICh1cyA9IDA7IHVzIDwgU1BBQ0VNSVRfSzFfV0FLRVVQ
X1RJTUVPVVRfVVM7IHVzKyspIHsKPiArICAgICAgICAgICAgICAgaWYgKCEocmVhZGwoY3B1X3Jl
c2V0X2Jhc2UpICYgKDEgPDwgbXBpZHIpKSkKPiArICAgICAgICAgICAgICAgICAgICAgICByZXR1
cm4gMDsKPiArICAgICAgICAgICAgICAgc2JpX3RpbWVyX3VkZWxheSgxKTsKPiArICAgICAgIH0K
PiArCj4gKyAgICAgICByZXR1cm4gU0JJX0VUSU1FRE9VVDsKPiAgfQo+Cj4gIHN0YXRpYyB2b2lk
IHNwYWNlbWl0X2sxX2Fzc2VydF9jcHUodm9pZCkKPiBAQCAtNzgsOSArOTEsOCBAQCBzdGF0aWMg
dm9pZCBzcGFjZW1pdF9rMV9kZWFzc2VydF9jcHUodW5zaWduZWQgaW50IGhhcnRpZCkKPiAgc3Rh
dGljIGludCBzcGFjZW1pdF9rMV9oYXJ0X3N0YXJ0KHVuc2lnbmVkIGludCBoYXJ0aWQsIHVuc2ln
bmVkIGxvbmcgc2FkZHIpCj4gIHsKPiAgICAgICAgIHNwYWNlbWl0X2sxX2RlYXNzZXJ0X2NwdSho
YXJ0aWQpOwo+IC0gICAgICAgc3BhY2VtaXRfazFfd2FrZXVwX2NwdShoYXJ0aWQpOwo+Cj4gLSAg
ICAgICByZXR1cm4gMDsKPiArICAgICAgIHJldHVybiBzcGFjZW1pdF9rMV93YWtldXBfY3B1KGhh
cnRpZCk7Cj4gIH0KPgo+ICAvKgo+IC0tCj4gMi41My4wCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWls
aW5nIGxpc3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcg
bGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==

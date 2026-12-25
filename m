Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9850D606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 05:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lyGn2I7W;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=THoQHBtx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4jlolwrlSmaob8ddJpNaGs5xZRnYx/sRfdq59HBLJPo=; b=lyGn2I7WxVN4zbwJntobRXvSi3
	rmK56thk8gYZww3XNlNWPVasx2BtggvugmZn6QxVNiXlaLSr5FxaD4ymeTqsF00ln5mXNLaziDllj
	2JBqhem9H7hr+WgRBt+/2Jx2Wytw2HPbbpcDVJ8jHhUGoLzUxkmdHvvHqrCqN93GVYnFhw6jVWuI1
	ReCV6ecpNtxOsMC0fUo5hUn3exBsekOmkGXAa5vV4rPaWveTEiYwkW4ThGdlEPOTgb9S3kA0VZR4o
	L97omuyfjjKnhgMoec3Bcrhj9iM/bKUid1c5eSNdmN6ZwK0R4DWztfFTfFGk9wWZDuZ1mfwHadt38
	cuKM+KGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxYP-0000000G2Jh-0tuZ;
	Fri, 25 Dec 2026 05:09:21 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgxYL-0000000G2JL-3SGY
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 05:09:19 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23820135e9.0
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 21:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798175356; cv=none;
        d=google.com; s=arc-20260327;
        b=N/3s7sycHWhZVR+IdizgBYqWDJzNS9zizPeH+urAsBeqJiEEdxS4dRjUbEcc5H0k/d
         wrngmubrUuWhz0SexxfToDWnWT+gpu3BDQWk6tTYdO38lwUKprMO8S90vbweu4Fy13yC
         H2gd455xY985S6dZvOZPSoA9p3wBUpHG7dxPhzZhhimKjkmUSFEKb5NKYE6G2cn98Wno
         TzTRZoSSlBSC4bOMnRBn6IfV8Tb7k+OMHol21BFjpU2NZzmKaeI012bTeVe6n9LwV/92
         ESxzZzh2NTHX7LlLp2xeXY0ubq+rwxAsenIB5cF9nFKYW5DbJ1VlZY6b0D2Y/fFKTE6e
         nEcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rWculRNa9FfZVvHH+l9Ggru6mcexhVxYUxKQIK2TVyo=;
        fh=+QYfPBxEAejcZZSIT/kU2nEcSMaUESe3TOOA+fBHJIY=;
        b=iv4oF2W+lpKqgElWsZiI8278qBg0EkJz9cv00hVyG8fYoxauiZNkzh5Py5zynAL94V
         OxPfQ7+0VEwZ7Z25qXETiBYHMEO99iXReq5Cir6nBzApMcyJVkw6U1X++2VXLT0s1SR3
         /0hVf3B6fzDShkSkbKuX61aWLxtHluGNftR94HX5e7Mgna4P9RMSRQzpvt8l/GR3MRkf
         i97+a9DIecWwLZGRkIJxmnTso91UWCMUa9f+qyIxSUjGFlfN2W/A84zPVboCzd7asXvJ
         lAA/EKqlCVpDW2g0VQTCbFhVvrV/sjOKpwbrhz/Vys+WRSLCmu4H2yCNpZ6EbKQVtbdM
         BM/A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798175356; x=1798780156; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rWculRNa9FfZVvHH+l9Ggru6mcexhVxYUxKQIK2TVyo=;
        b=THoQHBtxInHK+tVBRS0az207OSlvXq5OF8Xn5LCW5GjH5k2baxj46boS/MDbjRKY/V
         JfdIZIdn+/R/T7Epqm2xwwgyx6PD13IE72fJM/SdeSN1TDuWpfoFqL/QA1wQshNRZzSQ
         aArKHT4NaFIiHk2V/FnRaA2qzZcfMtUqsJQ9m8VU5CnYNyFt0HYf/fe9DyFFY9tk45la
         CPUO5h9vXOBE48Tsgyronvhyk1HHd6wysjd70aA2YgI5U1btqviIlxyHDYgojtxARVsE
         +o4+esMldekU5akEiP8XbEqzYIcBCybd+4n4vQhBbCI+qUWtI74SYPreta7FPT15Ri6y
         /iYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175356; x=1798780156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWculRNa9FfZVvHH+l9Ggru6mcexhVxYUxKQIK2TVyo=;
        b=kr/MQqqF2ZMtRT28SonIBrQi70RWy5qePw3szjQIHL52K6La3IC9LL/pXf28gbOx+Q
         R5wkPB6D5yb+Q3NmpR3tZf6YJZcuBPGZDmnh/IQVWFgyNZq5YccPZTMaHP3Ovy1LzSLG
         peh/0z3n0Ploe59exrqesfPkSCrQ4Re1N2e46xJU+Wc3kU0SsrrxtwftwThif+3y909p
         A7zMGBxvdHNf7j0EejcSvS+8ddGoOegevvpE9NZsE5uvZVlT/UsKROHmnO3X0nsq+kJ7
         1Qpg4jUDBp4ncarDVc/jIfaKiN+YhMs/2Fum6AryS2kBEOifED/9CxSKgpxR8dhOaECe
         IIvQ==
X-Gm-Message-State: AB4q+uEgVM00FYDet3lI8jbd0OZJfgXa9ZbQyC77NUlU3Xgv8nN8KZnF
	ZmgBJaCYaimJ27PGJsgfTJ54o4C+ypNUBLlAsTukaHk8CMqDy28ox6x/sRqWlk93kDSVwRFTNDz
	PF6gj0vWYxbtlA2N4l0M0QE2aMTIfnFDbYH+fgDPZjrcujMm3aGDHIH6Fpw==
X-Gm-Gg: AZFdTZf0ZIZtoXfmqhHFEB/TzToN+u+El6tEmmX7fKzrG8jpRFSSVG5TwUDwPtTnybt
	UijC9WRihpAvWtHenAK9QbP0+N1Q+6fQGZ1A3HFMulK+rjid+3+gGyClN5+m0xCcjOgracB336R
	WNVGZDlR3QC3LbduPWrp6u69K+PmqWsi2e3unOZJj3UJiao1iGSfh08ta6mTmR3yNk4JWGAhb/+
	LzlhwIkRUFmkbva8DjIBg5c7Rpw0lO2sqHSoML1k8CTUzbNXMShhocU1koZ1HYQl8Yp2+/kv/PG
	9oYJ8TTdho18KhohEm+zaf7oTeyJZSvPBjzFJS06jfU7C79U9DiLIHHdhxP0uGlfbJUTLD/lC98
	D4tJpGGntIHkHKEvz/Qpq0zXv3ectkINHfu9/1Mf3kJCsFV/MDFZDBUcTfUs/juy6KCHKw2yXlW
	1CqR+cw1SFuujLGkHz6nRnmY9BMLFtLF0W0/Vaanb3FomfoJjxyj+ryu4cYTK57jVbkPVuIkG+v
	SnS2j+pAYwOemA4lwgdM7vFKQ==
X-Received: by 2002:a05:600c:4ecd:b0:4bd:c862:b807 with SMTP id
 5b1f17b1804b1-4bdcf8ba12emr172500835e9.8.1798175355619; Thu, 24 Dec 2026
 21:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214165436.111932-1-clement.leger@linux.dev>
 <20261214165436.111932-3-clement.leger@linux.dev> <e2a4012d-ca95-40ac-ba50-4d606b57b454@linux.dev>
 <0e6ea8d1-c14a-4f4a-9071-bab3aba357b7@linux.dev>
In-Reply-To: <0e6ea8d1-c14a-4f4a-9071-bab3aba357b7@linux.dev>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 10:39:03 +0530
X-Gm-Features: Aa3M54o88-G7rZ_jgVPWiaJ9tKA5TjNyIM4CnOo4bYriAefouCkKWvddP584DOk
Message-ID: <CAAhSdy3Wr9JpYncC4=B5ihiynqKwwH9HcLEXon944j82boFeDw@mail.gmail.com>
Subject: Re: [PATCH 2/2] lib: sbi: sse: Use interrupted sepc value to restore execution
To: Clement Leger <clement.leger@linux.dev>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_210918_049172_D459E5C0 
X-CRM114-Status: GOOD (  24.67  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMzoyMuKAr0FNIENsZW1lbnQgTGVnZXIgPGNsZW1lbnQu
bGVnZXJAbGludXguZGV2PiB3cm90ZToKPgo+Cj4KPiBPbiAxMi8xNy8yNiAyMjoyOSwgQ2xlbWVu
dCBMZWdlciB3cm90ZToKPiA+Cj4gPgo+ID4gT24gMTIvMTQvMjYgMTc6NTQsIENsw6ltZW50IEzD
qWdlciB3cm90ZToKPiA+PiBUaGUgc3BlYyBhbGxvd3MgdG8gbW9kaWZ5IHRoZSBpbnRlcnJ1cHRl
ZCBTRVBDIHZhbHVlIHNvIHRoYXQgdGhlCj4gPj4gZXhlY3V0aW9uIGNhbiBiZSBkaXZlcnRlZCB0
byBzb21lIG90aGVyIGxvY2F0aW9uLiBDdXJyZW50bHksIHJhdGhlciB0aGFuCj4gPj4gcmVzdG9y
aW5nIG1lcGMgZnJvbSB0aGUgaW50ZXJydXB0ZWQgU0VQQywgaXQgd2FzIHJlc3RvcmVkIGZyb20g
dGhlIFNFUEMKPiA+PiBDU1IgKHdoaWNoIGlzIHdyb25nIG9yIGF0IGxlYXN0IG5vdCBtYXRjaGlu
ZyB0aGUgc3BlYykuIEludGVycnVwdGVkIHNlcGMKPiA+PiBpcyBub3cgc2F2ZWQgdXNpbmcgcmVn
cy0+bWVwYyBhcyB3ZWxsIHdoaWNoIHJlZmxlY3QgdGhlIGNvcnJlY3QKPiA+PiBpbnRlcnJ1cHRp
b24gcG9pbnQuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIgPGNsZW1l
bnQubGVnZXJAbGludXguZGV2Pgo+ID4+IC0tLQo+ID4+ICAgbGliL3NiaS9zYmlfc3NlLmMgfCA0
ICsrLS0KPiA+PiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCj4gPj4KPiA+PiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfc3NlLmMgYi9saWIvc2JpL3Ni
aV9zc2UuYwo+ID4+IGluZGV4IDA0MjIxOGFjLi5kNzBmMmM5YyAxMDA2NDQKPiA+PiAtLS0gYS9s
aWIvc2JpL3NiaV9zc2UuYwo+ID4+ICsrKyBiL2xpYi9zYmkvc2JpX3NzZS5jCj4gPj4gQEAgLTUz
NSw3ICs1MzUsNyBAQCBzdGF0aWMgdm9pZCBzc2VfZXZlbnRfaW5qZWN0KHN0cnVjdCBzYmlfc3Nl
X2V2ZW50ICplLAo+ID4+ICAgICAgIGlfY3R4LT5hNiA9IHJlZ3MtPmE2Owo+ID4+ICAgICAgIGlf
Y3R4LT5hNyA9IHJlZ3MtPmE3Owo+ID4+ICAgICAgIGlfY3R4LT5mbGFncyA9IHNzZV9pbnRlcnJ1
cHRlZF9mbGFncyhyZWdzLT5tc3RhdHVzKTsKPiA+PiAtICAgIGlfY3R4LT5zZXBjID0gY3NyX3Jl
YWQoQ1NSX1NFUEMpOwo+ID4+ICsgICAgaV9jdHgtPnNlcGMgPSByZWdzLT5tZXBjOwo+ID4+ICAg
ICAgIHJlZ3MtPm1zdGF0dXMgJj0gfihNU1RBVFVTX1NQUCB8IFNTVEFUVVNfU1BJRSk7Cj4gPj4g
ICAgICAgaWYgKHJlZ3MtPm1zdGF0dXMgJiBNU1RBVFVTX01QUCkKPiA+PiBAQCAtNTg2LDcgKzU4
Niw3IEBAIHN0YXRpYyB2b2lkIHNzZV9ldmVudF9yZXN1bWUoc3RydWN0IHNiaV9zc2VfZXZlbnQg
KmUsCj4gPj4gICB7Cj4gPj4gICAgICAgc3RydWN0IHNzZV9pbnRlcnJ1cHRlZF9zdGF0ZSAqaV9j
dHggPSAmZS0+YXR0cnMuaW50ZXJydXB0ZWQ7Cj4gPj4gLSAgICByZWdzLT5tZXBjID0gY3NyX3Jl
YWQoQ1NSX1NFUEMpOwo+ID4+ICsgICAgcmVncy0+bWVwYyA9IGlfY3R4LT5zZXBjOwo+ID4+ICAg
ICAgIHJlZ3MtPm1zdGF0dXMgJj0gfk1TVEFUVVNfTVBQOwo+ID4+ICAgICAgIGlmIChyZWdzLT5t
c3RhdHVzICYgTVNUQVRVU19TUFApCj4gPgo+ID4gSGV5IEFudXAsCj4gPgo+ID4gUGxlYXNlIHdh
aXQgYSBiaXQgd2l0aCB0aGlzIG9uZSwgSSBpZGVudGlmaWVkIGEgcG90ZW50aWFsIHJlZ3Jlc3Np
b24gaXQKPiA+IGludHJvZHVjZWQuCj4KPiBJIGNhbiBjb25maXJtIHRoaXMgcGF0Y2ggaXMgd3Jv
bmcuIE15IGludGVycHJldGF0aW9uIG9mIHRoZSBTU0UgU0JJIHNwZWMKPiB3YXMgaW5jb3JyZWN0
LiBJdCBzcGVjaWZpY2FsbHkgbWVudGlvbjoKCkkgYWdyZWUsIHRoaXMgcGF0Y2ggaXMgaW5jb3Jy
ZWN0LgoKPgo+ICJJZiB0aGUgc3VwZXJ2aXNvciBzb2Z0d2FyZSB3aXNoZXMgdG8gcmVzdW1lIGZy
b20gYSBkaWZmZXJlbnQgbG9jYXRpb24sCj4gaXQgY2FuIHVwZGF0ZSB0aGUgZXZlbnQgYXR0cmli
dXRlcyBvZiB0aGUgc29mdHdhcmUgZXZlbnQgYmVmb3JlIGNhbGxpbmcKPiBgc2JpX3NzZV9jb21w
bGV0ZWAuIgo+Cj4gVGhhdCdzIG5vdCBhY2N1cmF0ZSBzaW5jZSBBVFRSX0lOVEVSUlVQVEVEX1NF
UEMgaXNuJ3QgdXNlIGZvciB0aGUgcmVzdW1lCj4gbG9jYXRpb24uIEkgdGhpbmsgdGhlIHNwZWMg
bmVlZHMgdG8gYmUgdXBkYXRlZCBXUlQgdG8gdGhhdCBwb2ludCBhbmQKPiByYXRoZXIgc3RhdGUg
dGhhdCB0aGUgU0VQQyBDU1IgbmVlZHMgdG8gYmUgbW9kaWZpZWQgcmF0aGVyIHRoYW4gdGhlCj4g
aW50ZXJydXB0ZWQgY29udGV4dCBvbmUuCgpZZXMsIHRoaXMgc3RhdGVtZW50IGlzIGluY29ycmVj
dCAvIGluY29uc2lzdGVudCB3aXRoIHRoZSBldmVudCBjb21wbGV0aW9uCnNlcXVlbmNlIGRlc2Ny
aWJlZCBpbiB0aGUgc2VjdGlvbiAiMTcuNi4gU29mdHdhcmUgRXZlbnQgQ29tcGxldGlvbiIuCkl0
IGlzIGdvb2QgdGhhdCB0aGlzIHN0YXRlbWVudCBpcyBvZiBzdWdnZXN0aXZlIG5hdHVyZSBhbmQg
bm90IGEgbWFuZGF0ZQpzbyB3ZSBjYW4gZWFzaWx5IGNvcnJlY3QgaXQuCgpNYXkgc29tZXRoaW5n
IGxpa2UgYmVsb3cgaXMgbW9yZSBhY2N1cmF0ZToKIklmIHRoZSBzdXBlcnZpc29yIHNvZnR3YXJl
IHdpc2hlcyB0byByZXN1bWUgZnJvbSBhIGRpZmZlcmVudCBsb2NhdGlvbiwKaXQgY2FuIHVwZGF0
ZSBgc2VwY2AsIGBzc3RhdHVzYCwgYW5kIGBoc3RhdHVzYCBDU1JzIGJlZm9yZSBjYWxsaW5nCmBz
Ymlfc3NlX2NvbXBsZXRlYC4iCgpQbGVhc2UgY3JlYXRlIEdpdGh1YiBQUiBhZ2FpbnN0IHRoZSBT
Qkkgc3BlYy4KClJlZ2FyZHMsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2Jp
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9vcGVuc2JpCg==

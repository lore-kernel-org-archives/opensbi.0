Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF84606A31D
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 06:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjZ/DdFU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=S/wUiMDX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+5q2wB3EQVfVhoY0QyXbFuE/orcpiA17qgsUNUf+Ln8=; b=gjZ/DdFUWY6UAUkkBj6+99mwNJ
	Unn+z3q5LisRglC/nOTyfxKwdvyM7ia/ruKH4Dkpe99O5groOQtqgWA2RDANGImahdj1R1gGgT/lH
	m695R4dSaOI48+N/hbTcrlUUKpLTB2mXAet6X5ro45YPd6pCOclyWwReEb+UyvpA6IeQ8bCzalUHz
	MtGxwgD1boPHr+u/mzwIt4PhA/FNhrjRCAxakPGkkoodF4OJ8lSqIuGV/A7hyHWynaAqwmeo5Kx3K
	aWB2iXf9DwgjQy1t1hhga+AF07GSDx+wmB6opEHKnzC0zNhtLGGI2/22Qus4GXZj0Qc15z+25HwnW
	orozNwOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiYP-0000000Cird-36SP;
	Wed, 16 Dec 2026 06:31:57 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiYM-0000000CirD-27z0
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 06:31:55 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1216096f8f.0
        for <opensbi@lists.infradead.org>; Tue, 15 Dec 2026 22:31:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797402712; cv=none;
        d=google.com; s=arc-20260327;
        b=Ww211HgFLcTw7IWEsscbLjwXwTVHmX4Qfpr67tie0rZ241f3R+Ytj1huzaUv1IKUm+
         8YjthNAp5+pul/6jRbnmug92aF0eit9PMJammEMrT2i91J5v8ZuzbnKuoKcWEfg6tNqP
         8tZwC/oNe+dLHdgarrMJdTiKRSwT3qRK5Ps62C0rkmgmgDO6RlNdy7Z4aujh0fAewd7O
         SgxPtuq6ZExrsvd7m/kDwUKnZdLau/GFtQx9cuJ6pnVqiUSaR0rLAM3RHDadVRHwGgyT
         mYH27G4wrti37lUcWzgW04dnAlMP8u5uhSevhy06+TduhDEKjeQMJaW6HWmJfpjHeQ1t
         av7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lq383OHv2vwKe8yJqdlUdnWxldqL6xpvPwQCzHvwOus=;
        fh=MaYsuQL4an/GyyryfsuhM1tcrbYQ9JWbh0blzaxj7lI=;
        b=WYRy60YFZOerarqhig/dnS+5SJTNGqyMvIV+vrE5RyRAmnAD0jiSOceA9uduN1xmOu
         dzYAKosZ/ULqv82gmB9VuPwJt8Amb9eKlvgBt5CvJ7kKXrVPnlCKmb9eqpKQ4Ii13hic
         mBezIgigPNPnR3LikCvpi6VJeAWhaIIxjeuN5aE/Kc+80zPC1WGO7+bcDeaRej5l8HEh
         93Pbh+dlAEn5V1zyCup7ty5Vm+VJav62bDiXqk49gqO7VNU8evTp6PSz/IpvHMFwka15
         LkLpDQJDRkCuqqGGGK904UEwmi/5Irjp6DSzVAz/iIsAs8OH5TmF2xBpHkzOKbwAIXM7
         wyXQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797402712; x=1798007512; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lq383OHv2vwKe8yJqdlUdnWxldqL6xpvPwQCzHvwOus=;
        b=S/wUiMDXcfg9CL/HHMM6WZ2a9wLWfB/a4h7rAiaW/bNdwz8mphaG/iEtvC1bqB770F
         2ts12UMQdYKt1KMkgJNR3bKSi7rLCDa/5lJ3MaZNLef+uZBkWeWggVqcswC+fotDB9mM
         Vw56wreO8UvYencv/teGvaacUNTxC3wtN0Fdul0UadnST4yOWhje1YvYZkq0L2hGGvEJ
         6GE3xJKM45JEQFK6kiZrBetalcuEGCQ6EGG9fVzMqRGKd0BEGSlDeTb7aN9OTKeffM11
         VHUhqaX9gbyd87qnUKKh0hZATWHxCqlrxb/PXFhzAEB9acOGojyGIw4Ophifwipi+K6y
         AdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402712; x=1798007512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq383OHv2vwKe8yJqdlUdnWxldqL6xpvPwQCzHvwOus=;
        b=WCzNyU7Ta247hsiIKXcCfuSKK3x1ySV/zZYSb8dCH5Zysle3LM8Jig9LZzvVmXf4X+
         m0miRSm5Ne9U3Mdj+vhPUzwGDWMifkRTDmoFJt188DgW71Dd8vxVTMIaqWN+vpk5jRZb
         ty61yUjZVbullCm0gahordjbHdu6FIriPCxpdscZ9OY1j6U+TZ/hYC0ejAXnEjT2iReH
         z8IJB1HxLWf8foghS3/RbGfe4JBsptGMKZhLqFEQNwkt0ACuKj6UNggWrVLx0ST8BdF3
         gxPlaIjRIkNgoe2Nhp/VpuPempVocsL0yfTWQt/TiUhkXQxctUg7I0C+v/+js0zg8mLT
         oBkA==
X-Forwarded-Encrypted: i=1; AL+hErGZAEZP6nDdZpgIL3EJ+teS0+Y34EMy0n3WLNC3jiRoFeaTi/fQR1JmQK/K4E11zMDn58X2u23N@lists.infradead.org
X-Gm-Message-State: AB4q+uHMoTmcBu5yeB01Azf7V7ChX1Et0336H9y4T3Fqdhks5Ya+w9dp
	nXSbYGRJ8rSSYgAHxElppoWlnMIRnDNsFrmm6kswIsHQm9uLiCOETYsooVHeAU9QFcK+Vy8M5c6
	X1h/9omOWkhes7XYo8Af8t87ZUMUemMHuAd244GwlsQ==
X-Gm-Gg: AZFdTZdXXTUtMWj+IYqHgz9dPLc5vd+8nvoJGsElkf7Ye3IizBLUtbY+NCS0i0YnN3t
	L9dCiak2/Kt0o7ph5p52IOSF0ubsK1FmKaaL/M1LAa2fM3job9WszN/dvmt0JETQT2tch57OeEJ
	E6jxg9Lc/crlQzu3X/PbtHKINgltk/WGgUJSD/3wCSv3q6sP0YHbDfTV+JhXW+YQ1uOPIcs66cp
	vcD2VgRW/goEoey33N6shS8PjyRZoHnIxJ08RBq9drXTfRLA2cyDuCeJud/NIUVhSfXDxk9mo+n
	hakcEQnRZbapH0hzpVHdyk0bU9xg0Ys7vD/KwQfbDNLnTygK+SlUPzQQF8UcAzEdII+L4Pgk3oX
	F2qyaWwgSnqojijy02cc6GK7XNknSH7UBJ8Nvr7ToGKJNFkuH0JtxfKGKPnQH5lne0rIqpoeo0o
	zlQtO/LxKDV/EqFsoQfklas+fIFnhgTAzUwiC0MOkFWkR2PszJeEIWVYAeJ3diqdJhjI2r1FbhA
	gmL5U+0RXDeF58ZLFUJJyZf+w==
X-Received: by 2002:a5d:5d0c:0:b0:4cb:c4a9:d4ba with SMTP id
 ffacd0b85a97d-4ea7a886adfmr2190804f8f.2.1797402712540; Tue, 15 Dec 2026
 22:31:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com> <20261120231119.90214-2-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120231119.90214-2-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 12:01:40 +0530
X-Gm-Features: Aa3M54ojiKR9QJocxzXIlhUL3FzedFHKf65-v1CypUs2SrF09CdZlxOhVssscEk
Message-ID: <CAAhSdy3z6AT53PzvaGPmpJVNyu=ragcEj=BUWfy7pX7TAHn5Fw@mail.gmail.com>
Subject: Re: [PATCH 1/7] lib: sbi: dbtr: check the flags parameter of SETUP_SHMEM
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223154_570394_6D9AB020 
X-CRM114-Status: GOOD (  19.94  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgNDo0MeKAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgU0JJIHNwZWNp
ZmljYXRpb24gZGVmaW5lcyBzYmlfZGVidWdfc2V0X3NobWVtKCkgd2l0aCB0aHJlZQo+IGFyZ3Vt
ZW50czogc2htZW1fcGh5c19sbywgc2htZW1fcGh5c19oaSBhbmQgZmxhZ3MuIFRoZSBmbGFncyBw
YXJhbWV0ZXIKPiBpcyByZXNlcnZlZCBmb3IgZnV0dXJlIHVzZSBhbmQgbXVzdCBiZSB6ZXJvLiBJ
ZiBpdCBpcyBub3QgemVybyB0aGUgY2FsbAo+IG11c3QgZmFpbCB3aXRoIFNCSV9FUlJfSU5WQUxJ
RF9QQVJBTS4KPgo+IFRoZSBlY2FsbCBoYW5kbGVyIHBhc3NlZCBvbmx5IGEwIGFuZCBhMSB0byBz
YmlfZGJ0cl9zZXR1cF9zaG1lbSgpLCBzbwo+IHRoZSB2YWx1ZSBpbiBhMiB3YXMgaWdub3JlZC4g
UGFzcyBhMiBhcyBhIG5ldyBmbGFncyBhcmd1bWVudCBhbmQgcmV0dXJuCj4gU0JJX0VSUl9JTlZB
TElEX1BBUkFNIGlmIGl0IGlzIG5vbi16ZXJvLiBUaGUgY2hlY2sgaXMgZG9uZSBmaXJzdCwgc28g
YQo+IGNhbGwgd2l0aCByZXNlcnZlZCBmbGFncyBkb2VzIG5vdCBjaGFuZ2UgdGhlIHN0YXRlIG9m
IHRoZSBoYXJ0Lgo+Cj4gU2lnbmVkLW9mZi1ieTogSGVpbnJpY2ggU2NodWNoYXJkdCA8aGVpbnJp
Y2guc2NodWNoYXJkdEBjYW5vbmljYWwuY29tPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSBy
aXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4gLS0tCj4gIGluY2x1ZGUvc2JpL3Ni
aV9kYnRyLmggICB8IDMgKystCj4gIGxpYi9zYmkvc2JpX2RidHIuYyAgICAgICB8IDcgKysrKysr
LQo+ICBsaWIvc2JpL3NiaV9lY2FsbF9kYnRyLmMgfCAyICstCj4gIDMgZmlsZXMgY2hhbmdlZCwg
OSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUv
c2JpL3NiaV9kYnRyLmggYi9pbmNsdWRlL3NiaS9zYmlfZGJ0ci5oCj4gaW5kZXggOTA4NzFmMGQu
Ljg2YWYwM2YyIDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvc2JpL3NiaV9kYnRyLmgKPiArKysgYi9p
bmNsdWRlL3NiaS9zYmlfZGJ0ci5oCj4gQEAgLTExNCw3ICsxMTQsOCBAQCBpbnQgc2JpX2RidHJf
aW5pdChzdHJ1Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gsIGJvb2wgY29sZGJvb3QpOwo+ICBpbnQg
c2JpX2RidHJfc3VwcG9ydGVkKHZvaWQpOwo+ICBpbnQgc2JpX2RidHJfc2V0dXBfc2htZW0oY29u
c3Qgc3RydWN0IHNiaV9kb21haW4gKmRvbSwgdW5zaWduZWQgbG9uZyBzbW9kZSwKPiAgICAgICAg
ICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBzaG1lbV9waHlzX2xvLAo+IC0gICAgICAg
ICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIHNobWVtX3BoeXNfaGkpOwo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIHNobWVtX3BoeXNfaGksCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgZmxhZ3MpOwo+ICBpbnQgc2JpX2RidHJfbnVt
X3RyaWcodW5zaWduZWQgbG9uZyB0cmlnX3RkYXRhMSwgdW5zaWduZWQgbG9uZyAqb3V0KTsKPiAg
aW50IHNiaV9kYnRyX3JlYWRfdHJpZyh1bnNpZ25lZCBsb25nIHNtb2RlLAo+ICAgICAgICAgICAg
ICAgICAgICAgICAgdW5zaWduZWQgbG9uZyB0cmlnX2lkeF9iYXNlLCB1bnNpZ25lZCBsb25nIHRy
aWdfY291bnQpOwo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9kYnRyLmMgYi9saWIvc2JpL3Ni
aV9kYnRyLmMKPiBpbmRleCBjOTdlNjI1Zi4uMjEwOGNhOWUgMTAwNjQ0Cj4gLS0tIGEvbGliL3Ni
aS9zYmlfZGJ0ci5jCj4gKysrIGIvbGliL3NiaS9zYmlfZGJ0ci5jCj4gQEAgLTMzNywxMCArMzM3
LDE1IEBAIGludCBzYmlfZGJ0cl9nZXRfdG90YWxfdHJpZ2dlcnModm9pZCkKPgo+ICBpbnQgc2Jp
X2RidHJfc2V0dXBfc2htZW0oY29uc3Qgc3RydWN0IHNiaV9kb21haW4gKmRvbSwgdW5zaWduZWQg
bG9uZyBzbW9kZSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBzaG1l
bV9waHlzX2xvLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIHNobWVt
X3BoeXNfaGkpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgc2htZW1f
cGh5c19oaSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBmbGFncykK
PiAgewo+ICAgICAgICAgc3RydWN0IHNiaV9kYnRyX2hhcnRfdHJpZ2dlcnNfc3RhdGUgKmhhcnRf
c3RhdGU7Cj4KPiArICAgICAgIC8qIFRoZSBmbGFncyBwYXJhbWV0ZXIgaXMgcmVzZXJ2ZWQgZm9y
IGZ1dHVyZSB1c2UgYW5kIG11c3QgYmUgemVybyAqLwo+ICsgICAgICAgaWYgKGZsYWdzKQo+ICsg
ICAgICAgICAgICAgICByZXR1cm4gU0JJX0VSUl9JTlZBTElEX1BBUkFNOwo+ICsKPiAgICAgICAg
IGlmIChkb20gJiYgIXNiaV9kb21haW5faXNfYXNzaWduZWRfaGFydChkb20sIGN1cnJlbnRfaGFy
dGluZGV4KCkpKSB7Cj4gICAgICAgICAgICAgICAgIHNiaV9kcHJpbnRmKCIlczogY2FsbGluZyBo
YXJ0IG5vdCBhc3NpZ25lZCB0byB0aGlzIGRvbWFpblxuIiwKPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBfX2Z1bmNfXyk7Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX2VjYWxsX2RidHIu
YyBiL2xpYi9zYmkvc2JpX2VjYWxsX2RidHIuYwo+IGluZGV4IDQwYTQzN2VlLi43MDRhZjVhNCAx
MDA2NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9lY2FsbF9kYnRyLmMKPiArKysgYi9saWIvc2JpL3Ni
aV9lY2FsbF9kYnRyLmMKPiBAQCAtMjgsNyArMjgsNyBAQCBzdGF0aWMgaW50IHNiaV9lY2FsbF9k
YnRyX2hhbmRsZXIodW5zaWduZWQgbG9uZyBleHRpZCwgdW5zaWduZWQgbG9uZyBmdW5jaWQsCj4g
ICAgICAgICAgICAgICAgIGJyZWFrOwo+ICAgICAgICAgY2FzZSBTQklfRVhUX0RCVFJfU0VUVVBf
U0hNRU06Cj4gICAgICAgICAgICAgICAgIHJldCA9IHNiaV9kYnRyX3NldHVwX3NobWVtKHNiaV9k
b21haW5fdGhpc2hhcnRfcHRyKCksIHNtb2RlLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICByZWdzLT5hMCwgcmVncy0+YTEpOwo+ICsgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICByZWdzLT5hMCwgcmVncy0+YTEsIHJlZ3MtPmEyKTsK
PiAgICAgICAgICAgICAgICAgYnJlYWs7Cj4gICAgICAgICBjYXNlIFNCSV9FWFRfREJUUl9UUklH
R0VSX1JFQUQ6Cj4gICAgICAgICAgICAgICAgIHJldCA9IHNiaV9kYnRyX3JlYWRfdHJpZyhzbW9k
ZSwgcmVncy0+YTAsIHJlZ3MtPmExKTsKPiAtLQo+IDIuNTMuMAo+CgotLSAKb3BlbnNiaSBtYWls
aW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=

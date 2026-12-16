Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD7E606A31D
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 14:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfR9qQnG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=X75eP2z4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=otKA3bW0Jo9g1GiF78Rf6eSbEqtbBnxpUR5L3fwEO0o=; b=jfR9qQnGRO//lan9gSnHhYDNP3
	2guyS7Tw3X8KD/IFD4awRifE+937maBEWyaqVrsJ2RonX6h7jjEegX/uix4E5SOrX0JsJwhgKHm88
	e1WEU4T/tIcwRRA81ndQdYZJgZLX/Tmwq0ULvT0V679PUDDH5966s1LBqNTnNkCwmJ7JMZHww/d9I
	iTH9YWfJtmVLPiGPmWKWYwy8yaV4QC+Zwv+gTfDnE1xGsceC4SjE/1ba9OI/M1aKcnkgj70A7FZab
	n6u6ER0L6BV9Sku09UWunsEc678qYsrJ+TpMOjmQzpoGjZ/ZB/EAeG7mlJ/7nd2vbg34Rjq+dq1P3
	Bri2dKGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqRV-0000000E7K7-30WQ;
	Wed, 16 Dec 2026 14:57:21 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqRR-0000000E7JD-2ZtQ
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 14:57:20 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1612708f8f.2
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 06:57:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797433036; cv=none;
        d=google.com; s=arc-20260327;
        b=qW97cGG+XmNkm24+y5J8jPKMzcjIGAyNrq2LIcoZVuuEx9GneY9oLOHJZFOnZ4y8yL
         sWKSwf4lcslB/rhWys+t18iOPw8aVuKfgzPwxft5GqFMMpx3QmMlfJj1379XRBe+HxP9
         usXn2PUY4goKhJamHxXQfLCzQ1vaswn3o9Pxc/sC/2v5YD3ITjacxHBZ4e1jd+aUj7iX
         pd1XwLj9lQjGEVkRseKW28sf4ErBtGvI8FxyOw4vQUulf1aWC0dVbZgrP6tpnHIY7H+e
         qkomBeO0562ddFfUWiuQMyfVxZIWsH6MXDbhshWDOiei4ze4KSKmphAy/SIvt7I+AFGc
         9rVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1aWre8cbT3zOjWs4zUES7OlOUUXdFK/NT9cZF9AEwtw=;
        fh=CsjHmu0L8Wp7ZFlGqlx7sll+HsfqBT97JNyzzSKK/ZU=;
        b=qEzHzCdRg1s7cFPAo2NGpFfXPyLK7+yWBizBe8YAQePDcnt5OuzbW9fB3VV4WCp1wR
         O4jS9pCRpxV941RUmi7Zf0GnvlaSjakVac7QEkbHb+8GimsGtEzUR9kkRyeYe4dONhH/
         RQp+7zNI2h4ER8bwqoqwe5YiOagZ0tDTDn03a98gzrMwMcXaA8cfD9w5scQ0aK+Bv43f
         XkNMlNlwcOzDQE8a71gXXNOSQ4DJ7sodGwNru5TquswNsi9KBJ0OZfiH5OulQefc7RdY
         LB4Z07BxaBSb8GTclxoqBCtsbBPYGqbXtJ2V+v8wtO/ar08F/5Kw4AAsePE3g6WFSDTF
         vQXw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797433036; x=1798037836; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1aWre8cbT3zOjWs4zUES7OlOUUXdFK/NT9cZF9AEwtw=;
        b=X75eP2z4l96fBmK4z8q147x7HU65ubAtT5POfRRCqQrZfCHi0+AaonQWXqg76PxsvB
         uEiWCHdyBoR9m/oNPJQHyBEa+FhPH1iJlhsb+YcTyz2CD2myBIzr7Ax1JrsVtgIpOtB5
         pZDNa9Pr5oxe5wWQc0Xch4Pt2EceSNYeAOcJ5HgprxsfskBJoAMzLyRnHG0tL7/vxwRY
         fVrD4TC9wSJUcMRB4VopTIci4zAcpv5Y3m5WJtExE/UiHPdv6IgaISDrJqclq6XPVKkx
         3msxBwR+9uRiCPK0+WSUHHHdGuTbTaDSIn6VRLeL9cUdW7BKne6r+JYpzGmf4fYOwAHe
         C8Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433036; x=1798037836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1aWre8cbT3zOjWs4zUES7OlOUUXdFK/NT9cZF9AEwtw=;
        b=V1rii39AngxwM6HrYrKcEiS3RZI2lt4H01qobC06IGxoDV6cx7nL9b6+1talRtFGtJ
         vSvNVZT7/O2nTZUej7XH0tETyesCeralneHcsGx7Ube5UILlaGJ/aKnZvdLLPjzBi+qw
         24aytm0dPnSiGxeG4u36RQpyM8KDrPfrC4brYw9CuaTclAtIdkD/nWCyGXSXBtM8ro1D
         2d8/9HkEG0hcQaQjTEzeA5PALwxUZvQe/HvW6H9VEpws1uOQ6+v84EwJ8YwQhIWc6agF
         jmuf8L/STaS5WAeztd8OOtCgxBwz0pUJn7JWkKPcdIPkwFDHwK4OzkL++7XWwFL7s4Mm
         SRdQ==
X-Forwarded-Encrypted: i=1; AL+hErF883o0ga4bJZgsCD4Ta3uHi5uTsxN+/HFRRAykVLNnvLnP61oVM/6KeLgtdX5QLBDoe1G4t1aV@lists.infradead.org
X-Gm-Message-State: AB4q+uEpe6iddsMrc0wVhIeqX3ce4tRcTFATe27GX6SnPNwaZospsTXb
	/eliTtNZP8cbIBHVmMW1jAmWdvsMoZ3srCuCE+gE+0Xhq/r9fqk8OfDOflTFVksZTXdUhc6zgBZ
	Ho9wsJWhYnU7ckjm8InN+yjegdgmgtO9sESCkWNAE/IKq8fNtFUjC2D0=
X-Gm-Gg: AZFdTZcAh69kB9smk5qsMxZfF6nCuhRLMNfVbLEaJ/THzUC5Dm3jyC7/vIZV6mLO27n
	1Kqwz8a/ZvB2s2TgFUk6/yVpvau+sP7To+F8eZVw9uXhrTCXs7jTRiVeZQzK0Wl45i1IrYkkuJt
	MeTy6gc54A/XcL0S7bw7jjD/do/VROXLnw22M/sxoymP57lUpVLN4ciwxhWDMXBJZgiA0bC+lxI
	d81L25TXfBdXotfRjQpSRTsOXZM+4ViZNK88OekmLv9wLJGlIU4zrmHrDu9CshxAyDmP02dP5hK
	foPI+w05fUysT8qvcg8QTpJwh1Kns13xXgLdGQqPCh4o6fXRFJxtOaglCMGegKzsQWhV5zH4Jev
	081Ms3Yq09Iq2pBPXr95qOC1Fxp5OuCifTg3233p6A9Ic4khVyvQlz0fwhIAti7WBpXDXVnMW+i
	mrOOlc3p3KbP6erYzimDWPwE36dlYNAd/g7jJ++L+Zi8otKkS8BdTQdLDZTEX5j7n77EmcqgKfT
	hjk3r9mYh8V8P6tjtV4aTrMpw==
X-Received: by 2002:a5d:5d0c:0:b0:4cb:c4a9:d4ba with SMTP id
 ffacd0b85a97d-4ea7a886adfmr4888299f8f.2.1797433035513; Wed, 16 Dec 2026
 06:57:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com>
 <20261120231119.90214-4-heinrich.schuchardt@canonical.com>
 <awP13Tc5cpXdRJIy@hu-himchau-blr.qualcomm.com> <8e42c97a-11d1-4ab2-8ecb-3624b56ee944@canonical.com>
In-Reply-To: <8e42c97a-11d1-4ab2-8ecb-3624b56ee944@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 20:27:04 +0530
X-Gm-Features: Aa3M54rsR3xIqDnZezoLH-NR3mOSrEse0wiAXiHrI2wf480do3zEio-XtmABaS4
Message-ID: <CAAhSdy1dS3wTmBKxVUPBROg0kMcjtEr_sg5Y8FZYnT2YFQdGRw@mail.gmail.com>
Subject: Re: [PATCH 3/7] lib: sbi: dbtr: check the whole shared memory range
 in SETUP_SHMEM
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, Atish Patra <atishp@atishpatra.org>, 
	opensbi@lists.infradead.org, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	liutong <liutong@iscas.ac.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065717_975263_8769CEE7 
X-CRM114-Status: GOOD (  27.66  )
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

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMzoxOOKAr1BNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBPbiAxMS8yMy8yNiAw
OToxNCwgSGltYW5zaHUgQ2hhdWhhbiB3cm90ZToKPiA+IE9uIFNhdCwgTm92IDIxLCAyMDI2IGF0
IDEyOjExOjE1QU0gKzAxMDAsIEhlaW5yaWNoIFNjaHVjaGFyZHQgd3JvdGU6Cj4gPj4gVGhlIHNo
YXJlZCBtZW1vcnkgb2YgdGhlIGRlYnVnIHRyaWdnZXIgZXh0ZW5zaW9uIGlzIHRyaWdfbWF4ICog
KFhMRU4gLyAyKQo+ID4+IGJ5dGVzIGxvbmcuIFRoZSBzcGVjaWZpY2F0aW9uIHJlcXVpcmVzIHRo
ZSBTQkkgaW1wbGVtZW50YXRpb24gdG8gY2hlY2sKPiA+PiB0aGF0IHRoZSB3aG9sZSBwaHlzaWNh
bCBtZW1vcnkgcmFuZ2UgaXMgYWNjZXNzaWJsZSBmb3IgdGhlIGNhbGxlciwgc2VlIHRoZQo+ID4+
IGNoYXB0ZXIgb24gdGhlIHNoYXJlZCBtZW1vcnkgcGh5c2ljYWwgYWRkcmVzcyByYW5nZSBwYXJh
bWV0ZXIuCj4gPiAic2VlIHRoZSBjaGFwdGVyLi4uIiBjYW4gYmUgZHJvcHBlZC4gQnV0IEkgYW0g
b2theSB3aXRoIHRoaXMgcmlnaHQgbm93Lgo+ID4KPiA+Pgo+ID4+IHNiaV9kYnRyX3NldHVwX3No
bWVtKCkgb25seSB0ZXN0ZWQgdGhlIGZpcnN0IGFkZHJlc3MuIEEgcmFuZ2UgdGhhdCBzdGFydHMK
PiA+PiBpbiBtZW1vcnkgb2YgUy1tb2RlIGFuZCByZWFjaGVzIGludG8gbWVtb3J5IHByb3RlY3Rl
ZCBieSBQTVAgd2FzCj4gPj4gYWNjZXB0ZWQuIEEgbGF0ZXIgcmVhZCBvZiB0aGUgdHJpZ2dlcnMg
dGhlbiBtYWtlcyBNLW1vZGUgd3JpdGUgaW50byB0aGUKPiA+PiBwcm90ZWN0ZWQgbWVtb3J5LiBB
IHJhbmdlIGF0IHRoZSB0b3Agb2YgdGhlIGFkZHJlc3Mgc3BhY2UgdGhhdCB3cmFwcwo+ID4KPiA+
IFRoaXMgaXMgYSBtYWpvciBnYXAgeW91IHBvaW50ZWQgb3V0IHlldCBtZW50aW9uZWQgaW4gYSBj
YXN1YWwgd2F5LiBUaGFua3MKPiA+IGZvciBmaXhpbmcgdGhpcy4gSSByZXF1ZXN0IHlvdSB0byB0
aHJvdWdobHkgcmV2aWV3IGNvbW1pdCBsb2dzIGFzIHdlbGwuCj4gPgo+ID4+IGFyb3VuZCB3YXMg
YWNjZXB0ZWQgdG9vLgo+ID4+Cj4gPj4gVXNlIHNiaV9kb21haW5fY2hlY2tfYWRkcl9yYW5nZSgp
IHdpdGggdGhlIHNpemUgb2YgdGhlIHNoYXJlZCBtZW1vcnkuIEl0Cj4gPj4gYWxzbyByZWplY3Rz
IGEgcmFuZ2UgdGhhdCB3cmFwcyBhcm91bmQuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBIZWlu
cmljaCBTY2h1Y2hhcmR0IDxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNhbC5jb20+Cj4gPj4g
LS0tCj4gPj4gICBsaWIvc2JpL3NiaV9kYnRyLmMgfCAxNyArKysrKysrKysrKysrKy0tLQo+ID4+
ICAgMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gPj4K
PiA+PiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfZGJ0ci5jIGIvbGliL3NiaS9zYmlfZGJ0ci5j
Cj4gPj4gaW5kZXggNTNmY2IwYTIuLmZhMGU1OTYyIDEwMDY0NAo+ID4+IC0tLSBhL2xpYi9zYmkv
c2JpX2RidHIuYwo+ID4+ICsrKyBiL2xpYi9zYmkvc2JpX2RidHIuYwo+ID4+IEBAIC0zODUsOSAr
Mzg1LDIwIEBAIGludCBzYmlfZGJ0cl9zZXR1cF9zaG1lbShjb25zdCBzdHJ1Y3Qgc2JpX2RvbWFp
biAqZG9tLCB1bnNpZ25lZCBsb25nIHNtb2RlLAo+ID4+ICAgICAgaWYgKHNobWVtX3BoeXNfaGkp
Cj4gPj4gICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMSURfQUREUjsKPiA+Pgo+ID4+IC0g
ICAgaWYgKGRvbSAmJiAhc2JpX2RvbWFpbl9jaGVja19hZGRyKGRvbSwKPiA+PiAtICAgICAgICAg
ICAgICBEQlRSX1NITUVNX01BS0VfUEhZUyhzaG1lbV9waHlzX2hpLCBzaG1lbV9waHlzX2xvKSwg
c21vZGUsCj4gPj4gLSAgICAgICAgICAgICAgU0JJX0RPTUFJTl9SRUFEIHwgU0JJX0RPTUFJTl9X
UklURSkpCj4gPj4gKyAgICAvKgo+ID4+ICsgICAgICogVGhlIHNoYXJlZCBtZW1vcnkgaXMgdHJp
Z19tYXggKiAoWExFTiAvIDIpIGJ5dGVzLiBBbGwgb2YgaXQgaGFzIHRvIGJlCj4gPj4gKyAgICAg
KiByZWFkYWJsZSBhbmQgd3JpdGFibGUgZm9yIHRoZSBjYWxsZXIsIG5vdCBvbmx5IGl0cyBmaXJz
dCBieXRlLAo+ID4+ICsgICAgICogb3RoZXJ3aXNlIGEgcmVhZCBvZiB0aGUgdHJpZ2dlcnMgd291
bGQgd3JpdGUgaW50byBtZW1vcnkgdGhhdCB0aGUKPiA+PiArICAgICAqIGNhbGxlciBjYW5ub3Qg
YWNjZXNzLiBBIHJhbmdlIHRoYXQgd3JhcHMgYXJvdW5kIGlzIHJlamVjdGVkIHRvby4KPiA+PiAr
ICAgICAqLwo+ID4+ICsgICAgaWYgKGRvbSAmJgo+ID4+ICsgICAgICAgICFzYmlfZG9tYWluX2No
ZWNrX2FkZHJfcmFuZ2UoZG9tLAo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgREJUUl9TSE1FTV9NQUtFX1BIWVMoc2htZW1fcGh5c19oaSwKPiA+PiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNobWVtX3Bo
eXNfbG8pLAo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaGFydF9z
dGF0ZS0+dG90YWxfdHJpZ3MgKgo+ID4+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICBzaXplb2YodW5pb24gc2JpX2RidHJfc2htZW1fZW50cnkpLAo+ID4+ICsg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc21vZGUsCj4gPj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBTQklfRE9NQUlOX1JFQUQgfCBTQklfRE9NQUlO
X1dSSVRFKSkKPiA+PiAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfSU5WQUxJRF9BRERSRVNT
Owo+ID4+Cj4gPj4gICAgICBoYXJ0X3N0YXRlLT5zaG1lbS5waHlzX2xvID0gc2htZW1fcGh5c19s
bzsKPiA+IExHVE0KPiA+Cj4gPiBSZXZpZXdlZC1ieTogSGltYW5zaHUgQ2hhdWhhbiA8aGltYW5z
aHUuY2hhdWhhbkBvc3MucXVhbGNvbW0uY29tPgo+Cj4gVGhlIHNhbWUgY2hhbmdlIHdhcyBhbHJl
YWR5IHN1Z2dlc3RlZCBieSBQZW5ncGVuZyBhbmQgcmV2aWV3ZWQgcG9zaXRpdmVseSBpbgo+Cj4g
W1BBVENIXSBsaWI6IHNiaTogZGJ0cjogdmFsaWRhdGUgY29tcGxldGUgc2hhcmVkIG1lbW9yeSBy
YW5nZQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL29wZW5zYmkvQ0ErSHQ4PVpKcmZ3azZEQmsr
RHl0NzE9MnI2Ni1OPVdCYktuQnUrbnBMZWtLVVg0NVNnQG1haWwuZ21haWwuY29tLwo+Cj4gVGhl
IGRpc2N1c3Npb24gd2l0aCBMaXV0b25nIHNlZW1lZCB0byBoYXZlIGVuZGVkIGluIExpdXRvbmcg
YWNjZXB0aW5nCj4gUGVuZ3BlbmcncyBwYXRjaC4KPgo+IEkgd29uZGVyIHdoeSBQZW5ncGVuZydz
IHBhdGNoIHdhcyBub3QgbWVyZ2VkLgoKSSBoYWQgbWlzc2VkIEhpbWFuc2h1J3MgcmV2aWV3ZWQt
Ynkgb24gdGhhdCBwYXRjaCBidXQKaXQgaXMgbm93IG1lcmdlZCB0aGFua3MgZm9yIHJlbWluZGlu
Zy4KClJlZ2FyZHMsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9vcGVuc2JpCg==

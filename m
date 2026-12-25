Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D957606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 04:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GnrEkWU+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dC7Anx7X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rMpANeqC74vX4Mrt1+xRn0R4ayClDdBWaGJiXT67oGc=; b=GnrEkWU+aRGoFhFu26eHud7VxA
	+52NjxEnL63zOs/BHgEqtxxbBvapIdilh6DXLUi8myz1tfiTbR+/MVNXOOMqSwbDMvTlIfzjnhSKW
	WXRRTmipfOt2oL6kQkkxQgV+qTvFEtZG2VQRGa5q3mmml4RAgrgX6xli0Vili/8uOqm4XZuC9CAAu
	m9BliWkW4mARQwH9zx/NG2un6NX+3XUNnU5S5BgivqepPJj47DWvOjdaiyeyu6vQiHFEX9pRv6Iuu
	hHyj/ULJindF9RD/z/ttkYH9sYVhnkjWg0XDGDJg5aSHu8pYN2yTK4lVEiVjzGI9iLokjGLihwUpd
	HsHvlCTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwbu-0000000FxhK-3CiJ;
	Fri, 25 Dec 2026 04:08:54 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwbr-0000000Fxgh-19Md
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 04:08:52 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2052591f8f.2
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 20:08:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171729; cv=none;
        d=google.com; s=arc-20260327;
        b=YO/8inusJSjFiGLDz1WJONZfHjMePyQZcmV/DcwV56SGCcInfyl1uSc0EpW8Lklv6O
         H/iAB+yNlIqwIRscEv8AOVqlIUE52PyVVEm4J1h2sG0CL8zH6lHfAoNX5lc/+4eVY5uu
         lnrrDEp7bJdfNw3b17vG4PFPJQapHmjORYsneSrRAWrYpjCY1Bj7vg4xFi9TSm3Z6Zqz
         jNPBEhxgHH+syk94dc5MaGO3mi0cKQPJ60M6dovZM12WnFujq2tZT8CBuhZ4QBFlmre5
         /7ufibcILG/Im0QBXKsr4men9/NASGsfhoA6bwkvnaAsrW09dzfcnFc67NVytM1B412x
         xMuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8lVe24DB+mTIslGnrQU/pfNoBBynWSObPsZXxE6AOrA=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=OcEOPBdcES8IJXasDIbVK4/z2eJGg2oPcIkIkj8HVmXlax3JOLGKd2KbBgJhof2fu0
         ElI+jT45dbinKU+LD5+xFSaeRTQ0X99+XDPfWg0B9KJ5r/sdcVaDgCxBe4kwuKEmM93E
         HGa/fzB9V5i3KRTD9WIGKFm3ywUkJy4G5etN7YSXgIa/cYYUA/Ed2g/MmGPjIuV/LCeb
         8uEjqsFas/CO6ATvTAMFZkiiEvzZA+jD4zu0tv745P1H2gdMNl3CUbKyQ7duilehxvQH
         2HuY4tb+d6gNzQ4o7iPX5dMSxpeeSBkyf0K9zv276M6M8iBpb4P874Ec30raoiDehafA
         XQJA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798171729; x=1798776529; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8lVe24DB+mTIslGnrQU/pfNoBBynWSObPsZXxE6AOrA=;
        b=dC7Anx7XkJ0X7Cmmwwxt0xNEB8nQdIz6j5byV2alSvvsdBVmKnrlcdT5/OkdVhq5QF
         P8PBirn2sPMGPkExrWrEAp7ne35Cs8zUn352PA0xd7uiNvCTu61epNEWtelpNN4uLsA+
         PrO6mO1PHkaNvugPn86bgugIOUhHTEFMt448Qi7mdv4ho5paZrnVPu3vii7idMVc+Nes
         4RzzBt6OU0E8Rog3xkr76YGizRuPk4pJ0MHdPyR8hRQ+OnW1NTL183bebi1R2+Kt4F45
         I/r4dUQ+ul+V4OA+lKMSmLj5ZKR9n6z1bygkTjoMxUUdMl1//L+/w0ekdZ6qUiz/WGBH
         1Y/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171729; x=1798776529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8lVe24DB+mTIslGnrQU/pfNoBBynWSObPsZXxE6AOrA=;
        b=QBBK1cau8gmrfNnlPGWyjepQfRe39OtvkwLOo10ESJNRMrm5DjgNIrLC4Iy2+74qN7
         ZEfENDN1Z4RCwfWceVi6OZbgZPWpN5SrYGAgB7LWOpjM5QZqQyDQBxf+aM3XAU+XTORT
         ibmScqbW8RzfgzIrCiY6ycIMjOeR5tqKv78h7St5fW4pr3dqHXSoRQ5PhgPBfp/Cuefq
         thceIXzigisaRoxB+qsHIgCh25IxnhWN4xpePDUOJm9v7/0mTHoF3JLOBNJty8Vs+AQs
         ofGGe1NjxoWPkv2wAGBsAsnp9jGgnQj2QRV2dmLzjlqFzYaHK3LJaG7eAZZDC3q1fIsb
         A/NA==
X-Gm-Message-State: AB4q+uGfozwmbccTI2X7GrQwPmjMPGnqdQJigmPtUTIYEzDmr3HeKU3Q
	xoB5zcFOelNdkCmpcT/k/xBP6No5uMnQDwRA1Rstj21pbfftQbm0t4u5on7Ms3BW+zcb3ovlHAk
	ScRHfdH0qxJNURaMLT6ovOdIhA/T0tWO+44t1OJ0cA3kKYjbPYbTbq4o=
X-Gm-Gg: AZFdTZdFHyn604Dz+yor2w0SUIo45rJ/mD3O4bZ9uGUd8pO5ROXH9SfN/i6sWJaIGfO
	pj4PaXQVU18O3PvjV1amG0Sl8mxBCfSwWft/beguzr9/8RY330e2LtlXQsOrh7pcR9lvNM5lAvl
	Z8TCCfcXjGfMgkGNDmuAJ16JcA7Dn19F/39cc0YyPI8xnfQh1X0uwO8mXvmVOvk77bTJ0cSSqdt
	IJip7HTA4npADdwz/RjP6ZXO+5Z6iAIRaq53Jfh6CyY6Mhu7nXIOJe7X67ezGPLePD5KG+bIHXg
	RRFZdpqeWp4Yxy+G2c+vr8DuGDtplIgkJ/jDzwaxE1rTTkkvSNswszLsJUmwhbDFhJgVWThH+C3
	fmfSiGmVLnvQ6xbIGTj+h1uq4ivkwwI/Kw6rhQwmhX7ZfbmFyJyg5U64afkhaJ3rvn5PyGGbJoT
	VfHCgkHReQTFMnVvZRDtElfA8HEH9CXSH/ncIej7tgtBcs4LEwJdHD0UHVBIEqTV5MfRI83pko6
	tE2C3JQTxk1ZMjFhlsMgH5YDA==
X-Received: by 2002:a05:6000:420e:b0:4f1:5058:e5bc with SMTP id
 ffacd0b85a97d-4f15058e850mr6211285f8f.47.1798171728331; Thu, 24 Dec 2026
 20:08:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208002855.4002960-1-samuel.holland@sifive.com> <20261208002855.4002960-2-samuel.holland@sifive.com>
In-Reply-To: <20261208002855.4002960-2-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 09:38:34 +0530
X-Gm-Features: Aa3M54rV9hJkH_MZrCXpw-iEGjaF-7LypeXammy9_zJI-GKVd6ZkZgSo9mCVr80
Message-ID: <CAAhSdy33=5v6RaS8UFwoDdM+Z+9+4Z4D5sMD1m1Z+XUO_8K+8Q@mail.gmail.com>
Subject: Re: [PATCH 1/5] lib: sbi_heap: Read all information with the heap locked
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_200851_358845_3981075C 
X-CRM114-Status: GOOD (  21.83  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA1OjU54oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gc2JpX2Jvb3RfcHJpbnRfZ2VuZXJhbCgpIGlz
IGNhbGxlZCBhZnRlciB3YWtlX2NvbGRib290X2hhcnRzKCksIHNvIGl0Cj4gcnVucyBpbiBhIG11
bHRpLXRocmVhZGVkIGNvbnRleHQuIFNpbmNlIGhwY3RybC0+cmVzdiBjYW4gYmUgbW9kaWZpZWQg
YnkKPiBhbGxvY19ub2RlcygpIGR1cmluZyBhbiBhbGxvY2F0aW9uLCBib3RoIHNiaV9oZWFwX3Vz
ZWRfc3BhY2VfZnJvbSgpIGFuZAo+IHNiaV9oZWFwX3Jlc2VydmVkX3NwYWNlX2Zyb20oKSBoYXZl
IGEgcG90ZW50aWFsIGRhdGEgcmFjZS4KPgo+IFNpbmNlIGFsbCBvZiB0aGUgaW5mb3JtYXRpb24g
Z2F0aGVyaW5nIGZ1bmN0aW9ucyBhcmUgY2FsbGVkIHRvZ2V0aGVyLCB3ZQo+IGNhbiBhdm9pZCBh
ZGRpdGlvbmFsIGxvY2tpbmcgb3ZlcmhlYWQgYnkgcmV0dXJuaW5nIGFsbCBmb3VyIG1ldHJpY3Mg
ZnJvbQo+IG9uZSBmdW5jdGlvbi4KPgo+IEZpeGVzOiA4ZGNkMTQ0OGU3MWYgKCJsaWI6IHNiaV9o
ZWFwOiBBbGxvY2F0ZSBsaXN0IG5vZGVzIGR5bmFtaWNhbGx5IikKPiBTaWduZWQtb2ZmLWJ5OiBT
YW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdl
ZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRj
aCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPgo+ICBp
bmNsdWRlL3NiaS9zYmlfaGVhcC5oIHwgMzMgKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tCj4gIGxpYi9zYmkvc2JpX2hlYXAuYyAgICAgfCAyNiArKysrKysrKysrLS0tLS0tLS0tLS0t
LS0tLQo+ICBsaWIvc2JpL3NiaV9pbml0LmMgICAgIHwgMTAgKysrKysrLS0tLQo+ICAzIGZpbGVz
IGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyksIDQzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2luY2x1ZGUvc2JpL3NiaV9oZWFwLmggYi9pbmNsdWRlL3NiaS9zYmlfaGVhcC5oCj4gaW5k
ZXggYTRiM2YwYzYuLmRkOWVkNTE0IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvc2JpL3NiaV9oZWFw
LmgKPiArKysgYi9pbmNsdWRlL3NiaS9zYmlfaGVhcC5oCj4gQEAgLTE1LDYgKzE1LDE0IEBACj4g
IC8qIE9wYXF1ZSBkZWNsYXJhdGlvbiBvZiBoZWFwIGNvbnRyb2wgc3RydWN0ICovCj4gIHN0cnVj
dCBzYmlfaGVhcF9jb250cm9sOwo+Cj4gKy8qKiBBIHNuYXBzaG90IG9mIGluZm9ybWF0aW9uIGFi
b3V0IGEgaGVhcCdzIHNpemUgYW5kIHVzYWdlICovCj4gK3N0cnVjdCBzYmlfaGVhcF9pbmZvIHsK
PiArICAgICAgIHVuc2lnbmVkIGxvbmcgc2l6ZTsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcgcmVz
djsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcgdXNlZDsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcg
ZnJlZTsKPiArfTsKPiArCj4gIC8qIEdsb2JhbCBoZWFwIGNvbnRyb2wgc3RydWN0dXJlICovCj4g
IGV4dGVybiBzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCBnbG9iYWxfaHBjdHJsOwo+Cj4gQEAgLTY4
LDI5ICs3Niw4IEBAIHN0YXRpYyBpbmxpbmUgdm9pZCBzYmlfZnJlZSh2b2lkICpwdHIpCj4gICAg
ICAgICByZXR1cm4gc2JpX2ZyZWVfZnJvbSgmZ2xvYmFsX2hwY3RybCwgcHRyKTsKPiAgfQo+Cj4g
LS8qKiBBbW91bnQgKGluIGJ5dGVzKSBvZiBmcmVlIHNwYWNlIGluIHRoZSBoZWFwIGFyZWEgKi8K
PiAtdW5zaWduZWQgbG9uZyBzYmlfaGVhcF9mcmVlX3NwYWNlX2Zyb20oc3RydWN0IHNiaV9oZWFw
X2NvbnRyb2wgKmhwY3RybCk7Cj4gLQo+IC1zdGF0aWMgaW5saW5lIHVuc2lnbmVkIGxvbmcgc2Jp
X2hlYXBfZnJlZV9zcGFjZSh2b2lkKQo+IC17Cj4gLSAgICAgICByZXR1cm4gc2JpX2hlYXBfZnJl
ZV9zcGFjZV9mcm9tKCZnbG9iYWxfaHBjdHJsKTsKPiAtfQo+IC0KPiAtLyoqIEFtb3VudCAoaW4g
Ynl0ZXMpIG9mIHVzZWQgc3BhY2UgaW4gdGhlIGhlYXAgYXJlYSAqLwo+IC11bnNpZ25lZCBsb25n
IHNiaV9oZWFwX3VzZWRfc3BhY2VfZnJvbShzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCAqaHBjdHJs
KTsKPiAtCj4gLXN0YXRpYyBpbmxpbmUgdW5zaWduZWQgbG9uZyBzYmlfaGVhcF91c2VkX3NwYWNl
KHZvaWQpCj4gLXsKPiAtICAgICAgIHJldHVybiBzYmlfaGVhcF91c2VkX3NwYWNlX2Zyb20oJmds
b2JhbF9ocGN0cmwpOwo+IC19Cj4gLQo+IC0vKiogQW1vdW50IChpbiBieXRlcykgb2YgcmVzZXJ2
ZWQgc3BhY2UgaW4gdGhlIGhlYXAgYXJlYSAqLwo+IC11bnNpZ25lZCBsb25nIHNiaV9oZWFwX3Jl
c2VydmVkX3NwYWNlX2Zyb20oc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKmhwY3RybCk7Cj4gLQo+
IC1zdGF0aWMgaW5saW5lIHVuc2lnbmVkIGxvbmcgc2JpX2hlYXBfcmVzZXJ2ZWRfc3BhY2Uodm9p
ZCkKPiAtewo+IC0gICAgICAgcmV0dXJuIHNiaV9oZWFwX3Jlc2VydmVkX3NwYWNlX2Zyb20oJmds
b2JhbF9ocGN0cmwpOwo+IC19Cj4gKy8qKiBHZXQgc2l6ZSBhbmQgdXNhZ2UgaW5mb3JtYXRpb24g
Zm9yIGEgZ2l2ZW4gaGVhcCBhcmVhICovCj4gK3ZvaWQgc2JpX2hlYXBfZ2V0X2luZm8oc3RydWN0
IHNiaV9oZWFwX2NvbnRyb2wgKmhwY3RybCwgc3RydWN0IHNiaV9oZWFwX2luZm8gKmluZm8pOwo+
Cj4gIC8qKiBJbml0aWFsaXplIGhlYXAgYXJlYSAqLwo+ICBpbnQgc2JpX2hlYXBfaW5pdChzdHJ1
Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gpOwo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9oZWFw
LmMgYi9saWIvc2JpL3NiaV9oZWFwLmMKPiBpbmRleCBjZGExMjRhNC4uZGE1OTZjZTQgMTAwNjQ0
Cj4gLS0tIGEvbGliL3NiaS9zYmlfaGVhcC5jCj4gKysrIGIvbGliL3NiaS9zYmlfaGVhcC5jCj4g
QEAgLTIxNywyOSArMjE3LDIzIEBAIHZvaWQgc2JpX2ZyZWVfZnJvbShzdHJ1Y3Qgc2JpX2hlYXBf
Y29udHJvbCAqaHBjdHJsLCB2b2lkICpwdHIpCj4gICAgICAgICBzcGluX3VubG9jaygmaHBjdHJs
LT5sb2NrKTsKPiAgfQo+Cj4gLXVuc2lnbmVkIGxvbmcgc2JpX2hlYXBfZnJlZV9zcGFjZV9mcm9t
KHN0cnVjdCBzYmlfaGVhcF9jb250cm9sICpocGN0cmwpCj4gK3ZvaWQgc2JpX2hlYXBfZ2V0X2lu
Zm8oc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKmhwY3RybCwgc3RydWN0IHNiaV9oZWFwX2luZm8g
KmluZm8pCj4gKyAgICAgICBNVVNUX05PVF9IT0xEKCZocGN0cmwtPmxvY2spCj4gIHsKPiArICAg
ICAgIHVuc2lnbmVkIGxvbmcgZnJlZSA9IDA7Cj4gICAgICAgICBzdHJ1Y3QgaGVhcF9ub2RlICpu
Owo+IC0gICAgICAgdW5zaWduZWQgbG9uZyByZXQgPSAwOwo+Cj4gICAgICAgICBzcGluX2xvY2so
JmhwY3RybC0+bG9jayk7Cj4gLSAgICAgICBzYmlfbGlzdF9mb3JfZWFjaF9lbnRyeShuLCAmaHBj
dHJsLT5mcmVlX3NwYWNlX2xpc3QsIGhlYWQpCj4gLSAgICAgICAgICAgICAgIHJldCArPSBuLT5z
aXplOwo+IC0gICAgICAgc3Bpbl91bmxvY2soJmhwY3RybC0+bG9jayk7Cj4KPiAtICAgICAgIHJl
dHVybiByZXQ7Cj4gLX0KPiArICAgICAgIHNiaV9saXN0X2Zvcl9lYWNoX2VudHJ5KG4sICZocGN0
cmwtPmZyZWVfc3BhY2VfbGlzdCwgaGVhZCkKPiArICAgICAgICAgICAgICAgZnJlZSArPSBuLT5z
aXplOwo+Cj4gLXVuc2lnbmVkIGxvbmcgc2JpX2hlYXBfdXNlZF9zcGFjZV9mcm9tKHN0cnVjdCBz
YmlfaGVhcF9jb250cm9sICpocGN0cmwpCj4gLSAgICAgICBOT19USFJFQURfU0FGRVRZX0FOQUxZ
U0lTCj4gLXsKPiAtICAgICAgIHJldHVybiBocGN0cmwtPnNpemUgLSBocGN0cmwtPnJlc3YgLSBz
YmlfaGVhcF9mcmVlX3NwYWNlKCk7Cj4gLX0KPiArICAgICAgIGluZm8tPnNpemUgPSBocGN0cmwt
PnNpemU7Cj4gKyAgICAgICBpbmZvLT5yZXN2ID0gaHBjdHJsLT5yZXN2Owo+ICsgICAgICAgaW5m
by0+dXNlZCA9IGhwY3RybC0+c2l6ZSAtIGhwY3RybC0+cmVzdiAtIGZyZWU7Cj4gKyAgICAgICBp
bmZvLT5mcmVlID0gZnJlZTsKPgo+IC11bnNpZ25lZCBsb25nIHNiaV9oZWFwX3Jlc2VydmVkX3Nw
YWNlX2Zyb20oc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKmhwY3RybCkKPiAtICAgICAgIE5PX1RI
UkVBRF9TQUZFVFlfQU5BTFlTSVMKPiAtewo+IC0gICAgICAgcmV0dXJuIGhwY3RybC0+cmVzdjsK
PiArICAgICAgIHNwaW5fdW5sb2NrKCZocGN0cmwtPmxvY2spOwo+ICB9Cj4KPiAgaW50IHNiaV9o
ZWFwX2luaXRfbmV3KHN0cnVjdCBzYmlfaGVhcF9jb250cm9sICpocGN0cmwsIHVuc2lnbmVkIGxv
bmcgYmFzZSwKPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfaW5pdC5jIGIvbGliL3NiaS9zYmlf
aW5pdC5jCj4gaW5kZXggMTZkZDc5ZDcuLjUyODFkM2NhIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkv
c2JpX2luaXQuYwo+ICsrKyBiL2xpYi9zYmkvc2JpX2luaXQuYwo+IEBAIC04MSw2ICs4MSw3IEBA
IHN0YXRpYyB2b2lkIHNiaV9ib290X3ByaW50X2dlbmVyYWwoc3RydWN0IHNiaV9zY3JhdGNoICpz
Y3JhdGNoKQo+ICAgICAgICAgY29uc3Qgc3RydWN0IHNiaV9zeXN0ZW1fc3VzcGVuZF9kZXZpY2Ug
KnN1c3BfZGV2Owo+ICAgICAgICAgY29uc3Qgc3RydWN0IHNiaV9jcHBjX2RldmljZSAqY3BwY19k
ZXY7Cj4gICAgICAgICBjb25zdCBzdHJ1Y3Qgc2JpX3BsYXRmb3JtICpwbGF0ID0gc2JpX3BsYXRm
b3JtX3B0cihzY3JhdGNoKTsKPiArICAgICAgIHN0cnVjdCBzYmlfaGVhcF9pbmZvIGhlYXBfaW5m
bzsKPgo+ICAgICAgICAgaWYgKHNjcmF0Y2gtPm9wdGlvbnMgJiBTQklfU0NSQVRDSF9OT19CT09U
X1BSSU5UUykKPiAgICAgICAgICAgICAgICAgcmV0dXJuOwo+IEBAIC0xMzEsMTIgKzEzMiwxMyBA
QCBzdGF0aWMgdm9pZCBzYmlfYm9vdF9wcmludF9nZW5lcmFsKHN0cnVjdCBzYmlfc2NyYXRjaCAq
c2NyYXRjaCkKPiAgICAgICAgIHNiaV9wcmludGYoIkZpcm13YXJlIFJXIFNpemUgICAgICAgICAg
ICA6ICVkIEtCXG4iLAo+ICAgICAgICAgICAgICAgICAgICAodTMyKSgoc2NyYXRjaC0+Zndfc2l6
ZSAtIHNjcmF0Y2gtPmZ3X3J3X29mZnNldCkgLyAxMDI0KSk7Cj4gICAgICAgICBzYmlfcHJpbnRm
KCJGaXJtd2FyZSBIZWFwIE9mZnNldCAgICAgICAgOiAweCVseFxuIiwgc2NyYXRjaC0+ZndfaGVh
cF9vZmZzZXQpOwo+ICsgICAgICAgc2JpX2hlYXBfZ2V0X2luZm8oJmdsb2JhbF9ocGN0cmwsICZo
ZWFwX2luZm8pOwo+ICAgICAgICAgc2JpX3ByaW50ZigiRmlybXdhcmUgSGVhcCBTaXplICAgICAg
ICAgIDogIgo+ICAgICAgICAgICAgICAgICAgICAiJWQgS0IgKHRvdGFsKSwgJWQgS0IgKHJlc2Vy
dmVkKSwgJWQgS0IgKHVzZWQpLCAlZCBLQiAoZnJlZSlcbiIsCj4gLSAgICAgICAgICAgICAgICAg
ICh1MzIpKHNjcmF0Y2gtPmZ3X2hlYXBfc2l6ZSAvIDEwMjQpLAo+IC0gICAgICAgICAgICAgICAg
ICAodTMyKShzYmlfaGVhcF9yZXNlcnZlZF9zcGFjZSgpIC8gMTAyNCksCj4gLSAgICAgICAgICAg
ICAgICAgICh1MzIpKHNiaV9oZWFwX3VzZWRfc3BhY2UoKSAvIDEwMjQpLAo+IC0gICAgICAgICAg
ICAgICAgICAodTMyKShzYmlfaGVhcF9mcmVlX3NwYWNlKCkgLyAxMDI0KSk7Cj4gKyAgICAgICAg
ICAgICAgICAgICh1MzIpKGhlYXBfaW5mby5zaXplIC8gMTAyNCksCj4gKyAgICAgICAgICAgICAg
ICAgICh1MzIpKGhlYXBfaW5mby5yZXN2IC8gMTAyNCksCj4gKyAgICAgICAgICAgICAgICAgICh1
MzIpKGhlYXBfaW5mby51c2VkIC8gMTAyNCksCj4gKyAgICAgICAgICAgICAgICAgICh1MzIpKGhl
YXBfaW5mby5mcmVlIC8gMTAyNCkpOwo+ICAgICAgICAgc2JpX3ByaW50ZigiRmlybXdhcmUgU2Ny
YXRjaCBTaXplICAgICAgIDogIgo+ICAgICAgICAgICAgICAgICAgICAiJWQgQiAodG90YWwpLCAl
ZCBCICh1c2VkKSwgJWQgQiAoZnJlZSlcbiIsCj4gICAgICAgICAgICAgICAgICAgIFNCSV9TQ1JB
VENIX1NJWkUsCj4gLS0KPiAyLjU2LjEKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+
IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5z
YmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL29wZW5zYmkK

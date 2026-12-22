Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED97606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kSp1Iols;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rYJ/nt/B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JlBZUCq8wlTXR2TpQV9qgBjgvEdrFhTweUFwQ4x6aAw=; b=kSp1Iols2OHLScqgwXGj5i3lUN
	nlKGoHW0l2y/4tRd1o7gjajg6fi+8bCCKQfVLQRyI+WC7/GUpyzBQivvaj5PHthXtY06HHhJ6F0+A
	X04t2g09u3difh3KuliqNpk/Xt2wE9IODoixHpMIi/9bt1e0NqYxPxrBtZWRMYJqUpCp7l+Fksrb0
	iSCf+bWdBJ7Paq5CF/5YF2mqp9Z4KX1O/7BREcAEhiCTNg44AZ3GneSxMaLBo4Tj+DgCM8JcMWQyv
	43VAseG0q6cB+gElB1F7w76fM3Py78Ve2TpsNcUKn9s5y88gCJywWQ4Ew+HoNFmgIY/TRgLHibdyh
	wFLZBSyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfroq-00000009hG0-2je1;
	Tue, 22 Dec 2026 04:49:48 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfroo-00000009hE9-08mw
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:49:47 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so96958f8f.1
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:49:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914984; cv=none;
        d=google.com; s=arc-20260327;
        b=HJAF59jCsM5rZy9ZJ+2lpwbNyFeP0VCN6zDWKgCjWsVYaNoHLt9PCC2J+vfVrf52CZ
         my7C/WrMN/AWWMqK/wIX7C89zHj3X55RZpFMHgYV+od/+TWmjU0wneAKt20ZFh7PcH1C
         5zo7HZpUMmoYOhwvLTDzay/+PA6GZSXZ2+B8kvCq2g8YbPaCGTXH++MajyCfltnoiyRO
         0R9357O1Dwq0OHDkc6v0DCIMAe9LE0Zaz6Qfjt4smwCwSP9peertoKDb7o6G1QxjOuBH
         uCyGsvyBccBgW7NRG071Kx923JKIKQ3SItE5diWecNHd7RUO81xTqZhvRdvEe1ayjXxU
         /STA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wyi0a9BLzkFINj1lWMTWVCN+eMM5soLMkG5pdoZFcIQ=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=E3iSt7iVBl/96Lk0qcZ9zDZ39e9oeui21t4AzI8RFks5ky2fVRv/2FMwNs8PZ48lHx
         UYwIN+uBWu6nqhhPZY9U2PvE/5ZHFwNc2aC00Nh0tN72QUEJyFWbyGaESM5MhqwM9cjD
         8VObd2vjXlxwhT/tka7jKMPku65xuBtRlnhNx2CV6lXukJDFJivZLGWP0ylLIdsPApJA
         xJqVJRF1KlyfX7U3SFCRVksSmOznJ0fI0PcujYB4rBs2gOHQXgsrbpu2ksxrz0RRHSTZ
         HKqUphvFwmspDgtUY7gH3Wt4pY1GgLidtcY0lFFZdaUZTnr8ocxLKKrtst6zltRXAO5H
         hDBQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797914984; x=1798519784; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wyi0a9BLzkFINj1lWMTWVCN+eMM5soLMkG5pdoZFcIQ=;
        b=rYJ/nt/B0J1noM4NANCJU/Pcr06aTpWSMt2IbhIOwKbldqxk15RrpYgbtkttriDty1
         6FTpAM11l1cVz98MQkO2coUE7cko1ov4ELFqVXasiVodSHn9KUPg7QiOTiwOu3NQuPlW
         NgD+GvSuicHhVfGI89G2Ap9XXHIwbAnR4i8MAZHXZBlRl2gUk6z7lJDiaDAYSiiABtBd
         4A5TWx4enUYkNtpeJYAPYHL3nz5ZPeNGG9L4YGu/znTa28pNzH0sQeJvynDI5YKEngxr
         WbG7p6/Sop0NT/wfNTm9Nsw3mbQhcy3l1Bbkub/wADyd9xcoojWUntwDxhXlDFyU1vbO
         o97w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914984; x=1798519784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyi0a9BLzkFINj1lWMTWVCN+eMM5soLMkG5pdoZFcIQ=;
        b=sbjToBy/iuHFG42CqwC8J7juLOHgss4HzduFuDZ/HlXxag9znWCwBQuW1ll0MkR9Sb
         F6J5mu8eLapmMVsmjwnzqR4JYtmGcOdZhYuNSRo8vzdjwIVRyxPZ5HrWKnbnqQO++VJZ
         1vGsRCOvrbiSmUTEOdvOY0p1njQKW8XkYsgLuBZvI+eoKCGZkqZninaRJH843fUM9yv/
         PaP4rU/cKT/VH1EEfM88xnvijXNccNMtVF5qTZCBsrI21/MrFoc81aLFYQLZIpm2pdRZ
         9NzOhJqyA/v7N1Pg1daLHsrCIV+yuuIPjPGP9uDuC4agAW51zu6QUj75oUZiv6I9Qie0
         gnTA==
X-Gm-Message-State: AB4q+uFCii7Y4eKK2nVj+Dv0XVtyghzASpoDQJ3w9bgx8SbcwdGDAORw
	A7vSUwR1++IS7aHCzDHEnteL2C1Mhos/GRG+fxe7FLTEMjdiwifhtQxEVwHIH+Twf+Gnfa8PlVC
	xyp0cp52+L6iaXslNeX6B2GcrR5VarbVR7oMefjlMsg==
X-Gm-Gg: AZFdTZfDRQryLotzsoWqpDtp3tdCu6KTw9FL61AP3cDHIWP49teFQpXXwYAGLdbjIGN
	h9eYHBJ6/TcwegvmgEi2GVu22J7r58JIwjWdJeeurdONLRtQ4M4EbV0AxRrOUFuhh9t6+5uiUTm
	3D3k/tsaCvWDZwmxRq5KNKkEUyGH384dRH+18rzey6wYubz6Sd3Cpsm2jglUtuV+jQpaCQld4FF
	YUevmXoeyZXA2MVBYhNzAxNEoe5L15eamLc2UPSWfQle/2Yuk9XlUyE1ysqKtCZo9+SGMp390Ch
	Ayq/hQGZpr1vewvew/pE3kscsGY1f6ycJaX3PpyD+r7XpsXldQ2fEnD153+CY9caNZvQxnOJHtg
	xDlHF67gFvnaSNdAFxLefw5j57Vlx6wqjdC6usAZbxBEWRo+1lQbGCB9fRsrHqNekiWjk9nN1QI
	SvrNzSjk+hQNCNFZ8PJGE1pQz8rBs5F8yywKAfAycHkPkQks5Mq9ES1h4usUKsp+sG1ck8wjD3/
	yT1Qg==
X-Received: by 2002:a05:6000:240c:b0:4ef:fae8:75cb with SMTP id
 ffacd0b85a97d-4f00e0e0c6bmr1123380f8f.47.1797914984452; Mon, 21 Dec 2026
 20:49:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com> <20261217162749.1391158-3-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261217162749.1391158-3-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:19:32 +0530
X-Gm-Features: Aa3M54qY7B9dV_Boq41XII5Atb65arxfrIMOfWnmsnvf_yBxJOGzXvV2G7y5t00
Message-ID: <CAAhSdy2CMKCc78FvyZOEJvY1M0eJdRAwLocXD1UMmwnLQWrtSQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] Makefile: Use -Og instead of -O0 for DEBUG builds
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204946_104054_145F55CD 
X-CRM114-Status: GOOD (  18.70  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgOTo1OOKAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gRHVlIHRvIHRoZSBsaW1pdCBvbiB0aGUg
c3RhY2sgZnJhbWUgc2l6ZSBvZiAxMDI0LCB0aGUKPiAtTzAgb3B0aW1pemF0aW9uIGxldmVsIGNh
dXNlcyBzdGFjayBmcmFtZXMgZm9yIGZldyBmdW5jdGlvbnMKPiB0byBleGNlZWQgdGhpcyBsaW1p
dCBjYXVzaW5nIGJ1aWxkIGZhaWx1cmUgd2l0aCBERUJVRz0xLgo+Cj4gVGhpcyBpcyBpbXBvcnRh
bnQgZm9yIGRlYnVnZ2luZyB3aXRoIGdkYiB3aGVyZSB3aXRob3V0IHRoZXNlCj4gdGhlIGNvbXBp
bGVyIGNhbiBvcHRpbXplIHRoZSB2YXJpYWJsZXMgYW5kIGRvZXMgbm90IHNob3cKPiB0aGUgdmFs
dWVzIGZvciB2YXJpYWJsZXMuCj4KPiBDaGFuZ2UgdGhlIGxldmVsIHRvIC1PZyB3aGljaCB3aGVu
IG9wdGltaXplcyB0bwo+IGFuIGV4dGVudCBhbmQgbm90IGxldCBzdGFjayBmcmFtZSB0byBleGNl
ZWQgdGhlCj4gbGltaXQgYW5kIGFsc28gcHJlc2VydmVzIHRoZSB2YXJpYWJsZXMgdmFsdWVzIGZy
b20KPiBvcHRpbWl6YXRpb24gZHVyaW5nIGRlYnVnZ2luZy4KPgo+IEZpeGVzOiBkYTM1NGZlZjk2
ZDggKCJNYWtlZmlsZTogRW5hYmxlIHdhcm5pbmdzIGZvciBleGNlc3NpdmUgc3RhY2sgdXNhZ2Ui
KQo+IFNpZ25lZC1vZmYtYnk6IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFrQG9zcy5xdWFsY29t
bS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5v
cmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5r
cywKQW51cAoKCj4gLS0tCj4gIE1ha2VmaWxlIHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBp
bnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKPgo+IGRpZmYgLS1naXQgYS9NYWtlZmlsZSBiL01h
a2VmaWxlCj4gaW5kZXggMmM1YTZmM2MuLjdjZDBkNTdhIDEwMDY0NAo+IC0tLSBhL01ha2VmaWxl
Cj4gKysrIGIvTWFrZWZpbGUKPiBAQCAtNDU4LDcgKzQ1OCw3IEBAIE1FUkdFRkxBR1MgICs9ICAg
ICAgLW0gZWxmJChQTEFURk9STV9SSVNDVl9YTEVOKWxyaXNjdgo+ICBEVFNDUFBGTEFHUyAgICA9
ICAgICAgICQoQ1BQRkxBR1MpIC1ub3N0ZGluYyAtbm9zdGRsaWIgLWZuby1idWlsdGluIC1EX19E
VFNfXyAteCBhc3NlbWJsZXItd2l0aC1jcHAKPgo+ICBpZm5lcSAoJChERUJVRyksKQo+IC1DRkxB
R1MgICAgICAgICArPSAgICAgIC1PMAo+ICtDRkxBR1MgICAgICAgICArPSAgICAgIC1PZwo+ICBD
UFBGTEFHUyAgICAgICArPSAgICAgIC1ET1BFTlNCSV9ERUJVRwo+ICBlbHNlCj4gIENGTEFHUyAg
ICAgICAgICs9ICAgICAgLU8yCj4gLS0KPiAyLjQzLjAKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxp
bmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBs
aXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK

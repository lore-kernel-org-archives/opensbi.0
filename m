Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC1E606A334
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qQNJAFvc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=D0/RYykh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cmiiJ3hq83FBez6V4ar8GvVgclu8WCBt1Nmu0EorCMg=; b=qQNJAFvcKvU3KHFdPSJpqxqia1
	UfwGR8KfyL4gOKcZsJ1tjka1Q2YHP4U9TWo76q3CbV1U4eETJ21KZBoOL6ZWLNNsM/T5A/OI+vCgF
	LsIunrA/duWaVaHEcEbpKzw1Aq+UQErgb6y06xAfvoIE9U7krpEaX19NPCYlBzTgKqv6KVpkOUg3c
	lZecm0WODPhfFq0Cxi4JSSjBxA/agg4+JXSdDdOnV2OmUkIWlzr5pm8oHi4fMufqTIBbHyBIU8go4
	jsQV1F3349ciRJzMh5u7FYN4Wluw2i1Hnk2TOFKHnlRxjvV+bZ6mO+rg5DrIynUqXATl8U5nyUCQ2
	wjVz8jmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNaT-0000000Dg2e-1t2m;
	Wed, 23 Dec 2026 14:45:05 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNaN-0000000Dg0c-2leK
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:45:00 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-94bc68130cfso183962185a.2
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798037098; x=1798641898; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AM2z7QJwdFcM0mRnUR7x6azrelvpD0oapmVXKmiVbwI=;
        b=D0/RYykhRFxsQ2T9EUGIyLFvmxoXbkSjdK55N9r65tzTS9t0A6JQn4B0Zh9wIfOjiD
         D3LTVjR3W0PdnXMRZSCPYU9ACfaz7EtMaHIt3VhzUWsNPjCNp7oX/dPCGE8D4nH95LUx
         aej9t/jQobtklJKEkaijENOQWZSgFjeT1fjcU/RX1eDQAR/J66Do8MjmSUCUtOn17TJR
         QmAKMWC/3UXpxJc+qZJyAG92g931wXmZ2HcmL0K6y8tsi3yWob/iXwqbYL/psy7MSA0V
         GgyadwTIYDcPduCS6ry1d8lL8ePXcw+EObA1b2wl61mb0RkhByYpTcb0Jwt57fHwmM79
         lxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798037098; x=1798641898;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AM2z7QJwdFcM0mRnUR7x6azrelvpD0oapmVXKmiVbwI=;
        b=hcNhob72fj2wvL+h6Chb1yCckxjsPp7JMZFq/qv8ZG/5sAhx0jta7zPHyA0MrqHS2d
         6MSBUvXX8f/zDNStWLEoFAxew+RcxB/OSeFfi1DCP+v2gWjL2wC66GTl17ErrcHuZfKD
         1zXt3+LS7/1mgbrulkPr92AbO25iuUFGP3CSsm0sBYc67uwla9B9hDdekbk22wLuI/XV
         7+GY/hkziUNocCmDCqLDwbS+eJidgYBYxClnSUCLJrLAzRHvkdMgMLIHpeg33R2eiW2J
         HVyD3L1t5RApRx1S8BsE7wv/pO/1xeh1b6Kq6XQrz7NBx+KpTsDwxUsEpVKwlB7HeCTz
         KM4g==
X-Gm-Message-State: AB4q+uGD9Hxze7TICN6RXKL6msUsyfykBDwU/ZIMDlPdDhCSMDpzWDYE
	JY8n8ifSV2kQUzxnGhHnIx/mfFAkW2x2C+QEIAR6sZLgTwg6ex59nYrJWq+339G4Q4++M8xDY0p
	b15Px
X-Gm-Gg: AZFdTZdFJemYFSafZYM5R6NSjuplsyqsrQ2/AcuVEd9/rHjk/ruOYjQKsvz0HUuZDPl
	mLNx+i1dIw5nqE979TP1VR5z1u5A34DGv2dmMo9GwmIemUyTg9AtDwROqEX6bQSp81VPBHcUKCu
	/5ECWowpdp+DarHsRuv1vhKkTIWihuH3TKvxmyAJ66iZTSmhDuLuJdHyUhPHRd7cCGWQO0W+Msi
	CQpsE7mdnYUeUGSbaCXjqmGg5HhvfRcfK40xv34HeYwQp1xBTQAnmFUTh3mMXNkpinxJcFUdw2y
	S0yb3CqTrV9/uNbvADAVoIPYwxwTllsU8NooI0mxu6cYb7fl0rU1GVSzHoBBGgsUI/07HnEh1bw
	EaRnVsUuRInquGwqGfbdV3jfbR2mS0aNXzc2mS4ut7YDAls9Kbhd5KxKqVbuQchAbGW/Qghxy3H
	ILlKWAYzFZpxcLKq+On0msB3ujQ6oSKB6aKuE9fJFh2nz5wN/YDZdOKyvCc9HdnP+8C3RUvcc4Q
	5+iOcd9pHsrmV1eLWnctg3DcfYb0R+/hykd6Q6fyg+vKoSTpQu0AvNWcDrMxGNEpeQ2Lr72wWUf
	b2lkrk9ZlAgbHYyGmsu2u3ff2vobK+Y5J0mJ8ygf/ZeXVIABwJXtPBrWJRCOXK4WK+cxCbOFIz/
	c/7nKAfzuMl1biJYYJZk=
X-Received: by 2002:a05:620a:408c:b0:949:7bf4:3b47 with SMTP id af79cd13be357-9562c0042c5mr1039378785a.27.1798037098236;
        Wed, 23 Dec 2026 06:44:58 -0800 (PST)
Received: from [100.64.0.1] ([165.225.60.49])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm1062395285a.1.2026.12.23.06.44.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:44:57 -0800 (PST)
Message-ID: <b5a2c306-e9aa-41dc-8e0c-fbdc5a18c07a@sifive.com>
Date: Wed, 23 Dec 2026 08:44:57 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] firmware: Discard sections used only for dynamic
 linking
To: Anup Patel <anup@brainfault.org>
Cc: opensbi@lists.infradead.org
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
 <20261204043505.2947233-7-samuel.holland@sifive.com>
 <CAAhSdy1qN3gnxZppo-w_GRzs0T-MNqFagPXio2maJpYy96aPSg@mail.gmail.com>
From: Samuel Holland <samuel.holland@sifive.com>
Content-Language: en-US
In-Reply-To: <CAAhSdy1qN3gnxZppo-w_GRzs0T-MNqFagPXio2maJpYy96aPSg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_064459_709932_B18E643B 
X-CRM114-Status: GOOD (  16.98  )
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW51cCwKCk9uIDIwMjYtMTItMjMgNjoxNiBBTSwgQW51cCBQYXRlbCB3cm90ZToKPiBPbiBG
cmksIERlYyA0LCAyMDI2IGF0IDEwOjA14oCvQU0gU2FtdWVsIEhvbGxhbmQKPiA8c2FtdWVsLmhv
bGxhbmRAc2lmaXZlLmNvbT4gd3JvdGU6Cj4+Cj4+IFdpdGhvdXQgZXhwbGljaXQgaGFuZGxpbmcg
aW4gdGhlIGxpbmtlciBzY3JpcHQsIHRoZXNlIHNlY3Rpb25zIGNvbnN1bWUKPj4gc3BhY2UgaW4g
dGhlIGFkZHJlc3MgbWFwLCBhbmQgdGh1cyBpbmNyZWFzZSB0aGUgc2l6ZSBvZiB0aGUgLmJpbiBm
aWxlLgo+Pgo+PiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRA
c2lmaXZlLmNvbT4KPj4gLS0tCj4+Cj4+ICBmaXJtd2FyZS9md19iYXNlLmxkUyAgICAgICAgICAg
fCAxMyArKysrKystLS0tLS0tCj4+ICBmaXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMgfCAg
NSArKysrKwo+PiAgMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCA3IGRlbGV0aW9u
cygtKQo+Pgo+PiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvZndfYmFzZS5sZFMgYi9maXJtd2FyZS9m
d19iYXNlLmxkUwo+PiBpbmRleCA0ZGJkOTQ2Ni4uMjE1NDYwZWYgMTAwNjQ0Cj4+IC0tLSBhL2Zp
cm13YXJlL2Z3X2Jhc2UubGRTCj4+ICsrKyBiL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4+IEBAIC0z
OSwxMSArMzksNiBAQAo+PiAgICAgICAgICAgICAgICAgLiA9IEFMSUdOKDgpOwo+PiAgICAgICAg
IH0KPj4KPj4gLSAgICAgICAuZHluc3ltIDoKPj4gLSAgICAgICB7Cj4+IC0gICAgICAgICAgICAg
ICAqKC5keW5zeW0pCj4+IC0gICAgICAgfQo+PiAtCj4+ICAgICAgICAgLiA9IEFMSUdOKDB4MTAw
MCk7IC8qIEVuc3VyZSBuZXh0IHNlY3Rpb24gaXMgcGFnZSBhbGlnbmVkICovCj4+Cj4+ICAgICAg
ICAgLnJlbGEuZHluIDogewo+PiBAQCAtNjAsOCArNTUsNyBAQAo+PiAgICAgICAgICAqIFBNUCBy
ZWdpb25zIG11c3QgYmUgdG8gYmUgcG93ZXItb2YtMi4gUlgvUlcgd2lsbCBoYXZlIHNlcGFyYXRl
Cj4+ICAgICAgICAgICogcmVnaW9ucywgc28gZW5zdXJlIHRoYXQgdGhlIHNwbGl0IGlzIHBvd2Vy
LW9mLTIuCj4+ICAgICAgICAgICovCj4+IC0gICAgICAgLiA9IEFMSUdOKDEgPDwgTE9HMkNFSUwo
KFNJWkVPRigucm9kYXRhKSArIFNJWkVPRigudGV4dCkKPj4gLSAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICArIFNJWkVPRiguZHluc3ltKSArIFNJWkVPRigucmVsYS5keW4pKSkpOwo+PiAr
ICAgICAgIC4gPSBBTElHTigxIDw8IExPRzJDRUlMKFNJWkVPRigudGV4dCkgKyBTSVpFT0YoLnJv
ZGF0YSkgKyBTSVpFT0YoLnJlbGEuZHluKSkpOwo+Pgo+PiAgICAgICAgIFBST1ZJREUoX2Z3X3J3
X3N0YXJ0ID0gLik7Cj4+Cj4+IEBAIC0xMDYsNiArMTAwLDExIEBACj4+Cj4+ICAgICAgICAgUFJP
VklERShfZndfZW5kID0gLik7Cj4+Cj4+ICsgICAgICAgL0RJU0NBUkQvIDoKPj4gKyAgICAgICB7
Cj4+ICsgICAgICAgICAgICAgICAqKC5keW5hbWljIC5keW5zdHIgLmR5bnN5bSAuZ251Lmhhc2gg
Lmhhc2gpCj4+ICsgICAgICAgfQo+PiArCj4gCj4gSSB0aGluayBmb3IgdGltZSBiZWluZyB3ZSBz
aG91bGQga2VlcCAiLmdudS5oYXNoIiBhbmQgIi5oYXNoIiBzZWN0aW9uLgoKQ2FuIHlvdSBleHBs
YWluIHRoaXM/IFRoZSAuZ251Lmhhc2ggYW5kIC5oYXNoIHNlY3Rpb25zIGFyZSBoYXNoIHRhYmxl
IGluZGV4ZXMKZm9yIHRoZSBzeW1ib2wgYXJyYXkgaW4gLmR5bnN5bS4gU2luY2Ugd2UgZGlzY2Fy
ZCAuZHluc3ltLCBhbnkgdmFsdWVzIHN0b3JlZCBpbgp0aGUgaGFzaCB0YWJsZXMgYXJlIG1lYW5p
bmdsZXNzLiBgcmVhZGVsZmAgd2FybnMgYWJvdXQgdGhpczoKCnJlYWRlbGY6IFdhcm5pbmc6IFsg
Nl06IExpbmsgZmllbGQgKDApIHNob3VsZCBpbmRleCBhIHN5bXRhYiBzZWN0aW9uLgogIFsgNl0g
LmdudS5oYXNoICAgICAgICAgR05VX0hBU0ggICAgICAgICAwMDAwMDAwMDAwMDQ5NWM4ICAwMDA0
NjVjOAogICAgICAgMDAwMDAwMDAwMDAwMDAxOCAgMDAwMDAwMDAwMDAwMDAwMCAgIEEgICAgICAg
MCAgICAgMCAgICAgOApyZWFkZWxmOiBXYXJuaW5nOiBbIDddOiBMaW5rIGZpZWxkICgwKSBzaG91
bGQgaW5kZXggYSBzeW10YWIgc2VjdGlvbi4KICBbIDddIC5oYXNoICAgICAgICAgICAgIEhBU0gg
ICAgICAgICAgICAgMDAwMDAwMDAwMDA0OTVlMCAgMDAwNDY1ZTAKICAgICAgIDAwMDAwMDAwMDAw
MDAwMTAgIDAwMDAwMDAwMDAwMDAwMDQgICBBICAgICAgIDAgICAgIDAgICAgIDQKCj4gQWxzbywg
dGhlc2Ugc2VjdGlvbnMgaGF2ZSBubyBpbXBhY3Qgb24gZmluYWwgZmxhdCBiaW5hcnkuIEkgd2ls
bCB1cGRhdGUKPiBhdCB0aGUgdGltZSBvZiBtZXJnaW5nLgpUaGUgaGFzaCBzZWN0aW9ucyBhcmUg
aW5jbHVkZWQgaW4gdGhlIGZsYXQgYmluYXJ5IGJlY2F1c2UgdGhlIHNlY3Rpb25zIGhhdmUKU0hG
X0FMTE9DIHNldCwgc28gdGhleSBnZXQgbWFwcGVkIHRvIGEgTE9BRCBzZWdtZW50LiAoSW4gdXNl
cnNwYWNlLCB0aGV5IG11c3QgYmUKbWFwcGVkIGludG8gdGhlIHByb2Nlc3MgYWRkcmVzcyBzcGFj
ZSBmb3IgdGhlIGR5bmFtaWMgbGlua2VyIHRvIHVzZSB0aGVtLikKCiQgcmlzY3Y2NC11bmtub3du
LWxpbnV4LW11c2wtb2JqZHVtcCAtcyAtaiAuZ251Lmhhc2ggLWogLmhhc2gKYnVpbGQvcGxhdGZv
cm0vZ2VuZXJpYy9maXJtd2FyZS9md19keW5hbWljLmVsZgoKYnVpbGQvcGxhdGZvcm0vZ2VuZXJp
Yy9maXJtd2FyZS9md19keW5hbWljLmVsZjogICAgIGZpbGUgZm9ybWF0IGVsZjY0LWxpdHRsZXJp
c2N2CgpDb250ZW50cyBvZiBzZWN0aW9uIC5nbnUuaGFzaDoKIDQ5NWM4IDAwMDAwMDAwIDAxMDAw
MDAwIDAxMDAwMDAwIDFhMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4uCiA0OTVkOCAwMDAwMDAwMCAw
MDAwMDAwMCAgICAgICAgICAgICAgICAgICAgLi4uLi4uLi4KQ29udGVudHMgb2Ygc2VjdGlvbiAu
aGFzaDoKIDQ5NWUwIDAxMDAwMDAwIDAxMDAwMDAwIDAwMDAwMDAwIDAwMDAwMDAwICAuLi4uLi4u
Li4uLi4uLi4uCiQgeHhkIC1nNCBidWlsZC9wbGF0Zm9ybS9nZW5lcmljL2Zpcm13YXJlL2Z3X2R5
bmFtaWMuYmluIHwgdGFpbCAtbjQKMDAwNDk1YjA6IGYwNDcwNDAwIDAwMDAwMDAwIDAzMDAwMDAw
IDAwMDAwMDAwICAuRy4uLi4uLi4uLi4uLi4uCjAwMDQ5NWMwOiBlMDJkMDMwMCAwMDAwMDAwMCAw
MDAwMDAwMCAwMTAwMDAwMCAgLi0uLi4uLi4uLi4uLi4uLgowMDA0OTVkMDogMDEwMDAwMDAgMWEw
MDAwMDAgMDAwMDAwMDAgMDAwMDAwMDAgIC4uLi4uLi4uLi4uLi4uLi4KMDAwNDk1ZTA6IDAxMDAw
MDAwIDAxMDAwMDAwIDAwMDAwMDAwIDAwMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4uCgpTaG91bGQg
SSBzZW5kIGEgZm9sbG93LXVwIHBhdGNoIGluY2x1ZGluZyB0aGlzIHJlYXNvbmluZz8KClJlZ2Fy
ZHMsClNhbXVlbAoKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVu
c2JpCg==

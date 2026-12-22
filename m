Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA57606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bDUZzwJD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=KzKYKhtz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ujyrc85ex1VpmPFhrI/HAbSibTM7Uff/rO/ye0FBQes=; b=bDUZzwJDvpmcQiZyGhHq1tRUcU
	UaRjWVj+hq/8wwgzIFfn/4OMzcKk+Bgd2RqtUdov5bY/weGWeIaBe0tC8zHMyPkWaCyqlHa+0jr8l
	ZHBkdafYQD8/A2C7t4/MdKIg8Qq7BxVrSkYIDtqagHXWcN9nFjfS3Cke99NIJ/M3rZPYQzd0NbI+1
	P9a+XGM/LWBhOjAGxaoC+G21I2hFV8MGV7Uy+8NZg3lM+rSyahDrgBo+kz08ix9EZPdTAFu5rXkda
	1knpmTxey90xwkz7cfVJ2jWZKGqJy/v6mY47elyDPBMX+c30apYtNYP0Oa+VrynZMgdbE44ZO4pPM
	1I66lPbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrov-00000009hIE-38Wt;
	Tue, 22 Dec 2026 04:49:53 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfror-00000009hGT-40ys
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:49:52 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso158882f8f.2
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:49:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914988; cv=none;
        d=google.com; s=arc-20260327;
        b=mgKSzBopIOWrx3mKg85EyNqQ4OborjcRSSvKVNjMtJ/yMF474dFWtmp4RyjSWRncWu
         e1gopjsluUdLECyWyhLd49pL+Mi4yY6cURZdiKpUEQAFoTYkrxn35PndIg/jEmvRw83y
         1nQyAFmUKNI0/EQeQlLAQkTK/DQKqahJmy4WpHR/dERtMs+H5FY6s3cYlG/8EzBGo022
         48ezLDL7hRNJAaOeFkcsVLJzQi1BwJ/m+kVn1oHWJt8AJbhApsw1HOz9JXbCKGH6BcUx
         zE5vy6jjvRvhsxSEXsz8IDA/esw8iesiZhdPbOXAWtYmjPIvKLQZIk/dvu6tKO6XLDYO
         nYHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fpl4XeMPXPEQo51zRZo7iy8ryFK8n+QB3qoGM8kupzc=;
        fh=quIBDCwyL+NdS19WyrXWv/i7j0ls8eORWbpFbsrsN/o=;
        b=abB2ZMgRyF78Xz5eXYxWi2vcApzv1FAnIulWXpyDXkbTcN3IuGoiaAKEXgQDcfaXfY
         lxQ+VUQGgA3w+YHV+Eg8fJzBsGso/X2ZhJjPXDEaB4+TSYTXSK76/8Bxrdl5TvIGzJtw
         joPrKBANC7QwDXzRhSfGEUPyQMIo/nGn6DGRaGJgC9YqdGliqoHuJ/pjGyveARG2NqM6
         b3shWyk1ECVB8sqh9iK5LsBBAHfyvpaYs0T19Dl+NbFQCGpTOnX+fQ1WBcROxYA5bhB/
         sWI5G7idqTTICPGeerNtvop0Bo3dVmfrfg6rQLMaleSVqwNzTjs08ok0PbN9+/Vc56en
         DjXA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797914988; x=1798519788; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpl4XeMPXPEQo51zRZo7iy8ryFK8n+QB3qoGM8kupzc=;
        b=KzKYKhtzjz0g1SNvUCAJE4SPUA5FoM2m/CwOItRb9JLXQej+X4ebN3DBBns1HT4p9Y
         57+h6UYpowxKPws3myXGF7+/Q1UC5R6oJa5y79gMpZRr6e4UO/nwHOVmkwtvHgN/mjhM
         vzBwUh6JdTqp7UjkQtSkVHD9Ap6Znu4n+f3/a68sVMs+1MRCl0RTrhkqU7gWYVl5VNiI
         vj+qV5XjK6DsjVgoSFFsw/AFOQ3PzTm4VZYWc2PBgU1VUU9eQZHXdQ/SshNKEL7U5B/P
         OhsYUD5nZUFpOZqP/OueVSFlYx0Du0jlVIGUSP1B7lFut5a09GDsKBhwMZ7Qa177C7Le
         x8oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914988; x=1798519788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpl4XeMPXPEQo51zRZo7iy8ryFK8n+QB3qoGM8kupzc=;
        b=QgUSq5pnTbHWlPxe5wCnmFozbBtW91OQIahVI6Ej8RUCCXKpIkdd3IEv9MH7EW1tE4
         ACYUemlqNA9T9ksvYZ0lSaW6EiYSVwk6NEYMQ1AL/44LFSAO59NS+QHGU4EYaMwOgXoD
         XOXMkKtdGk5Wf3ZcQt0gIrUshvI+4qG889fzpYngMR8hmrhxvJfLcYfGIc1/EElXAqkm
         tCLfCJgYgxseSt2jk501yx3ZEQtTyQs4EPWWFogvg95q1eH3U0WgiM7joodAscEO/FDq
         e9tmDLK4beqwl9jWJ86GEQOjkbu/18NcXggiWqoA6yfwYv+/d98SQ+viWKrtUw2K2Nay
         WHLg==
X-Gm-Message-State: AB4q+uHPadX8etdjYJNujJE5N1A0mbDirb9wWHdu5XKmmv0autce8qRj
	mKmgSJ9fo68mj8MYkuX4bXmgB2OBSWwoZx0j5XlsTcJOikWSapjRzl0RKMuByX36ZZiEQ//DlVN
	cO7bTfbpsXjSFjlYH7GpRs2D/QqFsjA09RV9/iBUnGGc9Pz4Lri1v8/s=
X-Gm-Gg: AZFdTZcDX7KJr9TG5RkVJUMeEZKbLxvMbKgD+9otj0MqReRtibcDpgL1wuU6TF6JHT8
	kHNwyTkWvW+9lJBhwxrEUoErI3ucJK+QMuY1tmHsgY4wfgyASLjoN67uIhETcU/cEG8GrgYF6gO
	CxHllc1G5MNzHJeRFTVlPWKWiuUMmogCudqv2E12SojBySpynFzQ36a7pOP3XBVXYj6PxTRT8VP
	nIcXzU1BJ4IFviUlA9Pd1ZmTntz+RczM30VpRRoVijV1PJ/4UyMAfRhGx7zi47hqI+fmJn4cWFy
	gi/70U2Ls6ui8fHkppb1IO8N108F+wSutoWVrefKlucG7/y9fMDgaGx15TAjEfA0HsWB0n5QgyP
	PpWyPcOvHkkevr/7WGcLe+aRc+kwjHILwDTCdSwyQnFDkLXtN5OB8jf7twt/t0nHsy2hrbCrwoO
	Mwh7rJo7zxiNSBdRHoG8yIixbnoroytAM79ILu6dccXSUQ43r+6Xy4dZXpiO+MRSdBhtruEzCnG
	pTnQVM=
X-Received: by 2002:a05:6000:25ca:b0:49d:7e8c:e89c with SMTP id
 ffacd0b85a97d-4f00e0e01a4mr1122747f8f.42.1797914988308; Mon, 21 Dec 2026
 20:49:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210080623.3570938-1-peter.lin@sifive.com>
In-Reply-To: <20261210080623.3570938-1-peter.lin@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:19:35 +0530
X-Gm-Features: Aa3M54oKwdNV6aUOBkyAt7QGXRsIx61kFEkGNGm4yF7RmQ04z3DAvNk9iC9hKU0
Message-ID: <CAAhSdy0BSpCfG-rGgx+xK6MfPVsPJuoxjT4o0xemQu07pzg3yg@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi_domain: check target domain in add_memregion()
To: Yu-Chien Peter Lin <peter.lin@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204951_323270_81E933DD 
X-CRM114-Status: GOOD (  18.71  )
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

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMTozNuKAr1BNIFl1LUNoaWVuIFBldGVyIExpbiA8cGV0
ZXIubGluQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gYWRkX21lbXJlZ2lvbigpIHRha2VzIGEgdGFy
Z2V0IGRvbWFpbiwgYnV0IHRoZSBkdXBsaWNhdGUgY2hlY2sgc3RpbGwKPiBpdGVyYXRlcyBvdmVy
IHRoZSByb290IGRvbWFpbidzIHJlZ2lvbnMuIFRoaXMgaXMgYSBsZWZ0b3ZlciBmcm9tIHdoZW4K
PiB0aGUgZnVuY3Rpb24gb25seSBvcGVyYXRlZCBvbiByb290LiBDaGVjayB0aGUgdGFyZ2V0IGRv
bWFpbiBpbnN0ZWFkLgo+Cj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UgZm9yIHJvb3QgY2FsbGVycywg
c2luY2UKPiBzYmlfZG9tYWluX3Jvb3RfYWRkX21lbXJhbmdlKCkgcGFzc2VzICZyb290IGFzIHRo
ZSB0YXJnZXQgZG9tYWluLgo+Cj4gRml4ZXM6IGM0ZjA5OGJmYTMxNiAoImxpYjogc2JpX2RvbWFp
bjogQWxsb3cgYWRkaW5nIG1lbXJhbmdlIHRvIGEgcGFydGljdWxhciBkb21haW4gZnJvbSBkcml2
ZXJzIikKPiBTaWduZWQtb2ZmLWJ5OiBZdS1DaGllbiBQZXRlciBMaW4gPHBldGVyLmxpbkBzaWZp
dmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQu
b3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFu
a3MsCkFudXAKCgo+IC0tLQo+ICBsaWIvc2JpL3NiaV9kb21haW4uYyB8IDQgKystLQo+ICAxIGZp
bGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2xpYi9zYmkvc2JpX2RvbWFpbi5jIGIvbGliL3NiaS9zYmlfZG9tYWluLmMKPiBpbmRleCBm
OTJlYmMyZi4uYTIzNGFmZmEgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZG9tYWluLmMKPiAr
KysgYi9saWIvc2JpL3NiaV9kb21haW4uYwo+IEBAIC04MzMsMTIgKzgzMywxMiBAQCBzdGF0aWMg
aW50IGFkZF9tZW1yZWdpb24oc3RydWN0IHNiaV9kb21haW4gKmRvbSwgY29uc3Qgc3RydWN0IHNi
aV9kb21haW5fbWVtcmVnaQo+ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZBTDsKPgo+
ICAgICAgICAgLyogQ2hlY2sgd2hldGhlciBjb21wYXRpYmxlIHJlZ2lvbiBleGlzdHMgZm9yIHRo
ZSBuZXcgb25lICovCj4gLSAgICAgICBzYmlfZG9tYWluX2Zvcl9lYWNoX21lbXJlZ2lvbigmcm9v
dCwgbnJlZykgewo+ICsgICAgICAgc2JpX2RvbWFpbl9mb3JfZWFjaF9tZW1yZWdpb24oZG9tLCBu
cmVnKSB7Cj4gICAgICAgICAgICAgICAgIGlmIChpc19yZWdpb25fY29tcGF0aWJsZShyZWcsIG5y
ZWcpKQo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiAwOwo+ICAgICAgICAgfQo+Cj4g
LSAgICAgICAvKiBBcHBlbmQgdGhlIG1lbXJlZ2lvbiB0byByb290IG1lbXJlZ2lvbnMgKi8KPiAr
ICAgICAgIC8qIEFwcGVuZCB0aGUgbWVtcmVnaW9uIHRvIGRvbWFpbiBtZW1yZWdpb25zICovCj4g
ICAgICAgICBucmVnID0gJmRvbS0+cmVnaW9uc1ttZW1yZWdzX2NvdW50XTsKPiAgICAgICAgIHNi
aV9tZW1jcHkobnJlZywgcmVnLCBzaXplb2YoKnJlZykpOwo+ICAgICAgICAgbWVtcmVnc19jb3Vu
dCsrOwo+IC0tCj4gMi40My43Cj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBvcGVu
c2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9vcGVuc2JpCg==

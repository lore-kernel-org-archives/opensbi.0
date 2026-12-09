Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC9A606A334
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IdLAxUKQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=V0FkxzWT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wHIC00h+3TKNNbvsdakAedsS4+fp0M4ns4BOrRcE+yM=; b=IdLAxUKQP4CyejgGj0d3M+43g9
	+VIW6Rtdw4yFlV2yP+MDqhC0BxwPRWGfKLaN7TAllTIiyKTX55g0601BrKOM5FaE1TAIdE4oapekK
	h05qdwc3yg4isbdry2RcgbWM3rE0v0R7EO/HzfnE0861Q3D9qM2xbbke8Lhk8AIvOcN/3GzcFdZBD
	gFbb5mt0Dw/oGd+xwibww0iOxETDYPzTvIuc+EvctHdacoc/tq8g6K4LNyAzagkO2TMSaAJohdfxN
	OwQCc8SxNCyj8bYVwOvU+dcmsLTXVlCTR3jJsFuto0b2hO2vFHPNKi35UeMpFPkD94iBIvXerG5gs
	dktBeGeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6t-0000000CZC2-1XGC;
	Wed, 09 Dec 2026 16:01:39 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6o-0000000CZ7X-35B5
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:38 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso11186001fa.1
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 08:01:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832092; cv=none;
        d=google.com; s=arc-20260327;
        b=nHO/uploWR8pZbWLkEoPhl406b1EZgjZw5gFFPnHeDGEQNxBRk9uqglgijgFDMS5J9
         mrCWrgp/zRcnir+Y8w/6aITNl/6RQpDEKtNsG7eqfqZeibPOSL4RpGl44lGweM7mBYlk
         zzaeFcUt22c1JOlysKT0qAPCs3JxipVvvGoIJIK1WqHtz5HbTUQ22f8mCJMYsXkTAbPx
         nYJSvCVcDUvENp+cu+qaZs7FgspsAS+69efHzxY7xIZSqSSNic/Hg3waPo7HXFebQ4eD
         dw4J3d2w0+CXOy+xtzH5IysfLPuT7enDZdcUhmYoB7zMnz+0urtpKnFhg/H1Yhgjs6F3
         7/6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ND8u/EuR/2o7cSiDOd6RXdprZqgIOgATjM7VpgwswbY=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=ssCNBUOn/EZ0Xki9GMMFbpoDlaclD3iWI/S+tuoh/nGO9wYK5RmdeYP2I9NHWE4B/2
         hmT5VyF5Om2UtL+fc4PPvfamlVrpfO3oiU+v95iQ88yH7F0uJer2z82iEMwYVoTdseRz
         qeT1yC3EmWmyfBM+FcKnzv7149ZH7dVt0LNFJzcE/Oj8rYdRWAeRtQWm+AE3Fyo3BaC2
         RZpZc2tQGruAbmQ99V5Pk5Dic1/E2knC98JfmE76+mnAw+3lHduFQ7LMB/yDD99ajd2W
         SJrV5MwhwyA6Min0XzcxiFHLv4eYsPGaXtL0eFNQmt8CyhnoVqjPyEhHXIYTgjVtQk5D
         3nYQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796832092; x=1797436892; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ND8u/EuR/2o7cSiDOd6RXdprZqgIOgATjM7VpgwswbY=;
        b=V0FkxzWTbI+0LfVyQzovizpG9OrlT8TzeHUCfZMxoMRBdz0F4nJx45sDHr4ryBj8Xw
         DgdTm6FuWxa0uCpaRcmvGtHgmcWIXtdgVwxzHMaBNfabGhNJO7iXeADy4lqeXiR2wO0e
         +uMqt6f0Zs4Lsf8+Cdn4qtzxOarY+QO3pvztruFZljR3qPsfS2YAK5yoLSm03Y8gN7rs
         0DjdqwIQk/wpGHGfZ7ZsDgDDzTSILpkbMud0Gym0wksD7+ANO2Z14MosnYdzD5fTW2GH
         vA0knWupewnFHqw3m42S3y5dqM0asF/kQ+4ydPvpImcxbdHHdlVRw/NRnZX3EMc8Kw74
         HWzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832092; x=1797436892;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ND8u/EuR/2o7cSiDOd6RXdprZqgIOgATjM7VpgwswbY=;
        b=e27QSuIP6HCLW90Pd9od3Pnc0Pb3DD64AomnJvJuhDLM3rYOeubF6/O/5LQP52r/aN
         LJ1XI4z/BhpYKiL4gLrTTfF6Vkm2XdPLW6w5T1fFojoQuogRikL8glVvMQzq4q+2ejhI
         +oBVK+xoc+PLi4/3L7EmMnthmB553RAXtLuvR+BLb5N2oIOl4slnrccEkhb/aRnGPaeT
         98q5bmt44biNQTU5Se6YNsxWyzu3IfjDYe7p9FHHQ+7+diJzjPHR2lDaxEJvkNrbAj6W
         rMZT9lMugHtwSBbgkFZ0Cy+213NU1G8YsjXb0TFyjyaL4vMfyc+osjTkiqqEfQ6D3LGk
         EedQ==
X-Gm-Message-State: AB4q+uFIZqZgPNZyPG+0bBj0AI7SZX1HefriF76b7E+U8qvQQa283zIK
	L32TomZhPAwas4Xn69UALiJ8zP09jxanJVs75l/pVjQmQIkol/8sjIbbidshciPPfS3GtvX47II
	0LRTtvmHRluFskszPJOL/NXvKMUw5a2hWCfd5lznxeMMqN0yqzPwh6jzwaQ==
X-Gm-Gg: AZFdTZcmB4z+t30Q9lXB3STu5HnyJH2pRufBj4H63CwXQ+fUFmRD3mdh41/uyq0YuhB
	WO+UAu0VE4KCyp1OMfu7jjTvTX3JOAlvTaP3F1bl3cCdNz/BbdCmOuPylVk+fawpyARt4hpzP54
	XtyUIeoB2btEUsu7jdgwhD21BtlaCUivL1mU/61Pw/XftL3E9i4vKFTt1/FHZe/lLGihL0UvP2K
	LFhuOHNlgss4gBCS+RW0/oJl7orbjHyeRoGoTd5v3CdRRIJbRGujWPSFnSnBdewq+mZdJDxySIa
	XCHaJzvSZB2ru/0/ysT+NmEY76lVDE9VFBJ5BUxcdr9MDOWm8kqQotZZVybFHzmfOFrp/yDT5+u
	rGqmGtmqn7IekKGZlQJc3nWHEOebrhLhf6yp32/a/AAyyFIh4ZR34E8RMvZ/+Zio+sX+xcPbjii
	y93gh82Gz689MEN8Hzl7zpR8dAJPdHfDKH75YgtFYsh0wD5eRxQbS69Rc=
X-Received: by 2002:a05:6512:3e24:b0:5c3:9e8c:3f7d with SMTP id
 2adb3069b0e04-5c3b4c1bcecmr934354e87.55.1796832091635; Wed, 09 Dec 2026
 08:01:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261014113100.2192229-1-samuel.holland@sifive.com>
In-Reply-To: <20261014113100.2192229-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 21:31:10 +0530
X-Gm-Features: Aa3M54pAvl5Fi4OYjf5QHBgqbbCYx8O8X2793puuB2dTgm39EQ20ije8yfglhy4
Message-ID: <CAAhSdy3O4UVV+j+KHVyWk-eKan-15LK7NN0wo6Q_PVBM7=rpaA@mail.gmail.com>
Subject: Re: [PATCH v3 0/7] Cache CPU information from the DT
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080134_828104_77E4A2E4 
X-CRM114-Status: GOOD (  21.96  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBPY3QgMTQsIDIwMjYgYXQgNTowMeKAr1BNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IEl0IHR1cm5zIG91dCB0aGF0IE9wZW5TQkkg
c3BlbmRzIGEgbG90IG9mIHRpbWUgcmVwZWF0ZWRseSBwYXJzaW5nIHRoZQo+IEZEVCB0byBnZXQg
aW5mb3JtYXRpb24gYWJvdXQgdGhlIENQVXMgYW5kIGxvY2FsIGludGVycnVwdCBjb250cm9sbGVy
cy4KPiBDYWNoaW5nIHRoaXMgaW5mb3JtYXRpb24gY2FuIHNpZ25pZmljYW50bHkgc3BlZWQgdXAg
Y29sZCBib290LiBGb3IKPiBleGFtcGxlLCBvbiB0aGUgSGlGaXZlIFByZW1pZXIgUDU1MCBib2Fy
ZCAoNCBjb3JlcywgUExJQywgQ0xJTlQpLAo+IGFwcGx5aW5nIHRoaXMgc2VyaWVzIGRlY3JlYXNl
ZCBib290IHRpbWUgYnkgYSB0aGlyZCwgZnJvbSA2LjM1IG1zIHRvCj4gNC4yMyBtcyAod2l0aCBT
QklfU0NSQVRDSF9OT19CT09UX1BSSU5UUyBzZXQpLiBUaGUgaW1wYWN0IHdvdWxkIGJlIGV2ZW4K
PiBsYXJnZXIgb24gc3lzdGVtcyB3aXRoIG1vcmUgY29yZXMuCj4KPiBUaGUgY2FjaGUgY2Fubm90
IGJlIHVzZWQgZXZlcnl3aGVyZToKPiAgLSBmd19wbGF0Zm9ybV9pbml0KCkgb3Igb3RoZXIgZnVu
Y3Rpb25zIGNhbGxlZCBiZWZvcmUgZmR0X2NwdV9pbml0KCkKPiAgLSBmaXh1cCBmdW5jdGlvbnMg
b3Igb3RoZXIgZnVuY3Rpb25zIGNhbGxlZCBhZnRlciBmZHRfZ2V0X2FkZHJlc3NfcncoKQo+IGJ1
dCBpdCBjb3ZlcnMgYWxsIGRyaXZlcnMgdGhhdCBwcmV2aW91c2x5IGNhbGxlZCBmZHRfcGFyc2Vf
aGFydF9pZCgpLgo+Cj4gQ2hhbmdlcyBpbiB2MzoKPiAgLSBVbmlubGluZSBmZHRfZ2V0X2FkZHJl
c3MoKSBzbyBzYmlfZG9tYWluLmggaXMgbm90IGluY2x1ZGVkIGV2ZXJ5d2hlcmUKPiAgLSBBZGQg
YSBoZWxwZXIgdG8gaW5kaWNhdGUgd2hlbiBjYWNoZWQgRkRUIGJsb2Igb2Zmc2V0cyBhcmUgaW52
YWxpZGF0ZWQKPiAgLSBDaGVjayBmZHRfY2FjaGVkX29mZnNldHNfdmFsaWQoKSBiZWZvcmUgcmV0
dXJuaW5nIGNhY2hlZCBGRFQgb2Zmc2V0cwo+ICAtIERvY3VtZW50IHRoYXQgZmR0X2NwdV9oYXJ0
aW5kZXhfdG9fb2Zmc2V0KCkgY2Fubm90IGJlIHVzZWQgaW4gZml4dXBzCj4gIC0gTW92ZSBmZHRf
Y3B1X2luaXQoKSBjYWxsIHRvIGdlbmVyaWNfZXh0ZW5zaW9uc19pbml0KCkKPiAgLSBEbyBub3Qg
dXNlIGNhY2hlZCBvZmZzZXRzIGluIGZkdF9kb21haW5fZml4dXAoKQo+ICAtIEFsc28gdXNlIHRo
ZSBjYWNoZSBpbiBDTU8gbGlicmFyeSBhbmQgVE1DMCBkcml2ZXIKPiAgLSBBbHNvIHVzZSB0aGUg
Y2FjaGUgaW4gaXJxY2hpcF9hcGxpY191cGRhdGVfaWRjX21hcCgpCj4gIC0gQWxzbyB1cGRhdGUg
cGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9hcmlhbmUuYwo+Cj4gQ2hhbmdlcyBpbiB2MjoK
PiAgLSBSZW5hbWUgZm9yX2VhY2hfaGFydGluZGV4KCkgdG8gc2JpX2Zvcl9lYWNoX2hhcnRpbmRl
eCgpCj4gIC0gQWRkIG1pc3NpbmcgaW5jbHVkZSBvZiBmZHRfY3B1LmggaW4gZmR0X2hlbHBlci5j
Cj4KPiBTYW11ZWwgSG9sbGFuZCAoNyk6Cj4gICBsaWIgdXRpbHMvZmR0OiBEcm9wIGZkdF9wYXJz
ZV9tYXhfZW5hYmxlZF9oYXJ0X2lkKCkKPiAgIGxpYjogdXRpbHM6IEluY2x1ZGUgbW9yZSBoZWFk
ZXJzIGRpcmVjdGx5Cj4gICBsaWI6IHV0aWxzL2ZkdDogSW5kaWNhdGUgd2hlbiBjYWNoZWQgRkRU
IGJsb2Igb2Zmc2V0cyBhcmUgdmFsaWQKPiAgIGxpYjogdXRpbHMvZmR0OiBDYWNoZSBDUFUgaW5m
b3JtYXRpb24gZnJvbSB0aGUgRFQKPiAgIGxpYjogdXRpbHMvZmR0OiBVc2VkIGNhY2hlZCBDUFUg
RFQgaW5mb3JtYXRpb24KPiAgIGxpYjogdXRpbHM6IFVzZSBmZHRfY3B1X2ludGNfcGhhbmRsZV90
b19oYXJ0aW5kZXgoKQo+ICAgbGliOiB1dGlsczogVXNlIGZkdF9jcHVfZ2V0X3RpbWViYXNlX2Zy
ZXF1ZW5jeSgpCj4KPiAgaW5jbHVkZS9zYmlfdXRpbHMvZmR0L2ZkdF9jcHUuaCAgICAgICAgICAg
ICAgIHwgIDYwICsrKysrKysKPiAgaW5jbHVkZS9zYmlfdXRpbHMvZmR0L2ZkdF9oZWxwZXIuaCAg
ICAgICAgICAgIHwgIDM1ICsrLS0KPiAgaW5jbHVkZS9zYmlfdXRpbHMvaXJxY2hpcC9pbXNpYy5o
ICAgICAgICAgICAgIHwgICAyICstCj4gIGluY2x1ZGUvc2JpX3V0aWxzL3NlcmlhbC91YXJ0ODI1
MC5oICAgICAgICAgICB8ICAgMSArCj4gIGxpYi91dGlscy9jYWNoZS9mZHRfY21vX2hlbHBlci5j
ICAgICAgICAgICAgICB8ICAyMiArLS0KPiAgbGliL3V0aWxzL2NhY2hlL2ZkdF9zaWZpdmVfZWMu
YyAgICAgICAgICAgICAgIHwgICAxICsKPiAgbGliL3V0aWxzL2NhY2hlL2ZkdF9zaWZpdmVfcGwy
LmMgICAgICAgICAgICAgIHwgICAxICsKPiAgbGliL3V0aWxzL2NwcGMvZmR0X2NwcGNfcnBtaS5j
ICAgICAgICAgICAgICAgIHwgICAxICsKPiAgbGliL3V0aWxzL2ZkdC9mZHRfY3B1LmMgICAgICAg
ICAgICAgICAgICAgICAgIHwgMTE4ICsrKysrKysrKysrKysrCj4gIGxpYi91dGlscy9mZHQvZmR0
X2RvbWFpbi5jICAgICAgICAgICAgICAgICAgICB8ICA0MSArKy0tLQo+ICBsaWIvdXRpbHMvZmR0
L2ZkdF9oZWxwZXIuYyAgICAgICAgICAgICAgICAgICAgfCAxNTEgKysrKystLS0tLS0tLS0tLS0t
Cj4gIGxpYi91dGlscy9mZHQvb2JqZWN0cy5tayAgICAgICAgICAgICAgICAgICAgICB8ICAgMSAr
Cj4gIGxpYi91dGlscy9oc20vZmR0X2hzbV9hbmRlc19hdGNzbXUuYyAgICAgICAgICB8ICAgMSAr
Cj4gIGxpYi91dGlscy9oc20vZmR0X2hzbV9zaWZpdmVfdG1jMC5jICAgICAgICAgICB8ICAyNCAr
LS0KPiAgbGliL3V0aWxzL2kyYy9mZHRfaTJjX3NwYWNlbWl0LmMgICAgICAgICAgICAgIHwgICAx
ICsKPiAgbGliL3V0aWxzL2lycWNoaXAvZmR0X2lycWNoaXBfYXBsaWMuYyAgICAgICAgIHwgIDIx
ICstLQo+ICBsaWIvdXRpbHMvaXJxY2hpcC9mZHRfaXJxY2hpcF9pbXNpYy5jICAgICAgICAgfCAg
MTkgKy0tCj4gIGxpYi91dGlscy9pcnFjaGlwL2ZkdF9pcnFjaGlwX3BsaWMuYyAgICAgICAgICB8
ICAyMSArLS0KPiAgbGliL3V0aWxzL2lycWNoaXAvaW1zaWMuYyAgICAgICAgICAgICAgICAgICAg
IHwgICA2ICstCj4gIGxpYi91dGlscy9tYWlsYm94L2ZkdF9tYWlsYm94X3JwbWlfc2htZW0uYyAg
ICB8ICAgMSArCj4gIGxpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfbWJveC5jICAgICAgICAg
ICB8ICAgMSArCj4gIGxpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfbW0uYyAgICAgICAgICAg
ICB8ICAgMSArCj4gIGxpYi91dGlscy9yZWdtYXAvZmR0X3JlZ21hcF9zeXNjb24uYyAgICAgICAg
ICB8ICAgMSArCj4gIGxpYi91dGlscy9yZXNldC9mZHRfcmVzZXRfYXRjd2R0MjAwLmMgICAgICAg
ICB8ICAgMSArCj4gIGxpYi91dGlscy90aW1lci9mZHRfdGltZXJfbXRpbWVyLmMgICAgICAgICAg
ICB8ICAgNyArLQo+ICBsaWIvdXRpbHMvdGltZXIvZmR0X3RpbWVyX3BsbXQuYyAgICAgICAgICAg
ICAgfCAgIDggKy0KPiAgcGxhdGZvcm0vZ2VuZXJpYy9lc3dpbi9laWM3NzB4LmMgICAgICAgICAg
ICAgIHwgICA5ICstCj4gIHBsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvYXJpYW5lLmMgICAg
ICAgICB8ICAgNyArLQo+ICBwbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL29wZW5waXRvbi5j
ICAgICAgfCAgIDcgKy0KPiAgcGxhdGZvcm0vZ2VuZXJpYy9wbGF0Zm9ybS5jICAgICAgICAgICAg
ICAgICAgIHwgIDEwICstCj4gIHBsYXRmb3JtL2dlbmVyaWMvc2lmaXZlL3NpZml2ZV9kZXZfcGxh
dGZvcm0uYyB8ICAgMSArCj4gIDMxIGZpbGVzIGNoYW5nZWQsIDMyNyBpbnNlcnRpb25zKCspLCAy
NTQgZGVsZXRpb25zKC0pCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL3NiaV91dGlscy9m
ZHQvZmR0X2NwdS5oCj4gIGNyZWF0ZSBtb2RlIDEwMDY0NCBsaWIvdXRpbHMvZmR0L2ZkdF9jcHUu
Ywo+Cj4gLS0KPiAyLjUyLjAKPgo+IGJhc2UtY29tbWl0OiA2YWQyNDZhMTQ5NDgwN2VlOTFlMzZm
ZmNmNjBlNGMzMGJiMzA5ZDQ1Cj4gYnJhbmNoOiB1cC9mZHQtY3B1Cj4KPiAtLQo+IG9wZW5zYmkg
bWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgpSZWJhc2VkIGFuZCBhcHBs
aWVkIHRoaXMgc2VyaWVzIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAK
Ci0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==

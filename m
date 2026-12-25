Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE62F606A687
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JpMpYxix;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=vI0rmCTR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OYlnpAW5YOpB1dBciBtEgLIIabsAKHHf/Zd9UDllM7U=; b=JpMpYxixbWQiDHWifXwWjmBrLJ
	n2OGGXtLRAx0JtW3mmoduulwrgvUJhvwQM6TQ51P1A6g9/3D44ideSay3ZZboQ7cKmg/xUfgs2F/g
	KCYDrl02O3qE2Wxdun124Q0ze2SOoDZIFM9vbb9nQrLZ/FESGU5Po3/T03/aSDu1VOI9VfR7T1Yw7
	PeCv5z4XtNvoPvhuW50At0TkvggaCl4yDto1/IyQFQmtAbauPxj7U6AKFgzR+4Pkyj8EvVg7FhDMX
	3qwdEiL0gO252K4HLMxbO7KQCR4H35YWdjhx3iCBucuf6ywcpCn02DANQx/hpZHsMeWiKAjA32FLO
	JNcVktNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BA-0000000GH4G-21Wc;
	Fri, 25 Dec 2026 11:09:44 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3B6-0000000GH2y-1rZb
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:09:43 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4f14c448f17so779856f8f.1
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:09:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196978; cv=none;
        d=google.com; s=arc-20260327;
        b=jO4BIUZr7ClKOsYOO0wXOgIfzwkN5Rx+oYYsLd8qVixIsnPlgafzDSuqeM2nRKDAoD
         HYPh4b602JfO0IR8wDU/Xg01wIPjylRbst/m2Tutos3SZ0F9epdxxi3+0XOVgyKDumO0
         8feerRGn+5fQlQBQagOWPVg1Hz8O/btX4QmUKZAOXIQBLBzq7dINNYO3YBHv6J69LVtJ
         9kJRx5fE4m55d/FMz/Hi4NK0GRZJWiUoelzracdRw01Rcal5B3cUqAkNtTLsTrPcPJEc
         YerkJ7Gubg3HpDHxqcYGt7E60d+XtnCOH8sEmYEH+TBQqnOeacRXNWWujN1tCD/9x/U2
         Fg7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dekQg4aUAwk58nhrvUmhcoR6ytBtIAb29mKro4nC8q0=;
        fh=v+pJtCwJNi25dvCTaWP6Ht3jLwkygL1HTn59hwIJBb8=;
        b=tCeoDg2Z8a0o4o8ROQqa/jr+PSUJBLXRZ/Y0X0SOHCYtxRc9JFKOa34QxbiXh1CsU9
         bQHfioJzjEfKT62lSYFnCT9NPJlZlUAqJVjXckbi9rS246Sc5BQRGUSEeGN3eEFle0H5
         aKGIhLhae6lcNWoZOLTS+Eur9Rhv0KYJZ4ods2lN6dh85ThGDME5Abgy2MZQp6NklzWE
         kt7kQlPGi6i/+oRFDpfhQw/VrI0RZG3zAXOlDjOEhZQKDzD3aw/g+jG2ost7ML6bH0Kr
         9sH6piox/k8GRmbQB/1GJK9WJ+62zVMQIiMwjwUNPxs3qu5UEfsU5xigMtuzE1yeKAvi
         JuDw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798196978; x=1798801778; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dekQg4aUAwk58nhrvUmhcoR6ytBtIAb29mKro4nC8q0=;
        b=vI0rmCTRM5bO4QXEiBOZtz0TKG2d0R4tr0gPGg9SMV5PyduFvPRtiVhvbfiwXWLl6k
         dlx3ydKkrf/HPGzF30KVOEazD138+ivDb8as4fEx2PiW0vgUS8zOHdmgJQl+tRyJPoZQ
         fTlrrhiL9gPkexLsGBGFTa17gJqWovKl+JuwhyRfJkt4QXRjGewSTUfhbM0uHER0pGWv
         WZoWhk7T/Vr1GAnSFjYpDU9xMmkUUILjYoek5IUhWvevw1FdVqdmymNdxXytVXtlA8bu
         CnzjXRPKYTwlRExXQEFAvITju3I1VBYp3Lc0dgAbKA4tlGeE30K3MasUMTCRRKncG8oO
         BbEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196978; x=1798801778;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dekQg4aUAwk58nhrvUmhcoR6ytBtIAb29mKro4nC8q0=;
        b=cRmNP5EGHBlLKYUqew9pjn0qbyRyALVogk2p8tui+jxmnO4vtOsSef5tnqJPsQtZBh
         a71I9bQRHfV/x68/VGbnag2vuOr+CvQEKvLMUvtVaIirRxNAH6GYyKbf1k3mMCEXDX59
         iiiWrX0clOLsjvrhNpxgRVFw0kVQgFG5qP0yxDEGJ5mU80sryZ9YK7BZMz+alviH6ymf
         IhJk5L6mc17j/7RtBXfUjOygzS+wRZ66Ht12q8yGj5xvOeYhUPeYzFT5tqF5nVnag3N0
         pJz3Sv13KBseTD2FHTs5W49TIZCSgjaMOK89Lr4kS6LaKXBlcZ2zIONRKV3EAlIzenVa
         bucA==
X-Gm-Message-State: AB4q+uEXMlCIO2U8vWBABFUJMwrRMHmlF1E3lMlvYfuiPKDByNqiqxK5
	4Q/Acgk0lcBb8qJqonwKBGqfYBGQHbPRyiHnayJ2Bdo2DlQ1tLPV3KXGmcpXLEtvhSJCT5fj51T
	V2jko/CnA3rFY9oS83MDZ6ObVuEdvujoFO4Ih+JAgsw==
X-Gm-Gg: AZFdTZcsgVnSaXw7kJ5YTgd1JHZ4pr4vnrM+umjcBxfO0V66gqR6xNQv50eIsRx4j2k
	qy2RaUN1sJ8OeQQzXv6754ALDaCGIzQLJ7QRO1PA2bA3zV0NFzUdNOhYQm/B3OIb5Hos4veIX0S
	kZb7eKstr3NDUvgta0huzcK71+o7pGwifdvrZiNsoKKai8Idy5iENfbS2eB6orQ+pjYF1r8F20r
	86dve4oIemeNFNmmmYbuMdqYKsmJeBieI4OrdTjlDZQO4KVJ/m/qK9TTekKwr8zSju0OOF60y5u
	RZhrcLpfI3XGHFbhHK89rXjkpSWOm2gp5ZHfNb59lovSfBYrkdbbDTw3e5vxy3Rdm3XCM3eLxiF
	7f9SfTIIzD/0XkoBulTE9cLEVspN4nBcfZMU2GvPjBmfcLf6bZEYG8qS+vzU9MG/5TASicmYq3i
	Nl6MCwJgKgJ5p8SzWAsy+WCB/kj19Xs2aFsCllpjoZkovyk6MU5XQKyjMLbXcqFHsYnmWfxuXIL
	M5++A==
X-Received: by 2002:a05:6000:471b:b0:48c:585b:8825 with SMTP id
 ffacd0b85a97d-4f00dc0af06mr21969769f8f.18.1798196978513; Fri, 25 Dec 2026
 03:09:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com> <20261213-dr1v90-non-cacheable-wip-v2-2-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-2-76fa0bb1b4b7@zohomail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:25 +0530
X-Gm-Features: Aa3M54oFksQfy8eZCk3yoAHwGrrQU8QfVdGwO15AOXsiCXHaQYOZAt-XBxTZE0I
Message-ID: <CAAhSdy3hqMOPLR-QKNgZjZEP99TxdgSocaZQ06EG3EM38_N2Jw@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] lib: utils/timer: mtimer: add Nuclei UX900 compatible
To: Zhuxu Ran <zhuxu_ran@zohomail.com>
Cc: opensbi@lists.infradead.org, Junhui Liu <junhui.liu@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_030941_499867_E7D13909 
X-CRM114-Status: GOOD (  14.90  )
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

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MDnigK9QTSBaaHV4dSBSYW4gPHpodXh1X3JhbkB6
b2hvbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIHRpbWVyIHVuaXQgaW4gdGhlIE51Y2xlaSBVWDkw
MCBpcyBjb21wbGlhbnQgd2l0aCB0aGUgQUNMSU5UCj4gc3BlY2lmaWNhdGlvbi4gQWRkIHRoZSBj
b21wYXRpYmxlIHN0cmluZyBhbmQgcXVpcmtzIGZvciBpdHMgTVRJTUVSIHBhcnQsCj4gd2hpY2gg
b25seSBzdXBwb3J0IGFsaWduZWQgcmVhZCBhbmQgd3JpdGUgYWNjZXNzIHdpdGggV09SRCBzaXpl
IFsxXS4KPgo+IExpbms6IGh0dHBzOi8vd3d3Lm51Y2xlaXN5cy5jb20vdXBsb2FkL2ZpbGVzL2Rv
Yy9OdWNsZWlfUklTQy1WX0lTQV9TcGVjLnBkZiBbMV0KPiBTaWduZWQtb2ZmLWJ5OiBaaHV4dSBS
YW4gPHpodXh1X3JhbkB6b2hvbWFpbC5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0
ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpSZWdhcmRzLApBbnVwCgoKPiAtLS0KPiAgbGliL3V0
aWxzL3RpbWVyL2ZkdF90aW1lcl9tdGltZXIuYyB8IDYgKysrKysrCj4gIDEgZmlsZSBjaGFuZ2Vk
LCA2IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9saWIvdXRpbHMvdGltZXIvZmR0X3Rp
bWVyX210aW1lci5jIGIvbGliL3V0aWxzL3RpbWVyL2ZkdF90aW1lcl9tdGltZXIuYwo+IGluZGV4
IGQ1NTIwZmFkLi43NTkyNDhmYyAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvdGltZXIvZmR0X3Rp
bWVyX210aW1lci5jCj4gKysrIGIvbGliL3V0aWxzL3RpbWVyL2ZkdF90aW1lcl9tdGltZXIuYwo+
IEBAIC0xNTYsOCArMTU2LDE0IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgdGltZXJfbXRpbWVyX3F1
aXJrcyB0aGVhZF9hY2xpbnRfcXVpcmtzID0gewo+ICAgICAgICAgLmhhc182NGJpdF9tbWlvICAg
ICAgICAgPSBmYWxzZSwKPiAgfTsKPgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0IHRpbWVyX210aW1l
cl9xdWlya3MgbnVjbGVpX2FjbGludF9xdWlya3MgPSB7Cj4gKyAgICAgICAuaGFzXzY0Yml0X21t
aW8gICAgICAgICA9IGZhbHNlLAo+ICt9Owo+ICsKPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBmZHRf
bWF0Y2ggdGltZXJfbXRpbWVyX21hdGNoW10gPSB7Cj4gICAgICAgICB7IC5jb21wYXRpYmxlID0g
Im1pcHMscDg3MDAtYWNsaW50LW10aW1lciIgfSwKPiArICAgICAgIHsgLmNvbXBhdGlibGUgPSAi
bnVjbGVpLHV4OTAwLWFjbGludC1tdGltZXIiLAo+ICsgICAgICAgICAuZGF0YSA9ICZudWNsZWlf
YWNsaW50X3F1aXJrcyB9LAo+ICAgICAgICAgeyAuY29tcGF0aWJsZSA9ICJyaXNjdixjbGludDAi
LCAuZGF0YSA9ICZzaWZpdmVfY2xpbnRfcXVpcmtzIH0sCj4gICAgICAgICB7IC5jb21wYXRpYmxl
ID0gInNpZml2ZSxjbGludDAiLCAuZGF0YSA9ICZzaWZpdmVfY2xpbnRfcXVpcmtzIH0sCj4gICAg
ICAgICB7IC5jb21wYXRpYmxlID0gInNpZml2ZSxjbGludDIiLCAuZGF0YSA9ICZzaWZpdmVfY2xp
bnRfcXVpcmtzIH0sCj4KPiAtLQo+IDIuNTYuMQo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBs
aXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QK
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F174606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 06:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M2fuEl8B;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bosc.ac.cn header.i=@bosc.ac.cn header.a=rsa-sha256 header.s=default header.b=p8dq+w76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:From:MIME-Version:Date:Message-ID:
	Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=elsrqKlY18uG7+OM4GUc7OqAk7C9vfZt5ryC6kqiQ9I=; b=M2fuEl8B+thRbg/Jx7/aDPeTIZ
	PdFK/MDxZu27sUS/uXj2/+/9b3C2qtkqEgsYWtBhQjmJXR92r1u2idRqF7eICp0u6n62GqJePhJsW
	s5wMApvo+pzHHVAlBeEivO4Ci57ER3MtNppJumq/ow5aVRwBlo4Mgze+OEsDNrVtzskBw70fJ7KY1
	dxqpGWlOCJTDT5FEh6Ih3LQh6iKLpC/PXeuTUo40f7gWFsyk4Qiw77XaS1+FoO2tt4R1TYkw97Ev6
	+21Moca0PtZhTk4Suu7yuvGJY6Z1B+pWBMZyjW1SxeXuvkEgKBT5u/x8hSRAjl25LrIwootqrZmu3
	A7y5Xg+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtoW-0000000HNPT-3pBK;
	Fri, 11 Dec 2026 06:09:04 +0000
Received: from out28-128.mail.aliyun.com ([115.124.28.128])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtoR-0000000HNNn-3ag7
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 06:09:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=bosc.ac.cn; s=default;
	t=1796969327; h=Message-ID:Date:MIME-Version:From:To:Subject:Content-Type;
	bh=ws39TYohXbi2WnXPJ/nnHnVpTrG+v3p7m0iXM65Riuo=;
	b=p8dq+w76uL1mrj47C6A8z1O+Uw5LfJGIN0N9u56tLsFom6+wDXILfbn+tNx2/WFwBHmvMXMPXjlc0qNPJ7pDlgOUO404F7WStFCcwiBt9Z8qKGLvY+AAlQVqhuWb6Hcd51BgfWiDCOf4kszK6Y/3JBt4AiGf2Ha8mnakV8BsOgNmnb0zWB/vYgy0kkvE+DMCYiIilT3lS6HUGwnIxhd7bDzoUzFqyCGrpsL/Sd2qh5+VcQKBIAy19msoRy+3xkFXrV39bsPCLdKWaSmkoifBIV76+Mi1881YfdMxYfo+nktd4mqL4lLgqzaD7I5lC46hPPBqZ9ME6+x02YB8BQ2wNg==
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.2379344|-1;BR=01201311R391S56rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.102734-0.00117002-0.896096;FP=3132760272466046229|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=gaochengbo@bosc.ac.cn;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kLKnPQi_1796969325;
Received: from 172.28.101.160(mailfrom:gaochengbo@bosc.ac.cn fp:SMTPD_---.kLKnPQi_1796969325 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 14:08:46 +0800
Message-ID: <63ed75d1-6ab1-4163-a448-aca7a7df968d@bosc.ac.cn>
Date: Fri, 11 Dec 2026 14:08:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: Chengbo Gao <gaochengbo@bosc.ac.cn>
To: guoyaxing@bosc.ac.cn, wangran@bosc.ac.cn, majiuyue@bosc.ac.cn,
 gaochengbo@bosc.ac.cn, opensbi@lists.infradead.org
Subject: [RFC] Handling unsupported vector MMIO access faults
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220900_439695_EF8BB72E 
X-CRM114-Status: UNSURE (   6.90  )
X-CRM114-Notice: Please train this message.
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpJIHdvdWxkIGxpa2UgZmVlZGJhY2sgb24gd2hldGhlciBPcGVuU0JJIHNob3VsZCBw
cm92aWRlIGFuIG9wdGlvbmFsCndvcmthcm91bmQgZm9yIHBsYXRmb3JtcyB0aGF0IHJlamVjdCB2
ZWN0b3IgYWNjZXNzZXMgdG8gY2VydGFpbiBNTUlPLAp3cml0ZS1jb21iaW5lZCBvciBQQ0llIEJB
UiBtYXBwaW5ncy4KClN1cHBvcnQgZm9yIHZlY3RvciBhY2Nlc3NlcyB0byBzdWNoIG1hcHBpbmdz
IGlzIGltcGxlbWVudGF0aW9uLWRlcGVuZGVudC4KU29tZSBDUFVzIHBlcm1pdCB0aGVzZSBhY2Nl
c3Nlcywgd2hpbGUgb3RoZXJzIHJhaXNlIGxvYWQgb3Igc3RvcmUgYWNjZXNzCmZhdWx0cyBldmVu
IHRob3VnaCBzY2FsYXIgYWNjZXNzZXMgdG8gdGhlIHNhbWUgbWFwcGluZyBzdWNjZWVkLiBUaGUg
cHJvYmxlbQpjYW4gYWxzbyBvY2N1ciB3aXRoIHZsPTEsIGFuZCB0aGUgc2FtZSB2ZWN0b3IgaW5z
dHJ1Y3Rpb25zIHdvcmsgb24gb3JkaW5hcnkKRFJBTS4KCkNvbXBpbGVyIGF1dG92ZWN0b3Jpc2F0
aW9uIGNhbiB0dXJuIGFuIG9yZGluYXJ5IG1lbWNweSgpIGludG8gdmVjdG9yIApsb2FkcyBvcgpz
dG9yZXMsIHNvIGFwcGxpY2F0aW9ucyBhbmQgbGlicmFyaWVzIG1heSBlbmNvdW50ZXIgdGhpcyB3
aXRob3V0IGV4cGxpY2l0bHkKcmVxdWVzdGluZyB2ZWN0b3IgTU1JTyBhY2Nlc3MuIEEgcG9zc2li
bGUgbWVjaGFuaXNtIHdvdWxkIGxldCBhZmZlY3RlZApwbGF0Zm9ybXMgb3B0IGluIHRvIGFuIGFj
Y2Vzcy1mYXVsdCBlbXVsYXRpb24gcGF0aCwgd2hpbGUgbGVhdmluZyB0aGUgCmRlZmF1bHQKT3Bl
blNCSSBiZWhhdmlvdXIgdW5jaGFuZ2VkLgoKQSBmaXJzdCBpbXBsZW1lbnRhdGlvbiBjb3VsZCBp
bnRlcmNlcHQgc3VwcG9ydGVkIHZlY3RvciBsb2FkL3N0b3JlIApmYXVsdHMgYW5kCmNvbXBsZXRl
IHRoZSBvcGVyYXRpb24gdXNpbmcgc2NhbGFyIGFjY2Vzc2VzLiBJdCBjb3VsZCBiZSBsaW1pdGVk
IHRvIAp1bm1hc2tlZAp1bml0LXN0cmlkZSB2bGUvdnNlIGluc3RydWN0aW9ucyBmb3IgaG9zdCBV
LW1vZGUgYW5kIFMtbW9kZSwgcHJlc2VydmUgdGhlCm9yaWdpbmFsIHRyYW5zbGF0aW9uIGFuZCBQ
TUEgY2hlY2tzLCBhbmQgcmV0dXJuIHRoZSBvcmlnaW5hbCBmYXVsdCBpZiBzY2FsYXIKZW11bGF0
aW9uIGZhaWxzLiBJdCB3b3VsZCBiZSBkaXNhYmxlZCBieSBkZWZhdWx0IGFuZCB1c2VkIG9ubHkg
Zm9yIAptZW1vcnktbGlrZQptYXBwaW5ncyBleHBsaWNpdGx5IGFsbG93ZWQgYnkgdGhlIHBsYXRm
b3JtLiBDb250cm9sIHJlZ2lzdGVycyBhbmQgTU1JTwpyZWdpb25zIHdpdGggcmVhZCBzaWRlIGVm
ZmVjdHMgd291bGQgbm90IGJlIGVtdWxhdGVkLgoKQmVmb3JlIHByZXBhcmluZyBwYXRjaGVzLCBJ
IHdvdWxkIGxpa2UgZmVlZGJhY2sgb24gdGhlc2UgcXVlc3Rpb25zOgoKMS4gV291bGQgYW4gb3B0
aW9uYWwgY29tbW9uIGhlbHBlciB3aXRoIHBsYXRmb3JtLXByb3ZpZGVkIHBvbGljeSBiZQogwqDC
oCBhY2NlcHRhYmxlLCBvciBzaG91bGQgdGhpcyByZW1haW4gZW50aXJlbHkgcGxhdGZvcm0tc3Bl
Y2lmaWM/CgoyLiBJcyBsaW1pdGluZyB0aGUgZmlyc3QgdmVyc2lvbiB0byB1bm1hc2tlZCB1bml0
LXN0cmlkZSBhY2Nlc3NlcyAKYWNjZXB0YWJsZSwKIMKgwqAgd2l0aCBtYXNrZWQsIHN0cmlkZWQs
IGluZGV4ZWQgYW5kIHNlZ21lbnQgYWNjZXNzZXMgcmV0YWluaW5nIHRoZWlyCiDCoMKgIG9yaWdp
bmFsIGZhdWx0IGJlaGF2aW91cj8KCjMuIFNob3VsZCBlbXVsYXRpb24gc3VwcG9ydCBmb3IgV0Mg
YW5kIG5vbi1jYWNoZWFibGUgbWFwcGluZ3MgYmUgaW5jbHVkZWQgaW4KIMKgwqAgdGhlIHNhbWUg
bWVjaGFuaXNtLCBvciBzaG91bGQgdGhlIGZpcnN0IHZlcnNpb24gdGFyZ2V0IG9ubHkgZXhwbGlj
aXRseQogwqDCoCByZWdpc3RlcmVkIE1NSU8gYXBlcnR1cmVzPwoKVGhpcyBSRkMgZG9lcyBub3Qg
aW5jbHVkZSBhIHBhdGNoIHlldC4KCkkgYW0gbm90IGN1cnJlbnRseSBzdWJzY3JpYmVkIHRvIHRo
aXMgbGlzdC4gUGxlYXNlIENjIG1lIG9uIHJlcGxpZXMuCgpUaGFuayB5b3UuCgpSZWdhcmRzLAoK
Q2hlbmdibyBHYW8KCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3Bl
bnNiaQo=

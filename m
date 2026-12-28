Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43AA606A31F
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 03:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBwfcRZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8HZd3f0jyAOPJHEUEjay/pkZBb2DhJpG2k+bQahQW84=; b=iBwfcRZ3YsR71jqhfce3TUHEsW
	aWVAZ7LM8kd4JScFkWWfhweZB5ay1C/2CQxac9u/mOlch6mBkuCQ7kW2QRAv8zYSO4pvunC47xqrD
	PW2e7Tc4zBLr/TiQFBkJI9LjeLZujqh782Ebdnan3eO8n7lSvm/yge7h3nAW3tg3zGvDveiFPETcV
	1sBHLkspCPnAorxOchIO6hK7MM9qqCtE/+zIVGuOXNi9l0sJDa8WZNq23y61f8USSLnafJo9QLn6g
	LWglpw2MejbHQMTURtabC+YMY5Kptl4Ff0z33YqgrRYshKO7GVg3ilfZyA8EyNugw56UhjzIUdnjN
	SbQXUn6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi10a-00000001V5A-1taW;
	Mon, 28 Dec 2026 03:02:48 +0000
Received: from [2406:e500:4440:2::71f] (helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi10X-00000001V45-2USW
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 03:02:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=FnQMytazAtgH4hJ3dWXF6PIAMTrzUi9OKt1DR3i9fkV5RMz5s+E2ro7qhRAgmZbxiiTCFTBsqcCS9G+GVf4h0aDUejkPyDI6sRcOF8l7UwlE+ZP1IDH9JwLTp5CpsmxGSOezWiemSRuryzLDGqoV48CMIk8CNxeIdqd2rQYWuSpP0ex4CcIPbSTUYAaBZCPejVHiyPvePfEdQQNN1J/+rpo2tXwvZu0H0ExYY4TbDhxjf98wtPoWV5WPWu75ah+w0/BaIhCsY0IeS9l1aWIFAMYbGPeC+EXJGfLpti7KPjm9BLBmjf8FInx6t/Uz0lbESiZkpCatxovITSNjTeYing==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1T9jXnHrRtM92Ao0VPKOPX7MiaigKxKBVDoXwfxDcvc=;
 b=amK+hp2M9AqncG2lIJguqej3HTezzp/bYY4z1jDE+skOsbJgKmS6RTkmOdU2dX0rydOI2xDJXo8cHcfWEAtEjmvsWKp+SNRC8lcxPC+C8P0IQu9khjwnU/gPna+RjQ40FogZBR79L1C8XU1xSdMK3gK6BMFqBojudhNBefoSEQ1B+fk2m9ZEKO8yO6JTN//5/tVGpmrh1g4tzaGRK/4gCfg5uNpSQwLi42rLaISP8b2zuXdcmi95TcImqqZd9esqhE+LckNDjE43GwvweoZgQaK6VKiE4fSi4tpaYZpIqfeUw6yaxjhTlU5b6dslD5CcJ208sbJ//wnUMh5hm8Dqhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0616.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Mon, 28 Dec
 2026 03:02:29 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Mon, 28 Dec 2026 03:02:29 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Anup Patel <anup@brainfault.org>
CC: "opensbi@lists.infradead.org" <opensbi@lists.infradead.org>,
	"rahul.pathak@oss.qualcomm.com" <rahul.pathak@oss.qualcomm.com>
Subject: Re: [PATCH] lib: utils/mailbox: Make the RPMI message timeout
 configurable
Thread-Topic: [PATCH] lib: utils/mailbox: Make the RPMI message timeout
 configurable
Thread-Index: AQHdkqULPj5ZqkcN7kenwosLdwmXqbdw35uAgADq2QA=
Date: Mon, 28 Dec 2026 03:02:29 +0000
Message-ID: <61c207c5-2399-4f85-83c6-fc839bf6fd4b@starfivetech.com>
References: <20261223061526.2957840-1-joshua.yeong@starfivetech.com>
 <CAAhSdy2jcQrQiyS+MW+LveBEXph+C79g4z4EJ85WMq=iQNPb=A@mail.gmail.com>
In-Reply-To: <CAAhSdy2jcQrQiyS+MW+LveBEXph+C79g4z4EJ85WMq=iQNPb=A@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0616:EE_
x-ms-office365-filtering-correlation-id: 57338d24-0a48-4408-a23e-08df648f0253
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|56012099006|4143699003|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: HiqZFH6845JCCkx0/tdOnRSNiKrYV35Lrl7z12YJrqwNb25+jykkDmz7jKTA3KWIjM6gPmX7qiVkKDY3TlSHKkdxKNl+rzu41itNNgirAoQnBJRgHEbd35H5VRrhFPBzr87f0mDG3I//Bz6/1uBt+XiJjOleriVzQvPF6FiuBlF04zMcVDJbvmBGFl6ykfen3hbsbbTBCBWi/0/tF1b0wBIm4ij+A1TbVZCcxl8oVyYF/ig3JXg+tHP7tp3at87rESFsBx702kXnHTiX/TPkVtppUPYcYt3P7XrFR5563xhPn+eGbu70xhZcPq7PDdyYPrkKYhh68ClI/7yIOQc5cdqdyFInzUG/f86qVj5Sq0r/RW9r11Y6SVT8ijI7XEGdZsCRzcWZlmSvL978ceb4Xj948RVZ7Gpv4iDoE+XQPyWrViHmy0mrKpZNVFZLmvN3OQkG3FLLrUV8gp81Og75UnAmphISjTUf16iu586fJ7f0L5QuwLGkviHzbTxL13K9dqhviUK5wwCZsy4svgZemhHjR0UeQAA5GbmpVJ9F6+VcBjLYpS3W028nouPputd/
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bE9Lci9KWUhXekN6OUQvbWxLbDNnZm1Hb1JhT1BWZGFLaU9qa1Bpa2dKazRS?=
 =?utf-8?B?ZnBwVWxiMFN0L0VPZU5ZUWMwTDlpOVR6dFQ3WDIvK2JMOThKaTRmaXpvVG1n?=
 =?utf-8?B?UjE2Q1VlOVFoaDdzYjdGUmpvK2dabmVXcWtKZExGTXMzMFNHQVlibGFxYkZJ?=
 =?utf-8?B?bmtQYXRZWjNmWkxZbkNCNXVPaXpNemxBN0x5d0RPbnJLNkxZZ3diZGlJSThS?=
 =?utf-8?B?OVlzVFNmWTFpOStoMlRteVVQQTZuODVVSDhKWlU2UW9ucXVQeXBsdWZSYXFx?=
 =?utf-8?B?WHhPZnVCcG1vMnByVitTWERoSnhHNnFMUVhKWkFodzBPU2Q0MFFCQ2hoc0RW?=
 =?utf-8?B?RFNIUGlWdWpPcTMweC9GK05sWVNqcDdCTUJXSEdkMkkrTXhFSTQ0aVBoSW1L?=
 =?utf-8?B?dVJzTHNNN3M3MUVuejRMMlJrU2FQS1d2aDhFeGdvd3dYMW9Ua3NHN2t5OGEr?=
 =?utf-8?B?K3lPcnRFSW9ldkFubmdzbUdSOTVqUzBrMlgvUE5EOTdQVit6bnlHdWdZZUY0?=
 =?utf-8?B?VkQ3VVNGZ2dsa0wvZmVMSDd2b1prcUNmYkd3Z2xoeXA2b2FHNWVDZlcxUXA4?=
 =?utf-8?B?ZDV1Ymc1MllpSDBnelVDckxqbzZSNTdURVIwUUNLQytidEtIZE9xZndieXZ5?=
 =?utf-8?B?T2wzU2JaNkZPaTNYcUlQdGhmbXk3Q0dHUkhMRzdmRUhBZzdkQ0IvUE5oZmU4?=
 =?utf-8?B?bjVrTVVqVGJnVkZHNmJrbDcwMSt4bmRCeHpwbFhibStTaDY0SGFER2Rla0ox?=
 =?utf-8?B?SHFqNnZPV0p6cUhxcHdXL2k0SnBDWXZkYnRCOVFYck1KT1pvYkVSZnEvWUZq?=
 =?utf-8?B?bUlCMVkwbEVaQVhvQmF4QjRTdDhPcEgwQ05OdUxGTTQ4U29QZUI0ZHQ5VFhi?=
 =?utf-8?B?dVhIVU5RYnkrTEswbmZZb20ydWNJMWFNM0ZMdWZtenBjTmhXV2hBK3ZyaHpG?=
 =?utf-8?B?aFRITE10NjhsUlE3dDN0TFBtQXVzbHVNV1R6SUd5WnE5cHpLc3NjK0VpT2Fv?=
 =?utf-8?B?MDVVdm9kakZZaDFaR2E1cG40d3BqaWpDYUE4cEZPSHhFQzIzRUZTRmhRVjdD?=
 =?utf-8?B?VHkwZVovNjJxWkRPY3lVSUZKU0xER0JDSFVHamdaVEVZbG1Vb1pwT0hNSnJF?=
 =?utf-8?B?YVNHWXJlSjNxaHYrRlAzcDE3eWZwY0dWNGpQZUhVMmVWamIwTXpZeHJvbGFR?=
 =?utf-8?B?a3l0LzhxWEJpVXA0U3EvTkJmaFgvN1hmbHBUZVlLa0JLZ0pNNTFGc0ZUcHJF?=
 =?utf-8?B?bnBsMUUwSnBkU0tWYXJyT3hpdlNpZnREUDNvelh5Wk9OaWR0UENnSnVBN3B2?=
 =?utf-8?B?NnFodE4yYkk1dHlaaktoREV3OFgyVFgvcUVWbnk1QjJMcTI5UkVOTXAzVEFy?=
 =?utf-8?B?am11TC9OMUdkK25IQklJZkdxT2t6cVNlNFErdEduTy8waFlsUDR4bnlkbUZJ?=
 =?utf-8?B?d3pDM3Y0ZStxcStBVmE4QWUza0crMzBpV3NvYmt2RHVyT3Brc0VhQVQ3VTJM?=
 =?utf-8?B?K2s0elo2RS9penZsM29HS0t3UDBzVVV5b2ZvR1dYUVdvQ1FnRkwxK1IxS1Jr?=
 =?utf-8?B?ZU5aR3lkeGpmR2p6d05Ic096MU1NK1Y1S0hQdlVvNlByTEJhQmkvZ2QxT01k?=
 =?utf-8?B?eGVJcnBXUjRESWc0TFB1RVhkcVJrQ0pCalY2RTBYYVRJRk1pNXUyaXRycFha?=
 =?utf-8?B?N2dQTjk1UTVBb09aYi9XdWErT2dnL3ZybkgxK0g4Q0Nvejg1MDMxaUVwK3cr?=
 =?utf-8?B?MUEwczZDeWk2ZFFnc1J1T3AzTE1WU2RYeHBjVEFTTnlsd2I5NEdJV3NJa0xH?=
 =?utf-8?B?MTFlRXpkeGtFb1dLTlFOV0trYXFNc1Q3bm50d0QzRGtkR3F5bVJvS282TGFa?=
 =?utf-8?B?ajJjVklFRzcxRWJaQ0tSQjZiM0RjQU9PbTN1NFFlNlRWSGdwdEVCZU03R3pQ?=
 =?utf-8?B?MDBTM3ROOHZlQzdHdHoycTdUSmh4dHhQbHBYWjlrK2xoWVBvSngyWjJkMXhW?=
 =?utf-8?B?Q1o4VU1iOXdVVkxHUU43VEV5ZkJhQ0Y3QzI0a05Rbk5aN3NDbTlqdmVMQXdw?=
 =?utf-8?B?R2tNampXS09RaDRWdldibnovVExMQU0yZ1h4WEhiSXBUb09yZ2V2S085bGd5?=
 =?utf-8?B?R2hzYmtrekJsOHZyZXB3N0dIQlNiazRnRXAxcmtReVNGeVRkNkFlVGRScWVi?=
 =?utf-8?B?dnA2bitiNnI4SVpQdENhZmlxT3M4SHdnUi9LQWVaUHVZR1FKbXAwK0w5a0Rq?=
 =?utf-8?B?UHpIYTYwcEZuV3l2SDRiRklhSnp5SmpNN0FXcGtOSHpDcnpkVng4K0dQai8v?=
 =?utf-8?B?QzgrVHhKcHRsMUlVZVZnNmpxQVNZSVRLUmx3aFpTTlgvalI4VmkwODdDc0xt?=
 =?utf-8?Q?pyyx/jj23TRpP6l4=3D?=
Content-ID: <0C23E412C78CBF49ADEC6E80CB299FFD@CHNPR01.prod.partner.outlook.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 57338d24-0a48-4408-a23e-08df648f0253
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 03:02:29.1423
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OkuEe20Ess+lC5UTOP6GHc8hpw5S81vzijixTCqtSEd2CtBG6T/MkvIamXCFO3a1sb9WWTvk0XuiuXu06ub7CEo8x33xzy2UDO5SBN9cgzA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0616
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_190245_639289_A87E06B3 
X-CRM114-Status: GOOD (  17.61  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjctRGVjLTIwMjYgOTowMSBQTSwgQW51cCBQYXRlbCB3cm90ZToNCj4gT24gV2VkLCBEZWMg
MjMsIDIwMjYgYXQgMTE6NDXigK9BTSBKb3NodWEgWWVvbmcNCj4gPGpvc2h1YS55ZW9uZ0BzdGFy
Zml2ZXRlY2guY29tPiB3cm90ZToNCj4+DQo+PiBBbiBSUE1JIG1lc3NhZ2UgZmFpbHMgd2hlbiB0
aGUgcGxhdGZvcm0gbWljcm9jb250cm9sbGVyIGRvZXMgbm90IHJlc3BvbmQNCj4+IHdpdGhpbiAy
MCBtcy4gVGhhdCBpcyB0b28gc2hvcnQgZm9yIHBsYXRmb3JtcyB3aGVyZSB0aGUgY29tbXVuaWNh
dGlvbiBjYW4NCj4+IGJlIHNsb3cuDQo+Pg0KPj4gQWRkIFJQTUlfTUFJTEJPWF9USU1FT1VUX01T
LCB3aXRoIHRoZSBjdXJyZW50IHZhbHVlIGFzIGl0cyBkZWZhdWx0Lg0KPj4NCj4+IFNpZ25lZC1v
ZmYtYnk6IEpvc2h1YSBZZW9uZyA8am9zaHVhLnllb25nQHN0YXJmaXZldGVjaC5jb20+DQo+PiAt
LS0NCj4+ICBpbmNsdWRlL3NiaV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oIHwgNCArKy0t
DQo+PiAgbGliL3V0aWxzL21haWxib3gvS2NvbmZpZyAgICAgICAgICAgICAgICB8IDkgKysrKysr
KysrDQo+PiAgMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQ0KPj4NCj4+IGRpZmYgLS1naXQgYS9pbmNsdWRlL3NiaV91dGlscy9tYWlsYm94L3JwbWlfbXNn
cHJvdC5oIGIvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJveC9ycG1pX21zZ3Byb3QuaA0KPj4gaW5k
ZXggOTg3NjY0YzAuLjVhYjE3N2NmIDEwMDY0NA0KPj4gLS0tIGEvaW5jbHVkZS9zYmlfdXRpbHMv
bWFpbGJveC9ycG1pX21zZ3Byb3QuaA0KPj4gKysrIGIvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJv
eC9ycG1pX21zZ3Byb3QuaA0KPj4gQEAgLTg0LDggKzg0LDggQEANCj4+ICAjZGVmaW5lIFJQTUlf
UVVFVUVfSEVBREVSX1NMT1RTICAgICAgICAgICAgICAgIDINCj4+DQo+PiAgLyoqIERlZmF1bHQg
dGltZW91dCB2YWx1ZXMgKi8NCj4+IC0jZGVmaW5lIFJQTUlfREVGX1RYX1RJTUVPVVQgICAgICAg
ICAgICAgICAgICAgIDIwDQo+PiAtI2RlZmluZSBSUE1JX0RFRl9SWF9USU1FT1VUICAgICAgICAg
ICAgICAgICAgICAyMA0KPj4gKyNkZWZpbmUgUlBNSV9ERUZfVFhfVElNRU9VVCAgICAgICAgICAg
ICAgICAgICAgQ09ORklHX1JQTUlfTUFJTEJPWF9USU1FT1VUX01TDQo+PiArI2RlZmluZSBSUE1J
X0RFRl9SWF9USU1FT1VUICAgICAgICAgICAgICAgICAgICBDT05GSUdfUlBNSV9NQUlMQk9YX1RJ
TUVPVVRfTVMNCj4+DQo+PiAgLyoqIFJQTUkgTm90aWZpY2F0aW9uIGV2ZW50IGhlYWRlciBjb25z
dHJ1Y3RvciAqLw0KPj4gICNkZWZpbmUgUlBNSV9OT1RJRl9FVkVOVF9IRFIoZWlkLCBkbGVuKSAg
ICAgICAgICAgICAgICAoKHUzMikoZWlkKSA8PCAxNikgfCBcDQo+PiBkaWZmIC0tZ2l0IGEvbGli
L3V0aWxzL21haWxib3gvS2NvbmZpZyBiL2xpYi91dGlscy9tYWlsYm94L0tjb25maWcNCj4+IGlu
ZGV4IDZlN2YyY2RkLi43ODg2NjNmYyAxMDA2NDQNCj4+IC0tLSBhL2xpYi91dGlscy9tYWlsYm94
L0tjb25maWcNCj4+ICsrKyBiL2xpYi91dGlscy9tYWlsYm94L0tjb25maWcNCj4+IEBAIC0yNiw0
ICsyNiwxMyBAQCBjb25maWcgRkRUX01BSUxCT1hfUlBNSV9TSE1FTQ0KPj4NCj4+ICBlbmRpZg0K
Pj4NCj4+ICtjb25maWcgUlBNSV9NQUlMQk9YX1RJTUVPVVRfTVMNCj4gDQo+IFRoaXMgY29uZmln
IG9wdGlvbiBzaG91bGQgYmUgcGxhY2VkIHJpZ2h0IGFmdGVyICJjb25maWcgUlBNSV9NQUlMQk9Y
IiBhbmQNCj4gaXQgc2hvdWxkIGRlcGVuZCB1cG9uIFJQTUlfTUFJTEJPWC4gSSB3aWxsIHRha2Ug
b2YgdGhpcyBhbmQgUmFodWwncw0KPiBjb21tZW50IGF0IHRoZSB0aW1lIG9mIG1lcmdpbmcuDQo+
IA0KPj4gKyAgICAgICBpbnQgIlJQTUkgbWVzc2FnZSB0aW1lb3V0IChtaWxsaXNlY29uZHMpIg0K
Pj4gKyAgICAgICBkZXBlbmRzIG9uIE1BSUxCT1gNCj4+ICsgICAgICAgZGVmYXVsdCAyMA0KPj4g
KyAgICAgICBoZWxwDQo+PiArICAgICAgICAgSG93IGxvbmcgdG8gd2FpdCBmb3IgdGhlIHBsYXRm
b3JtIG1pY3JvY29udHJvbGxlciB0byBhY2NlcHQgYW4NCj4+ICsgICAgICAgICBSUE1JIG1lc3Nh
Z2UsIGFuZCB0aGVuIHRvIHJlc3BvbmQgdG8gaXQuIEluY3JlYXNlIGl0IGZvciBwbGF0Zm9ybXMN
Cj4+ICsgICAgICAgICB3aGVyZSB0aGUgY29tbXVuaWNhdGlvbiBjYW4gYmUgc2xvdy4NCj4+ICsN
Cj4+ICBlbmRtZW51DQo+PiAtLQ0KPj4gMi40My4wDQo+Pg0KPiANCj4gUmV2aWV3ZWQtYnk6IEFu
dXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+DQo+IA0KPiBBcHBsaWVkIHRoaXMgcGF0Y2gg
dG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4NCj4gDQo+IFRoYW5rcywNCj4gQW51cA0KDQpBbnVw
LA0KDQpDaGFybGVzIG1lbnRpb25lZCBhbHRlcm5hdGl2ZSBoZXJlDQpodHRwczovL2xvcmUua2Vy
bmVsLm9yZy91LWJvb3QvYXl3cVRROVBwd0FLVDExaEBNT04tTFQtQzc4NDUzLm1jaHAtbWFpbi5j
b20vDQoNCkRvZXMgdXNpbmcgRFQgcHJvcGVydHkgb3IgY29uZmlnIHdvdWxkIGJlIHByZWZlcnJl
ZD8NCg0KVGhhbmtzDQpKb3NodWENCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9vcGVuc2JpCg==

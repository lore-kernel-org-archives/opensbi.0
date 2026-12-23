Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3468B606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ll/mfQln
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N5HtpFLWGKbepMQOmOwjS/NxARyvxfmcQyR3RFooLJA=; b=ll/mfQlnebxg+0wRP9sUyOKaZr
	7bFHXSzZXDcLZjmX6M7U0ZxV+c4GhpJCh8LIdHyJhABbAmq1+w4JT03uLC+yDjZlNBAnRr/Yl0vQm
	V87zwPS6NRtq6oNdQ/l190gMlCp3wg931FAVKa9sU/THTvINwGfy6Z5afXd34pUujvM91veMXJRSc
	Oos5AuMTtmSO7bRJTjU5/cHSe8HlrIOLPAUoak5px0i9XAYVXGi/oS6S6H8fyksm9Ta+Edl2OqSc5
	3gOK8W/KADWWYQn4NRBG6fGM+CEPwKA0QntOItXeZpjZjC7nfchYiLaJwJieVygyMH2fm6k6R/zy8
	79mD/nRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9T-0000000Ce1k-395J;
	Wed, 23 Dec 2026 06:48:43 +0000
Received: from mail-bjschn02on20713.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::713] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9Q-0000000Ce10-03Ys
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=mbqgnaqa8sWz9gHSzV/N5P+GinO2dsasV9KnE0uo62WXqUGBBdYUr3dQpakdGxJlVujkMKRw3mWl+6ZxjvOtwDL9Wu4XB5x50v+xg/6jvmrD9DKc7Ld42pcumKxFigu/ZK1t/FHgtUbLU25pgFUe/SnCXI+V5M5Q4lqr48fmIVlHyIAw/VS7NFJ6Hhc2dTFVS5fZA8lY48ajiValWoLFTv3fREf6n4FTD06goTUOmGmyvi3ASOV/RRXyv2Xc91WPMBhHBSOa/3JFpO7t4/KThftn4paZDSX115xF/mjcHuTn+3/lWhuvbyZW3KEzMi/FkKMnJKUZbWSbwSkMQKBuNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmuMVutSMylCzblLP5GhH6dLLBz6SkwQ65fio4RrsZU=;
 b=EGiVMpLWTrBJSDYnDcFmg8SRGu3OTF1660zn7wH531lMYqEnoMbLJ0vhRo+NAKoMHcCk0flYbh7UpOiBCvz29FgrixWf1Zyz4SKtXDTvq9sB1PYdPUIgxNa39IPDlgnbNwzVLNTN+ENcqqPc29c63NNadCpPYsJYZo73YmpVW65dKIuuZ9YC2nmZgGLTaYjXvgVxF809Rowo4kijf7fMtmrFRw6pJmluGQ/tXPrGOBESzlA8PrAOU9sct+2KyQFuOGQO5JuHsEmPZ8p06YU6SpFYxhGfr15GXJH4Du1GBvdNHrpmJLROUinu5lFO1ne9brsyEWAMOvQBvmW/NQ8aVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:24 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:24 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/5] lib: sbi: Build optional features only when they are enabled
Date: Wed, 23 Dec 2026 14:48:01 +0800
Message-ID: <20261223064806.2959081-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: NT0PR01CA0035.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0501:EE_
X-MS-Office365-Filtering-Correlation-Id: cfc13ebb-12cc-47f9-db9e-08df60c0bd7d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|56012099006|6133799003|18002099003|38350700014|261021123027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261102124527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6iN+847rdKjJ+w0szOTJj1/pDrc2+9SzyM+jT5TIUC+fi1OomR0uANaS0Af2XN67ec/CPDDjne2JNQO1J+DZOzdAriYgL9MJ1mFnh7+eCKKrbFY4xD+SWMIsdMu0PGdEyn+eKLA46Boqqbemf7zr1RQQ/shjlwroY5YqGWeiiGIhPh9KQihgLDs7LDdicxDna7stAwveF/OL1w4CJ0LMkF6EuamI7DpIO+LmDj9d7KI70qXy3YFhqQTw7SlGE06Y2I5TVkEw/OWyHNJ1NPGt7wH02nUHCuZZNOUzJh3kbZoJbUnNeHJzk+EISB5z48J947f4gsVUl9xyDrS/o4deOUGb5oJvh76adsDUvw72MjHzRtz3XxcRT5rfpwqs4gzWuAmb/hbF5PllmIxyeb1wMra0echsvnd6SvvpoLBi8rfZGzvQAZtyIQCIpTxUI+IjjKQcDjsR9vuFoi1bsgBGilZB+VhZkdoyJIgtJeUPCxtouU49WTHWi9I6AiM/bXx4qWcinv28bkY/UhumD5Incw/6/zSWobV/nsmBsm0oqb2dZwtxzRY+l/8isPUQudb+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(56012099006)(6133799003)(18002099003)(38350700014)(261021123027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261102124527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?r6ai94c8avyKTtWoXshERzdcDfRDaqKt+CxvzsUSKzWu0Ry6XxFw4ppuKKvy?=
 =?us-ascii?Q?4gqtgQALOwdjdQUyG8SgrUOUbGgrMONGOIcoUJ7xTGdz56U/Ji2w/R2BRwzm?=
 =?us-ascii?Q?3n0uDXeWHqNSxpCkdFtUO/hKW+Np+qqp21ASSVgPTZhDND2CpF+QE1GXQqZt?=
 =?us-ascii?Q?hnvLnCNppMSOotqkxQ8CUu6pUd5SGu2haV2K0U8cBW0A6SHkMkusfTF0ks1b?=
 =?us-ascii?Q?8P25WcjZ/4bW5Fo3ZcRvSivjIZN9ZPZDEi2qypxj2hROOG/U0FilWpU/4yHe?=
 =?us-ascii?Q?2sxSTBNMPDf747DqSJ+t2Wc9Rxgyal10zbNXedY67Yi6HQGifTNP+p57tboe?=
 =?us-ascii?Q?tUJcDXt/4T24ykE6lixrVSqvUxw90tW6SYwQKHfAPCiXhW3TPRmcoahnNmko?=
 =?us-ascii?Q?+d0P9r9wp/wH21MNqcojoQEdCHihsQNp3QvaVsCrXlCcEcAetjR2MuwIYjJl?=
 =?us-ascii?Q?v57oMC5w9Xmb7RKBbEioFtXCxxN0Bd/m6ZcyiRYvHL2SUAuF0AuBgfA43FEE?=
 =?us-ascii?Q?5v6PcTm8nfTpT0ZbY50XLnzkbJiqKc+wPsCyyHnV3c5vzrruOyLJ3VRisjcW?=
 =?us-ascii?Q?vLwSPNzVu5z7ykzViWWdG4bAlUs36nKT9sK4xTbAtaDB9+eOo9cPI4nDD3fa?=
 =?us-ascii?Q?4pNVLEWZw4gWg7IBhZMxfcYDBm9Z6lwMQHRaUBpHU6h7H3V8tmNvWWPBoN6N?=
 =?us-ascii?Q?u33gjKb3GgZQCBJRpWAX06NboOjqBQLCk1hyUBHJHInKd0pzAc/Bv2+H4EHV?=
 =?us-ascii?Q?CTcSNSXoA+lZxVuShC4BibmpdZheURkC4H73H7F3LiMylR2XhPKDSCgyJJ1d?=
 =?us-ascii?Q?3yJc4IabRTHKUxjqp29iz+zYH5sqObwCoiLG57ZQGcFjPn1OmHqFdAOWuFZ+?=
 =?us-ascii?Q?+v5R1DlnSxq3I7TMd+NAr5W5E2PNZKZiiOFNwLMtsFxBSXAPFBGaVSdfw0eQ?=
 =?us-ascii?Q?xruhNKeko0BkE8UNPw/GE5JuHLqkLVFJz1Zf57HS7BG7CUxMLo3+sx3VJcq2?=
 =?us-ascii?Q?w2lE+2I/sxEzbxN7B0Y5xsaiFR9myuDpToYwGkUYaYUMk2zGWPgSXehCvF2m?=
 =?us-ascii?Q?e5AU3eGg1tUU9piHi0T3AJQ1vVfe/Dxw33LWXPu5ymyxAYGK1xXSbYfMTTxw?=
 =?us-ascii?Q?RW55OERLvMukknWAsP4CgwySbf1Vp1uCPs6x0olPoi/LMJGfEb8kK3kfb5N3?=
 =?us-ascii?Q?+QUuOaASvujhm6foByO8/Dn3lUbjqxBRU6GTmc7S72ikK8GQELHDoFTI/i3a?=
 =?us-ascii?Q?YkBJGadSNHPrI1s6GfBwTmIhQeUvW7YEpIbu7AkFAeAH6NrW2hrxNHAV3m2s?=
 =?us-ascii?Q?18+kD+o7LruH8mBaoee1opo/aw0v68p9oytP1R7WHqBVhnyzN1vpEV/w/cmb?=
 =?us-ascii?Q?YQqAXq0g+Y+sVywBDa/XeAv7123ls/s3SgfRXwyEaW6Fp0hwIXjENlOpDLUB?=
 =?us-ascii?Q?t/WlQjEftrCf90oJgW/x1FjE2so2KziESQgLc+A1MvMt6YAHeu58pIXtkbpZ?=
 =?us-ascii?Q?mSFVL5jWfnT3G93vkm0Wkq6D/3t6tdYc7yFwZ7nOUy/XlCUjiQdFxNo2SjR1?=
 =?us-ascii?Q?NzFZm1y43eVru+HrWrHjHDOaCZVwNWFjoHpKdkk/CAlnb7RqL0/GlyFGdfgk?=
 =?us-ascii?Q?QasBvZ7pczIUp2gsHqAPzap/m8GUxZZUYe/BIo1pBsqCotKp4tV6/9rfyCY6?=
 =?us-ascii?Q?yx9FkHbgN939rTjPN91Rg/HiR6tKjRWbML6dppBCt2UevuF0iufsd5vY8a5P?=
 =?us-ascii?Q?PZ6ExDq5kZxShPZN6KxbdqPGDdWg61Q=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfc13ebb-12cc-47f9-db9e-08df60c0bd7d
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:24.0699
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QiislgF+gUYP11zuvqERQk3LtM9aoib+uqguS5q9UgkCYAQme1z4oJ7+//lvWzIgXHV6S2UCCa3SiAhh6qu8BrFqObGXkCxTvPgJxWFg+A8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224840_340184_2BBA3BC8 
X-CRM114-Status: UNSURE (   7.47  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SSE, DBTR, FWFT and CPPC extensions have an option each, but it only
removes the SBI calls. The code behind them is still built in, and for
most of them it is also initialized. The emulation of misaligned vector
loads and stores has no option at all.

Build all of this only when it is enabled, so that small platforms can
leave it out. Without the five options, the generic firmware is 11 KB
smaller. With its defconfig, the size does not change.

Joshua Yeong (5):
  lib: sbi: Build the SSE code only when it is enabled
  lib: sbi: Build the debug trigger code only when it is enabled
  lib: sbi: Build the firmware features code only when it is enabled
  lib: sbi: Build the CPPC code only when it is enabled
  lib: sbi: Make the misaligned vector emulation optional

 include/sbi/sbi_cppc.h    | 13 +++++++++++++
 include/sbi/sbi_dbtr.h    | 16 ++++++++++++++++
 include/sbi/sbi_fwft.h    | 11 +++++++++++
 include/sbi/sbi_sse.h     | 27 +++++++++++++++++++++++++++
 lib/sbi/Kconfig           |  8 ++++++++
 lib/sbi/objects.mk        |  8 ++++----
 lib/sbi/sbi_trap_v_ldst.c |  5 +++--
 7 files changed, 82 insertions(+), 6 deletions(-)

-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi

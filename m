Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062933;
	b=cG0F6aW//PsxTLusC1rIyBHLC9tPUzTMSagazl1JS7W38AAntsr3KgBFGkD/wH8KPxL2
	 K7uUpCFTze4u7iMHA62pTMt6bnis1S2ZVPKxwoHoVMqiAcn7mHDB2UzFWEtN7qW2eqbr3
	 jV38H9QHIGO7uzFSSyBYlp7SraXf52uUdt7KT0E17Xlvb24zDAdfXTl0b1kHj/96K3Vv+
	 hKwgsFhYetarlJ9wePaCOWLtgTInhLWphocoqe6y3nw4me3iAHKX4krZvQ3VKW8KnV9b2
	 e4vlQX30VoygFyaU1xILk0AHJiuXiho2+ehJWXVnyTX7nP5xLgP4rWJCcfVY2qNYN7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062933;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uq0AOup0fNhHvxQ6PufjnFvBkYK7yha+gLco5ZaizEk=;
	b=qbO3YFwPPq9/oJH9j/3vThj7XogSR8ND6XshjIhUM928YeDI6U9n/d+8bMXi4IYSpOVt
	 u2lbtXk+2Np/r87JV7+t5PMpt1XO4Vjo2+ZbpHX3/if8nUVjdLWwEqtw+XJkm+xm9Lo48
	 Gej8DEsWaX6kBXE56/ZyyNkAQhBVZxTOYoNM4xuEtXlkzWEoA7ux7qCIa/o0FggLuRY+p
	 4J+s9mOleOfajgGNcUqXXv8+xGBsBjq5xEvlpJehqwS5NsdCpos142rUeWKyBmYm7AcH4
	 gORMjuNUJ+QIj/NUoQFNOYQ7b7ce+DY9VuJTx0DnZsfXxt3p9b78tEWlEg9ltp9CQfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=kbQBV1F7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3C3606A320;
	Mon, 30 Nov 2026 18:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=kbQBV1F7
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHli4p317485;
	Mon, 30 Nov 2026 10:21:55 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=uq0AOup0fNhHvxQ6PufjnFvBkYK7yha+gLco5ZaizEk=; b=
	kbQBV1F7UPxcTMOlKwtEbUHjHRHs1BcTV/xvSsYQxxcoFkK+MrXFIFtEK3C3va1t
	BOJI1mMLIDiF8kXhHR70P/tBljJmwXoTnMf0ofhK3jz5MiarN0eGr1ypkOaClaZt
	VfQhLFB+cr9dmbtJlQuwL/teWpZ/w0L/zK2Bzy/ck/O6f7HV8JJGxCcHTbn0AVs2
	FhEE7Q4QZ7R4tCuwq+B4bgBm3m849rcfdFf0ZEsuZgi69Fz0mQA59piy9VFDzt0z
	DVj76MZbI/OApPGo2W1JiHz1R7M+Ch2aJnwDPkz3TuHlVLCBKQ8wwVLhx7hERPWj
	kI0U5asQUtIzgUuGMG4FMg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020080.outbound.protection.outlook.com [52.101.85.80])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u452xdy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:21:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pd01PbosJEsRnt4yKTZKey5q650xgbM3Ezq1v5fV8YJiq8cJf43hL9vuWkaB5K4n1Z+PtQBd484Bhp+y+6JvV0ElGFrqNERzlTqPhO03jaRC17PNhmUicKH+bJ4mP8wxghWJ2giB8Pzn0bgTdSXWAUBbC09sEVRjsg1FydOX9/svxSM+tRZIzvqOhtALnAAnqRvkpa77wgSJJogfvR6LjTiI3qYmInQtEnJINqGxdNuzij277har4fJ1nys3Ekwa4S2N+40fP/iQ5/yCETYBisUiKVCGuYvwZZ/L15R9QrNqFY+LABsZJ1B+Y83lLnk012YLMD2vXOvWLzTgfwB/ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uq0AOup0fNhHvxQ6PufjnFvBkYK7yha+gLco5ZaizEk=;
 b=mxYsPS4QEYoG69Byy9hfjHAoOERXdtPG6W2SyDSd3wcuDVLzjWYhPMAowG00IyqH4j0y3cGYvs+t59fwjCBlmfCCkNcu0sr6ZexdNMKF8sosUQQJA15rY2YbFq4O5+JTe+Ci42AN/in3UVZ25wB877x4jqEt2mRRniGIIciYibtKrEwOtkSjqdYQGzcG/ri16UOVZ6wZxdMKEva5Ac1XYVFlfbexHfY6c6BoqxSUbbnfsD2qm96cKw5HshlhGeis+QgWgNhrm77BJFkg3wTZ75doQ/lOQ/H519SRwrv+Euv8vGCmYIusj/lD6Ljo+XmB6UskI1nWQOcxeGFB2b3XHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by CH0PR11MB5316.namprd11.prod.outlook.com (2603:10b6:610:bf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:21:53 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:21:53 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Xu Yilun <yilun.xu@linux.intel.com>, Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>,
        Peter Colberg <peter.colberg@intel.com>, linux-fpga@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 2/2] fpga: dfl: release irq triggers when the device file ops are unregistered
Date: Mon, 30 Nov 2026 20:21:32 +0200
Message-ID: <20261130182132.56809-3-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130182132.56809-1-ionut.nechita@windriver.com>
References: <20261130182132.56809-1-ionut.nechita@windriver.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR0102CA0026.eurprd01.prod.exchangelabs.com
 (2603:10a6:802::39) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|CH0PR11MB5316:EE_
X-MS-Office365-Filtering-Correlation-Id: be6d11c4-82ce-4a0f-e512-08df4f0ecf04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|10070799003|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	XeOh3232cVSswwcw8xCEmerS8VrhcS16xrZE1TitDo9WPPrJGavhDm5PJuH78IlmADlspQWTStdb0kYprZhGCuER+5fPlLh8omQjtCJyHhJ2wxzqJ0tIq8WIu2UA+dKrMw9CovWwlEExwfr8skyWjAl18rLCBTo5KhjcjQiaNurxSGsbaKV+OSXbRQbSIHy+eztsr9YWMhikUSrJMdd6I6wihHDrV3vIyUz8nx1/SiK3+e0iMyciTLCVYJzmSoGWRx46c5W3ddi4gKvafX4SzTFogmDOle4zzjDKXYTnN3wWrO5VkM01kGS11Cne52G0zrIc+4gbebHJ8rp+bV2pgiDs8/JRfI0Cb4Xn58keml1V3diF/ojkCQwRVCUj5dj4JsBdP5NqoGT0VY3sRtIDWTOnuIhuznGaDROtsJ2IvfOAEHitVm5ulh7PdM8fUDMaITMovqiNeDB+uvR3wfMWcMIxs/t7pXxh5syc6p1k39ZTVfcp88jMsPoI7oho8DCN/398VVIg1Kedo4OQdCkfLvW9hIlbXkJZIW8gP0ON8GLthy2g2QDHLAUKdCz9Wid1YpfK3U6U71Y0W6OTogA1dFzr8vhgUv7hu49Eex6BRkajvzhtu2/fCVAci88VnjvWDTmjEmG6Q4YH94Er3ddZ1kO3yf0vO/YXaKQaSmzK0TI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?voD++NkNzj6vmHaaTIF/QBCr4DDLkI8MJqzm2AEnfpDFy+LT6VuzPXKkvx+k?=
 =?us-ascii?Q?BIaNSWtN7kgVAv+hun9iWhC7SmCADok42qUz9ipM9lSAUI8Chf70ciWgq6PF?=
 =?us-ascii?Q?ma+9S5N1J7rCxKAKKv+54uyUlobVE2JAjKNseaO8bLYfWzZnVDnL/0qGW7wR?=
 =?us-ascii?Q?ziYLusewZoUgMIt+Kv3wxsZNaeQubfGmNtMeFDXz/4G7s8RNc1Hf1sXlghSr?=
 =?us-ascii?Q?MSptDe9exws/OD1zFnwOBc7dyliPGRQlu3mYufF3rl1NF8BdiiGdHhRjWojp?=
 =?us-ascii?Q?uaJTscmnssguBGOeGq1M7PdtsTbYnLnNTbuU2VC+rXlSCWapDrcJoETO1sZl?=
 =?us-ascii?Q?Ho89dbJH/RHJxbNj/ZJBG5fbscDJHBzhoJ5g5QjP9TD5cPVmQcaSc7fZLzY4?=
 =?us-ascii?Q?hEm/zfqwz64iABuN2MxLxc6lnClHtsduhIuKLQXFf4XDv7q7Krpi9zll1qQR?=
 =?us-ascii?Q?/l4ucQnjYoPV5OFzSskYJUYY4UTvKzyf8mb+2E1y3bGL2YwaMfoufYs1Sk5E?=
 =?us-ascii?Q?XSu7E3OYK2fySwm84EOp/kd86cyNFW9K3QC3Foij7Ig+dXuNbXvuTzZW5Kc7?=
 =?us-ascii?Q?oqIedBeDkh0cDTWCPriX0UF5vCS+wovOlO9EW4bh23u9xFYV72eyBEwLzV3j?=
 =?us-ascii?Q?mJzHxVotD1v0KPJ+bL7Zelxdx9t7Z3PGLTvGNzwPvLj2zvu/LvuKqNZPut/f?=
 =?us-ascii?Q?e59D9B2l1zdILZ/FyCojADca6sMCiLj5psV7urZ//v81hAOqs7feHbZ0kBTr?=
 =?us-ascii?Q?E1VkGY0eGmW8D9QFkN75gwY0ibT/swcorpLoyMsStH/jpXUuX9l6+aIdw+T5?=
 =?us-ascii?Q?SfjrDiJTvd5b5JPrPQigqeRhcZ048ZZG9nkd7ybkttvTnRk8NT/+h3QGRqIi?=
 =?us-ascii?Q?OERn3p1oiwtL0Ub35aDOVm9bbNqbA9CB1dmKa0ZKVLsTKyrJzU9A9e+bWqbn?=
 =?us-ascii?Q?IY93xpMdpigdfiXgTvCUc7YkXTekQPQqkBrB4Mw5Ce6TSSF82wm7xj36tmr2?=
 =?us-ascii?Q?cP6nuZ5CSNwgGpvb5filL9v/AnLXTSvFA8Gl7EuPXpNadZ19S+b8ym3ekp3f?=
 =?us-ascii?Q?AvuBKbIkXgZ0AC+C0n2XhbkHASRuvkuUCc6k69Fy63PEG86V+5sfbWa89UXn?=
 =?us-ascii?Q?JoMBxdytzq7fOvIRDVTG5Sx6xHNp9rB+7zw/TFEftWW4JcBpIos39O3ci8Y4?=
 =?us-ascii?Q?uEH24eb0iG7cEU11C8i5MrwEgHq9O/naqz6Y67o1D6qzyE1ydqb4WXH/bFZJ?=
 =?us-ascii?Q?wZpkpqOplvaHi7NOb2Y2JMrn9l4J7suFgc5Zcfr1ng/YTCoYDfUaSQZzenrj?=
 =?us-ascii?Q?GXfhfiArZs9xapxfBcuuxe+YlE04N0/ydp1FNQfOdD24fZYn4srfqzY1wqs8?=
 =?us-ascii?Q?QMJ99pS0wZM4zeP0Qxw95kh7dxVcePlPVFXJg4aHNPVz49k6ggmqTXPa4h/H?=
 =?us-ascii?Q?NP3P1GQJ4tmJ4RMRZmT2mksxuqzLtFS9AnwNo8ePK3Im9LEF43md/1oO+pbO?=
 =?us-ascii?Q?wymkNymA8VWheJf3kV63g8QgdPrhgKv7a6FDpkhPM171a9SnvXTVfasDYK4s?=
 =?us-ascii?Q?imLmB0Im3W6z9PxO8Rayh9kAdG0gpMN63x/E+mSEb+g59EfUVj1eh2JkORPF?=
 =?us-ascii?Q?CuzuylloUeTETQwL3f2y/vCGWrKRN+JTcUJ5ZlivQ3c119Y0KBy7bf8FtBMA?=
 =?us-ascii?Q?DHVIUvjLWl4kFUqCIQNWtUShjaTRsOKQ/KcXiOZ/CKSWWPcJFfegwPnJZJs4?=
 =?us-ascii?Q?3OXs8SXs+0wDPqFT7N9O1i5g8RpqtteYE1Nfj3FYFP8taeDnmi4eShyr5y5R?=
X-MS-Exchange-AntiSpam-MessageData-1: ijzQvrCR6BqLe0LEjuRdRWiU3wHj0E4zIBs=
X-Exchange-RoutingPolicyChecked:
	KdfGvG7F2vhsEpwtyXtcwbSey87IEytqey/CCDQiVmGEbFkUrRzH81/d6CpTqniHqTqUulCMCuw2Vq3OHnvk5/04Eit6uVN5owKkGWHtaQg9TiV9ehCga/b3lrGFlRG2j9CsV65pkmtsBrqfBmM2ZbEbVkzvhIuQy5BkUdZz3KZP3suir4Nd0jWekzueDF2vZkiaF2teY6qD0mzhuTz0bage3YV1E+pVPYGIKPhVKACTButYVitbV0TlwzPN5hF3UnXCokEdSu1r1ZVtl+J2HaF3b/7Z1KhT3mjbi3gScOgLtpO4uQVRMhAHJJM8h4bBZv2pZnZ9M/2tH8sAFk62EA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be6d11c4-82ce-4a0f-e512-08df4f0ecf04
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:21:53.3546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2Nam2FkSKJhDvpug088cCxsdNL++5EtiGoM3EAt/7X9tx5Z/cEasWf0rblMvzJg/aLmCjF3sKpvqYc4Oc8V9vD8Oj20zwDVqiggUp8MO2cM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5316
X-Proofpoint-GUID: -AhF8Z8vvqNA0cJ8vHkBjHvcX0K5WVHo
X-Proofpoint-ORIG-GUID: -AhF8Z8vvqNA0cJ8vHkBjHvcX0K5WVHo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXx3BYN+y17t64
 y7qbsUBekp4XT2s9U0IT/HfTJASxn3grlU1kFWvxytasKvPtAjZ6pMM0n0OSP8V+t3+0YVAsW4w
 JLRhel/6uTi7/uCEPFoj/CKenol5sb5v24Od+R4L4ERmb3PyYqFR
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0dbec3 cx=c_pps
 a=GE11VYRMVHt3yMfnQg1OWA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=nkU5p_tZbBLcqXq35z8A:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX0MNzTduarXpo
 cPd+Tj32z6L0k/o+aPGBw4aDz/+Tn6ZKcsbf+ebvJGJcP4UMch5uF9E/X0YYgWyIu3UE8i61DHx
 IXv9RkkHOR2NUs7/5vHHthYkjw5EqyzuXSjGT43+SDcUAUSgp4q3OrcUek7qqyCue17cR/GihcV
 QjW2aqTiaHjsfMeephQSFnFTweX8E/F/vGC7nToK3j+rFlaiY6nvadqP2cf0Z+LryKpOj3se9kA
 1HIw7sJ072mYqcA/lL5AAkjf8ni1qmTGKhGdOqe5Q/hNmS6B/tQ6026rEHr75Oa5C+wx0KxxzfB
 1UazfYZNE+8sJCSSIpdPLV8nETdE/64PaS/qK8y92AUJ/KOAFt5QDXCpHoXl6veH+bRyD4lbrbK
 ixSPgqb8Sl9AXmEVwMJCzX+gVoGggls4Y2uB5ATHgnOji4Px9RH/kvHY8A6iSOrp8IjU324YVy/
 KBEE9PCz96lNqQn48EA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073

From: Ionut Nechita <ionut.nechita@windriver.com>

The eventfd triggers bound with the DFL_FPGA_*_SET_IRQ ioctls are only
released in release(), when the last user closes the device file. If
the feature device is removed while the file is open, dfl-pci frees the
MSI-X vectors with the handlers still requested, and the irqaction, its
name and the eventfd reference are leaked:

  remove_proc_entry: removing non-empty directory 'irq/62', leaking at least 'fpga-irq[0](dfl-fme.0-4)'
  WARNING: CPU: 24 PID: 19313 at fs/proc/generic.c:742 remove_proc_entry+0x199/0x1c0
  Call Trace:
   unregister_irq_proc
   free_desc
   irq_free_descs
   msi_domain_free_irqs_all_locked
   pci_free_irq_vectors
   pci_device_remove

Release them when the cdev ops are unregistered on the remove path of
the FME and the port, once no file operation can bind them again.

Fixes: 322b598be4d9 ("fpga: dfl: introduce interrupt trigger setting API")
Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
---
 drivers/fpga/dfl.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
index f1b7e22954c6c..2a374b9df7701 100644
--- a/drivers/fpga/dfl.c
+++ b/drivers/fpga/dfl.c
@@ -681,16 +681,26 @@ EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_register);
  *
  * The device file may still be open. Wait for the file operations in
  * progress and make the later ones fail, so that none of them reaches
- * the feature device once it is gone.
+ * the feature device once it is gone. Release the irq triggers bound
+ * through the file, as release() will not: the parent frees the irq
+ * vectors once the feature device is removed.
  */
 void dfl_fpga_dev_ops_unregister(struct platform_device *pdev)
 {
 	struct dfl_feature_platform_data *pdata = dev_get_platdata(&pdev->dev);
+	struct dfl_feature_dev_data *fdata = pdata->fdata;
+	struct dfl_feature *feature;
 
 	cdev_del(&pdata->cdev);
 
 	down_write(&pdata->ops_rwsem);
 	pdata->ops_unregistered = true;
+
+	mutex_lock(&fdata->lock);
+	dfl_fpga_dev_for_each_feature(fdata, feature)
+		dfl_fpga_set_irq_triggers(feature, 0, feature->nr_irqs, NULL);
+	mutex_unlock(&fdata->lock);
+
 	up_write(&pdata->ops_rwsem);
 }
 EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_unregister);
-- 
2.56.1


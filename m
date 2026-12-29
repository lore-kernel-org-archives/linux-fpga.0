Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798508932;
	b=G2yGW7baUoDYJC2FKjsPoH+/zT7hJmq5UOUsRSfzl1lYNxQD3oxJKzkKyGIJZpW40TF0
	 Sg3aTld+DSF5dkkhgmPWh1T6oaiunkuCFm1tYh/ek+I06ijhNWOYRQVgoi1Q2QUE99E/f
	 U8zSBkej7gQjQLoleUPCw1ANp3nrdmJVNq9oDXV86sWDsxxdv5Qg7kgtfASB9TRZG/8kZ
	 W5CrR9n7VqjMnI8FlhhXgfgsy5gfxTnMmuVngxSYaMFi7M7TAUmDFoA0J0cDwXLYwMZ5+
	 EsvxRaKQWmHfcCm15iZUQsxYgx4N9ZSt1NQI+t6j7sgkIeKd49xNkqH5Gp8TD0gDsXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qMVkbxYxaUg9tVGEHjtVF55xZTqw9U+YdATLLDCO3EM=;
	b=RRx2A5U4OM5nFBikNGkD5l1rPz44YB8R6o9E09mnWFF8gZQEOxleJxePyQMdItTLrvhy
	 NwjOo/tgfCbvIpuigdDnBz7fRGPlDU+0wPGHdNnTBKDQXfD0ZoFYiV36xx6OjR1MUNtkT
	 kvbUGI/JZcbVE9gqqv+nLeXgxL6bV5pHQJJF6dDbfJeR0N6pnnGjb/BRA32ORuA153xbG
	 xTrJ/GgPbQXZb7ckKZpDDVC0RrykR1k+Yes3cWpscSa4wvagMk7V/0dEL4/gbm1goJHid
	 fOegK925Xpqow3R9JHeKMZ1eqSDUVGsatW5C5BE+TZqHaiFcD8ZSFZ8n7vg3OAZPJwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=EsWKUCBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.20
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011020.outbound.protection.outlook.com [40.107.208.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8271B606A31F;
	Tue, 29 Dec 2026 01:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8271B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=EsWKUCBV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JbADSF865TC11AuRpbXbDx28g3lgcbxEIGHkgPBsTlepUFB08BOtU0hfrqza1PSFu5CKICeJiBjjxQR7xfH3IpoRnZxalSN1IhnG1MtQhZjL1jAgDsCBL93id4FZJK8fdWsC8DFM05OCgL339iUOtLUctiWcRRZn1oRL+b7WGL4QW+dhUg0GHTsAZUM9UE57rTvbrcsAjdJ/zGNk3O8guQj7jVVEZWWo8uIf70fqZlhiAbs5nil4Gb+qRZshURzMuQMEz09LFD1NrLmS5Rn+Gocz2TjHuXXXEJW3I45QVfxwzdZvXzE1TG0rgIk/jTReJY1yH2YHYgB80uvGGushag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qMVkbxYxaUg9tVGEHjtVF55xZTqw9U+YdATLLDCO3EM=;
 b=yEiQqiCmtCL2fD2dd1wJQWDTmQnrHwLj5/JagzcFqAGiOULlqNadWYhJUF6PyqP/mCXmiPtzaXADXk/Pq9IOc0B0ixB7NUldTPSj/TN12VtEBMHN/L+FGwLa0zPerWis/aJhPduuRlYvp5JuN7sEBw3UttqxXILsxmnps+4Ws5p3bFsd2e8jMwUpKmqy/Y7ZnqjSjUeWfNyBSHxZthW59BNib09rmjaKHIvHxmN/G/2YDLwnQD5o2CJSy9xzwqBahdP2nSC+oLPKvxlbq2dE7VRSaT5v4sYFeKWH8i/2DAB9RwTPSHUylsWX4BsNchrrWurEZMv2LlppEiM422Dcrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qMVkbxYxaUg9tVGEHjtVF55xZTqw9U+YdATLLDCO3EM=;
 b=EsWKUCBVZWIM06T3RTGV+8sdZK0kM2s2yZ/uDMwrioUXPEH8Q4awVOB49vtrUwSt7EHbhRsJiSloKlAojlKNU/o8TpU89Zx6jhPgvB7/USS+OznXDe6/EBOgsqyfJnjg5FwnUoIXSgxWH/lzW3FHqwhfGv95uP9JZEtNqwsOgvmmxh1mPa/420yCBGFhNbDI1wB72kwolD4NtytnxNBMR/mmbifEQ8GI2ARRhSciUwrI2vTH+PnjW+s2dlNpQxA3UfaN/21Vn+iylmtY8uchFP04jndTG7/aT0992NU7TS4uyaUvnceH6KazmaGHlBhQHP4hHlsz95aL7pSnrtrH0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by BN8PR03MB5076.namprd03.prod.outlook.com (2603:10b6:408:7a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 01:48:49 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 01:48:49 +0000
Message-ID: <5442c78f-a229-4374-8af1-0a60ce43f33f@altera.com>
Date: Tue, 29 Dec 2026 09:48:44 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] fpga: altera-cvp: Handle truncated bitstream with
 padding buffer
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: Moritz Fischer <mdf@kernel.org>, Xu Yilun <yilun.xu@intel.com>,
 Tom Rix <trix@redhat.com>, linux-fpga@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <3c1bb384cb9cd5bb35b3c7e68a4feab95ef4ad60.1794987679.git.tze.yee.ng@altera.com>
 <awriD1uAiBgmq0Rk@yilunxu-OptiPlex-7050>
 <17e00dfd-c744-45e3-aba9-e404210bc481@altera.com>
 <axATq9NJip66ac8Y@yilunxu-OptiPlex-7050>
 <bfdd3c1a-70e4-4839-873b-ca21e488ebc7@altera.com>
 <ay3iZiJ/TviKTYGX@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: "NG, TZE YEE" <tze.yee.ng@altera.com>
In-Reply-To: <ay3iZiJ/TviKTYGX@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0265.namprd03.prod.outlook.com
 (2603:10b6:a03:3a0::30) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|BN8PR03MB5076:EE_
X-MS-Office365-Filtering-Correlation-Id: b273ffd1-de96-4fc0-0b79-08df654de1e3
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|55112099003|10067099003|261026121527099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261022115727099003|261026140227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	8yfstvAsZGjbsyMCfYjqb7tyzSPgtIhvM9yqkE3sswAI+chDA7ZZgaktDlczATnF2eMm+y1MHk8fB08aO9hDguJ9VtXdxq9Plhp/tWBJ1wgGwnHaCjri5gDL7tQgNJfulagNz1P1kkHag/DMKCgSdPPcWsZ14W2dHHhQGNkSU/kUBtSVVVc70pqzCf0rh7GgBs20/yznE//ntqb0/I4vG49mgGCfubv9U53Hmtz2P3vGV4OTSixaxKrX3lrWsgKnsPWttB2MO7mnEM+RHB3eeolBK/0kkEONdTresfSepnPbCfgaitE766p5b5A+64JU46nC0+NlnYAbclztsGs2f+IOa3gu+07aA5vyv67NE4aojuq0WsTLTM9zRFfQbaNQpgypBxd1LeFUvXTIpCwbHqjQcriHpJ9i4Y7u7borK8Nws1NH8TIjPLC/7tLnnWwhY0fZ7zAwtpBdqjctvRkes6qJzlxJXRYyqzkV7AuxMAayke/R272iFIxMaR9MCkIspCBWNLx/5FRVLiz3veNwZck7g3CZ4VZ1yIZU6JZOWy/aA03feLbH8maM3XOvqzJFKyK4iAhXZuvTBIFn7W9pxum28l54hCs2u5bVLzJcimgV9TtuSkIUMz6Fr4tOd7M5Uj+gWOqQA5SJ9F164K1vXnRogtSHq5S/f6DpzgadzXs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(55112099003)(10067099003)(261026121527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261022115727099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ajNHNE9rSjdkZ1NMSTEvOGlZblJkR3hnbVF0eUUwOE9WWUNZMWRaeTdPenQ3?=
 =?utf-8?B?NVR5NHFLSjdtYzY2S29BMmh1VmUyY2hJWksrZ0JnZEdYQWFxbXo3ajlZdmkz?=
 =?utf-8?B?aWFVT0V5aGs0VGpTZmJNdWhSQXBaWkJoeXIxU2dtNG9Oa09xU0hrQzkxRmcx?=
 =?utf-8?B?MEt4eEwzcUFJZ0hHOHdMZDJaM2UxRDVFcWVaU0RKNllaUVRTSFplbkVLMElZ?=
 =?utf-8?B?YTdDSnBKN1VMcG4yQ3UrNnBpbzJxWm8zMndic0NvM2NhZTJRRDBGUDlQTVpw?=
 =?utf-8?B?ZGNxQm5kUk8rdGtPREhDL05VSkFwZWxoeGpjM0crVTV3YlFzOW53UTl2ZjZD?=
 =?utf-8?B?QWJLRDJDYXBkTmVkKzBvQUhDRWN6Nm9kWXNmbWtvUDRLZ1I0dmhsQndjd0di?=
 =?utf-8?B?QlJzS3hDY2NiSzY5bjBIMlY3YjhaclFBRlFuRHo2QUZIRit5OXZEcXgwQnpK?=
 =?utf-8?B?dDZ4RkIwb1NSTUVSbDBXNHFMU1VGU1JuSGlMcVB4VmVScFgzL00xMjhvaHE4?=
 =?utf-8?B?NFlPZUl4MUdTUEZJNEhkQmRLMXpENTFpMDVZekZleHZTcTZ3K3NoQXlPS2Rx?=
 =?utf-8?B?YmVvRmVzM3RqVzJIdy83Wkk3MUN3V3RWOVdCdDBBdGU2enQwOEU0czZWTGE0?=
 =?utf-8?B?Z3VjY2h2MnRqRUZubDJEUGhpeUxnMkxnUEJrK0QzOFVRVjJjWmZnOWUycUlF?=
 =?utf-8?B?bDRnYUY2ZE8za0Q2bDlzeEFuWTlBSTlHZEsxYmhjMTB6NTJHZnhLMnZvU0xK?=
 =?utf-8?B?S3NkMHBqdm1xdEt1QiswQmlIdmJmSklrTTVyTW15VG9wY2VsaWFDNW5FWW1o?=
 =?utf-8?B?RzBybm5DZTVyRzBOQlFGbnVlR2dMRWNtMVNnMjZLUTNTSlpoZFpiRGxoNWxB?=
 =?utf-8?B?dzR1aXJnSS9Fd3l2c1lyTk5MUENZK2pndkxEay9XdjBuWmVBN3d1V2NlNEpV?=
 =?utf-8?B?cjVSVnlseFJMY2JKMFViVHQ5L2NseFdFZWdPRkVhOGhOKzVrNzFEQzFUMWMv?=
 =?utf-8?B?Zk54bEpYNFQyNllMZmt4cWVWV2tOTXloNURHTldqQ2RPaWE3NWV3R2pTOU8y?=
 =?utf-8?B?MVdaZ1g3c1dLRlRKY0xJdDNhM05aSWdCeVNPaFFrZjFJV2dTbVNqdXBuSm4y?=
 =?utf-8?B?bHI0UHVoc2MwMGNRQ2FaeSthbzRrQmIxNTh2TFdkejN2Tm5EdllvT3RDeHpK?=
 =?utf-8?B?eGFVenEyRm9MUUZ6NFl5UDRHVnYzOGpMZmhCS0JmdHRINlBvbkorREx6QTl1?=
 =?utf-8?B?UW85YU5zVDNHZnVjQlJlU2JDdC9YS1l6T1owYXlsaXZ6TGxXdmV2Q2JzVkp0?=
 =?utf-8?B?T0Q2YmlyWGcvaFdpY3U5UzU1N05GSWlUVTNROUhDRVUyc3R4a09CcnJFaVFP?=
 =?utf-8?B?N3o3Qk5GMmI1dVFOODNrcldFay9zd2owd3dHbm1pVjZ1aTNJZDlJRm00TFFB?=
 =?utf-8?B?SWNlMzZGTVNCVkdESlJEVEZGallxaTRKQTRpZ0xXeHZZY2gxTTdENzFKYUdV?=
 =?utf-8?B?bDRsUFM4NXdZYVdQM2pQVXR3TVRpaWpSTWpTazZIZWd6c2pUM1AxTzV0MFIw?=
 =?utf-8?B?M2l4ellmbFZocGo4LzhlM3hjS3JSZVJ0bXNlQkJzUTlHVjNsNEh4MGlJT1VC?=
 =?utf-8?B?cmZTeUpOTUordSt2ZGhFWkNDd1RkblI4cmlzdmZkdElEWE9KNFQzSUQ4dEZ2?=
 =?utf-8?B?SG1HOXBVei93Q3FjcUNNaXFSckQ3T3pzdlZqL3lLUG9MWmw5K05Ec0Z5cjNU?=
 =?utf-8?B?VzNsMWVVajhtS0tNL0htc0czR1pTVjh6WjNNYml0dlJnczJYbzVpUGgvUHJ3?=
 =?utf-8?B?OGhQU1ZKRDIzTlBFelRVazBkcXVZVHIvZm1PSTMweHJnYjVBcHgyZER3TGJi?=
 =?utf-8?B?ZThUazZwUUVhMFJFclo3dUtUQmhIenhSTnVrQVVlSDVmWEs2K1VCV0xabDZP?=
 =?utf-8?B?SzZaOWQ1Z2RNRjI3RXJHMmp1cGtLVGxGaDRacVlOUUtJV0tmLzJoN3VPMUcz?=
 =?utf-8?B?eUZqS1lwKzZldCtFRTVycm5sL0xlaUhQdTNHcnBPZnBQclMvMGhSRnBYMUxK?=
 =?utf-8?B?eUI1YW5XRkhndEJpZUNJZmh4M3FmZlJyT3FycmVmWG96YUVqRUFiMTZxa1Ru?=
 =?utf-8?B?Yy9rSENKMEp5dFJ4b2lpTWRxcTYzM09hc21MbmN1SHdXTHpFT0RpQ3p0OUxY?=
 =?utf-8?B?VjFsejBUWlVUUy94U0tRYTh2NGlzaFNCYTUvN0p2OWtJL2NZU3FCTUhaT2Zj?=
 =?utf-8?B?YW9jc1pxejUyd1FGMEk1NWcvNXRXLzVneThyb0ZUZEFqVWN5VmdZTE9jQzhz?=
 =?utf-8?B?dTZuTTNTU2JLOUZoM3l0UVU3dlYrSmpQTzRPcnBUZU9IdXRsdE5wZz09?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b273ffd1-de96-4fc0-0b79-08df654de1e3
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 01:48:49.0385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NsUhfKaYxOA7bJjp5ZtCBgW367sPuhkImzD/nd+TfyTYkBZ1nxlg6GmfLUSIBkECV29bPsdnrCZwUCPV+MgqrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB5076

Hi Yilun,

On 25/12/2026 11:26 am, Xu Yilun wrote:
>>> The corrupted image are expected to fail, is it? As you said the
>>> firmware can already fail the case correctly. Why adding zero words?
>>
>> Yes, a broken image is expected to fail, and the padding does not make
>> it pass.
>>
>> The rule is on the transfer between the host and the device, not on the
>> image. The CvP specification says:
>>
>>    The device transfers data between internal elements in exactly 4096
>>    byte blocks. [...] the internal FIFO sizes combined with the Credit
>>    Tracking Mechanism [...] drive the requirement that transfers occur in
>>    4096 byte blocks. Sending less than 4096 bytes at a time can result in
>>    a CVP stall due to a DMA waiting for completion.
>>
>> This is a hardware requirement of the CvP host interface, set by the
>> device's internal FIFO sizes and credit tracking. The driver splits the
>> image into blocks and sends one block per credit, so keeping every block
>> at 4096 bytes is the driver's job, whatever the image contains. Today
>> the driver sends the last block with only the remaining bytes, which
>> breaks this requirement whenever the image size is not a multiple of
>> 4096.
>>
>> The firmware can only fail an image on data it receives. A short last
>> block can leave its DMA waiting for the rest of the block, as the
>> specification describes, so the firmware may never raise
>> CVP_CONFIG_ERROR and the device cannot be reconfigured. With the zero
>> words, the firmware receives a full block, finds the image is bad and
>> raises CVP_CONFIG_ERROR.
> 
> The driver has found a broken image, it makes it look like a good image
> and give the firmware an intelligent test, why?
> 
>>
>> Valid images are always a multiple of 4096 bytes, so the padding never
>> triggers for them. The driver already zero-fills the last 1-3 bytes up
>> to a full word; this extends it to a full block.
> 
> OK. You said a valid image are alway aligned, so I believe any padding
> is a mistake.

Agreed. Since a valid image is always a multiple of 4096 bytes, the
driver can tell a misaligned image is broken by itself, so there is no
reason to pad it and send it to the firmware.

For v4, I plan to drop the padding and reject such an image in
altera_cvp_write() before any data is sent. CvP mode was already entered
in write_init(), so the session is torn down before returning.

The check only applies to credit-based (V2) devices; V1 devices transfer
one word at a time and are not affected. The CVP_CONFIG_ERROR change in
write_complete() stays as in v3.

I'll send it as v4.

Thanks,
Tze Yee

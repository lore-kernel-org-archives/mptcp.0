Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568590;
	b=xL8zLr1oZsi7JkoK+/e3Vmoz39JJDj/GT6mQW1vpgVM15nWXNr4qhbGla4sj8iECuRDW
	 UAip07kfFVKHiBXyroy7NfR9iUd0g+yCShXyuFbmip7dYURuDlAdhNcJBHHhqQP0Z4gWx
	 GQu4rF8q/wLbmARoPXYd2wu8Zi0OPlXnxdXSfQRdHlvSqqIWEyY79RMBONwx087gh/h18
	 GZC7F68HUjemhaN0t6DbZy8KdNyXEvtzNCTC1sR2L7S2xZb9zST+EAxIn2coPQPwlRoux
	 qPGu2/DexZKy9R+ZL1u7W1skdekpGDskHdFqpWQYUMsz8j0qRHgR4E+amvIjm2cz4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568590;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NPU4u9zrqJYvGVNwLSYWJQxmHzZ2K2OFnxJnEOcCzu4=;
	b=Us3/SoZmhnMWURP0mJdVX6pee23qsYQF4GSFmoBTLh7Pe9toUxyw/JJEeuXpjwHoL4y7
	 QDQdqpw/mWtbY8p6IBSib2mK7hIHs2rnSbzPBEtMwX14l4qk3SS/l53w4y3lGjwJRv3/7
	 J6lANL802TzvYY/wyXGumGyHEazX0ZgUUe5fhCsfXyT9C28dTmqhgn1KlfLkoe6MaTedT
	 zeivLHWasTD0m8nAx1tKc7yvJSme16w6Sb8BMB8k1nMqoHmaFPVKy0WC2kV+4rhma0cUQ
	 dfdu6YHAZs5EXmsK1pMEsnR2DyiCWBaF761GrmETuidpA12oIzZ1rCtEduxPLQLT1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoJpTVB8;
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56272606A31D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 04:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MoJpTVB8
X-Envelope-To: mptcp@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=a8+insiCqN5eoaLQSrWisLAUPtezQ1BgNmxPrTH3J3Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797568585; v=1; x=1798173385;
 b=MoJpTVB8VAyb8RuGMmx19S7Y9ulJkijIgeqhQHb5HWnHedO7DbkcnrFWIixpEJRtsvO9d/ve
 +OE6IxtrTa+VEYIyRVmgzbod2MnDRmwN40ARJCOM+9Rt6NsgmoMG0Jzx5iTxvWxZvVupf5wpYk5
 7vuZY7xj2kAzyZ4WDxNYWJBw=
X-Envelope-To: mptcp@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 7872ec895eb5a016;
	Fri, 18 Dec 2026 04:36:25 +0000
X-Mizu-Trace-ID: 7872ec895eb5a016
X-Migadu-Flow: FLOW_OUT
From: Gang Yan <gang.yan@linux.dev>
To: mptcp@lists.linux.dev
Cc: Gang Yan <yangang@kylinos.cn>
Subject: [PATCH mptcp-next] mailmap: add entry for Gang Yan
Date: Fri, 18 Dec 2026 12:35:16 +0800
Message-ID: <20261218043516.56272-1-gang.yan@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Gang Yan <yangang@kylinos.cn>

Map my previous KylinOS email address to the active email address.

Signed-off-by: Gang Yan <yangang@kylinos.cn>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 571e75e243f4..c128da9bcd84 100644
--- a/.mailmap
+++ b/.mailmap
@@ -341,6 +341,7 @@ Frank Rowand <frowand.list@gmail.com> <frank.rowand@sonymobile.com>
 Frank Rowand <frowand.list@gmail.com> <frowand@mvista.com>
 Frank Zago <fzago@systemfabricworks.com>
 Fuad Tabba <fuad.tabba@linux.dev> <tabba@google.com>
+Gang Yan <gang.yan@linux.dev> <yangang@kylinos.cn>
 Gao Xiang <xiang@kernel.org> <gaoxiang25@huawei.com>
 Gao Xiang <xiang@kernel.org> <hsiangkao@aol.com>
 Gao Xiang <xiang@kernel.org> <hsiangkao@linux.alibaba.com>
-- 
2.43.0


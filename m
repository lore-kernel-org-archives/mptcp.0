Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829513;
	b=ZJLrIakrpaTOg2NwHJeKcZsMiWkRyCaDhW2z7aW6Pf1f6a9J6VCdGsTKMZzeM+VSWNuf
	 k11S6qC3iJRv7rom18yivaQgP3Hp8xZFeX0NSEPeGYxw/XW17n+ae5rq3ySfhsD2hvIDX
	 z4WYyKQ88G6MOuvpnaH81zO+h4PiRHwOxdwDRWFSyA94yR+ig/wVfdGOQh/qLNWSirvxv
	 hEj0084SvA9+Qerb/B7F6deK+3KG2FnJRN++ysbCmeT20lnmilOIP11sUznorxIusFeBr
	 tDhqX4jBatelAWO0BaPchBsrLCc438Tx08qqAN+EZPzPcsv+vWVXbqPMhkAPuklJqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829513;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=wL+u+qtpWWuhRTvujgPfn8n9SMyM5ElKn5hAZDcR8TI=;
	b=Da7gb/DypPhzYZXOlovSOxUz6EC32yKhogkm8i8m0m3fUdfwZDsEX3zuWEl1a3Mpv/G6
	 vq8Lqb018hoXr1G9ps3eX4IovA94rRGKBOtz6EUw3NIIJS+lfUkQ2BnCHDmlCD8BE0sEI
	 YL3XOVXFBW77s1iNELJ6U+9TGfPIfGCZ6dDsIUgnuk/wOE3bjv7oIt30WNSItmielZkLN
	 j5yh3MoAsDhE+PVMWoO9iIY1EwDxZ8ria1FjsbfGGR+Qg9u+elZFQpKC3eJIcfEVv4TAW
	 uVBUCR4a+UdjTG629Po59okXauF1WALIlI88sqVDPpyV2nzqme9oK6oAmJy98tgrB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC429606A339
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 05:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC429606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S18;
	Mon, 21 Dec 2026 13:05:10 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Mat Martineau <martineau@kernel.org>, Matthieu Baerts <matttbe@kernel.org>,
 Geliang Tang <geliang@kernel.org>
Cc: mptcp@lists.linux.dev, netdev@vger.kernel.org
Subject: [PATCH] mptcp: use refcount_inc_not_zero_acquire() in token lookups
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S18
X-Coremail-Antispam: 1UD129KBjvJXoWxJF18Zw1UXr4Dtw48XrWrXwb_yoW8Ar1kpr
	129rWrWw1Iv34Skr4vv3y8Zry8W3Z8J3WrK34SkryfZFZxKa1Yy3y3KFy7Aa43AFs8tFZY
	q3y3W3sFk3ZrZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmGb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7
	CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj
	6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWx
	JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5LJ53UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `refcount_inc_not_zero(&sk->sk_refcnt)` with `refcount_inc_not_zero_acquire(&sk->sk_refcnt)` in `mptcp_token_get_sock()` and `mptcp_token_iter_next()` (`net/mptcp/token.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `net/mptcp/token.c:263`

```c
	sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
		msk = mptcp_sk(sk);
		if (READ_ONCE(msk->token) != token ||
		    !net_eq(sock_net(sk), net))
			continue;

		if (!refcount_inc_not_zero(&sk->sk_refcnt))
			goto not_found;

		if (READ_ONCE(msk->token) != token ||
		    !net_eq(sock_net(sk), net)) {
			sock_put(sk);
			goto again;
```

Analysis:
`SLAB_TYPESAFE_BY_RCU` acquire-ordering defect in `net/mptcp/token.c:263,324`.

Verification:
`herd7 7.58` AArch64 litmus verification: relaxed RMW pin (`LDXR`/`STXR`) allows reading a stale identity field before secondary revalidation (`Sometimes 1 7`), whereas acquire-ordered RMW (`LDAXR`/`STXR`, matching `refcount_inc_not_zero_acquire`) yields `Never 0 6`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/net/mptcp/token.c b/net/mptcp/token.c
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -260,7 +260,7 @@
 		    !net_eq(sock_net(sk), net))
 			continue;
 
-		if (!refcount_inc_not_zero(&sk->sk_refcnt))
+		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 			goto not_found;
 
 		if (READ_ONCE(msk->token) != token ||
@@ -321,7 +321,7 @@
 			if (num <= *s_num)
 				continue;
 
-			if (!refcount_inc_not_zero(&sk->sk_refcnt))
+			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 				continue;
 
 			if (!net_eq(sock_net(sk), net)) {


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908262;
	b=HJEuJl/q5VVnpOcgYsHeX2wPLU8940ysxAoxcF69hb6UB9YKUgQANgQj4+e55LHWtSWa
	 T4zhEBU111+BizUM+WyPVdL+u8wyW8C5g/9EGlkToLIAkw7JiiLSXl1mlrW7UXHE7FDjg
	 b33MQzLHaX8au+1PBiY4DHIBfUqAeCbz/+X1rdmWraJGzoYmWP3+vAFOW3GAOp4BxF7XR
	 Mi9LF3Kypl1n9+EfHy16x0jsbdkoO9QE+80+ob4En88gTYUK66S8d25AzbliNJLp/8IKF
	 ZHZd/LYIlEp4CbK0uceulpYOWkephuqhY9pD2anDYJPj9eAd2Mr9B8B816hxV3NQJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908262;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=fF5FM7mG9+PkuuqkMlp1pFhjIAkRqV8TAGw4fIWsjxU=;
	b=r1HJRb2dm3tJGMQYtMDpfK3LXBIIQ4GPtOR6w9fr9Krcrbr00q1DwI2SA6ZOIvri5bK3
	 SOYI8vNTwp7B973rLBupVZ17zPOOQ050kPbn0Oj4+fSAfxjSAYiqypgKxe3Dt1k5JUQu/
	 EkiGXREh+S6tdlEd8YsVpQSIc+hse2G3Dj78vfJvxSoWM5y6AETciXSXnDf+KI6f/Zv1z
	 sj9Kk3/wbIbfOHrZTpJ3BrVWok3VBhwtLm2b8igGQxcUjR2cQKNT7oHJsvOF/sHLzFhTn
	 Ly0j7QiLBud5NjRG7ARYfQdyEyyLVqrkU+GnnWok8G3iqPqyiLdQmaTS2eK329yw5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7213606A68C
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 02:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7213606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S11;
	Tue, 22 Dec 2026 10:57:39 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Mat Martineau <martineau@kernel.org>, Matthieu Baerts <matttbe@kernel.org>, Geliang Tang <geliang@kernel.org>
Cc: mptcp@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net v2] mptcp: use refcount_inc_not_zero_acquire() in token lookups
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806013.1290947.14951420235894334852@otcaix.iscas.ac.cn>
In-Reply-To: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
References: <179782946960.3834726.12831301698194498475@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S11
X-Coremail-Antispam: 1UD129KBjvJXoW7KrW8Jry3XrW8tF1DCF4UArb_yoW8Xr18pr
	ZrCrW3Gr1Iyryakw4kAay8ZryrWrn8J3y8G34vkrySvanxWw1UA3y3KFy7Ca43CFs8trWk
	ZrW5W39rt3ZrZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUcS_MUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

mptcp_token_get_sock() and mptcp_token_iter_next() call
refcount_inc_not_zero() and immediately inspect socket fields such as
msk->token and sock_net(sk). Using refcount_inc_not_zero_acquire()
expresses the required acquire ordering before reading those fields.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on weakly ordered hardware.

Fixes: 2c5ebd001d4f ("mptcp: refactor token container")
Fixes: 96d890daad05 ("mptcp: add msk interations helper")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Name both lookup functions and add Fixes tags.
- Restore Geliang Tang in To and thread under v1.

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index e0f2823f9..3429b43a9 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -309,7 +309,7 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *net, u32 token)
 		    !net_eq(sock_net(sk), net))
 			continue;
 
-		if (!refcount_inc_not_zero(&sk->sk_refcnt))
+		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 			goto not_found;
 
 		if (READ_ONCE(msk->token) != token ||
@@ -370,7 +370,7 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
 			if (num <= *s_num)
 				continue;
 
-			if (!refcount_inc_not_zero(&sk->sk_refcnt))
+			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
 				continue;
 
 			if (!net_eq(sock_net(sk), net)) {


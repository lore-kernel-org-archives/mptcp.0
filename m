Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885201;
	b=QMLELj0/VCJEMTQGIHUAc5bXig13dVgMqTxMVfm/JIJtSoXWTHKyIeT1zhDLl/garjZA
	 IOd5KmkCj5WexIZqVYBZ2KPflpaBLwwOQPFS5KxLKBZ2L1sEr2yumEBrmkRxcVPSABZdF
	 YKngmppA9sQl//6cI30FbAdOF+DIO8GHhRYadqlk9JUAqdgXygzU0v348VYEENajqsGNN
	 ir0DbfopoqKP5GSVH7ofTioQH9jLlQJY5SPUq+is05oaMT49dd6zbAYPiC3oWA7OyyLRh
	 PFmq/yc2cReF2bb1crob7p44H7O8RmI9vJTML/u5xWRmQnVA7ndwEdaJ2U8U2bRvQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885201;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=75F0gHJoqcKrqkG8vdKDyK+ZymY95aX4/50lxgRYJfI=;
	b=fm8Js1qvak4R6uH9CxqrI4GXsRKXu7d7d/DIYyRFbbCNQteAtBV/fzijeq30UsMkBBKC
	 LqeWHdT9LBXi2j97jktSJHGmd8K+kQYh2pFfl2py7YVHqu8yEz945I6CLpb5mg/Y4cSAK
	 8ptGUmUBgEcOXK04RhjdpfVQZ+5HC56jSIWRJZh9Ic77f7mBXhr0m8q2wY6e1N6Vt8eZK
	 wqGri8jG/JqkCy4KUT5D2IA84DI9YjyDDUav+e5GsCqE5Fa9fnPf3aEG4DPmvwJDrbmX/
	 Q1+lNn3hNYGSuz5bcZGW8K2PqXAJ6G9p50CJxf3cCLYQizvzSk7uqgkNFZJsDWuPiHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fudmuEyg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F99606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fudmuEyg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8381F00A12
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885201;
	bh=75F0gHJoqcKrqkG8vdKDyK+ZymY95aX4/50lxgRYJfI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=fudmuEygdp6plDsTkxxO4sjKyoK7GzIqGKApTR/9Wiy81zKi7ucPBu7unTA9WLWSb
	 07Qn70K38Fj5U2LbWItDzgwEv+zWNZwym9+YwuTLXB/EyRgRd4RqKurtttLj8X7RJc
	 QXEvnrZn4y0WPWVzuW8gv2DjA6yXHZnKneJ00MfvJv9Zsf8ZyvpogfBYYWoOFcl14Y
	 gsy7Af9lx+GHp+LsOZDt1cLZWNqGvt+uPWclFYrqfOOtNHuucHI2bYTwhaVypBFx03
	 aoG/knGzyAX4oV/qa1oGGJacbn5X38X7l83IB1lSkRuiSj+uEXLZFS/ZE8XMVacBrU
	 D+BUQr8X79Wcg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 08/12] mptcp: fix RECVERR disable racing with errqueue splice
Date: Thu, 10 Dec 2026 14:46:22 +0800
Message-ID: <11cd29508c03901e4d0bc68f2467a1db0e944ab5.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_setsockopt_recverr() purges the msk error queue before taking
lock_sock(), but the subflow RECVERR bits are cleared later. In
between, a softirq error report can still splice an error skb to the
msk, leaving a stale error after IP_RECVERR/IPV6_RECVERR is disabled.

Purge the msk error queue again after the subflow sync, under
lock_sock(). Softirq splices are deferred while the socket is owned,
and run after the purge with the subflow bits already cleared.

Fixes: 4166a0722a9a ("mptcp: propagate RECVERR sockopts to subflows")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 641d0e789796..22a00eb003af 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -506,6 +506,8 @@ static int mptcp_setsockopt_recverr(struct mptcp_sock *msk, int level,
 
 	ret = mptcp_setsockopt_all_sf(msk, level, optname,
 				      KERNEL_SOCKPTR(&val), sizeof(val));
+	if (!val && (optname == IP_RECVERR || optname == IPV6_RECVERR))
+		skb_errqueue_purge(&sk->sk_error_queue);
 	release_sock(sk);
 	return ret;
 }
-- 
2.55.0


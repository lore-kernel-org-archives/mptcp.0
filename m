Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274083;
	b=DV7s1zmrd772W4o88rEpzG9Zsph9MPMuHijjG7WQ7bV7opWBfBw5lKmr/M/CdL/Savab
	 X6MzbHKhAzHq3LyTG0bRqUpIcFd22WbiaqvcODgbTAi56rDXm6YsQeCRsEj19kO2efykc
	 JPQYQrjhMgbanjr15DnCUW3yu12Y6ZVseL5DSxch/nw6OCtuo893dMS8sPLmdEIFc1f7d
	 4GqrZnebvGX0TpiYFUf2Pf4AIKU7yqHEjKRGNmBVs49tvDoaBQ+Kh3WtXbbjI9XlGCbMW
	 GcKS9RE4rffuG3Vn2qSNUlVsVQ5TzGX6YCU6wc5L/Y6JiUCUItcNxw/srUb6Ge+xcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274083;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+59FjQAVVhn+FuC7pxE8/Bz79Grg4C3wU5FZsgRVYvQ=;
	b=rUeBlC4LrD3j98wLLgHNe/iTGh4JoIEoOS0Ad0ne7xFOxLSd3P8WxsiyrmSbXq1JC8Jb
	 bCnbGkUW/gd9e5kQfyyb+5rU3mEVWKG81j8jVcz3sXKKGiokBqJiHOPm6KSNXZ8lY4efY
	 4FvutRGyESDMA6q6lXfvnVf6SUg/huGILUAymbr/YBibKnPE52BN9mX5M1fFZ4ZruJAhA
	 luKmZjCYxq7Er6RBhp7mLxqXhRVo8sTGJ1IH9ZURgMXpnuHJb9It7un2/olMIlx9qYXYs
	 Drnma8/4AtEM4wDGw8jwamxTzkZYldx18ULB48BAgiNT9IMKcKNa8MnKtdc/b9vl4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqTw6+md;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E2C606A31D;
	Mon, 14 Dec 2026 18:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqTw6+md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 539581F00936;
	Mon, 14 Dec 2026 18:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274083;
	bh=+59FjQAVVhn+FuC7pxE8/Bz79Grg4C3wU5FZsgRVYvQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OqTw6+mdDjsqd4hHigHRt36YpUTN+wUjNk5EPWiUluzEhVueav3tQ/U1TxRdNEtBX
	 k8GBcZHtOJoH8aSfWcFhZDjzNdUJWJxGHX0XJw2wy6o5l7g3sA1tJ+ecv3Q2AkXLV5
	 FE/LkO4UXFAT2IzkRiqwqGXAmC71T5FegAL0RBB5iKj5Xx0trg6ermgvvPOF21TKBE
	 KmXIq5f2QMmVdzLRN8ToLWfTa2T2AFIfTIjU0ZijjozdC+rVH+uQJ/PxOljwBYW7F/
	 1OlPTLSQXCrigmeIMbd4aun/r39RlQ2Axqj2kXDhOpx2DrEPP6FyaapmWZ9YE5bOKQ
	 e+V+pCxrizRew==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 14 Dec 2026 19:47:11 +0100
Subject: [PATCH net-next 01/13] mptcp: clear sk_err on connect(), as TCP
 does
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-1-93da7d8d2e37@kernel.org>
References: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1421; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=EXekhLjKoDUdBBIGvQg0ZKvYnNO8b0fgFR/KtBGuobM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLC++WirHX9ipq958ySP94KoNW8O+8T1q/vJl8arJJ
 qf5j+9c11HKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCRNwcZ/oprvNU0MVy00Dnb
 2Fv7yKLFr7hL3lastz+wPsrOc0bFlFJGhvaTH8/88brA9G3Rvrd8OZsrxC/UJFj03Ate6zb72v1
 3bFwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After a disconnect with connect(AF_UNSPEC), an error from the previous
connection, e.g. a reset not reported yet to the application, was still
reported for the next connection, by poll(), SO_ERROR, and the first
send() or recv(). TCP clears it in tcp_connect_init(): do the same,
once the subflow connect() succeeded, so an early failure keeps it.

This issue has been found by an AI code review agent, while reviewing
other fixes, and confirmed with a reproducer: the peer resets the
connection, the error is not read, then the socket is disconnected and
connected again. SO_ERROR then reported ECONNRESET each time, while TCP
reported no error, as MPTCP now does.

Fixes: 3d1d6d66e156 ("mptcp: implement support for user-space disconnect")
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index dd4b8d61828e..bcd003252ddf 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4342,6 +4342,8 @@ static int mptcp_connect(struct sock *sk, struct sockaddr_unsized *uaddr,
 	if (err < 0)
 		goto out;
 
+	/* as tcp_connect_init(): drop an error from a previous connection */
+	WRITE_ONCE(sk->sk_err, 0);
 	inet_assign_bit(DEFER_CONNECT, sk, inet_test_bit(DEFER_CONNECT, ssk));
 
 out:

-- 
2.55.0


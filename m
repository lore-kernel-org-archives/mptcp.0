Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546445;
	b=v3ooZ91rnqGzgvAKSg5CZYqIW35gJ7raJasYhaL1yO+4grbRrXWO05OcAog/SPLX8keY
	 QeJ7Ji2dutvwwm5qwz7Ywu4eRC9BGGJ0uth5M4lMmxJCaRMb0kRitmHSH1NK0uzYr6M0Z
	 Vk08TlbGbsb91pE1Tjc2gsQElWExULgMJK8mPHAZASL9Sw8R4mm4verRYDgR5qSptcVzH
	 b5t/emCEnF9/15T8Cm76NZnBm0kRpRLlRtCfOqQhQsFUVb5tzgbFpmHkVOk6qLO1Lx114
	 Hu9PBwpwEqBAVIB/toEKQbGkb1baZRjttY8S/8wCYLNoLDoB0/hZs8dts0WbWzj1sbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546445;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kHN2hVTlN7IQgnunA31eK6tmxtEqfXAiLBquC5Ni8sU=;
	b=VnjBGzO8VXBdk3Kqjd83Xr74+D/MnfgLeo1a+uv/BRLjQOG3EVfczVz6s9Va+wQbWFWA
	 EFlAVGiE5ZNOuvo7mAlw12tAUqQspqIgnsGxzOsiFl2EU9cfizNnpM3a9HOLszHecMSUH
	 oYZm744jJbWuk9it2+iu+AcwkZk4IpOwqaBOdxLa0GXF6KNYeAh4qIPbv9TIJsSy037F/
	 W295014DambTJVnzD4UO12kK1t2qywU7Jl06h//cIaW4dwHh898bCOdQ+wB+bCkIbSj4R
	 5n0NpRD6CQOhLYELi1IPjIvfiw9XYsj9UM16NdpKrpahuO0OmhzYlO1adRSW32X1LGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO6JUGsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0C6606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO6JUGsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8C51F000D9;
	Tue, 29 Dec 2026 12:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546445;
	bh=kHN2hVTlN7IQgnunA31eK6tmxtEqfXAiLBquC5Ni8sU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TO6JUGsdTc1w+aSNv6fe5oRjiz0P1fN9nnWCgL76oAXKeIVruKsYi7A0PPXms5r6p
	 84unKjyOqBzuGKDy3vE/agLZckbGCodNT8hleRmsD4TmkCUP0N8WWLxd2Oo/Cu5Fgt
	 YtUJhndI89Amx+hVKFAj9gFO9f0nwBXaWR4tvXu4UWIZ3ot0B+jUi7vpTgAdPb0a1G
	 j7RLiUF1oyJLPpE3FdTqvwgcPw32xG7GuCsSMxdkj0t93VyZyODRJPQr/BljTHa8Lh
	 PUfjWJpW1W+Yqge52rF819AAjYNYecOF0ia1yJ+eZZZIb9NJcSyvPoYIJYtQuMngkJ
	 9wF7jFtliLkWg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:22 +0100
Subject: [PATCH mptcp-net mptcp-next v8 2/9] mptcp: syncookies: retry if
 token bucket is full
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-2-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3356; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=7P3Bk/z89CdNtl6Q8GxNJFibBwNLhXNZ7cBs/19GOHU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNlzC1lzGWXe2+sW/r/BL7OPHTS5dW1tudFOn0rt+25
 G3UE+s1HaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPJ/MLwz2b5VuHsP9p73mdV
 27dMfPXwlIyj1sUDTBzv8x1FDv7+fY3hnzbvmpbaP46W08xEfbhL04/ztlRXmW9ktKu/vdSdV8S
 YAwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With SYN cookies, the token of a new connection is not reserved when
receiving the SYN: only a check is done, to know if it is already used.
But when receiving the ACK, this token is also refused if its bucket is
full. In this case, the ACK is dropped, like the first data packet and
its retransmissions: the client is connected, but its data never reach
the server. This can happen on servers with a lot of connections: a
bucket is limited to 4 tokens, and there is one per MB of memory, up to
64K.

Also check that when receiving the SYN: another key is then used, or the
connection falls back to TCP after a few attempts, as without SYN
cookies. There is still a small window where this bucket can be filled
by other connections before receiving the ACK, similar to the one where
another connection can use the same token.

This issue has been found by an AI code review agent (Clashiko). It has
been reproduced with tcp_syncookies=2, on a host with a small amount of
memory, and a lot of established connections: some of the new clients
were connected, but their data were retransmitted without being
received.

Fixes: c83a47e50d8f ("mptcp: subflow: add mptcp_subflow_init_cookie_req helper")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v8: new, for a pre-existing issue found by Clashiko, while reviewing
    "mptcp: subflow: split subflow_check_req()". For -net.
---
 net/mptcp/token.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/token.c b/net/mptcp/token.c
index 3429b43a9f7c..0cb3b11169df 100644
--- a/net/mptcp/token.c
+++ b/net/mptcp/token.c
@@ -127,7 +127,7 @@ int mptcp_token_new_request(struct request_sock *req)
 	}
 
 	hlist_nulls_add_head_rcu(&subflow_req->token_node, &bucket->req_chain);
-	bucket->chain_len++;
+	WRITE_ONCE(bucket->chain_len, bucket->chain_len + 1);
 	spin_unlock_bh(&bucket->lock);
 	return 0;
 }
@@ -174,7 +174,7 @@ int mptcp_token_new_connect(struct sock *ssk)
 
 	WRITE_ONCE(msk->token, subflow->token);
 	__sk_nulls_add_node_rcu((struct sock *)msk, &bucket->msk_chain);
-	bucket->chain_len++;
+	WRITE_ONCE(bucket->chain_len, bucket->chain_len + 1);
 	spin_unlock_bh(&bucket->lock);
 	sock_prot_inuse_add(sock_net(sk), sk->sk_prot, 1);
 	return 0;
@@ -266,6 +266,10 @@ bool mptcp_token_exists(u32 token)
 	rcu_read_lock();
 	bucket = token_bucket(token);
 
+	/* Refused later on, when adding it: see __token_bucket_busy() */
+	if (!token || READ_ONCE(bucket->chain_len) >= TOKEN_MAX_CHAIN_LEN)
+		goto found;
+
 again:
 	sk_nulls_for_each_rcu(sk, pos, &bucket->msk_chain) {
 		msk = mptcp_sk(sk);
@@ -415,7 +419,7 @@ void mptcp_token_destroy_request(struct request_sock *req)
 	pos = __token_lookup_req(bucket, subflow_req->token);
 	if (pos == subflow_req) {
 		hlist_nulls_del_init_rcu(&pos->token_node);
-		bucket->chain_len--;
+		WRITE_ONCE(bucket->chain_len, bucket->chain_len - 1);
 	}
 
 unlock:
@@ -443,7 +447,7 @@ void mptcp_token_destroy(struct mptcp_sock *msk)
 	pos = __token_lookup_msk(bucket, msk->token);
 	if (!WARN_ON_ONCE(pos != msk)) {
 		__sk_nulls_del_node_init_rcu((struct sock *)pos);
-		bucket->chain_len--;
+		WRITE_ONCE(bucket->chain_len, bucket->chain_len - 1);
 	}
 	spin_unlock_bh(&bucket->lock);
 	WRITE_ONCE(msk->token, 0);

-- 
2.55.0


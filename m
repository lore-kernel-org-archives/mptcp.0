Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269820;
	b=2uOdug5DrvIa61Li723LWecd3qTvUv+xuBe5IgNyACj6JkzhiGrP6gb1Ql1MCmlE/RIg
	 WDi9KixJ/urTyKsqbOI4HgOYU/klEH4GxbeiUETeqk1eN6pZ6FhYF0S7GW7MZH8rBfuRT
	 rdS1moLVgEgNLOratnfE72yFa4s5ePXQkUpztAAU9Z6MCglHEYsdhTsNRgYnYHL1Fn8Do
	 AkSvCxzaWdL52ST/7Y72TOfyi/PxZggHqxk5BIx8Ntp92kqhOwCBXkT8b8cmCeW1YADZB
	 rgeRngNPCQcYwItNKLtF7+AcpNHc2hdgy8Wn5ue9ADsonrgK55hQGy+fJcyOK7Zsv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269820;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WQA3VLCULLcLsq/4+B7U8gIQv3s8Yc5OoHbRRygf9/c=;
	b=FpneOaijzDAMSSqXhNADIMFrK4x46oBa5R8Zpy08FLWu41OEQdWZN+8xHI0djsT78++5
	 kj/MWZLkjlBZoYbokHkDcaxZ2ldC2jctXt/krljYcPQ2/lEgs6mZ1sLebcPf2orZ1hFi+
	 Ub6ssa50/n/IZgPc7WOQ9Ukxs6PZuqbdAPCz+zRJrmyAUYw1xfyB58rZ0WcH3lLdpFe13
	 Z0ZcFJtwdInsyk9s9oO/TeEk191exElupJCMCY39o397FT2LklTibKPu0IYtInzGDig8P
	 isXWTDUWuMN+WDNJZEAeJ9IuqN+hO8lMH3zZrqoYOulti27b+WFJrsANJXFSZWc1Glg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msw0Kvnl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC469606A33E
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msw0Kvnl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3EA51F00896
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269820;
	bh=WQA3VLCULLcLsq/4+B7U8gIQv3s8Yc5OoHbRRygf9/c=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=msw0KvnlIKqw12xn2DMA0Dzl6oMlMEj1sM4Cw13fODwfsOphHLb1XefFL3g7Tseau
	 Lzpaf2fBMz4FptWRo4S6pG3J2Wikd87eiairJUEXLKOpVxukySPQ6qqBUvY6hF6CmY
	 hNQ3YVgtDbU5hFmVun+0+nKppyj7kE48m8k1Yxmk/W0YZDW+7mr9W5wLkqu+KE9Zd4
	 U6K6aZLcxuKra/o3iHep+FRNZqXmonptxkSOnurl9vYgqE0TAVQJm9iSl+zQH4OzeC
	 leIMshdrs/6bBUPYLbffkBQLW6F1yPaAkSE8nThDe09QC+1ozOXHZmjG4Yk3mVxkim
	 C1X0kw9HzQkxg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v9 3/4] mptcp: add sendmsg_locked to proto_ops
Date: Thu,  3 Dec 2026 11:50:10 +0800
Message-ID: <51a63d259a65b6d2605a3e253f5d39187726d156.1796269554.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796269554.git.tanggeliang@kylinos.cn>
References: <cover.1796269554.git.tanggeliang@kylinos.cn>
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

MPTCP currently provides a standard sendmsg() implementation which
acquires and releases the socket lock internally. However, certain
upper layers need to call the sendmsg method while the socket lock
is already held.

Split the existing mptcp_sendmsg() into mptcp_sendmsg_locked() which
assumes the caller holds the socket lock, and a tiny wrapper
mptcp_sendmsg() that acquires the lock and calls the locked version.
Add msk_owned_by_me() assertion to enforce the locking requirement.
Expose .sendmsg_locked in both mptcp_stream_ops and mptcp_v6_stream_ops.

Unlike tcp_sendmsg_locked(), mptcp_sendmsg_locked() drops the
MSG_SPLICE_PAGES flag from the mask. Future kTLS and sockmap support
will require additional changes to call through proto_ops->sendmsg_locked
instead of tcp_sendmsg_locked() directly.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 56ecb38652d9..95be185dad75 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2129,7 +2129,7 @@ static void mptcp_rate_check_app_limited(struct sock *sk)
 			   !test_bit(MPTCP_RETRANSMIT, &cb_flags);
 }
 
-static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+static int mptcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct page_frag *pfrag;
@@ -2137,12 +2137,12 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	int ret = 0;
 	long timeo;
 
+	msk_owned_by_me(msk);
+
 	/* silently ignore everything else */
 	msg->msg_flags &= MSG_MORE | MSG_DONTWAIT | MSG_NOSIGNAL |
 			  MSG_FASTOPEN | MSG_EOR;
 
-	lock_sock(sk);
-
 	mptcp_rps_record_subflows(msk);
 
 	if (unlikely(inet_test_bit(DEFER_CONNECT, sk) ||
@@ -2261,7 +2261,6 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
-	release_sock(sk);
 	return copied;
 
 do_error:
@@ -2274,6 +2273,17 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	goto out;
 }
 
+static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+{
+	int ret;
+
+	lock_sock(sk);
+	ret = mptcp_sendmsg_locked(sk, msg, len);
+	release_sock(sk);
+
+	return ret;
+}
+
 static void mptcp_rcv_space_adjust(struct mptcp_sock *msk, int copied);
 
 static void mptcp_eat_recv_skb(struct sock *sk, struct sk_buff *skb)
@@ -5092,6 +5102,7 @@ static const struct proto_ops mptcp_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct inet_protosw mptcp_protosw = {
@@ -5211,6 +5222,7 @@ static const struct proto_ops mptcp_v6_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct proto mptcp_v6_prot;
-- 
2.55.0


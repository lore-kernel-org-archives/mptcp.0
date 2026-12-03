Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308344;
	b=RzsHGp0T16kx5Pj2ummivZJqALOqysQaLRt9+dElETXmOdiAqu7y/4rs8mfnTZLJDXXM
	 eRUaRLT9CBDy3uq/LGvaEZ0CkH1VEXqIVAkVU0fJslmd44yQ7h8C/PdBrIOUJIbuyjRWR
	 drt+SAiCUcHP32cUStq9bAsfaV4aRCnMW7HEXsmyAfZNp6NMG07HWhyqjEnYiVBNx1lcw
	 gMWesH3eOL//TEzyKImU6Evfl5I+XbzyPQg3PkuR+Tc4bwRdfyQQzjiY/1zVOdQKJwh8q
	 WwV41xz1JFM8lsDkINB1xobZAAbqeHHXqc3ciuIpk8N9ZffCWUnWix8Q626jdq2gh3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308344;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hU/yfUk5NWd2VthV/4rpgSIvy1zEtkS4SrMx6IYtET8=;
	b=ie9vTB59O0sLRYHFJ4K7CtNKbF8ACX24aX14U1X7Qa6H4WIZiVfLpiWGd582FumP9fOS
	 /NjoIgAu1LXklHwwfFk+DjH/Ttpn8BQDC7WmBcspHRPNwCQclXhxa5O+IPaZvkaSEVuMe
	 FIqdm8Fu7c7Ie4VOBC7OLEmrNKZwEPfEl3vgkw0soFSZbeDfKCk79JmuB9SZ/wDUnfI7k
	 JC14Woakazs2ADnBANn4XeSsaf+UoEIPcolfP8O/SD9ytP7o41CcjEr3I7gxqj19YY0G0
	 A4t0KdKKPPUvqe9bDX7C1JSM9p5r/nLywQEBYt97x2QRbCkmU0s2v8z2FJ2wcC2n3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mwpm9M7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70934606A32F
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mwpm9M7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED791F000C1
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308343;
	bh=hU/yfUk5NWd2VthV/4rpgSIvy1zEtkS4SrMx6IYtET8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Mwpm9M7r5dH2lSWqhjxuQ/Z+08LelrmgvBwtTjP1KVL3RSo7erJl/Y+smZvuG2PBm
	 x1VXrqcLnKr9vx+1ShnLrykGduiuV0cLqwIsfXLhhfHzMc0BvwrtHLt2tB5AJ8yPCY
	 aDYuUBpUERx3vSiKBM23aVHbMaRwwFMvvCqh+VQCxx664Cz4KojpZx7zwQtJugtayl
	 g5SZDyro87ldoW0MP520e8cHisUOnMD5n5OQ3x7l+WZBK04bQLyp/3r9OkqLfY7tmr
	 1vTCtIS/uIhLJetAN9Dt9IE+ipuOiOwEAns4qTC2GGxOaRr/vdGftwM4JMUrgHccDk
	 FCrR3nzD8VoeQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v11 3/4] mptcp: add sendmsg_locked to proto_ops
Date: Thu,  3 Dec 2026 22:32:13 +0800
Message-ID: <7def44fa9bd1baa6b31e5c544630ef37aa753b01.1796308130.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796308130.git.geliang@kernel.org>
References: <cover.1796308130.git.geliang@kernel.org>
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
index 4be1990e2a24..c75a1158f33e 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2132,7 +2132,7 @@ static void mptcp_rate_check_app_limited(struct sock *sk)
 			   !retransmit;
 }
 
-static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+static int mptcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct page_frag *pfrag;
@@ -2140,12 +2140,12 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2266,7 +2266,6 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
 out:
 	msk->app_limited = 0;
-	release_sock(sk);
 	return copied;
 
 do_error:
@@ -2279,6 +2278,17 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -5097,6 +5107,7 @@ static const struct proto_ops mptcp_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct inet_protosw mptcp_protosw = {
@@ -5216,6 +5227,7 @@ static const struct proto_ops mptcp_v6_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct proto mptcp_v6_prot;
-- 
2.55.0


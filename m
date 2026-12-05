Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455538;
	b=FBnsGp9wgkMgxRxjydR+5/q2OvPRjyyT5R9JzB62L78t7Fte8/vUYhIOXAiMqK8znHMN
	 wYUQeoDRGUHsU8LLsEhOUOPiYECKutVGK+UVNmmqnx/RoyIN3JSiw5uCGJ4+IBmsrvH+0
	 zTvGUciU7F5qgGDNh5P94hFk6xCMVysa9kdcR2joVxP1vnb4Y6LNiKaax8pdYpI+NR2Ny
	 ry9USacU7mTKl8uGUECbu/TG6BxIxJ7eT/HhCa1CjnXrsDvS08SZJ5jYGqouB0rF3dhsl
	 cOCdT04XXqLPk7KS6JpOwVFlSVo+1J6FBDdu/DzEHE4WI+Whedt1+K6mutOTDaGUouA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455538;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NMmHCfS1vbjrDK1T3KAG+xsPAT7Ah0ED0AE+plTY/T8=;
	b=W/bvDLrwXbuKk7Acdc2y6PGQUw8mx/mf9d6QLea9rh4jr2KiEpuPWe2rhfQmEBJPHvui
	 m9RuvaezDKV5zcTesxu2JYGk/9lWBW9aZoJd4Tq+4FSe6uvW6c59XPFoHNQfO3H5PJLHd
	 itvB6Y1c1RNu010DcR47XKIeV9z8OUHFvANrcIWDhK+H3N7/p8ATQZk+0gvEQglriREox
	 FbpfRSZxpMghmZt2VtIP9nzT3CFF/LaJLFnC0MA7wDmC9tCR8kYrDLxntfia2AkQtrVjb
	 4w5hdz3kAzChuFLspP86H1LNFpEt8AjMS1FvB8w0W6b2GwH6sX6Fci9Zjro5mH9t9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oibXuBID;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA74606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oibXuBID
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4672B1F00A11
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455538;
	bh=NMmHCfS1vbjrDK1T3KAG+xsPAT7Ah0ED0AE+plTY/T8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=oibXuBIDY4v5Ou6UUdkU5wldNIBgYuBLlL+10wDwbJCMW40CaECl/VzXGJSfcZQLB
	 slftSL2Hz1Ldi7YRU5ZFYaMcltnpvSrG+xfBebbPLlGWLSVew25bh/BV6jBI07axa0
	 ChC1pX5xi3qy6gsjn2kcXs6hw7shfcQ8avzPsaAHrPHSujgHT2RyMgnJd9QFeaOOye
	 86HxtGx+zu53GKyVPV7EzxgE9ZRHr+ktaUehRM1u0NS4B7ytygL73xQpjqk6dMpy46
	 rRcbLYTomPYh63Fs1gPm/7jUpFvCCzLyTZt5JJWPsFbo5f8rb8f7RkFU1U2Gnupc5B
	 4Z+wix3+7DsQA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v12 3/4] mptcp: add sendmsg_locked to proto_ops
Date: Sat,  5 Dec 2026 15:25:27 +0800
Message-ID: <3c4ef2cd49279325087b1dd4716e3ff7b10860fd.1796455402.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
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
assumes the caller holds lock_sock() in process context, and a tiny
wrapper mptcp_sendmsg() that acquires the lock and calls the locked
version. Add msk_owned_by_me() assertion to enforce the locking
requirement. Expose .sendmsg_locked in both mptcp_stream_ops and
mptcp_v6_stream_ops.

mptcp_sendmsg_locked() keeps the existing flag mask, which, unlike
tcp_sendmsg_locked(), ignores MSG_SPLICE_PAGES, MSG_ZEROCOPY and
MSG_SENDPAGE_DECRYPTED. The upcoming kTLS and sockmap support will
require additional changes to call through proto_ops->sendmsg_locked
instead of tcp_sendmsg_locked() directly.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1c6dc621191f..55316766c63c 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2150,7 +2150,7 @@ static bool mptcp_rate_check_app_limited(struct sock *sk)
 	return true;
 }
 
-static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
+static int mptcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	bool app_limited = false;
@@ -2159,12 +2159,12 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -2285,7 +2285,6 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
-	release_sock(sk);
 	return copied;
 
 do_error:
@@ -2298,6 +2297,17 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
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
@@ -5116,6 +5126,7 @@ static const struct proto_ops mptcp_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct inet_protosw mptcp_protosw = {
@@ -5235,6 +5246,7 @@ static const struct proto_ops mptcp_v6_stream_ops = {
 	.set_rcvlowat	   = mptcp_set_rcvlowat,
 	.read_sock	   = mptcp_read_sock,
 	.splice_read	   = mptcp_splice_read,
+	.sendmsg_locked	   = mptcp_sendmsg_locked,
 };
 
 static struct proto mptcp_v6_prot;
-- 
2.55.0


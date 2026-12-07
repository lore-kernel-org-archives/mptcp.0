Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629775;
	b=oELbE7s67DRSii7bfhDPfcNoY1DM5zl7GHb6VutKrVvV7CJJg+Xns14GzI9a1W5UwiPw
	 eoHxh/uBlzaNWSud2VyWDhX+C2fEiVrfK/Znw3FT/cNf1JjAn+4qcdPeFaJFyRxuQlbE5
	 ikezeWS631MBkFIbExkwpxodRgaemruB1y+pOl/vcBw0KEBg4dKD2aYRibDo/fcGNn+tv
	 JbyxEwvmZluJrI6PqOkQLUa/vuLf7v4p2XYJKVZE4VA4k5y7EHeaFhLWbtQQYCr7tL7xy
	 n5P2YHbdS6fqZ+LrJ+6RXBSo9/BywHkLXQHQVU/6icwnjCyV1MqW8xIIsXTYjp7m/jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629775;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=spH4puvMb3jL5Bs6gF/gNt7TDT02jYcLvACWAKChFX0=;
	b=gV17iMyPY9ClMoZEXNFl3xMKxA+3LbjrQAmw/SillvHn6E9eQiXM5G8r+bxfyHxHXI0d
	 zT0Ev8XsFP3Xxmlhffy2hapmIu4wHqY/SIYMZEn0NKUeyQrSjg2c7CxginyiQu2Sxxskg
	 TXEt063TIdnrZVKWIwgw6L8gmdNvgufpRiBm1k9M9V3IEs//60jb2hLmw0Iegv0zzALTY
	 OCugGHNk4vPSqSgGsjDWb2tHrJYiW059R2cmCyPOZgq5Ce1dO/ZwwiLYGKKTg8bWIogu+
	 YlR4s3WgXhAhgMRiF3QfMpYG8+BGgJl/x+uqEYQrkFeH3OjjEFTcMa2G4xQiU0KsT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4wWrJ2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A81606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4wWrJ2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B489E1F00936
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629775;
	bh=spH4puvMb3jL5Bs6gF/gNt7TDT02jYcLvACWAKChFX0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=R4wWrJ2VFc6BJ3No0eZTbFxhWFGLwUVLxlkOwbzMzuvu62BUiSi+kXBXnQifZ2Arx
	 M1pHlv2I+WYbbASA8/sAhkzGLUllQ+SbyEP69KdNZOz7gVeD/5VdVOMSjBukbZICil
	 MnjrsSXgjKvU9XY28fTJFHPkoGfjrlI2RB2UeaMBoAtsXOnK6eTmBbhyg4vKzo5UKo
	 2Ow/l1JAOApixVX7oFa3Rf7g43EnRGvGoVCGSFKgr8npKGCB0WwlyaHyla7wE+VRpZ
	 zgtxpUuPH8AJSkjC9IKlyqJkZnE4kn8Rvu2bsTFigXYXnBmyLUBtUDy1mN07pBR8EF
	 N1m6psm2w5puA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v31 1/6] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Mon,  7 Dec 2026 15:49:15 +0800
Message-ID: <95e997da6e0a914ce9c0d008bd1939fd8e66009d.1796629227.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796629227.git.geliang@kernel.org>
References: <cover.1796629227.git.geliang@kernel.org>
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

Since mptcp_inq_hint() uses mptcp_data_avail(), it no longer counts the
DATA_FIN while data are still queued. With TCP, the FIN is counted in
the TCP_CM_INQ hint until it is read.

Add the FIN byte (+1) when SOCK_DONE is set, or when the new helper
mptcp_pending_eof() reports a pending EOF, using mptcp_check_fin_eof()
shared with mptcp_check_data_fin(): on fallback, the FIN is counted only
once tcp_fin() set SOCK_DONE on the first subflow, so a RST-induced
emulated DATA_FIN is not counted.

The RX path may leave the DATA_FIN for the worker to process. If the
receive queue is drained before the worker runs, the hint would advertise
the EOF byte while a non-blocking recvmsg() or splice() returns -EAGAIN.
Treat a pending EOF as an exit condition in mptcp_recvmsg() and
mptcp_splice_read(), like a FIN at the queue tail, so the read returns
the data or EOF without waiting for mptcp_worker().

Keep the 'seq' parameter of mptcp_pending_eof(), although the callers
currently pass NULL, since it will be used in subsequent patches.

This has been reproduced with new Packetdrill tests, checking TCP_CM_INQ
while data are queued with a DATA_FIN, or with a FIN after a fallback to
TCP:

  mptcp_inq_hint.pkt:37: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50
  fallback_fin.pkt:19: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50

Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 46 +++++++++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..fd714a5a5677 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -566,9 +566,9 @@ static void mptcp_check_data_fin_ack(struct sock *sk)
 }
 
 /* can be called with no lock acquired */
-static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
+static bool mptcp_pending_data_fin(const struct sock *sk, u64 *seq)
 {
-	struct mptcp_sock *msk = mptcp_sk(sk);
+	const struct mptcp_sock *msk = mptcp_sk(sk);
 
 	if (READ_ONCE(msk->rcv_data_fin) &&
 	    ((1 << inet_sk_state_load(sk)) &
@@ -588,6 +588,18 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	return false;
 }
 
+static bool mptcp_check_fin_eof(const struct mptcp_sock *msk)
+{
+	return !__mptcp_check_fallback(msk) ||
+	       (msk->first && sock_flag(msk->first, SOCK_DONE));
+}
+
+static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
+{
+	return mptcp_pending_data_fin(sk, seq) &&
+	       mptcp_check_fin_eof(mptcp_sk(sk));
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
@@ -717,8 +729,7 @@ static void mptcp_check_data_fin(struct sock *sk)
 
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 		/* on fallback, also emulated after a reset: check for a FIN */
-		if (!__mptcp_check_fallback(msk) ||
-		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
+		if (mptcp_check_fin_eof(msk))
 			sock_set_flag(sk, SOCK_DONE);
 		smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
 
@@ -2480,22 +2491,16 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = mptcp_data_avail(msk);
-
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
-
-		return (unsigned int)hint_val;
-	}
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
+	/* Like TCP, keep the hint non-zero when only EOF is left. */
+	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
+		hint_val += 1;
 
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
@@ -2544,6 +2549,10 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk))
 			continue;
 
+		/* A pending EOF acts like a FIN at the queue tail. */
+		if (mptcp_pending_eof(sk, NULL))
+			break;
+
 		/* only the MPTCP socket status is relevant here. The exit
 		 * conditions mirror closely tcp_recvmsg()
 		 */
@@ -5013,7 +5022,8 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
 		} else if (!ret) {
 			if (spliced)
 				break;
-			if (sock_flag(sk, SOCK_DONE))
+			if (sock_flag(sk, SOCK_DONE) ||
+			    mptcp_pending_eof(sk, NULL))
 				break;
 			ret = sock_error(sk);
 			if (ret)
-- 
2.55.0


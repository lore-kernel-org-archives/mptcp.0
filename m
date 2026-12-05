Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509584;
	b=LFN60HUqq2b0neE/jW8dzLllRImoUdLO+mjfX4Yj7W3UQyfJgrKTXdFdhYtmOX/HSWzW
	 npZopKrbabtVH6DV0p5EbRSp5fj+PjPOQmQx5RiDX5FaZ+dDSXWEsspaKe+lPPLlpgERU
	 a27aZ3KTP9Q49F0emSRX3Q96CV3yZ+8hb7LUR6boNKgXt3F33YGYOSAUcUS2bjng5LQ33
	 kqV+Q4SatXA1OyK4UDCQMysSgt9TZH3LqTIlJh1Y+197/E4T9rADHz0EPqR3hbS2H0auG
	 oAAxU0G3a3FCbSqsGtW5i3aLzjry2cQNQkAkKojzz4uFfKx1A3ukD34iXeFJRPcop7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509584;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v1Fp4jeysshWctGpkwVv7qVySP0eW5UW3e5SGDViS8M=;
	b=02p8fumnN16gqb6RhIWJ+RtuV01GTLIKqOgNMWtpMbWsLGUjxx49ulfUb1plXeVAwiBV
	 6vt4+bTTu6jmMWzw+NUsRc+vYhI+5diRYWxZWD9hMxt9Q2Q67YeAu0Ctg3+vDqDg5COYO
	 Hp1cpa0Q433yuTuwGhmNsTnnaSvk8Rr2iIIuh4MAHqgfR4M665DR9+kantQ62axPEvl3K
	 l9P7MNGms9mzrFuvi/PcnbK+9RNdWmt/QJzhJXfcVv2qeDgeb7sijJzJJ5EzZsZSy7MCu
	 A3aC5SxVUw6it0dtMBBDKRu2efsSH20r2ENLVFMZ1QDpCRo/L3eyfDWxcRHE+pPV8BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A17oG08G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC21606A337
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 22:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A17oG08G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4561F00936
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 22:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509583;
	bh=v1Fp4jeysshWctGpkwVv7qVySP0eW5UW3e5SGDViS8M=;
	h=From:To:Subject:Date;
	b=A17oG08G0vg88CogoWeEeYN6lIFJ23PUxUtniCcoZjp5qPoseI2lgQbSaQ9iNwRMg
	 YAIWO0GhVpF2brcnfan6x3glo8KW0Sdtgqgwfs3fF6gL/ncc+DL4u++ikUL4fvT7xd
	 DAcHp/MWiBJyi0IpQl0UEcrYjwjmHQRbFK7ej0bFH/4dUbupai+ahGZEx4OGSXrN3e
	 1s/HML37Yq86phX1HjzKH143z85nPIL8vddeMmEeRYWyX72KCsx3KTaFJmAMfEaenF
	 Q0rFROrG7Ur4DCN3dFrQIY4g/ot5BPzBtq+d6G0X7CQPa2q7YP/Ea0shN/CsYchNLP
	 EIzmHNgvZpK8g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v8] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Sun,  6 Dec 2026 06:26:19 +0800
Message-ID: <29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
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
mptcp_pending_eof() reports a pending EOF: an in-sequence DATA_FIN checked
by mptcp_pending_data_fin(), accepted on non-fallback connections, or on
fallback ones once tcp_fin() set SOCK_DONE on the first subflow, using
mptcp_check_fin_eof() shared with mptcp_check_data_fin().

This way the fallback FIN is counted without waiting for mptcp_worker(),
while a RST-induced emulated DATA_FIN and a stale rcv_data_fin on
TCP_CLOSE are not counted.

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
 net/mptcp/protocol.c | 42 +++++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 0ee7e632484b..509f48b9525e 100644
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
@@ -588,6 +588,22 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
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
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+
+	if (!mptcp_pending_data_fin(sk, seq))
+		return false;
+
+	return mptcp_check_fin_eof(msk);
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
@@ -717,8 +733,7 @@ static void mptcp_check_data_fin(struct sock *sk)
 
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 		/* on fallback, also emulated after a reset: check for a FIN */
-		if (!__mptcp_check_fallback(msk) ||
-		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
+		if (mptcp_check_fin_eof(msk))
 			sock_set_flag(sk, SOCK_DONE);
 		smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
 
@@ -2543,22 +2558,15 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
-
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = mptcp_data_avail(msk);
+	u64 hint_val = mptcp_data_avail(msk);
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
-
-		return (unsigned int)hint_val;
-	}
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
+	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
+		hint_val += 1;
 
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
-- 
2.55.0


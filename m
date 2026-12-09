Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808888;
	b=lyb1aoKzBvAAgDUXk+9hAck+vK/04juYk+gfS9OckL7jCsKB6mQxhoOSZq9W9jL3IQN7
	 Lhe86Nw9XzAeKKk9kGefZw+LNGBsfIdh/vCqaET+6Qwo8ylelC7j6xXvvXy+A/mWfLaHK
	 b7i33jmZrysWTN2jkawV8phSxASG8atjK69CXHdqxP/zlr68HjYCDoaMALeK0oXIpIdCc
	 A9yaJpNEqfop1sk3xJc11KtHaOitTJcXP7+eKv9G1We+JwMH6DVqBrCbdMxe2nGVyaDKi
	 IJlAWuyUcrIqtQAgsGxYTQLaUbeB1GtI/f1qZP9VgSEKXLhmnYynF2DRZF3ay9UQxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808888;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=miR6dtcwuYPoy/Us73TbevqrAEhW0tShE7KTEwxHXbQ=;
	b=aZgLlA+UL+uIcQSDEFS1szjY2rw+WLWvfAb4VnrmnIMIJP12UNnLChfdBYgZ5excAZ4m
	 I/m/r9CAjVpUc4r67LevLrGJnb7g2K7Tke2kfWYm6E3+ovcI/JYTtZ9GkCJ6RasMFYPiX
	 NQhL6qyDZmZABLexnZnlkG95h8rwLel+1P4LuT+fBIUJI9i8MJibWFkwVQV+EZ/qLOK6K
	 6sTACSYIyjRPgXEoMyjlsJvnDSiahf5yrJterfDwY3ZAiyjA+GTlKO6epHLKP4NW6RzkP
	 gsfw3nfYPM/fh94mIOkIWByyOhXYgLwKnB3G2tdi+re4orWbVXaRUzWVrLLCewHSFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hlGme0/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159F6606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hlGme0/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD7CA1F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808887;
	bh=miR6dtcwuYPoy/Us73TbevqrAEhW0tShE7KTEwxHXbQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hlGme0/1dvGF1wwLbb+SvOCaZTiIN8rKKwtQB8ID4YIxOQvlKjNUKrpoaBYrxy64r
	 5vPOMbkckg87DGr/j/a70LIj1YqkEjyBqMQVL9vUcrYNBdkyZz7Xr/YHjTxq9bPu2r
	 JAOX0++sPqESpYrSlD03EVoQARp3Kf4K3BJo1YN2gwEmb3aVW6t7B6R+Bq4MsX6tWs
	 x/q5QFrscW2x8dsWAw5XrWydKdECiPyhA88qnC7dvGFiTwab+ChrAfjn4vdiEpjY/+
	 QFoGKe33nDwrK1UTTEU+30owIJKulrVD756alX0U9JF43IbAwFu8Q03q+8MWhrlRXZ
	 bWTW5FALRaDRw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 11/11] mptcp: forward ICMP errors to the msk error queue
Date: Wed,  9 Dec 2026 17:34:27 +0800
Message-ID: <4dba76b39aec67849747f852c0c6cb708597a12a.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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

Now only TX timestamps are forwarded from the subflow error queues to
the msk, ICMP errors are dropped. If the application enables IP_RECVERR
or IPV6_RECVERR before connect(), it can not get any error notification
when the initial subflow handshake fails. This is different from TCP:
poll() does not report POLLERR, and recvmsg(MSG_ERRQUEUE) returns EAGAIN.

Only the initial subflow sends SYN to the peer that connect() specified,
so forward its SO_EE_ORIGIN_ICMP/ICMP6 records when the RECVERR option is
set on the subflow. Reading the option from the subflow also keeps this
correct after early fallback, when setsockopt() is delegated to it.
The MP_JOIN handshake errors are dropped, because the legacy RECVERR ABI
can not carry the per-subflow peer identity. Also document this behavior.

Signed-off-by: Geliang Tang <geliang@kernel.org>
---
 Documentation/networking/mptcp.rst |  5 +++++
 net/mptcp/protocol.c               | 27 ++++++++++++++++++++++-----
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/Documentation/networking/mptcp.rst b/Documentation/networking/mptcp.rst
index b6753ffb9c9a..bd12eb2aa112 100644
--- a/Documentation/networking/mptcp.rst
+++ b/Documentation/networking/mptcp.rst
@@ -126,6 +126,11 @@ Generally, the same value is propagated to all subflows, including the ones
 created after the calls to ``setsockopt()``. eBPF can be used to set different
 values per subflow.
 
+Applications can enable ``IP_RECVERR`` or ``IPV6_RECVERR`` before
+``connect()`` to receive ICMP errors for the initial subflow's handshake.
+A queued error sets ``POLLERR`` and can be read with ``recvmsg(MSG_ERRQUEUE)``
+on the MPTCP socket. Errors from MP_JOIN handshakes are dropped.
+
 There are some MPTCP specific socket options at the ``SOL_MPTCP`` (284) level to
 retrieve info. They fill the ``optval`` buffer of the ``getsockopt()`` system
 call:
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 5bb876bc93be..2d6bc5e7944c 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -920,12 +920,29 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 	return moved;
 }
 
-static bool mptcp_errqueue_skb_forwardable(const struct sk_buff *skb)
+static bool mptcp_errqueue_skb_forwardable(const struct sock *sk,
+					   const struct sock *ssk,
+					   const struct sk_buff *skb)
 {
-	/* Subflow-level ICMP errors are dropped: the legacy RECVERR ABI
-	 * cannot convey their per-subflow peer identity.
+	u8 origin = SKB_EXT_ERR(skb)->ee.ee_origin;
+
+	if (origin == SO_EE_ORIGIN_TIMESTAMPING)
+		return true;
+
+	/* TCP queues ICMP errors for failed handshakes. Only the initial
+	 * subflow's SYN was sent to the peer specified by connect().
 	 */
-	return SKB_EXT_ERR(skb)->ee.ee_origin == SO_EE_ORIGIN_TIMESTAMPING;
+	if (ssk != mptcp_sk(sk)->first)
+		return false;
+
+	switch (origin) {
+	case SO_EE_ORIGIN_ICMP:
+		return inet_test_bit(RECVERR, ssk);
+	case SO_EE_ORIGIN_ICMP6:
+		return inet6_test_bit(RECVERR6, ssk);
+	default:
+		return false;
+	}
 }
 
 static void __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
@@ -936,7 +953,7 @@ static void __mptcp_subflow_splice_errqueue(struct sock *sk, struct sock *ssk)
 		/* sock_queue_err_skb() re-homes skb->sk onto the parent and
 		 * charges sk_rmem_alloc, bounding the queue by sk_rcvbuf.
 		 */
-		if (!mptcp_errqueue_skb_forwardable(skb) ||
+		if (!mptcp_errqueue_skb_forwardable(sk, ssk, skb) ||
 		    sock_queue_err_skb(sk, skb))
 			kfree_skb(skb);
 	}
-- 
2.55.0


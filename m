Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621960;
	b=yoBQFyTflVi1NUrJyEMGyVxeGXigVATOgun2+zyv80wDEVnpo4Wjr30mtrIE32ph7pLa
	 J23u97WH6EtRqItZ9Kioq8if/q8iPvhlHsafOubK/OC8u+GJXI7g1fZvSaxnGTiMwNfhG
	 Vr+QkqzCyoaXepJqKaQIpB8vInZylRhzrf0hI1Fmux/r8MZA8OTdA6L8cREMY3MuGrcl1
	 28gLznIrpSqXbxqNNbVA2BWbj1aAtYJwckUngrDbH73PiuTo9zhSFZ/sClRjphcbrfEos
	 KrcocOhkwZiM1lGazMhqSnsSG+UEhaPa1sYWoPVUWQ7doOawMc+nRr1JXNu2fLhUjYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621960;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q1jTrRWM4u2EPpXBxvIgowgSDcSbbvdh/EY5WZ0m4qg=;
	b=ikWogFXK1Kf9PYHYYynMWxBba7OFnSQoDX+Llv9/0a0PQ+uk5oo5+ShbNhazSJLsUJaB
	 X1TgvgAJciwCkb+y/r+t40K/UsbKzt2SfxTwfeYNh9CFbBQ9OdVKuukKtv+yzw809uR3Q
	 dTQIm7H8KxfU4wSk/F2pMxEd5hV2tI/fX/5oyYIhyb8aHPdg9r7LXAWtKZ6FGkN4NDYdY
	 ajf4lHJ2+KBRnFlC6zGZunerzGdxGh4sz8VOFZPGvd8035nSFUkRMSJ4eH0KXquUZurkA
	 pvP5DmltZqcGRBDkB0Rv9hPZpnQykYkiqwukxAXzU5HfQAd0mAIZQT8V8DPhRxEl0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djy7uCo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650D8606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djy7uCo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A2E1F000DA;
	Wed, 30 Dec 2026 09:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621960;
	bh=Q1jTrRWM4u2EPpXBxvIgowgSDcSbbvdh/EY5WZ0m4qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Djy7uCo4HeAn9JiAkhVfDq8R4mXMMbqH7qGYVFS6LD/EFhuEG6MJoxkgnrSeu12J3
	 zbS/XIaqwtt4/5iU+wjqDXHZ2Hb1VqpN6k4HE+l6SXza+yYzTfGDefva0hY4P36i4Q
	 MycCpm5sCdGvrJ0ZD0yFbw0TlhnSd8UJG6r2IYlKG74/ueXZ3g9GPtEL+9KfCcHQ9f
	 TYkCP8A4iWn1f/fM3V2sgoge8FkKPR5bWojbzt4XxF74ULp7JI/YE+R3NGxk5ynO6/
	 fJBxS8WiRoEdpPY5F4zm1pzTtAivG0Nu/sxFni3IoYNUNpJa6JlytTmCwTcBizkrhC
	 zZUSi0XlOqDyw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:19 +0100
Subject: [PATCH mptcp-net v2 4/8] mptcp: fix SO_RCVLOWAT hangs with small
 skbs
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-4-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5372; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=vSicndtLpfe9fCLNyLgTrw+whOqnvcTGJ+Zx+V46K+g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTv0/O8fy6fwTMaX31qUfu3bmjWPz4rvpV/aYLl594
 MCqhxUngjpKWRjEuBhkxRRZpNsi82c+r+It8fKzgJnDygQyhIGLUwAmcv4Cw/8qnbDOLbfKg078
 Op+2xnIDT7vZvWlTF5mz+eRtOvlowft9jAxbK9dPPLtg3r7pvLn334Ut3vNUkGlztPTEqM3Nmw3
 vzj7FCAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With SO_RCVLOWAT, the reader is only woken up when enough data is
available. With small skbs, the receive buffer can be full before that:
nothing else can be received, the reader is never woken up, and the
connection is stuck.

MPTCP was not supposed to be affected, because it can coalesce the small
skbs. But this is not always possible, and it doesn't always reduce the
memory they use.

Also wake up the reader when the receive buffer is almost full, or when
the announced window has been fully used. This is similar to what is
done with TCP since commit 24adbc1676af ("tcp: fix SO_RCVLOWAT hangs
with fat skbs") and commit 435ccfa894e3 ("tcp: Prevent low rmem stalls
with SO_RCVLOWAT."). Like TCP, also do that when dropping data over the
memory limits: the receive buffer can already be full if SO_RCVBUF has
been lowered while the reader was waiting.

This issue has been observed during the development of another fix, with
a reader using epoll, e.g. with messages of 100 bytes, SO_RCVLOWAT set
to 1 MB, and without SO_RCVBUF. It has then been reproduced with new
Packetdrill tests.

Note for the backports: before commit 1068b48ed108 ("mptcp: Use
tcp_under_memory_pressure() in mptcp_epollin_ready()."), in v6.18, the
memory pressure was checked differently here. tcp_rmem_pressure() also
checks it: the new version of this helper can be used as it is. The data
is only dropped since commit e0e4d56b0505 ("mptcp: explicitly drop over
memory limits"), in v7.3: only mptcp_epollin_ready() has to be modified
before that.

Fixes: 5684ab1a0eff ("mptcp: give rcvlowat some love")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: wake up the reader when dropping data, also after a
    fallback, and READ_ONCE() for sk_rcvlowat. (Clashiko)

Notes:
 - The condition on the window is needed when the MSS is big compared to
   the receive buffer, e.g. with SO_RCVBUF on the loopback interface:
   the window is then closed before the buffer is almost full. TCP
   compares its window with rcv_mss, but there is no such value at the
   MPTCP level.
 - After a fallback to TCP, rcv_wnd_sent is no longer updated: a hang is
   still possible when the MSS is that big. It is fine not to fix this
   corner case here: it is not new, this patch only adds conditions to
   wake up the reader, and it needs a tiny SO_RCVBUF. It has only been
   reproduced with up to 4 KB and a normal MTU, or with up to 32 KB on
   the loopback interface, never with the default buffer. To be improved
   separately, if needed.
 - There might be one early wake-up if the fallback is done during the
   connection, and with MPTFO, before the first DATA_ACK is sent.
 - Clashiko: with a SO_RCVBUF of 2 KB, a hang is still possible if the
   first data closes the window, before the first DATA_ACK is sent: same
   corner case as above.
 - Clashiko: the peer can also see a closed window when what is left is
   lower than its scaling unit, e.g. 128 bytes. This would only be an
   issue if the last bytes are blocked in a subflow at this moment, and
   the buffer is not almost full. It is theoretical, and handling it
   would need an arbitrary threshold.
 - Clashiko: ack_seq can only jump over rcv_wnd_sent if the peer doesn't
   respect the window: this only affects its own connection.
---
 net/mptcp/options.c  |  1 +
 net/mptcp/protocol.c |  1 +
 net/mptcp/protocol.h | 12 ++++++------
 3 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 5dfa29f9e35d..00f620ac6bf3 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1267,6 +1267,7 @@ static bool mptcp_over_limit(struct sock *sk, struct sock *ssk,
 
 	/* Plain TCP (fallback) and skb is dropped before the TCP recv queue. */
 	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPRCVQDROP);
+	sk->sk_data_ready(sk);
 
 	return true;
 }
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9bf4dccdf16d..b131777aa5dc 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -490,6 +490,7 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 insert:
 		if (!mptcp_try_rmem_schedule(sk, skb)) {
 			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RCVPRUNED);
+			sk->sk_data_ready(sk);
 			mptcp_drop(sk, skb);
 			return false;
 		}
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 9b0abbc6ad4c..da7aa174a526 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -914,16 +914,16 @@ static inline u64 mptcp_data_avail(const struct mptcp_sock *msk)
 
 static inline bool mptcp_epollin_ready(const struct sock *sk)
 {
-	u64 data_avail = mptcp_data_avail(mptcp_sk(sk));
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+	u64 data_avail = mptcp_data_avail(msk);
 
 	if (!data_avail)
 		return false;
 
-	/* mptcp doesn't have to deal with small skbs in the receive queue,
-	 * as it can always coalesce them
-	 */
-	return (data_avail >= sk->sk_rcvlowat) ||
-		tcp_under_memory_pressure(sk);
+	/* Or no more data can come: buffer almost full, or closed window */
+	return data_avail >= READ_ONCE(sk->sk_rcvlowat) ||
+	       tcp_rmem_pressure(sk) ||
+	       READ_ONCE(msk->ack_seq) == atomic64_read(&msk->rcv_wnd_sent);
 }
 
 int mptcp_set_rcvlowat(struct sock *sk, int val);

-- 
2.55.0


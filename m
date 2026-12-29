Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586935;
	b=5XP077mQcvihyNJ5ytcVBeKfMqKJRkAXjwGjeyNz4e2We3FWcLhdqddSYDdVsVEnkIKB
	 RnzybSp01ZI/a9t9gEebrUwYQXdtC2h/hEGV4Z1WPBlT+mDY+Ykn9mY8rDnoi5Ohfdl7z
	 MMIwYL+tOxAVEnpjJ8Q6SMyz7quZYUPBRawdL0rK8ZmMGAWaplJEZ174uccWpaYXUMZgH
	 rZ/x0F8eJV0PCyOvXGuA331vUtabZzd2slu7Sz9KLXyF/aZFWb9DgSPIh/jdu9bHJKZ3r
	 XR4FGGO71MS9oLMeDFugf3JJSTFZOFjjbCW899X5+DCOUyuhZE8fZgh6d4y3siSGAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586935;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XepXZpenKXUHb01f9dAGTURd3PlXnjyb3yhChHmUAxc=;
	b=4ggn1NitSvmWPezfCsdNAErFCHZU5gycTjTVqvw3Z1xJmDyOV38NSq1vot0oZunTn98a
	 6iah9fOepiaSXGJzXjYESouO+C8xqbKFy+WT7n01tK0eOD5Sr/X6n4/OgO2GG6FasLbWZ
	 lsIvZ9oYtLzmzOO3pK2fljBn4WjvIFNVX7XPgiefpejPwDmZhDzv1851ENMjHw82MMtIG
	 UFR9TxiP37T3Q4KG0nIAH2o20JqfNebRhaPuH0wxtwVTELRZg5t8AtwV+w4EwyY5tGJaU
	 t1XvXDEqvPcDS6FZ0fSiLYh6W9GlIdTqiktKlEAyCw2EpFBJp194bNv7OzzwkA6ei3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4v7lM4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E954606A31F;
	Tue, 29 Dec 2026 23:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4v7lM4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A341F000DB;
	Tue, 29 Dec 2026 23:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586934;
	bh=XepXZpenKXUHb01f9dAGTURd3PlXnjyb3yhChHmUAxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f4v7lM4yyemo8VzFKxpY3glg8M9ygUiyQyAze1WEipJTYCh51I++QdZw/3dYdr85U
	 mCI0r71Cy0xtRAoHNLGplcF3b34EsZHiX0qGd+Mer9FWLaGTbjVSt9f/AKp4LnI8G6
	 ZMIlgjFMQ5em21i5clgVQREyJPmoWBh/UHkW7SmlzWmh7WyXgkoHoHZYPsMo3h8hHL
	 ey8hi0UOjcZuV00LZ+FCTpnsQfUjIC66YZ8PVaKoGwCUc7zOcDxDRqw/Fj4LVJRJCt
	 pjx/YAD6tYshBwrvXpxQZFkS0QJQa/gcj0GPR3LLLkw6npvW9oLnpG+9obtPsRuEqg
	 HSWoQ/ouuImDA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:16 +0100
Subject: [PATCH net 08/11] mptcp: don't pass unmapped data before a reset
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-8-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5463; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=V4wI+mI7ybXMeEJ3CwbbrEcqCFDsUzZffFepNjGvoRs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnCSVthmcUezYcm/JzT5mt1vzQq7mVkdmp/1csX86v
 86MUxk6HaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZ1M3IMONuSdkWbRcjoevV
 LPEFxhtONU3x5wrMu9n4Po/Pv9xIhpHh0rd3J6NWZOyKCrkz26lZZP2v6f9c7yn/sLxceZZPd14
 zIwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When received data goes past the end of its mapping, the connection
falls back to TCP, or the subflow is reset when a fallback is not
possible, e.g. on an MP_JOIN subflow. But this data has already been
passed to the MPTCP socket before this reset: the unmapped part has been
handled as if it was following the mapped one, and acked, while its data
sequence number is not known.

This can happen when a middlebox drops the MPTCP options of some
segments: TCP can merge them with the previous one, e.g. while waiting
for a missing segment, as a mapping can cover several segments. With
several subflows, the data of the next segments is not always contiguous
at the MPTCP level. The application then reads this data at the wrong
place, and the right one is dropped as old data when it is received
later, on another subflow.

To fix this, drop this data before a reset, including its mapped part:
as it is not acked at the MPTCP level, the peer sends it again on
another subflow, if there is one. The fallback is then tried before
passing this data to the MPTCP socket. If this data is out of order at
the MPTCP level, it is no longer in the queue checked to refuse the
fallback, so refuse it as well. As before, this is not checked when the
MPTCP socket is owned by the user: the data received before might still
be in the backlog.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a patch modifying this reset, and confirmed with a Packetdrill
script: 1000 bytes are received on an MP_JOIN subflow, with a mapping
only covering half of them. Without this patch, all of them could be
read after the reset:

  mpj_data_past_mapping_server.pkt:32: runtime error in read call: Expected result -1 but got 1000 with errno 22 (Invalid argument)

Note for the backports: in v6.1 and older, without mptcp_init_skb(), the
skb has to be removed from the subflow queue, and its map_seq set,
before this check, instead of in __mptcp_move_skb(): the reset purges
this queue, and map_seq is used to find out-of-order data.

Fixes: e32d262c89e2 ("mptcp: handle consistently DSS corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: the DEBUG_NET_WARN_ON_ONCE() in __mptcp_move_skbs_from_subflow()
can still be triggered by a peer. This is not new, and only with
DEBUG_NET: kept on purpose, to notice such cases during the development.

Note: when the MPTCP socket is owned by the user, a fallback is still
possible with out-of-order data. This is not new either, and theoretical
with a single subflow: some data has to be dropped just before by the
MPTCP socket, because its backlog or its receive buffer is over the
limit.

Note: "mptcp: set the reset reason on DSS corruption" is going to be
sent to net-next later: the reset is sent without a specific reason,
this is not new.

Note: "mptcp: fallback: map the data past its mapping" is going to be
sent to -net later. It fixes the end of the mapping, not updated after a
fallback when a FIN comes with the unmapped data.

Note: if the subflow is already closed, there is nothing to reset, and
its next data is still processed. This is harmless: here, it is closed
after having received all the data of the MPTCP connection. Only a
misbehaving peer can send more data after that: it will be ignored with
"mptcp: drop skbs beyond the DATA_FIN", for net-next.
---
 net/mptcp/protocol.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 17737c1c341e..464d6f66a074 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -744,9 +744,10 @@ static void mptcp_check_data_fin(struct sock *sk)
 	}
 }
 
-static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk)
+static void mptcp_dss_corruption(struct mptcp_sock *msk, struct sock *ssk,
+				 bool ooo)
 {
-	if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
+	if (ooo || !mptcp_try_fallback(ssk, MPTCP_MIB_DSSCORRUPTIONFALLBACK)) {
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSCORRUPTIONRESET);
 		mptcp_subflow_reset(ssk);
 	}
@@ -842,6 +843,21 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
 			size_t len = skb->len - offset;
 
 			mptcp_init_skb(ssk, skb, offset, len);
+			seq += len;
+
+			if (unlikely(map_remaining < len)) {
+				bool ooo = own_msk &&
+					   after64(MPTCP_SKB_CB(skb)->map_seq,
+						   msk->ack_seq);
+
+				DEBUG_NET_WARN_ON_ONCE(1);
+				mptcp_dss_corruption(msk, ssk, ooo);
+				/* reset: don't pass unmapped data */
+				if (!__mptcp_check_fallback(msk)) {
+					kfree_skb(skb);
+					goto next;
+				}
+			}
 
 			if (own_msk) {
 				mptcp_subflow_lend_fwdmem(subflow, skb);
@@ -849,21 +865,16 @@ static bool __mptcp_move_skbs_from_subflow(struct mptcp_sock *msk,
 			} else {
 				__mptcp_add_backlog(sk, subflow, skb);
 			}
-			seq += len;
-
-			if (unlikely(map_remaining < len)) {
-				DEBUG_NET_WARN_ON_ONCE(1);
-				mptcp_dss_corruption(msk, ssk);
-			}
 		} else {
 			sk_eat_skb(ssk, skb);
 
 			if (unlikely(!fin)) {
 				DEBUG_NET_WARN_ON_ONCE(1);
-				mptcp_dss_corruption(msk, ssk);
+				mptcp_dss_corruption(msk, ssk, false);
 			}
 		}
 
+next:
 		WRITE_ONCE(tp->copied_seq, seq);
 		more_data_avail = mptcp_subflow_data_available(ssk);
 

-- 
2.55.0

